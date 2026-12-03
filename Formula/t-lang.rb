class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.122.1.tar.gz"
  sha256 "bcd7ef583e208bab2742cb33417309c825a24a9b83f5adaaccecf45c9a32f8c7"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.122.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "71727b6d4d26e918a55f96db973b2ea7496c5473b67ccab8e9e6197abecf4b05"
    sha256                               x86_64_linux: "99ac3776185043d94dd3eb544793b79aa4aedab4f45391af94e84752a6cd4b0b"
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
