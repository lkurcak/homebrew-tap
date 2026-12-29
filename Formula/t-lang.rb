class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.154.0.tar.gz"
  sha256 "effe3bb2ea315892e06c7dd2dbbf5ea87564bf7f214d8a6d5e6187ff302aece2"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.154.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "77a7a7a12773f685db72ad7f5119c73390b9d2de6591139deb6ccb2afe14f9d7"
    sha256                               x86_64_linux: "2f3ad58396582e494a77c2b4855e4cfe614f6a02bcf85147b93c1ea457ac9750"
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
