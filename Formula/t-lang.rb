class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.123.0.tar.gz"
  sha256 "679970fb5451554679906b78077c4cd0f2c1dd5c570c2ad0f306209be1440180"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.123.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "89b7a27ef1570797f72f95037ed8b77d57590d0628ce65f766395b9c3386d32e"
    sha256                               x86_64_linux: "3fa4a967b40512be1ee5b1a471b783723933fab404337cf3d42acd9f5ffeac0d"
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
