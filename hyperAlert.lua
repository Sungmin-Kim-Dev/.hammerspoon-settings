local alert = {}

local hyperAlert = nil
local hyperJAlert = nil

-- alert 스타일 받아오기
local alertStyle = {}
function alert.styleSetup(style)
  alertStyle = style
end

function alert.showHyperAlert()
  hyperAlert = hs.alert.show("❇️ Hyper", alertStyle, hs.screen.primaryScreen(), 'indefinite')
end

function alert.showHyperJAlert()
  hyperJAlert = hs.alert.show("❇️ Hyper ⌨️", { atScreenEdge = 2 }, hs.screen.primaryScreen(), 'indefinite')
end

function alert.closeHyperJAlert()
  hs.alert.closeSpecific(hyperJAlert)
  hyperJAlert = nil
end

function alert.closeHyperAlert()
  if hyperAlert then
    hs.alert.closeSpecific(hyperAlert)
    hyperAlert = nil
  end
end

return alert
