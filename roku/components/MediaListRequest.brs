function init()
  m.top.functionName = "requestMediaList"
end function

function requestMediaList() as void
  contentNode = CreateObject("roSGNode", "ContentNode")
  contentNode.SetFields({ role: "Content" })

  url = CreateObject("roUrlTransfer")
  if m.top.id = "recent-video" then
    url.SetUrl(m.global.serverAddress + "/client/recent-video")
  else
    url.SetUrl(m.global.serverAddress + "/client/listing/" + m.top.id)
  end if
  response = url.GetToString()

  if response.Len() < 2 then
    m.top.error      = [ "Error retrieving media listing.", "Response was empty." ]
    m.top.content     = contentNode
    m.top.parentId    = ""
    m.top.title       = "(error)"
    m.top.posterRatio = "2x3"
    m.top.entryCount  = 0
    m.top.entries     = []
    return
  end if

  json = ParseJson(response)
  if (json = invalid) or (type(json) <> "roAssociativeArray") then
    m.top.error      = [ "Error retrieving media listing.", "Response was invalid JSON." ]
    m.top.content     = contentNode
    m.top.parentId    = ""
    m.top.title       = "(error)"
    m.top.posterRatio = "2x3"
    m.top.entryCount  = 0
    m.top.entries     = []
    return
  end if

  m.top.parentId    = json.parent_id
  m.top.title       = json.name
  m.top.posterRatio = json.poster_ratio
  m.top.listingType = json.listing_type
  m.top.entryCount  = json.entry_count
  m.top.entries     = json.entries

  for each entry in json.entries
    node = CreateObject("roSGNode", "ContentNode")

    if (m.top.listingType = "episodes") or (m.top.listingType = "songs") then
      node.SetFields({
        shortDescriptionLine1: entry.entry_type,
        shortDescriptionLine2: entry.id,
        title: entry.name,
      })
    else
      node.SetFields({
        shortDescriptionLine1: entry.name,
        shortDescriptionLine2: entry.id,
        title: entry.entry_type,
        hdPosterUrl: m.global.serverAddress + "/poster/" + entry.id + "/small",
      })
    end if
    contentNode.AppendChild(node)
  end for

  m.top.error   = []
  m.top.content = contentNode
end function
