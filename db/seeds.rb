puts "🌱 Demo veriler yükleniyor..."

company = Company.find_or_create_by!(slug: "peoplehub") do |c|
  c.name = "PeopleHub Teknoloji A.Ş."
  c.description = "İK yönetim sistemi demo şirketi"
end

User.update_all(company_id: company.id)
Department.update_all(company_id: company.id)

def seed_user(company:, email:, first:, last:, role:, password: "sifre123")
  User.find_or_create_by!(email_address: email) do |u|
    u.first_name = first
    u.last_name = last
    u.role = role
    u.company = company
    u.password = password
    u.password_confirmation = password
  end.tap { |u| u.update!(company: company) unless u.company_id }
end

def seed_employee(user:, number:, dept:, position:, manager: nil, hire: 1.year.ago, salary: 50000, leave: 14)
  Employee.find_or_create_by!(user: user) do |e|
    e.employee_number = number
    e.department = dept
    e.position = position
    e.manager = manager
    e.hire_date = hire.to_date
    e.salary = salary
    e.status = :active
    e.annual_leave_allowance = leave
    e.phone = "0555 #{rand(100..999)} #{rand(1000..9999)}"
    e.city = %w[İstanbul Ankara İzmir Bursa].sample
  end
end

depts = {}
%w[Yazılım İnsan\ Kaynakları Satış Pazarlama Finans Operasyon].each do |name|
  depts[name] = Department.find_or_create_by!(name: name, company: company) { |d| d.description = "#{name} departmanı" }
end

positions = {}
{
  "Yazılım" => [ "Backend Developer", "Frontend Developer", "DevOps Mühendisi" ],
  "İnsan Kaynakları" => [ "İK Uzmanı", "İK Müdürü" ],
  "Satış" => [ "Satış Temsilcisi", "Satış Müdürü" ],
  "Pazarlama" => [ "Pazarlama Uzmanı", "İçerik Editörü" ],
  "Finans" => [ "Muhasebe Uzmanı", "Finans Analisti" ],
  "Operasyon" => [ "Operasyon Uzmanı", "Ofis Yöneticisi" ]
}.each do |dept_name, titles|
  titles.each do |title|
    positions["#{dept_name}-#{title}"] = Position.find_or_create_by!(department: depts[dept_name], title: title) do |p|
      p.level = %w[Junior Mid Senior].sample
    end
  end
end

