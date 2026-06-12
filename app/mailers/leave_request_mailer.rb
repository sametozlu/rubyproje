class LeaveRequestMailer < ApplicationMailer
  def created(leave_request, recipient)
    @leave_request = leave_request
    @employee = leave_request.employee
    mail to: recipient.email_address, subject: "Yeni izin talebi — #{@employee.full_name}"
  end

  def reviewed(leave_request)
    @leave_request = leave_request
    @employee = leave_request.employee
    status = @leave_request.approved? ? "onaylandı" : "reddedildi"
    mail to: @employee.email_address, subject: "İzin talebiniz #{status}"
  end
end
