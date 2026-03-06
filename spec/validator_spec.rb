# Minor edit
require_relative 'spec_helper'

describe Validator do
  describe '.validate_csv' do
    it 'validates a CSV file' do
      file_path = 'spec/fixtures/input.csv'
      expect { Validator.validate_csv(file_path) }.not_to raise_error
    end

    it 'raises an error for an invalid CSV file' do
      file_path = 'spec/fixtures/invalid.csv'
      expect { Validator.validate_csv(file_path) }.to raise_error('Invalid CSV file')
    end
  end
end