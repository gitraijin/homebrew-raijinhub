class Kinko < Formula
  desc "Nostr signer for the command line: keeps your keys, signs for your apps"
  homepage "https://raijinhub.com/kinko/"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gitraijin/Kinko-Desktop/releases/download/v0.1.0/kinko-macos-arm64.tar.gz"
      sha256 "bef5cecfaefc3682cac611db814767b7fb2775f9ba9d397552c4809c6a72a7de"
    end
    on_intel do
      url "https://github.com/gitraijin/Kinko-Desktop/releases/download/v0.1.0/kinko-macos-x64.tar.gz"
      sha256 "d7fd8653b9ce0e8ba6e4c5d59f0cee99d930cf72661ed65996fff5dbd040888b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/gitraijin/Kinko-Desktop/releases/download/v0.1.0/kinko-linux-arm64.tar.gz"
      sha256 "a54b29b3b28502b9bf7fd15c26fbd2cadf68c30fc026580b64a489baae72af2f"
    end
    on_intel do
      url "https://github.com/gitraijin/Kinko-Desktop/releases/download/v0.1.0/kinko-linux-x64.tar.gz"
      sha256 "042d79eebd8538306f49fed5fe9bf8a5a00e8cd3c970924aa05e64202cff7337"
    end
  end

  def install
    bin.install "kinko"
    generate_completions_from_executable(bin/"kinko", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kinko --version")
  end
end
