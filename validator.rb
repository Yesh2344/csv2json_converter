# Minor edit
require 'csv'

class Validator
  def self.validate_csv(file_path)
    # Validate the CSV file by checking if it exists and is not empty
    unless File.exist?(file_path) && File.size(file_path) > 0
      raise 'Invalid CSV file'
    end

    # Read the CSV file and check if it has a header row
    csv_data = CSV.read(file_path)
    unless csv_data.any?
      raise 'CSV file is empty'
    end

    # Check if the CSV file has a valid header row
    header_row = csv_data.shift
    unless header_row.any?
      raise 'Invalid CSV header'
    end

    # Validate the CSV data
    csv_data.each do |row|
      unless row.size == header_row.size
        raise 'Invalid CSV row'
      end
    end
  end
end