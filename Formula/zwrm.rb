class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.14/zwrm-darwin-arm64"
      sha256 "49f3f8e54d246d35a80b4c9c3ca0e08c803e6c26461fea743c51301e9d0aeb0a"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.14/zwrm-darwin-amd64"
      sha256 "48e76ba807a700e79bf29dd77acb80c4876fa183703ac9a2f7b666567f00ab71"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.14/zwrm-linux-arm64"
      sha256 "fa98fd3eadf4e250d19bae6e8892f346560b4699b8d5ef804a5c82907e4dcd76"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.14/zwrm-linux-amd64"
      sha256 "656f947f427a5f2f3cc9fdb661ef3c04ce05f8a932d6e230900fc3e4f76ac1ba"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
