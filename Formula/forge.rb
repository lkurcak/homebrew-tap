class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.26.0.tar.gz"
  sha256 "6370f7f50f27a9c2418ddc6ac176af6a77545cc754ac553bb52fb4bdf7656c71"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.26.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6ac4fbd9f83c67e791785546d9c71058a25df73d75ba3e91cb6c98d7645367bb"
    sha256 cellar: :any,                 x86_64_linux: "db5d2cc2320da5226ed380910d292bd05ecda7d7490e2edb0cadbe6f55a70003"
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
