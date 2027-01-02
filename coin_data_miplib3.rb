class CoinDataMiplib3 < Formula
  desc "MIPLib models"
  homepage "https://github.com/coin-or-tools/Data-miplib3"
  url "https://github.com/coin-or-tools/Data-miplib3/archive/refs/tags/releases/1.2.9.tar.gz"
  sha256 "4e4aa82d70989b115542c8394384e5e43a16db0550df472fed8fb0d67111e5ec"

  head "https://github.com/coin-or-tools/Data-miplib3.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/coin_data_miplib3-1.2.9"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "284cbf862d58e032a3edc66c6583b9839f0363637769ebca330c42e313ec21b7"
    sha256 cellar: :any_skip_relocation, sequoia:      "c816c67645ab936e86d039800aee8caac96cc79b55d6efc4c6f330dbf0d939f4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5c85b4129b7ae232a9cac9519c9aad3306cf4e30ce773e4293077dc98cc7051b"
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
    assert_path_exists pkgshare/"coin/Data/miplib3/nw04.gz"
  end
end
