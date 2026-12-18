class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.5/zwrm-darwin-arm64"
      sha256 "babf305d2526c12e428b9adca349799d0b166338d54e9a43ed15e7a77fbc5857"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.5/zwrm-darwin-amd64"
      sha256 "8f93987e2b35e3c0fa2d9ba2731f303c2a26156030a7fd7db31612651a9a9610"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.5/zwrm-linux-arm64"
      sha256 "99b196cf2ae9eee33aca5e1c95e15be9adb087f0c43bce3e6e732356b226f6a5"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.5/zwrm-linux-amd64"
      sha256 "59ead7ba010f2c681922e0582d966afc99f3456cf3e3450d91131979b4a21052"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
