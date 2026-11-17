# The Rimonto CLI (rimontohq/rm-cli), installed from the package attached to its GitHub release.
class Rimonto < Formula
  desc "Repair shop's Rimonto API from a terminal"
  homepage "https://developers.rimonto.app/cli/"
  url "https://github.com/rimontohq/rm-cli/releases/download/v0.1.5/rimonto-0.1.5.tgz"
  sha256 "58717462508b7264dfe501ae28b7a5c860060b14103b2e9715987c3c0840f79c"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"dist/rimonto.js"
    (bin/"rimonto").write_env_script libexec/"dist/rimonto.js", PATH: "#{formula_opt_bin("node")}:$PATH"
  end

  test do
    assert_match "rimonto #{version}", shell_output("#{bin}/rimonto --version")
    assert_match "tickets", shell_output("#{bin}/rimonto --help")
  end
end
