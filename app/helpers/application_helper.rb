module ApplicationHelper
    def bootstrap_flash_class(type)
      case type.to_sym
      when :notice then 'success'
      when :alert then 'danger'
      else type
      end
    end
  
    def status_badge(status)
      classes = case status
                when 'Draft' then 'bg-secondary'
                when 'In_Progress' then 'bg-warning text-dark'
                when 'Completed' then 'bg-success'
                when 'New' then 'bg-info text-dark'
                when 'Resolved' then 'bg-primary'
                when 'Closed' then 'bg-dark'
                else 'bg-light text-dark'
                end
      content_tag(:span, status.humanize, class: "badge #{classes}")
    end
end