cask "soliko" do
  version "1.0.1"
  sha256 "aa1d719a4a921864aa4705d7975563a1d3c046ccac97388c7e8f5e92ebd86d9f"

  url "https://downloads.soliko.page/soliko-#{version}.dmg"
  name "soliko"
  desc "Native Markdown writing app for Mac with local files and no generative AI"
  homepage "https://soliko.page/"

  livecheck do
    url "https://soliko.page/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "soliko.app"

  zap trash: [
    "~/Library/Application Support/soliko",
    "~/Library/Preferences/page.soliko.plist",
  ]
end
