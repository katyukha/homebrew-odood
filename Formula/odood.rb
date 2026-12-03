class Odood < Formula
  desc "Manage local development odoo installations with ease"
  homepage "https://katyukha.github.io/Odood/"
  url "https://github.com/katyukha/Odood/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "3a89c889b318fa52aa85132d7ed4f9bc93cad10010882df1c56319bc4219e370"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/katyukha/homebrew-odood/releases/download/odood-0.7.2"
    sha256               arm64_tahoe:   "cbcb2398783c4cd7e0a992e77d0f020ff61b9e74e735acc80b6519f98e6d6d07"
    sha256               arm64_sequoia: "9b0dc66cfc602f6325311edd33197083f39dd66aafbf5b21fa695daf43e1a92c"
    sha256 cellar: :any, x86_64_linux:  "590da6a4519de0866d85adb6ca26cbf1492fc0b0308192d19962e4b2b64d2560"
  end

  depends_on "dub" => :build
  depends_on "ldc" => :build
  depends_on "libpq"
  depends_on "openldap"
  depends_on "openssl@3"
  depends_on "pyenv"
  depends_on "python@3.13"

  uses_from_macos "openldap"

  def install
    File.write("./subpackages/lib/data/ODOOD_VERSION", version)
    system "dub", "build", "--build=release-debug"
    bin.install "./build/odood"

    system "dub", "build", "--build=release-debug", "--config=bash-autocomplete"
    bash_completion.install "./build/odood.bash"
  end

  test do
    system "#{bin}/odood", "--version"
    system "#{bin}/odood", "--help"
    # system "#{bin}/odood", "init", "-v", "18", "-i", "odood-18", "--pyenv"
    # TODO: Add some real tests (for example create instance and remove it)
  end
end
