class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.152.5.tar.gz"
  sha256 "dd04ce39b2dfff7c5c49bcf3b5806b28047aa7cfcee976ff98ac3befb1954cdc"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.152.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ef9e6607662525289203d493b8ce06eb029c805c6747f93b9fa056868602b046"
    sha256                               x86_64_linux: "0cc8a2e955a38a15f5d6c435bb255409cdcd5a1c7cbd631d2de224ec45d58122"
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
