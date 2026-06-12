class NotificationsController < ApplicationController
  def index
    @notifications = current_user.notifications.recent.limit(50)
  end

  def mark_read
    notification = current_user.notifications.find(params[:id])
    notification.mark_read!
    redirect_to notification.link.presence || notifications_path
  end

  def mark_all_read
    current_user.notifications.unread.update_all(read: true)
    redirect_to notifications_path, notice: "Tüm bildirimler okundu."
  end
end
