class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.152.3.tar.gz"
  sha256 "d88415e2576fe6210d3d46979dd46afd4960e3060a9e1d40f70a22695b3ee22c"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.152.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6f5dec62035b464befbcbf3123ce89ad943e75816cd7d271e74eb77ffbd575be"
    sha256                               x86_64_linux: "841f9878450b3fd706c53cd522f3ca875f73e9ccf28c57b7bf5c9b32b8545bb6"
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
