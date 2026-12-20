cask "ginnel" do
  version "1.1.6"
  sha256 "ffa7a8619d3f542bab34731f282751596899b17c15736f36b3d17cbeccf9ec52"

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
