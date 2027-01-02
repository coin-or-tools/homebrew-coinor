class Cgl < Formula
  desc "Cut-generation library"
  homepage "https://github.com/coin-or/Cgl"
  url "https://github.com/coin-or/Cgl/archive/refs/tags/releases/0.60.11.tar.gz"
  sha256 "2d57d139c6b777724d7ce7022f58274a8ea7deac8c68973f0ca10a2c78b537c0"

  head "https://github.com/coin-or/Cgl.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/cgl-0.60.11"
    sha256 cellar: :any, arm64_tahoe:  "6c4dba40d208fa885a6b387574e2c9ae2a3bcc7992a29ae5ee5a715af2758267"
    sha256 cellar: :any, x86_64_linux: "86c0a969cf67c995d51a4d4050b2303ec9a79600030dc88d366ce97210d12d7f"
  end

  keg_only "conflicts with formula in core"

  depends_on "pkg-config" => :build

  depends_on "ampl-mp@3.1.0"
  depends_on "bzip2"
  depends_on "coin-or-tools/coinor/clp"
  depends_on "coin-or-tools/coinor/coinutils"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "coin-or-tools/coinor/mumps-seq"
  depends_on "coin-or-tools/coinor/osi"
  depends_on "openblas"
  depends_on "zlib"
  depends_on "zlib-ng-compat"

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/cgl",
            "--with-sample-datadir=#{Formula["coin-or-tools/coinor/coin_data_sample"].opt_pkgshare}/coin/Data/Sample",
            "--with-clp-lib=-L#{formula_opt_lib("coin-or-tools/coinor/clp")} -lClp",
            "--with-clp-incdir=#{formula_opt_include("coin-or-tools/coinor/clp")}/clp/coin",
            "--with-dot",
            "--without-osidylp",
            "--without-osivol"]

    system "./configure", *args

    system "make"
    system "make", "test"
    ENV.deparallelize # make install fails in parallel.
    system "make", "install"
  end

  test do
    assert_path_exists include/"cgl/coin/CglCutGenerator.hpp"
  end
end
