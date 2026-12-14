class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.140.0.tar.gz"
  sha256 "252f3cdf8734c6b27ee9bc2126f56417476b437dd1255fcf33af1b4216b3ff16"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.139.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "322c68d815de276ab044d540260e22e610669d9c56d4473b955bdc33e50150ed"
    sha256                               x86_64_linux: "7eaf8320784f1ee4325083b7753ddc4996e867bb212bb9c27a00a7e0467480fd"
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
