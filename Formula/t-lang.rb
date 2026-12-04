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
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.126.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "c51e8e6d3333cd8a44b1dc4359e60d9425e4fff51a6671249d94f1dda8c61e5f"
    sha256                               x86_64_linux: "0f761e4c2d31f9d90580d6b5f79dd3b3c7c56570edeaec425468a1b472d8a795"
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
