class Powerbar < Formula
  desc "Live charger, system and battery power, CPU, memory and swap for MacBooks"
  homepage "https://github.com/tackleit-app/powerbar"
  url "https://github.com/tackleit-app/powerbar/releases/download/v0.3.0/powerbar-0.3.0.tar.gz"
  sha256 "5bb4c301426153ee17f00a5cffe5d7b7a09e27d3733f673a19200f0f98472327"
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
