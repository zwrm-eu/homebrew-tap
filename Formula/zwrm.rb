class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.38"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.38/zwrm-darwin-arm64"
      sha256 "4ce0fdfb9f7aad9918e8aae43873ff1dd8af45dd79fa3cfcd560c5e41636d657"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.38/zwrm-darwin-amd64"
      sha256 "a2d749552d445ce4a8e91f9e4928d747bdb98d08c737e5c0e33cac44d237099f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.38/zwrm-linux-arm64"
      sha256 "67faad5303d845fcc563c3b66032f5e12485b40b5b57e52a3cbaa6f19a4a996e"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.38/zwrm-linux-amd64"
      sha256 "8d1b8ec04a315f95dfd1775cc361e8c72daaa47a779635f9bbfdbc0d0861fd81"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
