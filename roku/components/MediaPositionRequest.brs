function init()
  m.top.functionName = "requestMediaPosition"
end function

function requestMediaPosition() as void
  url = CreateObject("roUrlTransfer")
  url.SetUrl(m.global.serverAddress + "/client/video-progress/" + m.top.id)
  response = url.GetToString()

  if response.Len() < 2 then
    m.top.progress = 0
    return
  end if

  json = ParseJson(response)
  if (json = invalid) or (type(json) <> "roAssociativeArray") then
    m.top.progress = 0
    return
  end if

  if json.DoesExist("progress") = false then
    m.top.progress = 0
    return
  end if

  m.top.duration = json.duration
  m.top.progress = json.progress
end function
