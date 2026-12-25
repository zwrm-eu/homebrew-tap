class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.7/zwrm-darwin-arm64"
      sha256 "e5879fbc8e66203b303ce751e9e7460d077f342a53b0916a40b394286deb2647"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.7/zwrm-darwin-amd64"
      sha256 "5d3a7409dfd47344e5172f9152bb6cc876d7a51a566e630425931d37011f9055"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.7/zwrm-linux-arm64"
      sha256 "0ebb5bd921df2dc233004511794354a79fe2f3ee28c614ad9e3e6b83b72385ab"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.7/zwrm-linux-amd64"
      sha256 "54b60b62ba338c34af8c79077a59eaf3b102bef600bb06b75b459a4fec999825"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
