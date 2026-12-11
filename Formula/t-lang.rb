class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.139.2.tar.gz"
  sha256 "a69c712d7b338cb29bb2b12e8c03fa2a44853cf06722a7f4d21ec60cb4562d4b"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.139.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0944e790881af0a8dc6ef386977578df0c070a5ad0141cbac91151466bddfb49"
    sha256                               x86_64_linux: "d73c91d0ea1fc29cbcb313f1055ec83942c0ff8227761feb17d76a62cb588cbe"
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
