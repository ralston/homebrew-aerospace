cask "aerospace" do
  version "2026.05.18-cycle"
  sha256 "a86ea91d3dba39a70d1af46433708a17c0e595e32a08e1b110de992f067ea846"

  url "https://github.com/ralston/homebrew-aerospace/releases/download/v2026.05.18-cycle/AeroSpace-v2026.05.18-cycle.zip"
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
