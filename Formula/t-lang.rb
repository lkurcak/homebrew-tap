class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.132.3.tar.gz"
  sha256 "04b59b10e842beadc9fd5e9c48839b8e73e5c758fbe4be4af61b3a993e617c23"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.132.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "dfa319eebcfe92bd3772c5e74e3cac826160d177792774df681c20f1db7ee1e9"
    sha256                               x86_64_linux: "98a9210867b6d7bc2663c7d38031741bcb1605f5beaa698da8c83dda3e1b1091"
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
