class ListsController < ApplicationController
  def show
    @ideas = account_of_this_browser&.list&.ideas || []
  end
end
