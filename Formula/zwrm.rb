class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.9/zwrm-darwin-arm64"
      sha256 "1a9262c092513b52651512610461c9127a865192783f7b8667a0b29ffc4a76f9"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.9/zwrm-darwin-amd64"
      sha256 "4672d886794b7a941edb7770ba147e285b1ab030da507bade8e6832866bf87fa"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.9/zwrm-linux-arm64"
      sha256 "10e2c4bdd66026c754198684c5b02049ad4c67a6b12e02f3633f59574b00ff7c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.9/zwrm-linux-amd64"
      sha256 "c608cc7212e9ac27ba5cf164e65eb54ff018b556d11e6dfd95d3df8e83e00130"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
