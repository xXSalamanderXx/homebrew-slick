cask "slick" do
  version "0.3.6"
  sha256 "0961f288621f3246b146073f87abccb1fae9daa9c0598365591c962962e63769"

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
