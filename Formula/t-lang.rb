class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.115.0.tar.gz"
  sha256 "f8d6ee42d27aa2bda5309ef577e1d325ba1063412e51243d2d429e569a40ff06"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.115.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b0d97625d5975c03dc1f824cc967a032e31d90efee42b7c89b40a4f03641836e"
    sha256                               x86_64_linux: "eddfae09d000051ec498c78e867e06e13550e85935469f3a2f6c280dc933debe"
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
