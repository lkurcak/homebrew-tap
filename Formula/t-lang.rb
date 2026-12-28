class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.153.0.tar.gz"
  sha256 "f819121c37a0fb77d798f96053c954614718685f7ebbe1d8677e4803bce8212a"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.153.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "c917c7ba3b987723835c50613d861bfe94d9299cc08df48efcb707bddddad285"
    sha256                               x86_64_linux: "330d4cf7b3c97e3e87f650f96655ae28d7ac80a16e77376a514935777d3651c3"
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
