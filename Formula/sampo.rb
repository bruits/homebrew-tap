class Sampo < Formula
  desc "Automate changelogs, versioning, and publishing"
  homepage "https://github.com/bruits/sampo"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.28.0/sampo-0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "3edbf37b92129c700708df31afda04f2f3dfd6356de87c79fe6af6d91401c1a2"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.28.0/sampo-0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "a6642cf1c653604d05bf8678ffd3c5a6ecc6989a906ded03bfa40685d2267fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.28.0/sampo-0.28.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a40f02f2870c142bb22e51f7538ab5162143f6bee248ca39157386ac6aa42f0"
    end
    on_intel do
      url "https://github.com/bruits/sampo/releases/download/cargo-sampo-v0.28.0/sampo-0.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff44b9853c4da0f14041dd86fe8b001091b9aaa66fd64e055622048252e1b0a8"
    end
  end

  def install
    bin.install "sampo"
  end

  test do
    assert_predicate bin/"sampo", :executable?
  end
end
