# Tutoring Business Database

A database design for a tutoring business similar to Kaplan, built two ways to compare approaches: a relational database in **SQL** and a document database in **MongoDB**. Created as the final project for my Database Management course at Delta College.

## What it does

The database tracks families, students, tutors, session scheduling, attendance, and tutor performance. It can answer questions like:

- Which students are scheduled with which tutors, and when?
- What is each tutor's average student review?
- How many students are on each membership tier?
- When did a student check in and out of a session?

## Design

- **ER diagram:** [`erd/FinalProject_ERDiagram.pdf`](erd/FinalProject_ERDiagram.pdf)
- **Schema diagram:** [`schema/Final_Project_Schema_Diagram.pdf`](schema/Final_Project_Schema_Diagram.pdf)

### SQL version (8 tables)

| Table | Purpose |
|---|---|
| `Memberships` | Membership tier, number of sessions allowed, and price for each family |
| `Parents` | Parent/guardian contact information |
| `Students` | Student name, birthdate, and grade level (linked to a parent) |
| `Staff` | All employees: tutors, receptionist, manager |
| `Tutors` | Tutors' grade levels taught and subjects (a subset of `Staff`) |
| `Schedules` | Appointments connecting a student, a tutor, a subject, a date, and a time slot |
| `Attendance` | Check-in and check-out times for each scheduled session |
| `Performance` | A 1-5 review for each session |

Key relationships:

- A membership belongs to one parent (1:1), and a parent can have many students (1:M).
- A student can have many scheduled sessions, and a tutor can be scheduled for many sessions (1:M each).
- Each scheduled session has attendance and performance records.
- Every tutor is also a staff member, so `Tutors.Staff_id` references `Staff.Staff_id`.
- A session's subject must be one the scheduled tutor teaches: `Schedules (Staff_id, Subject)` references `Tutors (Staff_id, Subjects)`.

### MongoDB version (3 collections)

| Collection | What it holds |
|---|---|
| `parents` | Parent contact information, with the family's **membership embedded** as a sub-document |
| `students` | Student information, with all of the student's **appointments embedded**; each appointment contains its tutor (id and name), attendance, and performance rating |
| `staff` | All employees; tutors also have `subjects` and `grade_levels_taught` arrays (these are empty for non-tutors) |

The eight SQL tables became three collections. Data that is always read together (a membership with its parent, or an appointment with its attendance and review) is nested in one document, which avoids joins. The tradeoff is some duplication, such as the tutor's name stored inside each appointment.

## Why two databases?

I built this project in both MySQL and MongoDB to compare how each handles
the same data. In MySQL, the relational model required more structure:
event tables like Attendance needed their own primary key (att_id) even though
they only link existing student and appointment IDs, and normalization split
the data into eight tables. Retrieving a student's full profile meant joining
several tables to pull together their schedule, tutor, attendance, and
performance data. In MongoDB, I could nest that information inside each
student document, which removed the need for IDs like att_id and reduced the
design to three collections (parents, students, and staff).

The tradeoff is that MongoDB duplicates some data, such as the tutor's name
stored inside each appointment, and it doesn't enforce rules for me. For
example, MySQL rejects a session whose subject doesn't match the tutor's
subject, but MongoDB would accept it unless I checked in application code.
I'd use SQL when data integrity matters most, and MongoDB when records are
usually read together as a whole.

## How to run

**SQL**

1. Run `sql/create_tables.sql` to create the tables.
2. Run `sql/insert_sample_data.sql` to load the sample data. The scripts must run in this order because of the foreign keys.

**MongoDB**

1. Create a database named `Tutoring`.
2. Import each file in `mongodb/` into the collection of the same name, either with MongoDB Compass (Add Data, then Import JSON file) or from the command line:

```
mongoimport --db Tutoring --collection parents --file mongodb/Tutoring.parents.json --jsonArray
mongoimport --db Tutoring --collection students --file mongodb/Tutoring.students.json --jsonArray
mongoimport --db Tutoring --collection staff --file mongodb/Tutoring.staff.json --jsonArray
```

## Sample queries

Each student's scheduled sessions with their tutor:

```sql
SELECT s.name AS student, t.name AS tutor, sc.Subject, sc.appt_date, sc.time_slot
FROM Schedules sc
JOIN Students s ON sc.s_id = s.s_id
JOIN Tutors t ON sc.Staff_id = t.Staff_id
ORDER BY sc.appt_date, sc.time_slot;
```

Average review for each tutor:

```sql
SELECT t.name, ROUND(AVG(p.review), 2) AS avg_review, COUNT(*) AS reviews
FROM Performance p
JOIN Schedules sc ON p.app_id = sc.app_id
JOIN Tutors t ON sc.Staff_id = t.Staff_id
GROUP BY t.Staff_id, t.name
ORDER BY avg_review DESC;
```

Number of students on each membership tier:

```sql
SELECT m.tier_name, COUNT(s.s_id) AS students
FROM Memberships m
JOIN Parents p ON m.p_id = p.p_id
JOIN Students s ON s.p_id = p.p_id
GROUP BY m.tier_name;
```

Equivalent queries in MongoDB:

```javascript
// Students who have a session with a given tutor
db.students.find({ "appointments.tutor.staff_id": 201 }, { name: 1, grade_level: 1, _id: 0 })

// Average review for each tutor
db.students.aggregate([
  { $unwind: "$appointments" },
  { $group: {
      _id: "$appointments.tutor.name",
      avg_rating: { $avg: "$appointments.performance.rating" },
      reviews: { $sum: 1 } } },
  { $sort: { avg_rating: -1 } }
])

// Number of families on each membership tier
db.parents.aggregate([
  { $group: { _id: "$membership.tier_name", families: { $sum: 1 } } }
])
```

## Tools used

PHPMyAdmin, MongoDB, Draw.io

## Notes and future improvements

- All data is made up for learning purposes.
- Add an application layer so a user could run these queries through a simple app.
- Move subjects into their own table so a tutor could teach more than one subject (right now each tutor has one).
- Protect sensitive staff data (such as government ID numbers) with encryption or by not storing it in the database. The MongoDB version leaves this field out.
