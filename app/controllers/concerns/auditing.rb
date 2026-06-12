module Auditing
  extend ActiveSupport::Concern

  private

    def audit!(action, auditable: nil, metadata: {})
      AuditLog.record!(
        user: Current.user,
        action: action,
        auditable: auditable,
        metadata: metadata,
        ip_address: request.remote_ip
      )
    end
end
