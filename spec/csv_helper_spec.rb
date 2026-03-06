# Minor edit
require_relative 'spec_helper'

describe CSVHelper do
  describe '.read_csv' do
    it 'reads a CSV file' do
      file_path = 'spec/fixtures/input.csv'
      csv_data = CSVHelper.read_csv(file_path)
      expect(csv_data).to be_an(Array)
    end
  end

  describe '.write_json' do
    it 'writes JSON data to a file' do
      file_path = 'spec/fixtures/output.json'
      data = { foo: 'bar' }
      CSVHelper.write_json(file_path, data)
      expect(File.exist?(file_path)).to be true
    end
  end
end