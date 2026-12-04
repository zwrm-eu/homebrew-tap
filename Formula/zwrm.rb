class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.6/zwrm-darwin-arm64"
      sha256 "1539bf94d388a645259218b3f49758495b8c96263929a51736047312250e0da2"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.6/zwrm-darwin-amd64"
      sha256 "9f56f9191217f0a272688d97bc5841404cf16f5b4e6e0c913f34b36b5840d471"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.6/zwrm-linux-arm64"
      sha256 "3120df0f326dbf7339b2fb25360aa9d01497a456b7487aeaca65cee46f53c7f9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.6/zwrm-linux-amd64"
      sha256 "65b9da699aa7ad2ed3953b649b16663c383da451e375005eec66d717df426f02"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
