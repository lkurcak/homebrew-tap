class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.138.2.tar.gz"
  sha256 "7406f0375e0db43a0af648d0264178865fd9bdd499d422a9ea4c0b15c76160e3"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.138.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f964206894d2ee9a61a7ce4cc84b1cb9f482efd61ac2553b4ddb370ad5e53c14"
    sha256                               x86_64_linux: "5a1476db12a3c568531399bf1f281d8b54dd3a2d2e6da179f6b0220aaa1f9223"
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
