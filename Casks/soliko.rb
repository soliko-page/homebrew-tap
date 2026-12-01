cask "soliko" do
  version "1.0.2"
  sha256 "def4f4c4fa74c3f5063c64bc6412645383e14ac78b58ab0eee070720c3fe8d9f"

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
