class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.142.0.tar.gz"
  sha256 "0ccec416b2fddd13c7acac30a5464b75bab4214064cafeab0369cbc7563907e8"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.141.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ec2c7169aa917b9e883014eb4e206b508f90cf7de51622be814a52a417ed8c80"
    sha256                               x86_64_linux: "a073b5e29e7d964e8f060b55373dd2dfc8563128e3b4236e70796136e8c7d1c2"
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
