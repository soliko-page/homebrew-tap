cask "soliko" do
  version "1.0.0"
  sha256 "cca6d84886f7bd02f6e97c00547ea3d6e6bb8f0e63b96e18bf71e97a19547aa3"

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
