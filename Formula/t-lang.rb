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
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.132.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "a3978cc4e6c4db658fd41d780df485eb67dc90741f6c427b2e1583f12e174cba"
    sha256                               x86_64_linux: "6eb727af856998858c136a9e0b296c1ec67e1bdd291a1cc923c839cf6c5f7409"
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
