cask "ginnel" do
  version "1.1.1"
  sha256 "59eeca42afe2b951fdcda2c233ff3e129af25686ef7cc2a0d22ba6257ca19a80"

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
