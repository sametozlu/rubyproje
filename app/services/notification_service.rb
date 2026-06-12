class NotificationService
  def self.notify(user, title:, body: nil, link: nil)
    return unless user

    user.notifications.create!(title: title, body: body, link: link)
  end

  def self.notify_leave_created(leave_request)
    employee = leave_request.employee
    manager = employee.manager
    return unless manager&.user

    notify(
      manager.user,
      title: "Yeni izin talebi",
      body: "#{employee.full_name} #{leave_request.days_count} günlük izin talep etti.",
      link: Rails.application.routes.url_helpers.leave_request_path(leave_request)
    )
  end

  def self.notify_leave_reviewed(leave_request)
    user = leave_request.employee.user
    status = leave_request.approved? ? "onaylandı" : "reddedildi"
    notify(
      user,
      title: "İzin talebiniz #{status}",
      body: "#{leave_request.start_date} - #{leave_request.end_date} tarihleri arası talebiniz #{status}.",
      link: Rails.application.routes.url_helpers.leave_request_path(leave_request)
    )
  end
end
