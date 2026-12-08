# Written by apps/desktop/scripts/publish-homebrew.sh for each release.
cask "mifu" do
  version "2.0.0"
  sha256 "29b43f1e36cec34e93e77ad7dcb790d44cfef23ba413c608a646ed3573199ada"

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
  depends_on macos: ">= :monterey"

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
