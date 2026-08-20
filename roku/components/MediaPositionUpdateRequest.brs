function init()
  m.top.functionName = "requestPositionUpdate"
end function

' Fire-and-forget; failures are silently ignored (a dropped progress write is not worth surfacing).
function requestPositionUpdate() as void
  url = CreateObject("roUrlTransfer")
  url.SetUrl(m.global.serverAddress + "/client/video-progress/" + m.top.id)
  url.AddHeader("Content-Type", "application/json")
  url.PostFromString(FormatJson({ progress: m.top.position }))
end function
