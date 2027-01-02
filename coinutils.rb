class Coinutils < Formula
  desc "Utilities used by other Coin-OR projects"
  homepage "https://github.com/coin-or/CoinUtils"
  url "https://github.com/coin-or/CoinUtils/archive/refs/tags/releases/2.11.14.tar.gz"
  sha256 "251daad730afaeadba20d6a4abca7cd162ae88b06f70d6b877ebb67a1bca95c6"

  head "https://github.com/coin-or/CoinUtils.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/coinutils-2.11.14"
    sha256 cellar: :any, arm64_tahoe:  "12d371d2e0912f2801af138b393133575115592217e0fafa9b111f3ef7499e42"
    sha256 cellar: :any, x86_64_linux: "0998ec9bf6086d4d6698ee6df4be91f5656cba35359b81a8c8a6e5a738d80a18"
  end

  keg_only "conflicts with formula in core"

  depends_on "graphviz" => :build # For documentation.
  depends_on "pkg-config" => :build

  depends_on "bzip2" if OS.linux?
  depends_on "coin-or-tools/coinor/coin_data_netlib"
  depends_on "coin-or-tools/coinor/coin_data_sample"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "doxygen"
  depends_on "gcc"
  depends_on "openblas"
  depends_on "zlib"
  depends_on "zlib-ng-compat"

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/coinutils",
            "--with-sample-datadir=#{Formula["coin-or-tools/coinor/coin_data_sample"].opt_pkgshare}/coin/Data/Sample",
            "--with-netlib-datadir=#{Formula["coin-or-tools/coinor/coin_data_netlib"].opt_pkgshare}/coin/Data/Netlib",
            "--with-dot"]

    if build.with? "openblas"
      openblaslib = "-L#{formula_opt_lib("openblas")} -lopenblas"
      openblasinc = formula_opt_include("openblas").to_s
      args << "--with-blas-lib=#{openblaslib}"
      args << "--with-blas-incdir=#{openblasinc}"
      args << "--with-lapack-lib=#{openblaslib}"
      args << "--with-lapack-incdir=#{openblasinc}"
    end

    args << "--with-glpk-lib=-L#{formula_opt_lib("coin-or-tools/coinor/glpk@448")} -lglpk"
    args << "--with-glpk-incdir=#{formula_opt_include("coin-or-tools/coinor/glpk@448")}"

    system "./configure", *args

    system "make"
    ENV.deparallelize # make install fails in parallel.
    system "make", "test"
    system "make", "install"
  end

  test do
    assert_path_exists include/"coinutils/coin/CoinPackedMatrix.hpp"
  end
end
