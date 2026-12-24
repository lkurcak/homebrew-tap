class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.145.3.tar.gz"
  sha256 "372a338bdd2d0fe0a8c7020ae5bd7c4203f8e68ecd4436701ab628dcf4e02864"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.145.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0465f282c835436443aec7fe940985ddb4b7626160e332886eb81f940a771d0d"
    sha256                               x86_64_linux: "4ea91ebf0786d719cbb8d5f2f328eb0f19600a3122d7eb292b195960a14a057d"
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
