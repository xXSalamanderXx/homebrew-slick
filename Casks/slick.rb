cask "slick" do
  version "0.3.30"
  sha256 "3fb9352214c61168f6af3e897965e70e0e655f766992307c66f481a5a7f4ee21"

  url "https://rictech.org/slick/release/Slick.dmg?v=#{version}"
  name "Slick"
  desc "Two-pane file manager"
  homepage "https://rictech.org/slick/"

  livecheck do
    url "https://rictech.org/slick/release/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Slick.app"

  uninstall quit: "io.github.xxsalamanderxx.slick"

  zap trash: [
    "~/Library/Application Support/Slick",
    "~/Library/Caches/io.github.xxsalamanderxx.slick",
    "~/Library/Preferences/io.github.xxsalamanderxx.slick.plist",
  ]

  caveats <<~EOS
    The first time you open Slick, your Mac may say it wasn't opened. Click Done, then
    open System Settings > Privacy & Security, scroll down and click Open Anyway.

    Slick is free for 14 days, then needs a licence: https://rictech.org/slick/
  EOS
end
