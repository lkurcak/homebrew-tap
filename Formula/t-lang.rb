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
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.154.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "61b384482c18753d992f4c8c03627f3391d5e16d2011d4d54b30f94dbdde0734"
    sha256                               x86_64_linux: "796b6b93f9cf60fafc8d093ace0ee6507b4a83a4c7d50824daf3aaba8e3ca70c"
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
