class Cbc < Formula
  desc "Mixed integer linear programming solver"
  homepage "https://github.com/coin-or/Cbc"
  url "https://github.com/coin-or/Cbc/archive/refs/tags/releases/2.10.14.tar.gz"
  sha256 "14eb015ee8cf7f526bf3015e81b4570982708a699c2fefc0bfcc1497f2f19eff"

  head "https://github.com/coin-or/Cbc.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/cbc-2.10.14"
    sha256 cellar: :any, arm64_tahoe:  "e236d16cbf4348810c40f73c73688f2918bfab75016844412a01c112921b5ccf"
    sha256 cellar: :any, x86_64_linux: "eff1cd6afd57cf6bdb25217c589cce85843959b6bef859f84f388c8c9d8ee955"
  end

  keg_only "conflicts with formula in core"

  depends_on "pkg-config" => :build

  depends_on "ampl-mp@3.1.0"
  depends_on "bzip2"
  depends_on "coin-or-tools/coinor/cgl"
  depends_on "coin-or-tools/coinor/clp"
  depends_on "coin-or-tools/coinor/coinutils"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "coin-or-tools/coinor/mumps-seq"
  depends_on "coin-or-tools/coinor/osi"
  depends_on "gcc"
  depends_on "openblas"
  depends_on "zlib"
  depends_on "zlib-ng-compat"

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/cbc",
            "--with-sample-datadir=#{Formula["coin-or-tools/coinor/coin_data_sample"].opt_pkgshare}/coin/Data/Sample",
            "--with-netlib-datadir=#{Formula["coin-or-tools/coinor/coin_data_netlib"].opt_pkgshare}/coin/Data/Netlib",
            "--enable-cbc-parallel",
            "--with-dot"]

    args << "--with-glpk-lib=-L#{formula_opt_lib("coin-or-tools/coinor/glpk@448")} -lglpk"
    args << "--with-glpk-incdir=#{formula_opt_include("coin-or-tools/coinor/glpk@448")}"

    args << "--with-asl-incdir=#{formula_opt_include("ampl-mp@3.1.0")}/asl"
    args << "--with-asl-lib=-L#{formula_opt_lib("ampl-mp@3.1.0")} -lasl"

    system "./configure", *args

    system "make"
    system "make", "test"
    ENV.deparallelize # make install fails in parallel.
    system "make", "install"
  end

  test do
    assert_path_exists include/"cbc/coin/CbcModel.hpp"
  end
end
