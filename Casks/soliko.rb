cask "soliko" do
  version "1.0.3"
  sha256 "d9e75e0d2fe3d98d7ddf8fdc59dcca4b42ec88e54be36aec42d423b75bff8bdc"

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
