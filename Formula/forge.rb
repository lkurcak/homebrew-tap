class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.17.0.tar.gz"
  sha256 "2a00c9dc11d2b752097d9c3590c2761496e9d9d2defe2e676f385be028c07edb"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.16.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "a5c9860c10c0b0d587c15b8fef81a0e772e0019b93bac354d39ae47f9b7b5192"
    sha256 cellar: :any,                 x86_64_linux: "29c9ba43fbd8c9ba5033ba23e8b8dbd624c4cdb88b2e5046d211f32c6ea0f699"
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
