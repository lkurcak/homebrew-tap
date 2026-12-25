class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.147.1.tar.gz"
  sha256 "25e3a341f2e31cee9f8e280ba98e067c2d55fc944daf75deaf9ad0ee77753be5"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.147.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "91701d7fbd928c92b818fdb48de8510dd1d51b09e2bb325e8a398f1d52a8a1dd"
    sha256                               x86_64_linux: "4d3a16798948aa5b66be2a554876a3ebce01a4a25af68930b8aa6c40e8f81aee"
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
