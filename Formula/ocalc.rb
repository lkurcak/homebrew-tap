class Ocalc < Formula
  desc "Simple calculator implemented in OCaml"
  homepage "https://github.com/lkurcak/ocalc"
  license "Unlicense"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/lkurcak/homebrew-tap/releases/download/ocalc-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0343d5ed8096e3270d2a133eac20f82adce1d75658639fe99bb41faebc904fe4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2849f3ca6fe1e2b6565e305337b887b5d6190aedd376db3123a5359024a02d60"
  end

  on_macos do
    on_arm do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.3/ocalc-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "9e483f7be31bba907b3e05c136f6d49842eebf79c700b85097949d5175882e8d"
    end
    on_intel do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.3/ocalc-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "9e483f7be31bba907b3e05c136f6d49842eebf79c700b85097949d5175882e8d"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.3/ocalc-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ffc3b43911de1647508d2b69dd8c281bbb14f2c93f6eb99376f4b622a8daba6f"
    end
    on_intel do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.3/ocalc-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3b71d68b325fc43758f25e6b1a6621efefcfa1359e2e8256b672cb7214dd0da"
    end
  end

  def install
    bin.install "ocalc"
  end

  test do
    assert_equal "5", shell_output("#{bin}/ocalc '2 + 3'").strip
  end
end
