require_relative "../spec_helper"

RSpec.describe "13 - Install and document Loop and Ship in Codex", story: "CARD-13", cli: "codex" do
  context "given the Codex installation for this repo" do
    it "has Loop and Ship skills installed from the expected source" do
      lock_path = File.join(Dir.home, ".agents", ".skill-lock.json")
      lock = JSON.parse(File.read(lock_path))
      required_skills = %w[setup ground-rules to-card to-spec implement]

      expect(required_skills.all? do |name|
        lock.dig("skills", name, "source") == "5v3n/loop-and-ship" &&
          File.file?(File.join(Dir.home, ".agents", "skills", name, "SKILL.md"))
      end).to be(true)
    end
  end

  context "given the Codex working branch" do
    it "documents the installation, versions, checks, and result" do
      doc = repo_file(CLI[:doc])

      expect(doc).not_to be_nil, "#{CLI[:doc]} is missing"
      aggregate_failures do
        expect(doc).to match(/^## Installation$/)
        expect(doc).to include("5v3n/loop-and-ship")
        expect(doc).to match(/^## Versions$/)
        expect(doc).to match(/Loop and Ship 0\.23\.0\b/)
        expect(doc).to match(/Codex CLI 0\.179\.0\b/)
        expect(doc).to match(/^## Checked$/)
        expect(doc).to include("Fresh Codex session")
        expect(doc).to include("ground-rules")
        expect(doc).to include("team-memory location and many other settings are still TODO")
        expect(doc).to match(/^## Result$/)
        expect(doc).to include("works with limits")
      end
    end
  end

  context "given the README on main" do
    it "has a Codex row with its branch, result, and documentation link" do
      row = table_row_for(readme_on_main, CLI[:name])

      expect(row).not_to be_nil, "no row starting with '| #{CLI[:name]} |' in the README on main"
      aggregate_failures do
        expect(row).to include("`#{CLI[:branch]}`")
        expect(row).to include("works with limits")
        expect(row).to include("/blob/#{CLI[:branch]}/#{CLI[:doc]}")
      end
    end
  end
end
