class ApplicationController < ActionController::Base
  private

  def account_of_this_browser
    Account.find_by(id: cookies.encrypted[:account_id])
  end

  def remember_account(account)
    cookies.permanent.encrypted[:account_id] = { value: account.id, httponly: true }
  end
end
