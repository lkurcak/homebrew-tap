class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.116.1.tar.gz"
  sha256 "959afb0c19b77a4465266918570bea1f7a04a63385696abd370e6bbf9afd26df"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.116.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b1b8559d85609d3c57bc55f93e8f3c3a012c13ce3e1af50222a796e6ee535a11"
    sha256                               x86_64_linux: "3f2481297d5e0ed15416ce0ee0cf4929b40b9703ac665db271c9c05e4c5e3bf4"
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
