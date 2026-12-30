class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.0/zwrm-darwin-arm64"
      sha256 "dd6c878be271769eb32ef6dd6b057467b7b4e7f258e0793a73b98e649b3eb851"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.0/zwrm-darwin-amd64"
      sha256 "6d6ab5103521f727038a63062dc5df06c53cbc0f3fa57fcb2fe999df50100aac"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.0/zwrm-linux-arm64"
      sha256 "03153aede9e5b913591a3e055844cf918da392373e8c26f49a225d5af1d05667"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.0/zwrm-linux-amd64"
      sha256 "f97c123149ae53a2a70cf1e3393f75155758655f1e353f403422080873278d91"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
