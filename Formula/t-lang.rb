class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.148.0.tar.gz"
  sha256 "161fe98b3cbfce9b5f4f296870c0502f376b80edcb44de30fe3418fbf74d40e4"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.147.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0b437eff9a50781af042632fbdfbefa66eb9a48dc21a401bc85b1a3897e13253"
    sha256                               x86_64_linux: "0eb11a08ee52f83302a4b68cdae0c45bc338d2315685563e19893bf532068430"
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
