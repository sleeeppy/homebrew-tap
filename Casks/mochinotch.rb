cask "mochinotch" do
  version "1.0.2"
  sha256 "f173d1cce8113602dbecb71e36c155106832dba7cbe06f505ed7cc2a8d1b132c"

  url "https://github.com/sleeeppy/mochinotch/releases/download/v#{version}/Mochinotch-#{version}.dmg"
  name "Mochinotch"
  desc "Notch alerts for when AI coding agents need you or finish a task"
  homepage "https://github.com/sleeeppy/mochinotch"

  livecheck do
    url :url
    strategy :github_latest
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
