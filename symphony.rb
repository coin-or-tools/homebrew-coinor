class Symphony < Formula
  desc "Framework for solving mixed integer linear programs"
  homepage "https://github.com/coin-or/SYMPHONY"
  url "https://github.com/coin-or/SYMPHONY/archive/refs/tags/releases/5.7.4.tar.gz"
  sha256 "7dac4e105b2775df85b5ec2114bb7b90880e0eaa6d14eabfc5a8c8dbba2aa6c3"

  head "https://github.com/coin-or/SYMPHONY"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/symphony-5.7.4"
    sha256 cellar: :any, x86_64_linux: "07efad4ff99badd71c8cad932fcb5f8b293e255d61475348a6421acecebd139d"
  end

  depends_on "pkg-config" => :build

  depends_on "coin-or-tools/coinor/cgl"
  depends_on "coin-or-tools/coinor/clp"
  depends_on "coin-or-tools/coinor/coinutils"
  depends_on "coin-or-tools/coinor/glpk@448"
  depends_on "coin-or-tools/coinor/osi"
  depends_on "gcc"
  depends_on "readline"

  def install
    args = ["--disable-debug",
            "--disable-dependency-tracking",
            "--prefix=#{prefix}",
            "--datadir=#{pkgshare}",
            "--includedir=#{include}/symphony",
            "--with-sample-datadir=#{Formula["coin_data_sample"].opt_pkgshare}/coin/Data/Sample",
            "--with-netlib-datadir=#{Formula["coin_data_netlib"].opt_pkgshare}/coin/Data/Netlib",
            "--with-dot",
            "--enable-gnu-packages",
            "--with-application"]

    ENV.append "CXXFLAGS", "-I#{formula_opt_include("readline")}"
    ENV.append "LDFLAGS",  "-L#{formula_opt_lib("readline")} -lreadline"

    args << "--with-cgl-lib=-L#{formula_opt_lib("coin-or-tools/coinor/cgl")} -lCgl"
    args << "--with-cgl-incdir=#{formula_opt_include("coin-or-tools/coinor/cgl")}/cgl/coin"

    args << "--with-clp-lib=-L#{formula_opt_lib("coin-or-tools/coinor/clp")} -lClp -lOsiClp"
    args << "--with-clp-incdir=#{formula_opt_include("coin-or-tools/coinor/clp")}/clp/coin"

    args << "--with-glpk-lib=-L#{formula_opt_lib("coin-or-tools/coinor/glpk@448")} -lglpk"
    args << "--with-glpk-incdir=#{formula_opt_include("coin-or-tools/coinor/glpk@448")}"
    args << "--with-gmpl"

    system "./configure", *args

    system "make"
    system "make", "test"
    ENV.deparallelize # make install fails in parallel.
    system "make", "install"

    # (pkgshare / "Datasets").install "Datasets/sample.mps"
    # (pkgshare / "Datasets").install "Datasets/sample.mod", "Datasets/sample.dat"
  end

  test do
    system "#{bin}/symphony",
           "-F",
           "#{Formula["coin-or-tools/coinor/coin_data_sample"].pkgshare}/coin/Data/Sample/exmip1.mps"
  end
end
