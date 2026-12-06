cask "bartu" do
  version "1.1.0"
  sha256 "6b72ac6c336543a73213a41895923bb3f78318ac9b55fc7edb76e881accf4503"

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
