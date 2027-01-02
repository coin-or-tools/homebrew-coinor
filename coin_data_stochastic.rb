class CoinDataStochastic < Formula
  desc "Stochastic models"
  homepage "https://github.com/coin-or-tools/Data-Stochastic"
  url "https://github.com/coin-or-tools/Data-Stochastic/archive/refs/tags/releases/1.1.7.tar.gz"
  sha256 "de65ca248c23dcdfc13d0212f903de034f48c9d7c22ee249ce65afc8372fd9cb"
  revision 1

  head "https://github.com/coin-or-tools/Data-Stochastic.git"

  bottle do
    root_url "https://github.com/coin-or-tools/homebrew-coinor/releases/download/coin_data_stochastic-1.1.7_1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5a465076128d514707a3b147d617ad70954e1b234ddb2a9a85e6f98db852a591"
    sha256 cellar: :any_skip_relocation, sequoia:      "460e9cda321bd6fa8c63e9519ed119a4277bb581e2b7cf437ffa10ff1d9f44c4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0622a23a5780dc3ccc4f2846467f7b167142a83206bed172d35ed673e50e29c5"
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
    assert_path_exists pkgshare/"coin/Data/Stochastic/app0110R.stoch"
  end
end
