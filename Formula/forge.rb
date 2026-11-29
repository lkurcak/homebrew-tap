class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.12.0.tar.gz"
  sha256 "94cadb815c371f26cc4402de47114d3e95a2249a71f42467029f8605f079db1c"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3081c8abab27d06a6fab8bfa534fa614fb92a7784d592120af51892623e61c6b"
    sha256 cellar: :any,                 x86_64_linux: "b54d14b90e74ba59fdae3823e1e6133ed2daee71427305075c97765b07ac5bb1"
  end

  depends_on "rust" => :build
  depends_on "gh"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge --version")
  end
end
