let math = Subject(name:"Math" , teacherName:"Mr. Smith" , level: SubjectLevel.intermediate)
let spanish = Subject(name: "Spanish", teacherName: "Ms. Rodriguez", level: .basic)
let science = Subject(name: "Science", teacherName: "Mr. Johnson", level: .intermediate)
let english = Subject(name: "English", teacherName: "Ms. Williams", level: .basic)

let student = Student(name: "John", age: 26, email: "some@email.com", subjects: [], scores: [])
let advancedStudent = AdvancedStudent(name: "Maria", age: 24, email: "someother@email.com", subjects: [], scores: [], extraPoints: 10)
let student3 = Student(name: "Pablo", age: 22, email: "someemail@email.com", subjects: [], scores: [])
let student4 = Student(name: "Laura", age: 21, email: "someemail2@email.com", subjects: [], scores: [])
let student5 = Student(name: "Sofia", age: 20, email: "someemail3@email.com", subjects: [], scores: [])

let service = StudentsManager(students: [], maxStudents: 4)
do {
    try service.insertStudent(student)
    try service.insertStudent(advancedStudent)
    try service.insertStudent(student3)
    try service.insertStudent(student4)
    try service.insertStudent(student5)

    try service.asignSubjectToStudent(subject: math, score: 80, student: student)
    try service.asignSubjectToStudent(subject: spanish, score: 90, student: student)
    try service.asignSubjectToStudent(subject: science, score: 60, student: student)

    try service.asignSubjectToStudent(subject: science, score: 70, student: advancedStudent)
    try service.asignSubjectToStudent(subject: english, score: 85, student: advancedStudent)
    try service.asignSubjectToStudent(subject: math, score: 60, student: advancedStudent)
} catch {
    print(error.localizedDescription)
}

try service.generateStudentsReport()                                                                                                         

let average = service.getAverages()
let subjects = service.getCoursedSubjects()

