class Sampo < Formula
  desc "Automate changelogs, versioning, and publishing"
  homepage "https://github.com/bruits/sampo"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.26.0/sampo-0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "8a62d94ae2d588519c108797b095dbf89d6f53031c2b0b19d731bca3ea96199e"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.26.0/sampo-0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "2e5773d860eb693124b39a472dba9f53125037a3b81deaec1ebb2defb0e3dc4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.26.0/sampo-0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ac86bcfb451705bda4744c066afec4ee3883929970d4e6c9aa7bdefdefd1cdf"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.26.0/sampo-0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "815be488ea6dca0d98f006e25f139d0a3a5cd182d71b9c341765d95482bd81c5"
    end
  end

  def install
    bin.install "sampo"
  end

  test do
    assert_predicate bin/"sampo", :executable?
  end
end
