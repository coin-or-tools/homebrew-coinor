class CoinDataSample < Formula
  desc "Sample models"
  homepage "https://github.com/coin-or-tools/Data-Sample"
  url "https://github.com/coin-or-tools/Data-Sample/archive/refs/tags/releases/1.2.13.tar.gz"
  sha256 "cb4c3713b2a2510d0b6387c24a68c88ba5eff27e2c392429653b1bdef50f06c9"

  head "https://github.com/coin-or-tools/Data-Sample.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/coin_data_sample-1.2.13"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "21df21f662e543221944fe5d3ede280b216f27262c8077e862557d8fb21a1203"
    sha256 cellar: :any_skip_relocation, sequoia:      "d1e9dc2fc9600f39dd3970440aeee9858d7dae9e4e733fc682d80ce06eb42830"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e26d5d99e96490cd0e8df2e6b2f16bdac1552ec18ed206d9bbe63ddf386e16b9"
  end

  def install
    system "./configure", "--disable-debug",
           "--disable-dependency-tracking",
           "--disable-silent-rules",
           "--prefix=#{prefix}",
           "--datadir=#{pkgshare}"
    system "make", "install"
  end

  test do
    assert_path_exists pkgshare/"coin/Data/Sample/afiro.mps"
  end
end
