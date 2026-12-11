# Formula del tap Ecuanexus/homebrew-ecuafact (generada por scripts/Generar-ManifiestosCli.ps1).
class Ecuafact < Formula
  desc "CLI de facturacion electronica de Ecuafact para Ecuador (SRI)"
  homepage "https://docs.mynexusapi.com/"
  version "1.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.3/ecuafact-1.1.3-osx-arm64.tar.gz"
      sha256 "b2807c025091b5abc4485917b17aa2779be199c4953e96469ebf091265e14cdf"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.3/ecuafact-1.1.3-osx-x64.tar.gz"
      sha256 "670a8f0e39da9e0accd18009e5a9cc38b7372f266a81af3631784bccc6ca0a5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.3/ecuafact-1.1.3-linux-arm64.tar.gz"
      sha256 "4cc5bcff614f97d10e4be39c65452e3c1c57264650c13920bd6a2a3c4530e8ad"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.3/ecuafact-1.1.3-linux-x64.tar.gz"
      sha256 "bc284f9fe1aed043e345feb72d56875dafa063d997932fae524fec752634b33f"
    end
  end

  def install
    bin.install "ecuafact"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ecuafact --version")
  end
end
