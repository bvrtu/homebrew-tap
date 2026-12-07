cask "bartu" do
  version "1.3.0"
  sha256 "d89b308eb67bea49085199867c5acd544c5b9619586d14efe6367e6b135f3eec"

  url "https://github.com/bvrtu/bartu/releases/download/v#{version}/Bartu-#{version}.dmg"
  name "Bartu"
  desc "Free, open-source Dynamic Island for the Mac notch"
  homepage "https://github.com/bvrtu/bartu"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Bartu.app"

  zap trash: [
    "~/Library/Application Support/Bartu",
    "~/Library/Caches/com.bartuerdem.Bartu",
    "~/Library/HTTPStorages/com.bartuerdem.Bartu",
    "~/Library/Preferences/com.bartuerdem.Bartu.plist",
  ]
end
