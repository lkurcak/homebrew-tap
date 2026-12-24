class Ocalc < Formula
  desc "Simple calculator implemented in OCaml"
  homepage "https://github.com/lkurcak/ocalc"
  license "Unlicense"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.2/ocalc-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "af98ac5d1a28166e34c7a67de75bc443ca99ec6c213b6036652d779ccb4a7485"
    end
    on_intel do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.2/ocalc-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "af98ac5d1a28166e34c7a67de75bc443ca99ec6c213b6036652d779ccb4a7485"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.2/ocalc-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c0e668b12f5c8c63bd13c3bef9267acd91f97eb6b0cff5c8eba773ba9f2df70"
    end
    on_intel do
      url "https://github.com/lkurcak/ocalc/releases/download/v0.1.2/ocalc-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0721198b71d020958e21f4a074ae849b492c3512b4c1e5da1fa9bf727bf3dc54"
    end
  end

  def install
    bin.install "ocalc"
  end

  test do
    assert_equal "5", shell_output("#{bin}/ocalc '2 + 3'").strip
  end
end
