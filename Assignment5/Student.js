function Student(id,name,email,course,marks,city,isActive){
    this.id=id;
    this.name = name;
    this.email = email;
    this.course = course;
    this.marks = marks;
    this.city= city;
    this.isActive = isActive;
}

const s1 = new Student(1, "Rahul Patil", "rahul@gmial.com","MERN Stack", 85, "Pune", true)
const s2 = new Student(2, "Priya Sharma", "priya@gmial.com","Java", 92, "Mumbai", true)
const s3 = new Student(3, "Amit Deshmukh", "amit@gmial.com","Pthon", 68, "Pune", false)
const s4 = new Student(4, "Sneha Joshi", "sneha@gmial.com","MERN Stack", 75, "Nashik", true)
const s5 = new Student(5, "Rohan Shinde", "rohan@gmial.com","Java", 55, "Mumbai", true)
const s6 = new Student(6, "Neha Pawar", "neha@gmial.com","Python", 88, "Pune", true)

const StudentArray = [s1,s2,s3,s4,s5,s6]
console.log("Display all students:")
console.log(StudentArray)

const StudentArr1 = StudentArray.map(({ name, email ,course}) => `${name},${email},${course}`)
console.log("Display only the name, email and course of each student using the map() method:")
console.log(StudentArr1)

const StudentArr2 =StudentArray.filter(({course}) => `${course}` == "MERN Stack")
console.log("Display all students enrolled in the MERN Stack course using the filter() method:")
console.log(StudentArr2)

const StudentArr3 = StudentArray.filter(({marks}) => `${marks}` > 75)
console.log("Display all students who have scored more than 75 marks using the filter() method:")
console.log(StudentArr3)

const StudentArr4 = StudentArray.find(({id}) => id == 3)
console.log("Find the student whose ID is 3 using the find() method:")
console.log(StudentArr4)

const StudentArr5 = StudentArray.sort((a, b) => b.marks - a.marks)
console.log("Sort students by their marks in descending order using the sort() method:")
console.log(StudentArr5)

const StudentArr6 = StudentArray.map(s=> s.name.toUpperCase() )
console.log("Display the names of all students in uppercase using the map() method:")
console.log(StudentArr6)