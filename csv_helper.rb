require 'csv'
require 'json'

module CSVHelper
  def self.read_csv(file_path)
    # Read the CSV file and return its contents as an array of arrays
    CSV.read(file_path)
  end

  def self.write_json(file_path, data)
    # Write the JSON data to a file
    File.open(file_path, 'w') do |file|
      file.write(JSON.pretty_generate(data))
    end
  end
end