class Osi < Formula
  desc "Abstract class to generic LP solver, derived classes for specific solvers"
  homepage "https://github.com/coin-or/Osi"
  url "https://github.com/coin-or/Osi/archive/refs/tags/releases/0.108.13.tar.gz"
  sha256 "1c50b4693ca1eeb0f377770f81ea30d587a909f5a295da6782b60f5ecaee5b8d"

  head "https://github.com/coin-or/Osi.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/osi-0.108.13"
    sha256 cellar: :any, arm64_tahoe:  "2f5438f3648521c9d45d02bcd20452bbfff2a8b288a4845eb348a7bce4c92057"
    sha256 cellar: :any, x86_64_linux: "baf10a7c3f167dd33b2fa595b99edac307f06b19896223a877d0c84df5ac0352"
  end

  keg_only "conflicts with formula in core"

  depends_on "pkg-config" => :build

  depends_on "bzip2"
  depends_on "coin-or-tools/coinor/coinutils"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "zlib"
  depends_on "zlib-ng-compat"
  depends_on "openblas" => :recommended

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/osi",
            "--with-sample-datadir=#{Formula["coin-or-tools/coinor/coin_data_sample"].opt_pkgshare}/coin/Data/Sample",
            "--with-netlib-datadir=#{Formula["coin-or-tools/coinor/coin_data_netlib"].opt_pkgshare}/coin/Data/Netlib",
            "--with-dot",
            "--with-glpk-lib=-L#{formula_opt_lib("coin-or-tools/coinor/glpk@448")} -lglpk",
            "--with-glpk-incdir=#{formula_opt_include("coin-or-tools/coinor/glpk@448")}"]

    # the build fails if we include the location of CoinUtils: symbols that are in libglpk are supposedly undefined
    # "--with-coinutils-lib=-L#{Formula["coin-or-tools/coinor/coinutils"].opt_lib} -lCoinUtils",
    # "--with-coinutils-incdir=#{Formula["coin-or-tools/coinor/coinutils"].opt_include}/coinutils/coin"]

    if build.with? "openblas"
      openblaslib = "-L#{formula_opt_lib("openblas")} -lopenblas"
      openblasinc = formula_opt_include("openblas").to_s
      args << "--with-blas-lib=#{openblaslib}"
      args << "--with-blas-incdir=#{openblasinc}"
      args << "--with-lapack-lib=#{openblaslib}"
      args << "--with-lapack-incdir=#{openblasinc}"
    end

    system "./configure", *args

    ENV.deparallelize # make fails in parallel.
    system "make"
    system "make", "test"
    system "make", "install"
  end

  test do
    assert_path_exists include/"osi/coin/OsiSolverInterface.hpp"
  end
end
