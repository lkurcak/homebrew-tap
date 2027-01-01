class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.154.4.tar.gz"
  sha256 "aa7ca19d1774e28d6b56741f26d6ef7e5be2e006eab868b4bccdba58b72c40b9"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.154.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "314929a7d983acddf192850e412015cd37c0b00b9e962aa7b8c1282d1ccaa4f9"
    sha256                               x86_64_linux: "e5b9c4d7f5e1f3d49a9ffbc9119773e22acf87060c0bbddc62746d8a41409979"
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
