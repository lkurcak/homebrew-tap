class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.152.1.tar.gz"
  sha256 "10f24fc296c4cb14d6375567645ad5f340f24d567a9d70421067d712ae8a3fef"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.152.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "181e14141d29f82976b6c5b9e42a45eb51e8eff71cf89f907e9638f01679840f"
    sha256                               x86_64_linux: "51a648b22bfffd8599ca6c1f3a2be538e5d217371a9ff6f4599ea4218b803aa3"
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
