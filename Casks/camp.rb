cask "camp" do
  version "0.3.0"
  sha256 "c710f234e2c93a0054fd22946bafbfc40b2cf12c5f6c6c6195a32764cfee075f"

  # A second build of a version, such as "0.1.1,2", is on the same release.
  build = version.csv.second ? "-build#{version.csv.second}" : ""
  url "https://github.com/CptChangotra/CAMP/releases/download/v#{version.csv.first}/camp-#{version.csv.first}#{build}-macos.zip"
  name "CAMP"
  desc "Limits and live sessions of your coding agents, in the menu bar"
  homepage "https://github.com/CptChangotra/CAMP"

  depends_on macos: :monterey

  app "CAMP.app"
  binary "#{appdir}/CAMP.app/Contents/MacOS/camp"
  bash_completion "#{appdir}/CAMP.app/Contents/Resources/completions/camp.bash"
  zsh_completion "#{appdir}/CAMP.app/Contents/Resources/completions/_camp"
  fish_completion "#{appdir}/CAMP.app/Contents/Resources/completions/camp.fish"

  postflight_steps do
    # Clear Apple Gatekeeper quarantine attribute for ad-hoc signed community builds
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/CAMP.app"],
        must_succeed: false
    run "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister",
        args:         ["-f", "{{appdir}}/CAMP.app"],
        must_succeed: false
  end

  uninstall quit: "dev.camp.CAMP"

  zap trash: [
    "~/.config/camp",
    "~/Library/Application Support/CAMP",
    "~/Library/LaunchAgents/dev.camp.CAMP.plist",
  ]

  caveats <<~EOS
    CAMP is ad-hoc signed, without a paid Apple Developer certificate. Quarantine
    attributes were cleared during installation, so CAMP.app opens directly.

    Before you uninstall, disconnect what you connected, for example with:
      camp setup claude --remove
  EOS
end
