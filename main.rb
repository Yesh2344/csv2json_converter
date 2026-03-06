# Minor edit
require_relative 'csv_helper'
require_relative 'validator'
require_relative 'config'

class CSV2JSONConverter
  def self.convert(input_file, output_file)
    # Validate the CSV file
    Validator.validate_csv(input_file)

    # Read the CSV file
    csv_data = CSVHelper.read_csv(input_file)

    # Convert the CSV data to JSON
    json_data = csv_data.to_json

    # Write the JSON data to a file
    CSVHelper.write_json(output_file, JSON.parse(json_data))
  end
end

# Usage
if __FILE__ == $0
  input_file = Configuration.csv_file_path
  output_file = Configuration.json_file_path
  CSV2JSONConverter.convert(input_file, output_file)
end