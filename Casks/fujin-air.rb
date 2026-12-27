cask "fujin-air" do
  # Apple Silicon only: there is no Intel build (Homebrew has no bottles for
  # Intel Macs since 2026).
  arch arm: "arm64"

  version "0.2.11"
  sha256 arm: "fe34b5f84b4ec453e8d4378289097e18427d58f41d33c25e7b6e340220d77b3f"

  url "https://github.com/gitraijin/Fujin-Air-Desktop/releases/download/v#{version}/fujin-air-desktop-#{version}-macos-#{arch}.dmg"
  name "Fujin Air"
  desc "Groups, DMs, feeds, live streams and voice calls on Nostr"
  homepage "https://raijinhub.com/fujin/"

  livecheck do
    url "https://github.com/gitraijin/Fujin-Air-Desktop/releases/latest"
    regex(%r{releases/tag/v?(\d+(?:\.\d+)+)}i)
  end

  depends_on arch: :arm64
  depends_on formula: "gstreamer"

  app "Fujin Air.app"

  zap trash: [
    "~/Library/Application Support/com.raijin.fujin-air",
    "~/Library/Caches/com.raijin.fujin-air",
  ]
end
