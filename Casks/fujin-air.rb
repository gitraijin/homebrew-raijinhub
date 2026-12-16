cask "fujin-air" do
  # Intel: the x86_64 .dmg follows with the build (homebrew on Intel has no
  # bottles since 2026, the GStreamer source build is slow there).
  arch arm: "arm64"

  version "0.2.7"
  sha256 arm: "c7fe4eb87b9befb6d71d8adea158cc4514bd830c7d8539cd07f397999ee25318"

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
