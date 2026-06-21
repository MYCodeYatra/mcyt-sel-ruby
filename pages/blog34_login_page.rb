class Blog34LoginPage
  # 1. Initialize with the WebDriver instance
  def initialize(driver)
    @driver = driver
  end

  # 2. Define Locators as Private Methods
  private

  def username_input
    @driver.find_element(id: 'username')
  end

  def password_input
    @driver.find_element(id: 'password')
  end

  def login_button
    @driver.find_element(xpath: "//button[@type='submit']")
  end

  # 3. Define Public Action Methods for the Spec to call
  public

  def navigate_to
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/login'
  end

  def perform_login(username, password)
    username_input.send_keys(username)
    password_input.send_keys(password)
    login_button.click
  end

end
