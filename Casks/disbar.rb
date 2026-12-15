cask "disbar" do
  version "1.2.0"
  sha256 "2bf90c11b8e0842fd47a5286f77151e75878d0efc62dc8d19ee7057af96a8c78"

  url "https://github.com/stuible/disbar/releases/download/v#{version}/Disbar-#{version}.zip"
  name "Disbar"
  desc "Hides the macOS Protection Override Live Activity and menu bar icon"
  homepage "https://github.com/stuible/disbar"

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Disbar.app"

  uninstall quit: "com.stuible.Disbar"

  zap trash: [
    "~/Library/Preferences/com.stuible.Disbar.plist",
    "~/Library/Caches/com.stuible.Disbar",
    "~/Library/HTTPStorages/com.stuible.Disbar",
  ]
end
