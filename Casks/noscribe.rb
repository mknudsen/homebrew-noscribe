cask "noscribe" do
  version "0.8"
  sha256 "9a8994106a963131627cea4ac5aee96bb36d1b0be0390ab627eb9c81b5adcd6a"

  url "https://drive.switch.ch/index.php/s/otF4MedAW6ymY4R/download?path=%2F&files=noScribe_#{version}_macOS_arm64.dmg",
      verified: "drive.switch.ch/index.php/s/otF4MedAW6ymY4R/"
  name "noScribe"
  name "noScribeEdit"
  desc "AI-based audio transcription for qualitative research, with transcript editor"
  homepage "https://github.com/kaixxx/noScribe"

  # The download is a SWITCHdrive share that is not versioned, so track
  # upstream GitHub releases instead.
  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  # noScribe expects the editor at /Applications/noScribeEdit.app
  app "noScribe.app"
  app "noScribeEdit.app"

  zap trash: [
    "~/Library/Application Support/noScribe",
    "~/Library/Preferences/org.noScribe.noScribe.plist",
    "~/Library/Preferences/org.noScribeEditor.noScribeEditor.plist",
    "~/Library/Saved Application State/org.noScribe.noScribe.savedState",
    "~/Library/Saved Application State/org.noScribeEditor.noScribeEditor.savedState",
  ]
end
