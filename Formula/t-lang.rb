class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.145.0.tar.gz"
  sha256 "af3f1adb98c570ad37d7aaa9018d59e89d72a2bc9492f2ce1ceb718962a51500"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.145.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1440de74f034502b699e367cb3cbdd15c41fced0852472a857b50fd28eb1af94"
    sha256                               x86_64_linux: "107c5e5d8df940bc38ea35c2eff6852e1c0ec1aeea33598de1beebb4aea18d8f"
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