staff = [
  { email: "ik@sirket.com", first: "Ayşe", last: "Yılmaz", role: :hr, dept: "İnsan Kaynakları", pos: "İK Müdürü", num: "EMP001", salary: 78000, leave: 20 },
  { email: "ik2@sirket.com", first: "Fatma", last: "Arslan", role: :hr, dept: "İnsan Kaynakları", pos: "İK Uzmanı", num: "EMP002", salary: 62000, leave: 18 },
  { email: "yonetici@sirket.com", first: "Mehmet", last: "Kaya", role: :manager, dept: "Yazılım", pos: "Backend Developer", num: "EMP003", salary: 95000, leave: 18 },
  { email: "satis.mudur@sirket.com", first: "Ali", last: "Çelik", role: :manager, dept: "Satış", pos: "Satış Müdürü", num: "EMP004", salary: 88000, leave: 16 },
  { email: "pazarlama.mudur@sirket.com", first: "Elif", last: "Şahin", role: :manager, dept: "Pazarlama", pos: "Pazarlama Uzmanı", num: "EMP005", salary: 82000, leave: 16 },
  { email: "calisan@sirket.com", first: "Zeynep", last: "Demir", role: :employee, dept: "Yazılım", pos: "Frontend Developer", num: "EMP006", salary: 58000, manager_email: "yonetici@sirket.com" },
  { email: "can.ozturk@sirket.com", first: "Can", last: "Öztürk", role: :employee, dept: "Yazılım", pos: "Backend Developer", num: "EMP007", salary: 62000, manager_email: "yonetici@sirket.com" },
  { email: "selin.aydin@sirket.com", first: "Selin", last: "Aydın", role: :employee, dept: "Yazılım", pos: "DevOps Mühendisi", num: "EMP008", salary: 70000, manager_email: "yonetici@sirket.com" },
  { email: "burak.koc@sirket.com", first: "Burak", last: "Koç", role: :employee, dept: "Satış", pos: "Satış Temsilcisi", num: "EMP009", salary: 45000, manager_email: "satis.mudur@sirket.com" },
  { email: "deniz.yildiz@sirket.com", first: "Deniz", last: "Yıldız", role: :employee, dept: "Satış", pos: "Satış Temsilcisi", num: "EMP010", salary: 43000, manager_email: "satis.mudur@sirket.com" },
  { email: "emre.polat@sirket.com", first: "Emre", last: "Polat", role: :employee, dept: "Pazarlama", pos: "İçerik Editörü", num: "EMP011", salary: 42000, manager_email: "pazarlama.mudur@sirket.com" },
  { email: "gizem.aktas@sirket.com", first: "Gizem", last: "Aktaş", role: :employee, dept: "Pazarlama", pos: "Pazarlama Uzmanı", num: "EMP012", salary: 48000, manager_email: "pazarlama.mudur@sirket.com" },
  { email: "hakan.erdem@sirket.com", first: "Hakan", last: "Erdem", role: :employee, dept: "Finans", pos: "Muhasebe Uzmanı", num: "EMP013", salary: 52000 },
  { email: "irem.gunes@sirket.com", first: "İrem", last: "Güneş", role: :employee, dept: "Finans", pos: "Finans Analisti", num: "EMP014", salary: 56000 },
  { email: "kaan.demirci@sirket.com", first: "Kaan", last: "Demirci", role: :employee, dept: "Operasyon", pos: "Operasyon Uzmanı", num: "EMP015", salary: 44000 },
  { email: "lale.kurt@sirket.com", first: "Lale", last: "Kurt", role: :employee, dept: "Operasyon", pos: "Ofis Yöneticisi", num: "EMP016", salary: 40000 },
  { email: "mert.acar@sirket.com", first: "Mert", last: "Acar", role: :employee, dept: "Yazılım", pos: "Backend Developer", num: "EMP017", salary: 54000, manager_email: "yonetici@sirket.com" },
  { email: "nazli.tekin@sirket.com", first: "Nazlı", last: "Tekin", role: :employee, dept: "Satış", pos: "Satış Temsilcisi", num: "EMP018", salary: 41000, manager_email: "satis.mudur@sirket.com" }
]

employees = {}
staff.each do |s|
  user = seed_user(company: company, email: s[:email], first: s[:first], last: s[:last], role: s[:role])
  manager = s[:manager_email] ? employees[s[:manager_email]] : nil
  pos = positions["#{s[:dept]}-#{s[:pos]}"]
  employees[s[:email]] = seed_employee(
    user: user, number: s[:num], dept: depts[s[:dept]], position: pos,
    manager: manager, salary: s[:salary], leave: s[:leave] || 14
  )
end

depts["Yazılım"].update!(manager: employees["yonetici@sirket.com"])
depts["İnsan Kaynakları"].update!(manager: employees["ik@sirket.com"])
depts["Satış"].update!(manager: employees["satis.mudur@sirket.com"])
depts["Pazarlama"].update!(manager: employees["pazarlama.mudur@sirket.com"])

Announcement.find_or_create_by!(title: "PeopleHub'a Hoş Geldiniz!") do |a|
  a.author = User.find_by!(email_address: "ik@sirket.com")
  a.body = "Yeni İK platformumuz aktif! İzin, bordro ve tüm taleplerinizi buradan yönetebilirsiniz."
  a.pinned = true
  a.published_at = Time.current
end

Announcement.find_or_create_by!(title: "Yaz Ayları Esnek Çalışma") do |a|
  a.author = User.find_by!(email_address: "ik@sirket.com")
  a.body = "Haziran-Ağustos döneminde hibrit çalışma modeli uygulanacaktır."
  a.published_at = 2.days.ago
end

emp_zeynep = employees["calisan@sirket.com"]
LeaveRequest.find_or_create_by!(employee: emp_zeynep, start_date: 1.week.from_now.to_date, end_date: 1.week.from_now.to_date + 2) do |lr|
  lr.leave_type = :annual
  lr.reason = "Aile ziyareti"
  lr.status = :pending
  lr.days_count = 3
end

LeaveRequest.find_or_create_by!(employee: employees["can.ozturk@sirket.com"], start_date: 2.weeks.ago.to_date, end_date: 2.weeks.ago.to_date + 1) do |lr|
  lr.leave_type = :sick
  lr.reason = "Sağlık raporu"
  lr.status = :approved
  lr.days_count = 2
  lr.reviewer = User.find_by!(email_address: "yonetici@sirket.com")
  lr.reviewed_at = 2.weeks.ago
