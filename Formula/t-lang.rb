class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.118.0.tar.gz"
  sha256 "d9b1db517eb3e56bed5bd37d9f7467afdfe833b888dddb0f7cd115401195187c"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.117.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f94a6492c8a168f39e48174908961f4efecf30f4ea7dc26d5f88f06749628f98"
    sha256                               x86_64_linux: "89bd65bc9f57ef7d31fb237e7296feac64f95b604fca86457071f956c7fac29f"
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
