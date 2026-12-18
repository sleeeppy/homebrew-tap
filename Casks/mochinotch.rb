cask "mochinotch" do
  version "1.2.2"
  sha256 "42c114b70776cb7ce0294229ff48363bb75a8894732b16746abafbf543879a74"

  url "https://github.com/sleeeppy/mochinotch/releases/download/mac-v#{version}/Mochinotch-#{version}.dmg"
  name "Mochinotch"
  desc "Notch alerts for when AI coding agents need you or finish a task"
  homepage "https://github.com/sleeeppy/mochinotch"

  livecheck do
    url :url
    strategy :github_releases
    regex(/^(?:mac-)?v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mochinotch.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Mochinotch.app"],
        writable_paths: ["{{appdir}}/Mochinotch.app"]
  end

  uninstall quit: "dev.sleeeppy.mochinotch"

  zap trash: [
    "~/Library/Application Support/Mochinotch",
    "~/Library/Logs/Mochinotch",
    "~/Library/Preferences/dev.sleeeppy.mochinotch.plist",
  ]
end
