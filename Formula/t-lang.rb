class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.116.0.tar.gz"
  sha256 "ae1fdd25c79a4f809d8107e6ef8e5c3dde80041674da518d77935b656f287780"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.116.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ea20f5a1a2530f6c727e1bc081385f14468291f83809b97fdc5bb4912508e66e"
    sha256                               x86_64_linux: "020193feb8697902a8a052dea9dbe0728e38c7d064987c7caccb5af66a00a615"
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
