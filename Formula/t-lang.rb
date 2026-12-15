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
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.142.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6d507b753c5056342053c6084e9633f3081d98faf2f3a92e0fb0685e20438126"
    sha256                               x86_64_linux: "0b27984643f841e387686653b827da56f7fa29661587c8f582113954da120380"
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
