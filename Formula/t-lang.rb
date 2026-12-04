class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.127.0.tar.gz"
  sha256 "46e718c290afb0da8c7e86167c6139228ec5f88e9bf87f178df72e769e151165"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.126.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0a6740e324d251054b6c29d2b021cf0e5692ddf2436d30f4c0a6a3d81823e9f4"
    sha256                               x86_64_linux: "e2b59c252a13dfd25aef0e65bf2d2ce7666b6b1cdede2ab3d548e6609e2dfc94"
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
