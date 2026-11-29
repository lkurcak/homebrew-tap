class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.113.0.tar.gz"
  sha256 "10b566e0eb1b72bf4598128a149596819f3209db49168f4fdc66b875ca8d94db"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.113.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "76fa4a2f0d071318d8453517a73061da75b219a54a3b43a860ba5832ad1b4603"
    sha256                               x86_64_linux: "493c8851366b1e1a77865c8ea0a71b39f9ceae07a8062c415631e7df3ee17e6f"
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
