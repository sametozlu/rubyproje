module Api
  module V1
    class NotificationsController < BaseController
      def index
        notifications = current_user.notifications.recent.limit(30)
        render_json notifications.map { |n|
          { id: n.id, title: n.title, body: n.body, read: n.read, created_at: n.created_at }
        }
      end
    end
  end
end
