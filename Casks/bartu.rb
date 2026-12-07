cask "bartu" do
  version "1.3.1"
  sha256 "2c72f576161ae5946ba3e5bc9e28237ffb688a23a8911b1e15ede5e3786877cd"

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
