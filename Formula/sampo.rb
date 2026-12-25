class Sampo < Formula
  desc "Automate changelogs, versioning, and publishing"
  homepage "https://github.com/bruits/sampo"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.29.0/sampo-0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "ba359ffa51b86cd15d7c6422ef78219300a49b5a01c7f2f89deefd3765062c55"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.29.0/sampo-0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2f4d880a8a5e585a1a703a3abce41b8be86b2042093a505f2dc353444990a4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.29.0/sampo-0.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d9c14a93a10e65cc7905089af2e4026416d2e278e2addd8ec0660ce8a3c853f"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.29.0/sampo-0.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9254dec281f823330398bd5644346360d40634e1f779a826cb555df70c4d4df7"
    end
  end

  def install
    bin.install "sampo"
  end

  test do
    assert_predicate bin/"sampo", :executable?
  end
end
