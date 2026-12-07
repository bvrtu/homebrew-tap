cask "bartu" do
  version "1.2.0"
  sha256 "4f49b93cc049c224ccc8d8a3e48025760e14c2ca97b865be9f11e3564baf9227"

  url "https://github.com/bvrtu/bartu/releases/download/v#{version}/Bartu-#{version}.dmg"
  name "Bartu"
  desc "Free, open-source Dynamic Island for the Mac notch"
  homepage "https://github.com/bvrtu/bartu"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Bartu.app"

  zap trash: [
    "~/Library/Application Support/Bartu",
    "~/Library/Caches/com.bartuerdem.Bartu",
    "~/Library/HTTPStorages/com.bartuerdem.Bartu",
    "~/Library/Preferences/com.bartuerdem.Bartu.plist",
  ]
end
