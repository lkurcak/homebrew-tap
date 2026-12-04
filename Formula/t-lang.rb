class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.125.0.tar.gz"
  sha256 "e322c5e8e810b4df7d9509ca9bb0e1ded776f052b8b041131d92a1ea2a5ab392"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.124.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3f8371d589f8598ccdc753eb546abaa8f2f43f9f1cd779fab13240537f71f7a5"
    sha256                               x86_64_linux: "010b143b50d423b4514a8b2246475bfea495835829e818e8c366ae6b99d1e25c"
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
