class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.152.4.tar.gz"
  sha256 "8449f0108544cd55f15abd081823df134f477edb0136bdebf461eecbb59789f2"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.152.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ee06c9ac45ed5054d31b626bfe899351ec89785eda6e12311dad345bf2e54ba4"
    sha256                               x86_64_linux: "621f2e9ec82fb74484f6cc1b34f7c389d373b200f40c02d0ad08719a390b8f92"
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
