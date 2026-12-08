class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.137.0.tar.gz"
  sha256 "d3f22ee9fcc9dc7a31adb5555b18a6df676b90ab28160ebdb94112b0248b6433"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.136.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f84121fbdde0e8fe3f64280f2fe24e1506b7ae1bd6cf66de9c30a92ad92c507c"
    sha256                               x86_64_linux: "a4448e0f2afb60d6c8680317de151308bc282cc833a97f914774d660f702ee38"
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
