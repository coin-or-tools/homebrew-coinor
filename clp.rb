class Clp < Formula
  desc "Linear programming solver"
  homepage "https://github.com/coin-or/Clp"
  url "https://github.com/coin-or/Clp/archive/refs/tags/releases/1.17.12.tar.gz"
  sha256 "a518e72619d547ec201939605abf07a6161fcb8b942c9420475d097f32fe90e7"

  head "https://github.com/coin-or/Clp.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/clp-1.17.12"
    sha256 cellar: :any, arm64_tahoe:  "70f25696ef0fd4f98c53233c18916c1f9d7ef9e9a97255a0728f4cfc039ea015"
    sha256 cellar: :any, x86_64_linux: "35a8891e282aa31c643cfdc916ced7664d00ee4aa96508434121c70f38407ec2"
  end

  keg_only "conflicts with formula in core"

  depends_on "pkg-config" => :build

  depends_on "ampl-mp@3.1.0"
  depends_on "bzip2"
  depends_on "coin-or-tools/coinor/coinutils"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "coin-or-tools/coinor/mumps-seq"
  depends_on "coin-or-tools/coinor/osi"
  depends_on "gcc"
  depends_on "openblas"
  depends_on "readline"
  depends_on "zlib"
  depends_on "zlib-ng-compat"
  depends_on "suite-sparse" => :optional

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/clp",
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

    args << "--with-asl-incdir=#{formula_opt_include("ampl-mp@3.1.0")}/asl"
    args << "--with-asl-lib=-L#{formula_opt_lib("ampl-mp@3.1.0")} -lasl"

    mumps_libs = %w[-ldmumps -lmumps_common -lpord -lmpiseq]
    mumps_libcmd = "-L#{formula_opt_lib("coin-or-tools/coinor/mumps-seq")} " + mumps_libs.join(" ")
    args << "--with-mumps-incdir=#{formula_opt_libexec("coin-or-tools/coinor/mumps-seq")}/include"
    args << "--with-mumps-lib=#{mumps_libcmd}"

    if build.with? "suite-sparse"
      # configure: error: Cannot find symbol(s) amd_defaults with AMD
      args << "--with-amd-incdir=#{formula_opt_include("suite-sparse")}"
      args << "--with-amd-lib=-L#{formula_opt_lib("suite-sparse")} -lamd"
      args << "--with-cholmod-incdir=#{formula_opt_include("suite-sparse")}"
      args << "--with-cholmod-lib=-L#{formula_opt_lib("suite-sparse")} -lcolamd -lcholmod -lsuitesparseconfig"
    end

    system "./configure", *args

    system "make"
    system "make", "test"
    ENV.deparallelize # make install fails in parallel.
    system "make", "install"
  end

  test do
    assert_path_exists include/"clp/coin/ClpSimplex.hpp"
  end
end
