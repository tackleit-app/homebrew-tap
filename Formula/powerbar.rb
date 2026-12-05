class Powerbar < Formula
  desc "Live charger, system and battery power for MacBooks, with a menu bar plugin"
  homepage "https://github.com/tackleit-app/powerbar"
  url "https://github.com/tackleit-app/powerbar/releases/download/v0.1.0/powerbar-0.1.0.tar.gz"
  sha256 "4b98b1c3d3ad8115fcccd975eb6409eacd560a69304d0273b45638ef3d9a56b2"
  license "MIT"
  head "https://github.com/tackleit-app/powerbar.git", branch: "main"

  depends_on :macos

  def install
    system "make", "powerbar", "VERSION=#{version}", "CC=#{ENV.cc}"
    bin.install "powerbar"
  end

  def caveats
    <<~EOS
      To show powerbar in the menu bar:
        brew install --cask swiftbar
        powerbar plugin install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/powerbar --version")
    assert_match "Usage", shell_output("#{bin}/powerbar --help")
  end
end
