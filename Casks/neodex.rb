cask "neodex" do
  version "0.2.1"
  sha256 "d91fed8d03971de23c7158939452c7320447789b8a747ef5b7f86f755698a9f7"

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
