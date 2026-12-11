class Sampo < Formula
  desc "Automate changelogs, versioning, and publishing"
  homepage "https://github.com/bruits/sampo"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.27.0/sampo-0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "f0d0a5033f7cdd10c9f84f273de9e5919152550ed1e18132f26aac9e415ec46c"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.27.0/sampo-0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac5af705e3c88259eb673a9b35fb311067796ef3b98fe501a8ed398cd73ef880"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.27.0/sampo-0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd36f5e88edbbdd650521b124bd4d91df8769221b523476e25d76b2fcb9db069"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.27.0/sampo-0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a92545085539ec43a3dadbe0f48e4f18db6491878b771cfd98b4111817f93141"
    end
  end

  def install
    bin.install "sampo"
  end

  test do
    assert_predicate bin/"sampo", :executable?
  end
end
