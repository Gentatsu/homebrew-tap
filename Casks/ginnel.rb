cask "ginnel" do
  version "1.1.8"
  sha256 "8f925e12caac31e743dbd34a7d14cc5065efc5b620786864d9177f088093241c"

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
