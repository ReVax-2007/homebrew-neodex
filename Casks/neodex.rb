cask "neodex" do
  version "0.2.2"
  sha256 "bf235bd7c2405e3732b95e7f90046ac399176272b892c28d6cea1addade4f11d"

  url "https://github.com/ReVax-2007/neodex/releases/download/v#{version}/neoDEX-#{version}-arm64.zip"
  name "neoDEX"
  desc "Sci-fi terminal and system monitor"
  homepage "https://github.com/ReVax-2007/neodex"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "neoDEX.app"
  binary "#{appdir}/neoDEX.app/Contents/Resources/neodex"
  binary "#{appdir}/neoDEX.app/Contents/Resources/neodex", target: "neo"
  binary "#{appdir}/neoDEX.app/Contents/MacOS/neodexd"

  # The app is signed ad hoc, not notarized, so Gatekeeper refuses a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/neoDEX.app"]
  end

  uninstall quit: "com.neodex.native"

  zap trash: [
    "~/Library/Application Support/neoDEX",
    "~/Library/Preferences/com.neodex.native.plist",
  ]

  caveats <<~EOS
    Your shells run in a background service, neodexd, which keeps running the old
    version after an upgrade. To start the new one (this ends all shells; their
    workspaces stay saved):
      neodexd stop
  EOS
end
