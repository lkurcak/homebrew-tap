class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.132.2.tar.gz"
  sha256 "f3311398e790c313cca1acb40377c1cf242c734168cd847f24d9375c7f698ca4"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.132.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "51e8907323d261f7b4c0855635df4ae5dc7a780ab48d29e456ee368cae51a050"
    sha256                               x86_64_linux: "53c590b2331ad34f533602e2ef5d3473970aeb319a10e12687f5a313cb31fe32"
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
