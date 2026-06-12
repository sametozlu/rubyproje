class AuditLogsController < ApplicationController
  before_action :require_hr!

  def index
    @audit_logs = AuditLog.includes(:user, :auditable).recent.limit(200)
  end
end
