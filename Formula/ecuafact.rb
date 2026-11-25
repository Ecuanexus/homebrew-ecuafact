# Formula del tap Ecuanexus/homebrew-ecuafact (generada por scripts/Generar-ManifiestosCli.ps1).
class Ecuafact < Formula
  desc "CLI de facturacion electronica de Ecuafact para Ecuador (SRI)"
  homepage "https://docs.mynexusapi.com/"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.0/ecuafact-1.1.0-osx-arm64.tar.gz"
      sha256 "41b6dce4b929a68289dfb9762b972d450acd2f4ee856579337546627bacb6321"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.0/ecuafact-1.1.0-osx-x64.tar.gz"
      sha256 "faca55f9c289abe1d81f0acf583798f6cb0d26454248940c3ee640f898e44776"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.0/ecuafact-1.1.0-linux-arm64.tar.gz"
      sha256 "a81341ba780ac8448b588a423e84dd809dbc68cd735856bc8c9fd29fd7c85e0b"
    end
    on_intel do
      url "https://github.com/Ecuanexus/ecuafact-cli/releases/download/v1.1.0/ecuafact-1.1.0-linux-x64.tar.gz"
      sha256 "b386cb3581d06d0102885976a6af2fd9dbb397aa9c51acf443b2d8ce06c12b35"
    end
  end

  def install
    bin.install "ecuafact"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ecuafact --version")
  end
end