end

Employee.active_employees.find_each do |emp|
  Attendance.find_or_create_by!(employee: emp, work_date: Date.current) do |a|
    a.check_in = Time.zone.parse("09:0#{rand(0..5)}")
    a.check_out = Time.zone.parse("18:#{rand(0..3)}0")
    a.status = :present
  end
end

Employee.active_employees.limit(10).each_with_index do |emp, i|
  PayrollSummary.find_or_create_by!(employee: emp, year: Date.current.year, month: Date.current.month) do |p|
    gross = emp.salary || 50000
    p.gross_salary = gross
    p.tax_deduction = (gross * 0.15).round(2)
    p.insurance_deduction = (gross * 0.08).round(2)
    p.net_salary = gross - p.tax_deduction - p.insurance_deduction
  end
end

template = OnboardingTemplate.find_or_create_by!(company: company, name: "Yeni Çalışan Onboarding") do |t|
  t.description = "İşe giriş süreci standart görevleri"
end

[
  [ "Sözleşme imzalandı", 1 ],
  [ "E-posta ve sistem hesapları açıldı", 2 ],
  [ "İK oryantasyonu tamamlandı", 3 ],
  [ "Ekip tanıştırması yapıldı", 4 ],
  [ "İlk hafta değerlendirmesi", 5 ]
].each do |title, pos|
  OnboardingTask.find_or_create_by!(onboarding_template: template, title: title) { |t| t.position = pos }
end

employees.values.last(3).each do |emp|
  template.onboarding_tasks.each do |task|
    EmployeeOnboardingTask.find_or_create_by!(employee: emp, onboarding_task: task)
  end
end

shift_hours = [ [ 8, 16 ], [ 14, 22 ], [ 22, 6 ] ]
%w[Sabah Vardiyası Öğle Vardiyası Gece Vardiyası].each_with_index do |name, i|
  shift = Shift.find_or_initialize_by(company: company, name: name)
  start_h, end_h = shift_hours[i]
  shift.assign_attributes(
    start_time: Time.utc(2000, 1, 1, start_h, 0, 0),
    end_time: Time.utc(2000, 1, 1, end_h, 0, 0),
    color: [ "#6366f1", "#14b8a6", "#8b5cf6" ][i]
  )
  shift.save!
end

job = JobPosting.find_or_create_by!(company: company, title: "Senior Ruby Developer") do |j|
  j.description = "Rails deneyimi olan senior developer arıyoruz."
  j.department = depts["Yazılım"]
  j.position = positions["Yazılım-Backend Developer"]
  j.created_by = User.find_by!(email_address: "ik@sirket.com")
  j.status = :open
  j.closes_on = 1.month.from_now
end

[
  [ "Ahmet Yılmaz", "ahmet@mail.com", :applied ],
  [ "Seda Kara", "seda@mail.com", :interview ],
  [ "Oğuz Tan", "oguz@mail.com", :applied ]
].each do |name, email, status|
  JobApplication.find_or_create_by!(job_posting: job, email: email) do |a|
    a.full_name = name
    a.status = status
    a.phone = "0555 000 0000"
  end
end

PerformanceReview.find_or_create_by!(employee: employees["calisan@sirket.com"], year: Date.current.year) do |r|
  r.reviewer = User.find_by!(email_address: "yonetici@sirket.com")
  r.score = 4
  r.goals = "Frontend performans optimizasyonu"
  r.feedback = "Takım çalışmasına güçlü katkı sağlıyor."
  r.status = :completed
end

User.find_each do |user|
  Notification.find_or_create_by!(user: user, title: "PeopleHub aktif!", created_at: 1.day.ago) do |n|
    n.body = "Yeni İK platformuna hoş geldiniz."
    n.read = user.email_address != "calisan@sirket.com"
  end
end

AuditLog.record!(user: User.find_by(email_address: "ik@sirket.com"), action: "seed.completed", metadata: { message: "Genişletilmiş demo veriler yüklendi" })

puts ""
puts "✅ #{User.count} kullanıcı, #{Employee.count} çalışan yüklendi!"
puts "🔑 Şifre (hepsi): sifre123"
puts ""
puts "Örnek hesaplar:"
puts "  İK:        ik@sirket.com"
puts "  Yönetici:  yonetici@sirket.com"
puts "  Çalışan:   calisan@sirket.com"
puts "  (+ #{User.where(role: :employee).count} çalışan hesabı daha)"
