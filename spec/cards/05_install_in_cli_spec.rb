require_relative "../spec_helper"

RSpec.describe "5 - Install and document Loop and Ship in a coding CLI", story: "CARD-05", cli: CLI[:branch] do
  context "given the CLI's working branch" do
    it "has the Loop and Ship plugin installed for this repo" do
      settings = JSON.parse(repo_file(".claude/settings.json") || "{}")

      expect(settings.dig("enabledPlugins", "loop-and-ship@loop-and-ship")).to be(true)
    end

    it "documents how it was installed, which versions, and what was checked" do
      doc = repo_file(CLI[:doc])

      expect(doc).not_to be_nil, "#{CLI[:doc]} is missing"
      aggregate_failures do
        expect(doc).to match(/^## Installation$/)
        expect(doc).to include("loop-and-ship@loop-and-ship")
        expect(doc).to match(/^## Versions$/)
        expect(doc).to match(/Loop and Ship \d+\.\d+\.\d+\b/)
        expect(doc).to match(/#{CLI[:name]} \d+\.\d+\.\d+\b/)
        expect(doc).to match(/^## Checked$/)
        expect(doc).to match(/^## Result$/)
        expect(doc).to match(/works with limits|does not work|works/)
      end
    end
  end

  context "given the README on main" do
    it "has one row for the CLI with its branch, its result and a link to its documentation" do
      row = table_row_for(readme_on_main, CLI[:name])

      expect(row).not_to be_nil, "no row starting with '| #{CLI[:name]} |' in the README on main"
      aggregate_failures do
        expect(row).to include("`#{CLI[:branch]}`")
        expect(row).to match(/works with limits|does not work|works/)
        expect(row).to include("/blob/#{CLI[:branch]}/#{CLI[:doc]}")
      end
    end
  end
end
