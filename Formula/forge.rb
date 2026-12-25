class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.20.0.tar.gz"
  sha256 "e2ada127e5b46a23e33addf9a211607e0e434098901476fe56d1b8a4baab3efc"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.20.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "67ec79f63ba581ac2c016686a9b5d22e1c95e46d5df9f0b078e816a5e0b6744c"
    sha256 cellar: :any,                 x86_64_linux: "08561737ec95f19157ab475e50fd51f7552b679bbdabc71413ff055d54fa99f4"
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
