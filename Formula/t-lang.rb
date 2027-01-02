class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.154.5.tar.gz"
  sha256 "b75007178b44fa9c2954fd18ef24cbb81f29f833cd16c8e5544e9ecdfb2ece0f"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.154.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "c7180065633e15e31d04558b18f277a4660ad482aecd2b4791c3bad157d92f57"
    sha256                               x86_64_linux: "595541603a753b03bf48ae85de6591c3804121daa7397c976b37048ed37e2306"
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
