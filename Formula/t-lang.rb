class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.134.0.tar.gz"
  sha256 "3b4f702621e1c4e77e13924487aa814cdc772663d78d4f4755e9020bd2ebb72e"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.133.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6c8dcf6ecc81edeff757364d7d472e21f848ef3d363a6df17847f47fb1f52343"
    sha256                               x86_64_linux: "846d951af16d38adb84fcf4fde5de448f67a8cce96055fe3c6a206e8e37daae2"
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
