cask "graze" do
  version "0.1.5,7"
  sha256 "ccd77d820d43008fee44c5ec8295df6db71526cb4003f603b9a9e955a967f464"

  url "https://downloads.graze.sh/mac/Graze-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Graze"
  desc "Native workspace for remote Codex, Claude Code, OpenCode, and ACP coding agents"
  homepage "https://graze.sh/"

  livecheck do
    url "https://graze.sh/mac/latest.json"
    strategy :json do |json|
      payload = JSON.parse(json["payload"])
      "#{payload["version"]},#{payload["build"]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Graze.app"
  binary "#{appdir}/Graze.app/Contents/Resources/CLI/graze"

  zap trash: [
    "~/Library/Application Support/Graze",
    "~/Library/Caches/ai.tlonlabs.graze",
    "~/Library/Preferences/ai.tlonlabs.graze.plist",
    "~/Library/Saved Application State/ai.tlonlabs.graze.savedState",
  ]
end
