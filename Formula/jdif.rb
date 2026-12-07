class Jdif < Formula
  desc "Convert LDIF to JSON"
  homepage "https://github.com/jvon1904/jdif"
  url "https://github.com/jvon1904/jdif/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "a4c1fa0b5eb523b4779e23e5d219621300c37de348834927a863b6300ec0aad5"
  license "MIT"

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match "J-DIF -- Convert LDIF (LDAP Data Interchange Format) to JSON.", shell_output("#{bin}/jdif --help")
  end
end
