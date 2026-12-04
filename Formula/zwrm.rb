class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.5/zwrm-darwin-arm64"
      sha256 "a2613065013bb130c202b9a313cd34ad2091406d2c3b3a68932ee81cef71e5d2"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.5/zwrm-darwin-amd64"
      sha256 "3b1674c95bc2de77c9d27657144f8642c748671c2b81f006796f908aee8b7ae6"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.5/zwrm-linux-arm64"
      sha256 "713df2a4f5aaadd5bb4562fbf54accbcb78ffef27e82b782e15ba0f8384dfe16"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.5/zwrm-linux-amd64"
      sha256 "22740a654d5966d35ccb0929e6bad34ecd4a71cd722fd73ebcaff17def7a3bf9"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
