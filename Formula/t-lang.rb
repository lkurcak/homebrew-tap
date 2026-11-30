class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.115.1.tar.gz"
  sha256 "f7c64db8e2fd71850bab6b4c50efcd0a9824636ed54d8b3c8dd4f8686e13badf"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.115.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8ba9668d93e9c520be61fc7c7f4412143c7d6fffb4f0c817e583646819b6a081"
    sha256                               x86_64_linux: "3da7deb72c640e36c15a6424b4a3b7c5eeb364d4a28f2dea7ecc0b9c2aa483f8"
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
