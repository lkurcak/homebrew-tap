class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.119.0.tar.gz"
  sha256 "0343b4d56d11621610956be2b4b3b9fe8c335e6f2729610926c0988ec5fb8085"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.119.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3f2a19883c93d4547df3884f13dd6f0c0a73d67e79523c1fc7225ef56e6aa330"
    sha256                               x86_64_linux: "add54fe483b0486c82b7e61b2a8fe4c1d01bbeab9e7611273a14f7efa376e165"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    # The test's program is t-lang's own, so its tests keep it working.
    pkgshare.install "examples/brew.t"
  end

  test do
    assert_equal "3628800\n", shell_output("#{bin}/t run #{pkgshare}/brew.t")
  end
end
