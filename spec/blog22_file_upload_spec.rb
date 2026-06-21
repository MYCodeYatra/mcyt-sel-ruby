require 'rspec'
require 'selenium-webdriver'
require 'fileutils'

RSpec.describe 'Blog 22: File Uploads and Downloads' do
  
  it 'uploads a file without opening the OS window' do
    # Note: We are creating a fresh driver here to show custom Chrome Preferences!
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    
    # Configure Custom Download Directory
    download_dir = File.join(Dir.pwd, 'downloads')
    FileUtils.mkdir_p(download_dir) # Ensure folder exists
    
    options.add_preference('download.default_directory', download_dir)
    options.add_preference('download.prompt_for_download', false)

    driver = Selenium::WebDriver.for :chrome, options: options

    # --- File Upload ---
    driver.navigate.to 'https://practice.mycodeyatra.com/#/sandbox'
    
    # 1. Locate the <input type="file"> element
    file_input = driver.find_element(id: 'upload-file')
    
    # 2. Resolve the absolute path of the file you want to upload
    file_to_upload = File.absolute_path(File.join(File.dirname(__FILE__), '../data/users.csv'))
    
    # 3. Send the absolute path directly to the input field!
    puts "Uploading file: #{file_to_upload}"
    file_input.send_keys(file_to_upload)
    
    puts "File uploaded successfully!"
    
    # --- File Download (Conceptual Example) ---
    # Because we set download.prompt_for_download = false, 
    # clicking a download link will instantly save it to our custom folder!
    # download_button = driver.find_element(id: 'download-report')
    # download_button.click
    # sleep 2 # Wait for download to finish
    # puts "Checking if file exists in: #{download_dir}"
    # expect(File.exist?(File.join(download_dir, 'report.pdf'))).to be true

    driver.quit
  end

end
