class CoinDataNetlib < Formula
  desc "Netlib LP models"
  homepage "https://github.com/coin-or-tools/Data-Netlib"
  url "https://github.com/coin-or-tools/Data-Netlib/archive/refs/tags/releases/1.2.11.tar.gz"
  sha256 "68876fbd33f0f99d4ccf1f02fe203947fe758a42eac5d5e795e2fca051735791"

  head "https://github.com/coin-or-tools/Data-Netlib.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/coin_data_netlib-1.2.11"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "bf98ae18b77c469aa836cccc1b28186e79d1594d1589f740d380e319139fb8f6"
    sha256 cellar: :any_skip_relocation, sequoia:      "bf012cd63258a89453ddf64609e1f83380a5b0692bf19cf1b25c7d2a035a2a8b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "605c5262c3ad423f673c26724a3a16fe86f4e8d406a373ba5f370efcfae05080"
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
    assert_path_exists pkgshare/"coin/Data/Netlib/boeing1.mps.gz"
  end
end
