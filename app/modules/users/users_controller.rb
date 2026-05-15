module Users
  class UsersController < ApplicationController
    def index
      users = service.list
      render_success(Serializer.render_collection(users), meta: { count: users.size })
    end

    def show
      user = service.get(params[:id])
      render_success(Serializer.render(user))
    end

    def create
      user = service.create(user_params)
      render_success(Serializer.render(user), status: :created)
    end

    def update
      user = service.update(params[:id], user_params)
      render_success(Serializer.render(user))
    end

    def destroy
      service.delete(params[:id])
      render_success({ deleted: true })
    end

    private

    def service
      @service ||= Service.new
    end

    def user_params
      source = params[:user].presence || params
      source.permit(:name, :email).to_h
    end
  end
end
