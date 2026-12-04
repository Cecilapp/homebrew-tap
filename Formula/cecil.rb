class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.35.0"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.35.0/cecil.phar"
  sha256 "b150655449b8d355f357c2597390686ef6ec9da92d583774a3b1154eb088a36e"

  #depends_on "php"
  uses_from_macos "php", since: :monterey

  def install
    bin.install "cecil.phar" => "cecil"
    ohai "Run `cecil` to get started"
  end

  test do
    shell_output("#{bin}/cecil --version").include?(version)
  end
end
