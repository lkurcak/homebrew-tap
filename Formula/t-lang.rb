class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.129.1.tar.gz"
  sha256 "7c97d2a3ca63db50417500068aa6d13e21692c6db8b42966d377c9b4664e2764"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.129.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "09d2503e5727f3670a58542738237b5e867ae4dccfd34f22bef26a531d402a21"
    sha256                               x86_64_linux: "cc23880701c8898df89dac6beb1a766eb73525db45fb3ec1a0f06c88fb5350d5"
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
