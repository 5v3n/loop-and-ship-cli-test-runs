require "json"

REPO_ROOT = File.expand_path("..", __dir__)
CLI = { name: "Codex", branch: "codex", doc: "docs/cli/codex.md" }.freeze

module RepoHelpers
  def repo_file(path)
    full = File.join(REPO_ROOT, path)
    File.exist?(full) ? File.read(full) : nil
  end

  def readme_on_main
    system("git", "-C", REPO_ROOT, "fetch", "--quiet", "origin", "main", exception: false)
    out = IO.popen(["git", "-C", REPO_ROOT, "show", "origin/main:README.md"], err: File::NULL, &:read)
    $?.success? ? out : ""
  end

  def table_row_for(markdown, cli_name)
    markdown.lines.find { |line| line.start_with?("| #{cli_name} |") }
  end
end

RSpec.configure do |config|
  config.include RepoHelpers
end
