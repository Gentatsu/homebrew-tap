cask "ginnel" do
  version "1.0.7"
  sha256 "6eb34046063cc46e749c797978baf4aa3f2b87871861c44b36d704b3e3f042a9"

  url "https://ginnel.onibaku.co.uk/Ginnel-#{version}.dmg"
  name "Ginnel"
  desc "Taskbar, window switcher and Windows-style keyboard shortcuts"
  homepage "https://ginnel.onibaku.co.uk/"

  livecheck do
    url "https://ginnel.onibaku.co.uk/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Ginnel.app"

  zap trash: [
    "~/Library/Application Support/Ginnel",
    "~/Library/Caches/uk.co.onibaku.winmode",
    "~/Library/Preferences/uk.co.onibaku.winmode.plist",
  ]
end
