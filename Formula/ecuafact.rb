# Formula del tap Ecuanexus/homebrew-ecuafact (generada por scripts/Generar-ManifiestosCli.ps1).
class Ecuafact < Formula
  desc "CLI de facturacion electronica de Ecuafact para Ecuador (SRI)"
  homepage "https://docs.mynexusapi.com/"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.1/ecuafact-1.1.1-osx-arm64.tar.gz"
      sha256 "7bd32661ce9e2e5f2f44087f69161836f5efbf156c52b9ec061378c7e9a19a4f"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.1/ecuafact-1.1.1-osx-x64.tar.gz"
      sha256 "c77210a4ab2a2543e6e4fdbe83348a7fd8abf009e6ed1e8dd398267a97b382aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.1/ecuafact-1.1.1-linux-arm64.tar.gz"
      sha256 "f46fac1f300adee61b542852c12a4f27b016d70fcea95b11e019651fc005b953"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.1/ecuafact-1.1.1-linux-x64.tar.gz"
      sha256 "f4076f9586dede6b864a7e1500a30cb909023cc0754dfd4d5ee6262c111f2e13"
    end
  end

  def install
    bin.install "ecuafact"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ecuafact --version")
  end
end
