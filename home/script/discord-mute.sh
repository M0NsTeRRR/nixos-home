# mute (1) / unmute (0) uniquement le flux micro de Discord, pas le micro du système
# usage: discord-mute <0|1>
pw-dump | jq -r '
  .[]
  | select(.info.props["media.class"]? == "Stream/Input/Audio")
  | select(
      [.info.props["application.name"], .info.props["application.process.binary"], .info.props["node.name"]]
      | join(" ") | test("discord|webrtc"; "i")
    )
  | .id
' | while read -r id; do
  wpctl set-mute "$id" "$1"
done
