class BookingMailer < ApplicationMailer
  def confirmation(appointment)
    @appointment = appointment
    @studio = appointment.studio
    zone = ActiveSupport::TimeZone[@studio.timezone] || Time.zone
    @when = appointment.starts_at.in_time_zone(zone).strftime("%d/%m/%Y às %H:%M")
    @cancel_url = "#{MailSettings.web_origin}/cancelar/#{appointment.cancel_token}"
    mail(to: appointment.customer_email, subject: "Horário confirmado · #{@studio.name}")
  end

  def reminder(appointment, now = Time.current)
    @appointment = appointment
    @studio = appointment.studio
    zone = ActiveSupport::TimeZone[@studio.timezone] || Time.zone
    @when = appointment.starts_at.in_time_zone(zone).strftime("%d/%m/%Y às %H:%M")
    @cancel_url = "#{MailSettings.web_origin}/cancelar/#{appointment.cancel_token}"
    @day_word = appointment.starts_at.in_time_zone(zone).to_date == now.in_time_zone(zone).to_date ? "hoje" : "amanhã"
    @can_cancel = now < appointment.starts_at - @studio.cancellation_hours.hours
    mail(to: appointment.customer_email, subject: "Lembrete: seu horário é #{@day_word} · #{@studio.name}")
  end
end
