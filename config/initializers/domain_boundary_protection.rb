class DomainBoundaryViolationError < StandardError
  def initialize(module_name:, method_name:, caller_path:, caller_line_no:)
    super "Method #{module_name}##{method_name} is protected by a domain boundary. " \
            "(#{caller_path}:#{caller_line_no})"
  end
end

DOMAINS_DIR =  Rails.root.join('app', 'domains')
ROOT_DOMAIN_MODULES_GLOB = Rails.root.join("app/domains/*.rb").to_s

TracePoint.trace(:call) do |tp|
  # Ignore code outside app/domains
  next unless tp.path.start_with?(Rails.root.join("app/domains").to_s)
  next if Pathname.new(tp.path).fnmatch?(
    ROOT_DOMAIN_MODULES_GLOB,
    File::FNM_PATHNAME
  )

  _callee_loc, caller_loc = *caller_locations(1, 2)
  # Ignore if called from the same domain
  unless Pathname.new(caller_loc.absolute_path).to_s.start_with?(DOMAINS_DIR.join("payments").to_s)
    raise DomainBoundaryViolationError.new(
      module_name: tp.defined_class,
      method_name: tp.method_id,
      caller_path: tp.path,
      caller_line_no: tp.lineno
    )
  end
end
