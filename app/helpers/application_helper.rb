module ApplicationHelper
  ROLE_LABELS = {
    "hr" => "İK",
    "manager" => "Yönetici",
    "employee" => "Çalışan"
  }.freeze

  LEAVE_TYPE_LABELS = {
    "annual" => "Yıllık İzin",
    "sick" => "Hastalık",
    "unpaid" => "Ücretsiz",
    "other" => "Diğer"
  }.freeze

  LEAVE_STATUS_LABELS = {
    "pending" => "Beklemede",
    "approved" => "Onaylandı",
    "rejected" => "Reddedildi",
    "cancelled" => "İptal"
  }.freeze

  ATTENDANCE_STATUS_LABELS = {
    "present" => "Mevcut",
    "absent" => "Devamsız",
    "late" => "Geç",
    "remote" => "Uzaktan",
    "half_day" => "Yarım Gün"
  }.freeze

  DOCUMENT_TYPE_LABELS = {
    "contract" => "Sözleşme",
    "identity" => "Kimlik",
    "certificate" => "Sertifika",
    "payroll" => "Bordro",
    "other" => "Diğer"
  }.freeze

  EMPLOYEE_STATUS_LABELS = {
    "active" => "Aktif",
    "inactive" => "Pasif",
    "on_leave" => "İzinde"
  }.freeze

  AUDIT_ACTION_LABELS = {
    "department.created" => "Departman oluşturuldu",
    "department.updated" => "Departman güncellendi",
    "department.deleted" => "Departman silindi",
    "position.created" => "Pozisyon oluşturuldu",
    "position.updated" => "Pozisyon güncellendi",
    "position.deleted" => "Pozisyon silindi",
    "employee.created" => "Çalışan kaydı oluşturuldu",
    "employee.updated" => "Çalışan kaydı güncellendi",
    "employee.deleted" => "Çalışan kaydı silindi",
    "leave_request.created" => "İzin talebi oluşturuldu",
    "leave_request.approved" => "İzin talebi onaylandı",
    "leave_request.rejected" => "İzin talebi reddedildi",
    "leave_request.cancelled" => "İzin talebi iptal edildi",
    "attendance.created" => "Devamsızlık kaydı eklendi",
    "attendance.updated" => "Devamsızlık kaydı güncellendi",
    "attendance.deleted" => "Devamsızlık kaydı silindi",
    "announcement.created" => "Duyuru oluşturuldu",
    "announcement.updated" => "Duyuru güncellendi",
    "announcement.deleted" => "Duyuru silindi",
    "announcement.published" => "Duyuru yayınlandı",
    "document.uploaded" => "Evrak yüklendi",
    "document.deleted" => "Evrak silindi",
    "payroll.created" => "Bordro özeti oluşturuldu",
    "payroll.updated" => "Bordro özeti güncellendi",
    "payroll.deleted" => "Bordro özeti silindi",
    "seed.completed" => "Demo veriler yüklendi"
  }.freeze

  AUDIT_TYPE_LABELS = {
    "Department" => "Departman",
    "Position" => "Pozisyon",
    "Employee" => "Çalışan",
    "LeaveRequest" => "İzin Talebi",
    "Attendance" => "Devamsızlık",
    "Announcement" => "Duyuru",
    "Document" => "Evrak",
    "PayrollSummary" => "Bordro"
  }.freeze

  def role_label(role)
    ROLE_LABELS.fetch(role.to_s, role.to_s.humanize)
  end

  def leave_type_label(type)
    LEAVE_TYPE_LABELS.fetch(type.to_s, type.to_s.humanize)
  end

  def leave_status_label(status)
    LEAVE_STATUS_LABELS.fetch(status.to_s, status.to_s.humanize)
  end

  def attendance_status_label(status)
    ATTENDANCE_STATUS_LABELS.fetch(status.to_s, status.to_s.humanize)
  end

  def document_type_label(type)
    DOCUMENT_TYPE_LABELS.fetch(type.to_s, type.to_s.humanize)
  end

  def employee_status_label(status)
    EMPLOYEE_STATUS_LABELS.fetch(status.to_s, status.to_s.humanize)
  end

  def status_badge_class(status)
    case status.to_s
    when "approved", "active", "present"
      "success"
    when "pending"
      "warning"
    when "rejected", "absent", "inactive"
      "danger"
    when "remote", "late", "half_day", "on_leave"
      "info"
    else
      "secondary"
    end
  end

  def format_currency(amount)
    number_to_currency(amount, unit: "₺", format: "%n %u", delimiter: ".", separator: ",")
  end

  def nav_link_class(path)
    current_page?(path) ? "nav-link active" : "nav-link"
  end

  def user_initials(user)
    "#{user.first_name[0]}#{user.last_name[0]}".upcase
  end

  def role_pill_class(role)
    case role.to_s
    when "hr" then "danger"
    when "manager" then "warning"
    else "info"
    end
  end

  def audit_action_label(action)
    AUDIT_ACTION_LABELS.fetch(action.to_s, action.to_s.tr(".", " ").capitalize)
  end

  def audit_action_icon(action)
    case action.to_s
    when /created|uploaded|published/ then "plus-circle-fill"
    when /updated/ then "pencil-square"
    when /deleted/ then "trash-fill"
    when /approved/ then "check-circle-fill"
    when /rejected/ then "x-circle-fill"
    when /cancelled/ then "slash-circle"
    when /seed/ then "database-fill"
    else "activity"
    end
  end

  def audit_record_label(log)
    if log.metadata.is_a?(Hash)
      return log.metadata["message"] if log.metadata["message"].present?
      return log.metadata["name"] if log.metadata["name"].present?
      return log.metadata["title"] if log.metadata["title"].present?
      return "Sicil: #{log.metadata['employee_number']}" if log.metadata["employee_number"].present?
    end

    return "—" if log.auditable_type.blank?

    type_label = AUDIT_TYPE_LABELS.fetch(log.auditable_type, log.auditable_type)
    return "#{type_label} ##{log.auditable_id}" unless log.auditable

    case log.auditable
    when Employee
      log.auditable.full_name
    when LeaveRequest
      "#{log.auditable.employee.full_name} — #{leave_type_label(log.auditable.leave_type)}"
    when Department
      log.auditable.name
    when Position
      log.auditable.title
    when Announcement
      log.auditable.title
    when Document
      log.auditable.title
    when PayrollSummary
      "#{log.auditable.employee.full_name} (#{log.auditable.period_label})"
    when Attendance
      "#{log.auditable.employee.full_name} — #{l(log.auditable.work_date)}"
    else
      "#{type_label} ##{log.auditable_id}"
    end
  end

  def manages_employee?(employee)
    return false unless Current.user&.manager? && Current.user.employee

    employee.manager_id == Current.user.employee.id
  end

  def can_review_leave?(leave_request)
    return true if Current.user&.hr?
    return false unless Current.user&.manager?

    manages_employee?(leave_request.employee)
  end
end
