require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 19: Screenshots on Failure' do
  
  it 'purposely fails to demonstrate automated screenshots' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/'
    
    # This assertion will FAIL because the title is actually "MyCodeYatra"
    puts "Attempting to assert a bad title..."
    expect(@driver.title).to eq('This is the wrong title')
  end

end
