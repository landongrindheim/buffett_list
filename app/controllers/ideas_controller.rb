class IdeasController < ApplicationController
  def create
    wording = params[:wording].to_s
    return redirect_to root_path, alert: "Write down your idea first." if wording.blank?

    account = account_of_this_browser || Account.create!
    account.list.capture(wording)
    remember_account(account)
    redirect_to root_path
  end
end
