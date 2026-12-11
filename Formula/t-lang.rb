class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.139.1.tar.gz"
  sha256 "35db2f6d4a68b0a7a8e95bd10394184bbb095c2acf3ecc5703fd8717df112644"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.139.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "974c8c7a6d76c74c8802063839e6e2f8060ed239efa64d14e3efcc5fc7952401"
    sha256                               x86_64_linux: "970634d90c99458868b7dac5c57e7e04ea13e5e121698e7cd968c1cae8b14a26"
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
