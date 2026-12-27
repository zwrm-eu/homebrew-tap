class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.14/zwrm-darwin-arm64"
      sha256 "aabd8d3d9a0d393ba1c26d3b0fc84b8dafc802172c51bc2bdfcb622a9bba0ab3"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.14/zwrm-darwin-amd64"
      sha256 "21421d9f606b997d8d2ce80c5452a055388115db07f8237e9316584bdf0de162"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.14/zwrm-linux-arm64"
      sha256 "197920d03ec4f53d13c68e42846b78daee52df2d78fe720b1e8647373c3efdba"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.14/zwrm-linux-amd64"
      sha256 "bd098c41853bed5eb1cef5414da1a20bd3d26614c370cd750d91586152fcaa21"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
