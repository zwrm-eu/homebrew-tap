class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.4/zwrm-darwin-arm64"
      sha256 "085b1a10cb3ba0509ab8da91aecd762429c79c7f1ba421161ceeab15e2f65cce"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.4/zwrm-darwin-amd64"
      sha256 "876cf4817fb18c4162e3010b3f1f1b20267f7aa3e2abca3295ea59cbba30199d"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.4/zwrm-linux-arm64"
      sha256 "4495d643b0efdc291a6fb627d4680848ac65e32551d5a574eddfbcf3d6283418"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.4/zwrm-linux-amd64"
      sha256 "a80625336837e41bd697dad0314288622429e470b5863fc4f3feb9c02a8b8e94"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
