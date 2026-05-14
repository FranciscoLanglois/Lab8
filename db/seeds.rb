# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Owner.destroy_all
Pet.destroy_all
Vet.destroy_all
Appointment.destroy_all
Treatment.destroy_all
User.destroy_all

user1 = User.create!(email: "juan.lopez@test.com", password: "0000", password_confirmation: "0000", first_name: "Juan", last_name: "López", role: 0)
user2 = User.create!(email: "pedro.perez@test.com", password: "1111", password_confirmation: "1111", first_name: "Pedro", last_name: "Pérez", role: 1)
user3 = User.create!(email: "maria.gomez@test.com", password: "2222", password_confirmation: "2222", first_name: "María", last_name: "Gómez", role: 2)

owner1 = Owner.create!(first_name: "Juan", last_name: "Pérez", email: "juan@test.com", phone: "123", address: "Calle 1")
owner2 = Owner.create!(first_name: "María", last_name: "López", email: "maria@test.com", phone: "456", address: "Calle 2")
owner3 = Owner.create!(first_name: "Pedro", last_name: "Gómez", email: "pedro@test.com", phone: "789", address: "Calle 3")

pet1 = owner1.pets.create!(name: "Firulais", species: "dog", breed: "Labrador", date_of_birth: "2020-01-01", weight: 25)
pet2 = owner1.pets.create!(name: "Michi", species: "cat", breed: "Siames", date_of_birth: "2021-01-01", weight: 5)
pet3 = owner2.pets.create!(name: "Bunny", species: "rabbit", breed: "Mini Lop", date_of_birth: "2022-01-01", weight: 2)
pet4 = owner3.pets.create!(name: "Rocky", species: "dog", breed: "Bulldog", date_of_birth: "2019-01-01", weight: 20)
pet5 = owner2.pets.create!(name: "Luna", species: "cat", breed: "Persa", date_of_birth: "2020-01-01", weight: 4)

vet1 = Vet.create!(first_name: "Ana", last_name: "Martínez", email: "ana@vet.com", phone: "111", specialization: "General")
vet2 = Vet.create!(first_name: "Luis", last_name: "Rojas", email: "luis@vet.com", phone: "222", specialization: "Surgery")

appointment1 = Appointment.create!(pet: pet1, vet: vet1, date: Time.now, reason: "Checkup", status: "scheduled")
appointment2 = Appointment.create!(pet: pet2, vet: vet1, date: Time.now, reason: "Vaccination", status: "in_progress")
appointmet3 = Appointment.create!(pet: pet3, vet: vet2, date: Time.now, reason: "Injury", status: "completed")
appointment4 = Appointment.create!(pet: pet4, vet: vet2, date: Time.now, reason: "Surgery", status: "completed")
appoinment5 = Appointment.create!(pet: pet5, vet: vet1, date: Time.now, reason: "Skin issue", status: "cancelled")

treatment1 = Treatment.create!(
  appointment: appt2,
  name: "Vaccine",
  medication: "Rabies",
  dosage: "1 dose",
  administered_at: Time.now
)
treatment1.update!(
  notes: "<h3>Vaccination Procedure</h3>
          <p>Administered <strong>rabies vaccine</strong> following standard protocol.</p>
          <h4>Steps performed:</h4>
          <ul>
            <li>Physical examination before vaccination</li>
            <li>Temperature check: <strong>38.5°C (101.3°F)</strong> - normal</li>
            <li>Subcutaneous injection in cervical region</li>
            <li>15-minute observation period post-vaccination</li>
          </ul>
          <p><strong>Status:</strong> <em>OK</em> - No adverse reactions observed.</p>
          <p><em>Next dose scheduled in 1 year.</em></p>"
)

treatment2 = Treatment.create!(
  appointment: appt3,
  name: "Pain Relief",
  medication: "Ibuprofen",
  dosage: "50mg",
  administered_at: Time.now
)
treatment2.update!(
  notes: "<h3>Pain Management Protocol</h3>
          <p>Patient presented with <strong>moderate pain</strong> (scale 5/10) in affected area.</p>
          <h4>Treatment administered:</h4>
          <ul>
            <li>Ibuprofen <strong>50mg</strong> oral suspension</li>
            <li>Applied with food to prevent gastric irritation</li>
          </ul>
          <h4>Monitoring instructions:</h4>
          <ul>
            <li>Reassess pain level in <strong>2 hours</strong></li>
            <li><strong>Monitor</strong> for any signs of discomfort or adverse reaction</li>
            <li>Watch for: gastrointestinal issues, drowsiness, or unusual behavior</li>
          </ul>
          <p><strong>Status:</strong> <em>Under monitoring</em></p>"
)

