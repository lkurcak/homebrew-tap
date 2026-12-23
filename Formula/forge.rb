class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.16.0.tar.gz"
  sha256 "390afcb33b45785ab59cd22582efc4a6b5e04f9a7d33676ddb6678d18df57cd7"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.15.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1b8116233d78030b2ebe049252bf40090f431c9f0ba254a1454681ec09c0942e"
    sha256 cellar: :any,                 x86_64_linux: "c542f943be55612aa716dfa72519612cb9e17fa41ef7f29a0b6666cd016f8184"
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
