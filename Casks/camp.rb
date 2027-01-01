cask "camp" do
  version "0.4.0,4"
  sha256 "ebf72c75fc3bf46fcd974bd2a9e433bdb626201902c0be5e9e59a873ae155faa"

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
