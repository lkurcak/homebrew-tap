class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "80f4b30441a6d62dbb5a9debd0052ba839343961fa1bbbd85c3e4c7d1d3e7df8"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.14.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "41ed3e2700b91cba373ae0491a0749783136eee297ec6c07ecb0a9ba52126b9c"
    sha256 cellar: :any,                 x86_64_linux: "1c3eb15d8814f4f77d0f34c36dc88908f9584da9cb71c34fbe6df961484b5a6b"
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
