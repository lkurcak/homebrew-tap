class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.146.0.tar.gz"
  sha256 "b9e6a1b58814dde40af25b0b3dbcee48bf3691c93dec10b0f8865eee6322560c"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.146.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "010cbb4f86db539c81d4350cf74f7a3589a1082dfa4881ada4c831a86a09b252"
    sha256                               x86_64_linux: "1ea921baf808a6982c55898931e5f09609415c40cd22dff5efb5a9f609073907"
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
