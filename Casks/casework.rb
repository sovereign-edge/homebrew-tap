cask "casework" do
  version "0.1.0"
  sha256 "ec03ce7fa197ddc02c09cac111e150426c74e1f3100e577d22460ffcd0864f47"

  url "https://github.com/sovereign-edge/casework/releases/download/v#{version}/Casework-#{version}-macOS-arm64.dmg"
  name "Casework"
  desc "Local scoped-collection and face-clustering investigative workbench"
  homepage "https://github.com/sovereign-edge/casework"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Casework.app"

  zap trash: "~/.casework"

  caveats <<~EOS
    This app is ad-hoc signed and not notarised by Apple, so macOS blocks its first launch.
    To allow it, either open System Settings > Privacy & Security and choose Open Anyway
    after the first attempt, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Casework.app"

    Case files and models live in ~/.casework, so `brew uninstall --zap casework`
    moves your case files to the Trash.
  EOS
end
