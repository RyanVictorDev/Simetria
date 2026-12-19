if Rails.env.development? && Studio.none?
  studio = Studio.create!(
    name: "Barbearia Navalha de Ouro",
    slug: "navalha-de-ouro",
    phone: "(85) 98765-4321",
    address: "Av. Dom Luís, 500 — Aldeota, Fortaleza",
    instagram: "@navalhadeouro",
    cancellation_policy: "Cancelamentos com pelo menos 24h de antecedência.",
    subscription_status: "trialing",
    trial_ends_at: 30.days.from_now,
    min_booking_hours: 1
  )

  owner = studio.users.create!(
    name: "Ryan Demo",
    email: "demo@simetria.app",
    password: "demo12345",
    role: "owner",
    account_owner: true,
    bookable: false,
    color: "#ea580c"
  )

  artist = studio.users.create!(
    name: "Léo Navalha",
    email: "luna@navalhadeouro.local",
    password: SecureRandom.hex(12),
    role: "artist",
    color: "#f59e0b"
  )

  studio.services.create!([
    { name: "Corte masculino", kind: "session", duration_minutes: 40, price_from_cents: 40_00 },
    { name: "Barba na toalha quente", kind: "consultation", duration_minutes: 30, price_from_cents: 30_00 },
    { name: "Corte + barba", kind: "touch_up", duration_minutes: 60, price_from_cents: 65_00 },
    { name: "Pezinho", kind: "session", duration_minutes: 15, price_from_cents: 15_00 },
    { name: "Visagismo — consultoria de estilo", kind: "consultation", duration_minutes: 45, price_from_cents: 80_00 }
  ])

  (1..6).each do |dow|
    next if dow.zero?
    studio.working_hours.create!(artist: artist, day_of_week: dow, opens_at: "09:00", closes_at: "20:00")
  end

  puts "Demo: demo@simetria.app / demo12345 — slug: navalha-de-ouro"
end
