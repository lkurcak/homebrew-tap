class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.132.0.tar.gz"
  sha256 "7b2f58c747f86b663d2393ae06c85a91a47f833fca1c2480865f45add9abc87a"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.131.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f7d174b2a2a32d93ae28a538e24632f9d88d2659e5d0ea58df61ee7cbe0ebb86"
    sha256                               x86_64_linux: "d631fbf1884239dc1eba37bb4856aa7b9b349286b7b613a4f217b7b4081d2dda"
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
