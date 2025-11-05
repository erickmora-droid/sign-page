class ApplicationController < ActionController::Base
  before_action :set_locale
  def set_locale
    I18n.locale = extract_locale || I18n.default_locale
  end
  def default_url_options
    { locale: (I18n.locale == I18n.default_locale ? nil : I18n.locale) }.compact
  end
  private
  def extract_locale
    p = params[:locale]
    return p.to_sym if p && I18n.available_locales.map(&:to_s).include?(p)
    h = request.env["HTTP_ACCEPT_LANGUAGE"]; return unless h
    lang = h.scan(/[a-z]{2}/).find { |l| I18n.available_locales.map(&:to_s).include?(l) }
    lang&.to_sym
  end
end
