# Written by apps/desktop/scripts/publish-homebrew.sh for each release.
cask "mifu" do
  version "2.0.1"
  sha256 "5de40eca8926857fe28bc66222f97b6d4967098b8ff24d6d39ea06a455b9749e"

  url "https://mifu.ai/desktop-releases/#{version}/mifu_#{version}_universal.dmg"
  name "mifu"
  desc "Messages, meetings, boards and documents for your team"
  homepage "https://mifu.ai/"

  livecheck do
    url "https://mifu.ai/desktop-releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "mifu.app"

  zap trash: [
    "~/Library/Application Support/ai.mifu.desktop",
    "~/Library/Caches/ai.mifu.desktop",
    "~/Library/Group Containers/QCB78CL77T.ai.mifu.desktop",
    "~/Library/Logs/ai.mifu.desktop",
    "~/Library/Preferences/ai.mifu.desktop.plist",
    "~/Library/Saved Application State/ai.mifu.desktop.savedState",
    "~/Library/WebKit/ai.mifu.desktop",
  ]
end
