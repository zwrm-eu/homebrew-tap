class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.4/zwrm-darwin-arm64"
      sha256 "d4ac92f31f0f3f60a377d57a1e604e06cb883db08dfa0c1ab6774924deef11f7"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.4/zwrm-darwin-amd64"
      sha256 "824d372f854b2fc7af9634f1bf14027f34149f75451044dfcaa1af1c92718441"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.4/zwrm-linux-arm64"
      sha256 "34503e71f8eec78f632e2732e1e977025499760183b9e13128547a5162d15dde"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.4/zwrm-linux-amd64"
      sha256 "847b647a8ed89ca58eaab839987f0544f92ac1f74302d95af98dcaff3388808e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
