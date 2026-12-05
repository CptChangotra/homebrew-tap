cask "previewplusplus" do
  version "0.2.0"
  sha256 "10378308d25c7642e586749ddcb6a7eb49bca6f0e4406b926cd8041abff75082"

  url "https://github.com/CptChangotra/PreviewPlusPlus/releases/download/v#{version}/PreviewPlusPlus-v#{version}-macos.zip"
  name "Preview++"
  desc "Minimal, independent-first macOS PDF editor, Markdown workspace, EPUB & image viewer"
  homepage "https://github.com/CptChangotra/PreviewPlusPlus"

  depends_on macos: :sequoia

  app "Preview++.app"
  binary "#{appdir}/Preview++.app/Contents/MacOS/ppp"

  uninstall quit: "com.previewplusplus.app"

  zap trash: [
    "~/Library/Application Support/Preview++",
    "~/Library/Preferences/com.previewplusplus.app.plist",
    "~/Library/Saved Application State/com.previewplusplus.app.savedState",
  ]

  caveats <<~EOS
    Preview++ is distributed unsigned (ad-hoc signed). Install with `--no-quarantine`
    (or run `xattr -dr com.apple.quarantine /Applications/Preview++.app` after install)
    so Gatekeeper allows launching Preview++.app directly.
  EOS
end
