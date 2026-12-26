class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.9/zwrm-darwin-arm64"
      sha256 "22f9d83bdfe4c9fec77019f4b89f7ac3649b109bee955f4ef513ebba6ec38ceb"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.9/zwrm-darwin-amd64"
      sha256 "b8760260e5a881f9f280af91bc5d8131ee6b2218f476311e5ea1d147e76da5b8"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.9/zwrm-linux-arm64"
      sha256 "2d7daa7838d70509fb77b5391e1fb158fd08232b8caafb4ce991afad54d4073a"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.9/zwrm-linux-amd64"
      sha256 "d0f8e50e84a354f310fa7653793b511f07b16a5d53b0c8b8bd9fdbfc48c27783"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
