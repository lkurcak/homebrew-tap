class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.143.0.tar.gz"
  sha256 "d0146cab2e470586f1d0695b494fb9142f805bb626c7bc75476a222e7e23ccb8"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.143.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d6988de1c40e3d37ede014039cc89e8e510572544d272a28f34746060004b069"
    sha256                               x86_64_linux: "041c047f6aa5b2eb957d43231f3b05b7af280925dd71aaad2a19a68625ea0061"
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
