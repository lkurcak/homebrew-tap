class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.154.3.tar.gz"
  sha256 "1dee46e068416872b61c0c093e85c3284245a37d532273c9cf5a1a37cdc20b82"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.154.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "444f196369ec95569d762f41826214bad61c719a5388ea3f0a488247a31a02f5"
    sha256                               x86_64_linux: "0866d221a2ca1264785623eabe94db04065ff83443df4450e964f4524add7fd9"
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
