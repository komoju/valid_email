require 'valid_email/mx_validator'
require 'valid_email/validate_email'
class MxWithFallbackValidator < ActiveModel::EachValidator
  def validate_each(record,attribute,value)
    r = ValidateEmail.mx_valid_with_fallback?(value)
    record.errors.add attribute, (options[:message] || I18n.t('activerecord.errors.messages.invalid_email',
             :default => :'valid_email.validations.email.invalid')) unless r

    r
  end
end
