# Homebrew formula for @sebastienrousseau/mocha-config.
#
# A library rather than a CLI, so this is only useful to someone who wants the
# preset available outside a project's node_modules. `npm install` remains the
# supported path.
class MochaConfig < Formula
  desc "Shareable Mocha test runner configuration files and rules"
  homepage "https://github.com/sebastienrousseau/mocha-config"
  url "https://registry.npmjs.org/@sebastienrousseau/mocha-config/-/mocha-config-0.0.10.tgz"
  license any_of: ["Apache-2.0", "MIT"]

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
  end

  test do
    output = shell_output("#{Formula["node"].opt_bin}/node -e " \
      "'console.log(typeof require(\"#{libexec}/lib/node_modules/@sebastienrousseau/mocha-config\"))'")
    assert_equal "object", output.strip
  end
end
