cask "ginnel" do
  version "1.1.10"
  sha256 "f2abc09dbd9124cd8b2fe85c224e34ed17f8971bb12bb56af06cba954f947d6b"

  url "https://ginnel.onibaku.co.uk/Ginnel-#{version}.dmg"
  name "Ginnel"
  desc "Taskbar, window switcher and Windows-style keyboard shortcuts"
  homepage "https://ginnel.onibaku.co.uk/"

  livecheck do
    url "https://ginnel.onibaku.co.uk/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Ginnel.app"

  zap trash: [
    "~/Library/Application Support/Ginnel",
    "~/Library/Caches/uk.co.onibaku.winmode",
    "~/Library/Preferences/uk.co.onibaku.winmode.plist",
  ]
end
