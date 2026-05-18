cask "aerospace" do
  version "63e0976b"
  sha256 "33ba7a5b9dc888b2c492426ab0338617c581500a208082e4fadb22b66ed6bd6f"

  url "https://github.com/ralston/homebrew-aerospace/releases/download/v63e0976b/AeroSpace-v63e0976b.zip"
  name "AeroSpace"
  desc "AeroSpace (ralston's build) with workspace-cycle-recent"
  homepage "https://github.com/nikitabobko/AeroSpace"

  conflicts_with cask: "aerospace"

  depends_on macos: ">= :ventura"

  postflight do
    system "xattr -d com.apple.quarantine #{appdir}/AeroSpace.app" rescue nil
    system "xattr -d com.apple.quarantine #{staged_path}/AeroSpace-v#{version}/bin/aerospace" rescue nil
  end

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"

  uninstall quit:    "bobko.aerospace",
            delete:  "/Applications/AeroSpace.app"

  zap trash: [
    "~/Library/Application Support/bobko.aerospace",
    "~/Library/Caches/bobko.aerospace",
    "~/Library/Preferences/bobko.aerospace.plist",
  ]
end
