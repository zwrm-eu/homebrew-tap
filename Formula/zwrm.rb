class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.10/zwrm-darwin-arm64"
      sha256 "3840b72c4f785cd3c44d7bc73830f18d23f075498966f1d3ca045eb5a8e6f141"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.10/zwrm-darwin-amd64"
      sha256 "9c9f8edbc59092355f5a5edb12df9442370ef63d0420c3deba7e9b806f876edb"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.10/zwrm-linux-arm64"
      sha256 "75b7695e181450c2fc2d58990286058f175307dadcc1753a7b843696c0e1ccce"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.10/zwrm-linux-amd64"
      sha256 "0bb6877e38dc43b36eaaf8d0907092c755afcff6f70dd2817829f3c2b7dacd60"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
