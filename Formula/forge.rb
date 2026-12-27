class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.21.0.tar.gz"
  sha256 "02bfe52fe673dd5b052e0d36df36cbdb147a468708961e96bba36fb08b6b0b31"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.21.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "83eeb0cf57f05574435e45d455e423b71aaa4728cef9ea148a2a1ea0d1052e27"
    sha256 cellar: :any,                 x86_64_linux: "a01e2b762248615fb8e1cf93c900ed6316131cbb5db117c6fd4bfcd1ef31d7c1"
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
