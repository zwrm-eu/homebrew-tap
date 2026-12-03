class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.8/zwrm-darwin-arm64"
      sha256 "a88fe65c1655d4bff687309eb464f49d477bc13e70f2d995fb56133cbbf19789"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.8/zwrm-darwin-amd64"
      sha256 "251dfdae62ebdf6a947f452d3fe681fdb15df1f781675fbf67e285d4cfbe0099"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.8/zwrm-linux-arm64"
      sha256 "98c3bb7bd97eee619eaf5d2987e23777b0c204abc582b494455062fbc5b1fc6d"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.8/zwrm-linux-amd64"
      sha256 "47506a18e9463b9b2ef34174969d5be62e4c359f14fe750ee7dc0e01cf45aa9c"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
