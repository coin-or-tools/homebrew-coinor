class Vol < Formula
  desc "Subgradient method that produces primal and dual solutions"
  homepage "https://github.com/coin-or/Vol"
  url "https://github.com/coin-or/Vol/archive/refs/tags/releases/1.5.4.tar.gz"
  sha256 "93c2afff8ce920de964fee5e679f5c11de3c3f472ebccde62fb513d8d3a9f467"
  revision 1

  head "https://github.com/coin-or/Vol.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/vol-1.5.4_1"
    rebuild 2
    sha256 cellar: :any, arm64_tahoe:  "cbba3d255a492d13c8f12e619b8a53a1f4765422e2e7f6540cf7468e77afc023"
    sha256 cellar: :any, x86_64_linux: "349e6d1068f468cd0d22723a9ea63f3cd607959a9aa30b986a41669b45e0f5f0"
  end

  depends_on "bzip2"
  depends_on "coin-or-tools/coinor/coinutils"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "coin-or-tools/coinor/osi"
  depends_on "coin_data_sample"
  depends_on "openblas"
  depends_on "zlib-ng-compat"

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/vol",
            "--with-sample-datadir=#{Formula["coin-or-tools/coinor/coin_data_sample"].opt_pkgshare}/coin/Data/Sample",
            "--with-dot"]

    system "./configure", *args

    system "make"
    # Vol's Osi conformance tests report unsupported features as errors with Osi 0.108.
    ENV.deparallelize # make install fails in parallel.
    system "make", "install"
  end

  test do
    assert_path_exists include/"vol/coin/VolVolume.hpp"
  end
end
