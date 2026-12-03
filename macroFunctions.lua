local macroFunctions = {}
local safariBundleID = "com.apple.Safari"
local pendingMacroTimer

local function frontmostSafari()
  local app = hs.application.frontmostApplication()
  if app and app:bundleID() == safariBundleID then
    return app
  end
end

local function cancelPendingMacro()
  if pendingMacroTimer then
    pendingMacroTimer:stop()
    pendingMacroTimer = nil
  end
end

local function runAfter(delay, action)
  pendingMacroTimer = hs.timer.doAfter(delay, function()
    pendingMacroTimer = nil
    action()
  end)
end

-- 백틱: Safari의 사전 탭으로 전환하거나 이전 앱으로 돌아간다.
function macroFunctions.openDict()
  cancelPendingMacro()

  if frontmostSafari() then
    hs.eventtap.event.newKeyEvent({"cmd"}, "tab", true):post()
    hs.eventtap.event.newKeyEvent({"cmd"}, "tab", false):post()
    hs.timer.doAfter(0.1, function()
      hs.eventtap.event.newKeyEvent("cmd", false):post()
    end)
    return
  end

  if hs.application.launchOrFocusByBundleID(safariBundleID) then
    runAfter(0.5, function()
      local safari = frontmostSafari()
      if safari then
        hs.eventtap.keyStroke({"cmd"}, "2", nil, safari)
      end
    end)
  end
end

local function submitSearch(safari, copiedCount)
  if not frontmostSafari() or hs.pasteboard.changeCount() ~= copiedCount then
    return
  end

  hs.eventtap.keyStroke({"cmd"}, "v", nil, safari)
  if frontmostSafari() then
    hs.eventtap.keyStroke({}, "return", nil, safari)
  end
end

local function searchSelection(copyDelay, steps)
  cancelPendingMacro()

  local source = hs.application.frontmostApplication()
  if not source then
    return
  end

  local previousCount = hs.pasteboard.changeCount()
  hs.eventtap.keyStroke({"cmd"}, "c", nil, source)

  runAfter(copyDelay, function()
    local current = hs.application.frontmostApplication()
    local copiedCount = hs.pasteboard.changeCount()
    if not current or current:pid() ~= source:pid() or copiedCount == previousCount then
      return
    end

    local text = hs.pasteboard.getContents()
    if not text or text == "" or not hs.application.launchOrFocusByBundleID(safariBundleID) then
      return
    end

    local function runStep(index)
      local step = steps[index]
      if not step then
        return
      end

      runAfter(step.delay, function()
        local safari = frontmostSafari()
        if not safari or hs.pasteboard.changeCount() ~= copiedCount then
          return
        end

        step.action(safari, copiedCount)
        runStep(index + 1)
      end)
    end

    runStep(1)
  end)
end

local dictionarySteps = {
  {delay = 0.5, action = function(safari)
    hs.eventtap.keyStroke({"cmd"}, "2", nil, safari)
  end},
  -- 사전 탭에서 기존의 'a' 입력 및 삭제 순서를 유지한다.
  {delay = 0.5, action = function(safari)
    hs.eventtap.keyStrokes("a", safari)
  end},
  {delay = 0.2, action = function(safari)
    hs.eventtap.keyStroke({}, "delete", nil, safari)
  end},
  {delay = 0.3, action = submitSearch}
}

local googleSteps = {
  {delay = 0.5, action = function(safari)
    hs.eventtap.keyStroke({"cmd"}, "3", nil, safari)
  end},
  {delay = 0.2, action = function(safari, copiedCount)
    hs.eventtap.keyStroke({"cmd"}, "l", nil, safari)
    submitSearch(safari, copiedCount)
  end}
}

function macroFunctions.searchDict()
  searchSelection(0.3, dictionarySteps)
end

function macroFunctions.googleSearch()
  searchSelection(0.1, googleSteps)
end

return macroFunctions
