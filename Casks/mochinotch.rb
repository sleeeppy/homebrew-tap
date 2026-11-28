cask "mochinotch" do
  version "0.9.1"
  sha256 "05d10162b46b39292082b01a992cb8b712a56aaa86e9768f8cb5935123820416"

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
