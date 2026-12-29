class Forge < Formula
  desc "Keep a GitHub account's repositories in line with one manifest"
  homepage "https://github.com/lkurcak/forge"
  url "https://github.com/lkurcak/forge/archive/refs/tags/v0.25.0.tar.gz"
  sha256 "eb65ab0191a2c4702afc972f5f023e6fea1153850bed478c03cec1acac13019d"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/forge.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.25.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "48707c40dbf2a8aca473503e1e6f0b402dbccd36170f419c07a119a4b29438ab"
    sha256 cellar: :any,                 x86_64_linux: "cc9cebd80d8f1e8a049eb0928e350fbe7cf7838c9b6fb20f65f642fc38a34af1"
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
