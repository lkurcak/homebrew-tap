class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.138.0.tar.gz"
  sha256 "30c72a33ae32c61a1eaf8028c352ba23ca8e872ad5ffb9e01fa0935e76a926b0"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.137.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "17dd465c7faf51d04cf72999dbb8d708428da36226cc7093e455819020bc51ef"
    sha256                               x86_64_linux: "7b04af714465b5e348062960c3c3647eff118b20c76d59ebeceeac6215abc243"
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
