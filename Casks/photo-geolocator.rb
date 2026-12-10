cask "photo-geolocator" do
  version "0.1.0"
  sha256 "04c9327043291ccb62fb74a3e0a52de351e69e2f7b34f1d4742194f3d43ec058"

  url "https://github.com/sovereign-edge/photo-geolocator/releases/download/v#{version}/GeolocationWorkbench.dmg"
  name "Photo Geolocation Workbench"
  desc "Local single-image geolocation workbench for OSINT work"
  homepage "https://github.com/sovereign-edge/photo-geolocator"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Geolocation Workbench.app"

  zap trash: "~/Library/Application Support/Geolocation Workbench"

  caveats <<~EOS
    This app is ad-hoc signed and not notarised by Apple, so macOS blocks its first launch.
    To allow it, either open System Settings > Privacy & Security and choose Open Anyway
    after the first attempt, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Geolocation Workbench.app"
  EOS
end
