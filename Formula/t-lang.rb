class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.126.0.tar.gz"
  sha256 "73c64bf47fbb3efca815f1b1d2c632d5fa4d2124e8b5aecba193abacf88ae2bb"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.125.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "cbf834f50f5df041b47dc62a4345a6b263c4b9e81959b3e39c4284dff7f622a9"
    sha256                               x86_64_linux: "992bf341b9b2990964c2a314a3a945e29f8d64a1e79ac387c8e61e30cb687837"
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
