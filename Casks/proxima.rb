cask "proxima" do
  version "1.1.0"
  sha256 "0a30d6f2f3c9514c5208fd84afe3fab835f69673f2e39d9cbc6b4393d0b31358"

  url "https://github.com/jonathalimax/proxima/releases/download/v#{version}/Proxima-#{version}.zip"
  name "Proxima"
  desc "HTTP(S) debugging proxy for iOS simulators, devices and the Mac"
  homepage "https://github.com/jonathalimax/proxima"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Proxima.app"

  # Not notarized: drop the quarantine flag so Gatekeeper doesn't block the first launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Proxima.app"]
  end

  zap trash: [
    "~/Library/Application Support/Proxima",
    "~/Library/Preferences/com.jonathalimax.proxima.plist",
  ]
end
