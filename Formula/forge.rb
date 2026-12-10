class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.13.0.tar.gz"
  sha256 "3b1183feefc5f6f7df6ac18b531a4c77b9b9e9164b0762ee7b662c2fa96e44fd"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.13.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "698f51c0a5e82192aaa2f15dd68e4ffa852511d5347012eee522abde8c248f89"
    sha256 cellar: :any,                 x86_64_linux: "0411a0c0d643a5d1084bdce98afa681911da5ec433ae99dfa989e105a4ea26d7"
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
