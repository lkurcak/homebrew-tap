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
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/forge-0.24.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "82348f5865bb98503f147ba741da628002ddcc25eed501f3e2e9f0e4fc6a6000"
    sha256 cellar: :any,                 x86_64_linux: "b91af8afe04e020e924ab4ff454ab5f8c359ba1f3a3b37e640a50c5a105a2b4e"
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
