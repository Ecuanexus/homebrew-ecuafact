# Formula del tap Ecuanexus/homebrew-ecuafact (generada por scripts/Generar-ManifiestosCli.ps1).
class Ecuafact < Formula
  desc "CLI de facturacion electronica de Ecuafact para Ecuador (SRI)"
  homepage "https://docs.mynexusapi.com/"
  version "1.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.2/ecuafact-1.1.2-osx-arm64.tar.gz"
      sha256 "4323a762d2b26a3d523c0f0bcc4bea14b6d211e2370c908cc4d0b512b6d0921b"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.2/ecuafact-1.1.2-osx-x64.tar.gz"
      sha256 "39d4594a2fcc3f8dde6139b88823e8101165f661c4ae3cf2d2400b1a518b58e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.2/ecuafact-1.1.2-linux-arm64.tar.gz"
      sha256 "d6e24e0cb5389ee20770ab4149d3c3c169a918129d817b86e956c6584495404f"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.2/ecuafact-1.1.2-linux-x64.tar.gz"
      sha256 "4eee8a474abc5d356f30562c5f6d308038b70fa2dd2cbc14636a11672115d9bb"
    end
  end

  def install
    bin.install "ecuafact"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ecuafact --version")
  end
end