treatment3 = Treatment.create!(
  appointment: appt4,
  name: "Surgery",
  medication: "Anesthesia",
  dosage: "Standard",
  administered_at: Time.now
)
treatment3.update!(
  notes: "<h3>Surgical Procedure Report</h3>
          <p><strong>Procedure:</strong> Routine ovariohysterectomy (spay)</p>
          <h4>Pre-operative:</h4>
          <ul>
            <li><strong>12-hour fast</strong> completed before procedure</li>
            <li>Pre-anesthetic blood work: <em>within normal limits</em></li>
            <li>Pre-medication: Acepromazine <strong>0.05 mg/kg</strong></li>
          </ul>
          <h4>Intra-operative:</h4>
          <ul>
            <li>Anesthesia induced with Propofol (<strong>4 mg/kg</strong>)</li>
            <li>Maintained with Isoflurane at <strong>1.5%</strong></li>
            <li>Vital signs monitored throughout procedure</li>
            <li>Surgery duration: <strong>45 minutes</strong></li>
            <li>No complications during procedure</li>
          </ul>
          <h4>Post-operative:</h4>
          <ul>
            <li>Analgesic: <strong>Meloxicam</strong> for pain management</li>
            <li>Prophylactic antibiotics administered</li>
            <li>Recovery period: <strong>uneventful</strong></li>
          </ul>
          <p><strong>Status:</strong> <em>Done</em> - Patient recovering well in post-op area.</p>
          <p><em>Follow-up appointment scheduled for suture removal in 10-14 days.</em></p>"
)

treatment4 = Treatment.create!(
  appointment: appt3,
  name: "Bandage",
  medication: "None",
  dosage: "-",
  administered_at: Time.now
)
treatment4.update!(
  notes: "<h3>Wound Dressing Application</h3>
          <p>Applied new bandage to <strong>right hind leg wound</strong> (3cm laceration).</p>
          <h4>Bandage layers:</h4>
          <ol>
            <li><strong>Primary layer:</strong> Non-adherent sterile pad directly on wound</li>
            <li><strong>Secondary layer:</strong> Absorbent cotton padding</li>
            <li><strong>Tertiary layer:</strong> Elastic gauze for compression</li>
            <li><strong>Outer layer:</strong> Adhesive elastic bandage (vet wrap)</li>
          </ol>
          <h4>Instructions for owner:</h4>
          <ul>
            <li>Keep bandage <strong>clean and dry</strong></li>
            <li>Check toe color and temperature to ensure proper circulation</li>
            <li>Prevent pet from <strong>licking or chewing</strong> the bandage</li>
            <li>Return immediately if bandage becomes <strong>wet, loose, or soiled</strong></li>
          </ul>
          <p><strong>Status:</strong> <em>Applied</em> - Bandage secure and patient comfortable.</p>
          <p><em>Next bandage change scheduled in 48 hours.</em></p>"
)

treatment5 = Treatment.create!(
  appointment: appt2,
  name: "Follow-up",
  medication: "None",
  dosage: "-",
  administered_at: Time.now
)
treatment5.update!(
  notes: "<h3>Follow-up Consultation</h3>
          <p>Patient showing <strong>significant improvement</strong> since last visit.</p>
          <h4>Current status:</h4>
          <ul>
            <li>Vital signs: <em>stable and within normal ranges</em></li>
            <li>Wound: <strong>70% healed</strong> with good granulation tissue</li>
            <li>No signs of infection or complications</li>
            <li>Owner reports <strong>good compliance</strong> with treatment plan</li>
          </ul>
          <h4>Recommendations:</h4>
          <ul>
            <li>Continue current treatment for another week</li>
            <li>Schedule <strong>final check</strong> in 2 weeks</li>
            <li>Contact clinic immediately if any concerns arise</li>
          </ul>
          <p><strong>Status:</strong> <em>Check later</em> - Progress satisfactory, continue monitoring.</p>"
)


images_path = Rails.root.join("db/seeds/pets")
images_path
{
  pet1 => "Pet1.jpg",
  pet2 => "Pet2.jpg",
  pet3 => "Pet3.jpg",
  pet4 => "Pet4.jpg",
  pet5 => "Pet5.jpg"
}.each do |pet, filename|
  photo_path = images_path.join(filename)
    pet.photo.attach(
      io: File.open(photo_path),
      filename: filename,
      content_type: "image/jpeg"
    )
end