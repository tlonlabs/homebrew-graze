cask "graze" do
  version "0.1.3,5"
  sha256 "6505531abb022d4b64ebb84b264bcb858cd90bc21927496a2e6d4f1cf5ea0fdd"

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
