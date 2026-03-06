# Minor edit
require 'dotenv/load'

class Configuration
  def self.csv_file_path
    ENV['CSV_FILE_PATH'] || 'input.csv'
  end

  def self.json_file_path
    ENV['JSON_FILE_PATH'] || 'output.json'
  end
end