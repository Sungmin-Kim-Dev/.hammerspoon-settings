-- 외부 파일 가져오기
local alert = require("hyperAlert")
local macroFunctions = require("macroFunctions")
local workMacro = require("workMacro")

-- alert 스타일 설정
local alertStyle = {
  strokeColor = {
    white = 1,
    alpha = 0.5
  },
  radius = 30,
  fadeOutDuration = 0.3,
  padding = 15
}
-- 각 파일에 alert 스타일 추가
alert.styleSetup(alertStyle)
workMacro.styleSetup(alertStyle)

-- 하이퍼 키 알림
hs.urlevent.bind("showhyperalert", alert.showHyperAlert)
hs.urlevent.bind("showhyperqalert", alert.showHyperQAlert)
hs.urlevent.bind("closehyperalert", alert.closeHyperAlert)
hs.urlevent.bind("showhypertalert", alert.showHyperTAlert)
hs.urlevent.bind("closehypertalert", alert.closeHyperTAlert)

-- workMacro 시작
-- 매크로 핫키 객체를 저장할 테이블
local workHotkeys = {hs.hotkey.bind({}, "`", macroFunctions.openDict):disable(),
                     hs.hotkey.bind({"shift"}, "`", macroFunctions.searchDict):disable(),
                     hs.hotkey.bind({"cmd"}, ";", macroFunctions.googleSearch):disable()}

local function toggleWorkMacros()
  workMacro.toggleWorkMacros(workHotkeys)
end

-- Hyper+W와 매크로패드 F13으로 매크로 토글
hs.urlevent.bind("toggleworkmacros", toggleWorkMacros)
hs.hotkey.bind({}, "f13", toggleWorkMacros)
-- 메뉴바 로딩 시 실행
workMacro.updateWorkMacroMenubar(false)
-- 메뉴바 클릭시 토글
workMacro.workMacroMenubar:setClickCallback(toggleWorkMacros)
