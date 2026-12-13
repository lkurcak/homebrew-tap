class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.139.4.tar.gz"
  sha256 "e7608a98c5d7bc40be4453a2e5a0e5aa3cffb5d9dc5915a7fbaeaf494a72bcbf"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.139.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0b0e697423c154911e80bde8b4e6bf4c25572b4cc655242581a70ae0ad63454c"
    sha256                               x86_64_linux: "d3b0c88b458b2b57d90d2d7c2ffc34de70af3993e1a69dd52671bc7bf75c26f3"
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
