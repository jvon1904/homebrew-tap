cask "cursorhop" do
  version "1.0"
  sha256 "e44b0cb91532ab67b5dd0e897a48dbe3154b647ae959891a6ebea1dd90ec42d3"

  url "https://github.com/jvon1904/CursorHop/releases/download/v#{version}/CursorHop-#{version}.zip"
  name "CursorHop"
  desc "Menu bar app that moves the cursor to the next display"
  homepage "https://github.com/jvon1904/CursorHop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "CursorHop.app"

  postflight_steps do
    # The app is signed ad hoc, not notarized, so macOS would refuse to open it.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/CursorHop.app"]
    # Each release has a new signature, so an old Accessibility grant no longer
    # applies. Clear it so macOS asks again.
    run "/usr/bin/tccutil",
        args:         ["reset", "Accessibility", "local.cursorhop.CursorHop"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "local.cursorhop.CursorHop"

  zap trash: "~/Library/Preferences/local.cursorhop.CursorHop.plist"
end
