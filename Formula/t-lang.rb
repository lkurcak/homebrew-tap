class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.152.0.tar.gz"
  sha256 "a9f9f4ec2d8141dcdaf8a6e630f78efaf48ce0d7333a209d63590055edf57a19"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.151.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f94c415b9d58a03f38c87f10ee648412f909f67286d69cdbe34bacf38742c3fd"
    sha256                               x86_64_linux: "a617c0e14ba3d28bd6c6e69868cd4936165c0c406280fb5bab6bf12480351f05"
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
