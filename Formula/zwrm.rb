class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.4/zwrm-darwin-arm64"
      sha256 "3ba80b7001fd6b9f4f3c2f3ffb1cc313a68e3c346883a0827c0f2dca716d705c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.4/zwrm-darwin-amd64"
      sha256 "a50071fecbfe86f76f728df089c9fd9c51670255e17430bae1afc748d606e7a1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.4/zwrm-linux-arm64"
      sha256 "4db2186ec17d9212b55278ddf54e33899b9355fbaafe897d285479946b959244"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.4/zwrm-linux-amd64"
      sha256 "4c8cfcd4b0447ff492c470694df04cc62616f2a80d153c4da03e32758bf59717"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
