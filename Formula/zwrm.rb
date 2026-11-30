class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.33/zwrm-darwin-arm64"
      sha256 "9a125319ed07530f045825a12254fe7324ca67a9402b76ecab790e3cfaeb78e0"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.33/zwrm-darwin-amd64"
      sha256 "c80600cdf899901cd906fbfb9eebd6813693f699537b5bbda88f49f12330c7ff"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.33/zwrm-linux-arm64"
      sha256 "02f4a63fb4f936e538f9a3e5b41216e41464aa8d4cef28f0b226c22f278e14c9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.33/zwrm-linux-amd64"
      sha256 "943eb9480c0e9253e9217c1ac4c623478652b27259fb8e230a1ab32d95e42b5a"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
