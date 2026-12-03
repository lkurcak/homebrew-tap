class TLang < Formula
  desc "Small no-GC language built one type-theory concept at a time"
  homepage "https://github.com/lkurcak/t-lang"
  url "https://github.com/lkurcak/t-lang/archive/refs/tags/v0.119.1.tar.gz"
  sha256 "9398b770d4b5318d48d67057a58df05df60596ab0030f03748f519f6cc44497f"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/lkurcak/t-lang.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/t-lang-0.119.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6cd11a7f2e70c7b6ca56ad43771f6b6396ec2fe5ff7ff95e73ead524706d0787"
    sha256                               x86_64_linux: "3f056aeb3804976a1b095317f60a8d8dc0d8e7732b68941a1bc34d7013d92bfa"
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
