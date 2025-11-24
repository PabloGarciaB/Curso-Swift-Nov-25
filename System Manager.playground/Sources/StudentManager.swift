//
//  StudentManager.swift
//  
//
//  Created by Pablo Garcia Bravo on 07/11/25.
//

import Foundation

public protocol Manageable {
    func insertStudent(_ student: Student?) throws
    func asignSubjectToStudent(subject: Subject, score: Double, student: Student?) throws
    func generateStudentsReport() throws
    func getApprovedStudents() -> [Student]
    func getReprovedStudents() -> [Student]
    func getAverages() -> [Double]
    func getTotalAverages() -> Double
    func getCoursedSubjects() -> Set<Subject>
}

public class StudentsManager: Manageable {
    var students: [Student]
    let maxStudents: Int
    
    public init(students: [Student], maxStudents: Int) {
        self.students = students
        self.maxStudents = maxStudents
    }
    
    public func insertStudent(_ student: Student?) throws {
        guard let student else {
            throw ManagerError.studentNotAddedError
        }
        if(students.count < maxStudents){
            students.append(student)
        }else {
            throw ManagerError.maxStudentsReachedError(max: maxStudents)
        }
    }
    
    public func asignSubjectToStudent(subject: Subject, score: Double, student: Student?) throws {
        if let student {
            for s in students {
                if student.email.elementsEqual(s.email){
                    s.assignSubject(subject: subject, score: score)
                }
            }
        } else {
            throw ManagerError.subjectNotAssignedError
        }
    }
    
    public func generateStudentsReport() throws {
        if students.isEmpty {
            throw ManagerError.reportNotFoundError
        }else
            {
            for s in students {
                print(s.describe())
            }
        }

    }
    
    public func getApprovedStudents() -> [Student] {
        return students.filter { student in
            return student.isApproved()
        }
    }
    
    public func getReprovedStudents() -> [Student] {
        return students.filter { student in
            !student.isApproved()
        }
    }
    //map
    public func getAverages() -> [Double] {
        return students.map { student in
            return student.getAverageScore()
        }
    }
    
    public func getTotalAverages() -> Double {
        let averages = getAverages()
        let sum = averages.reduce(0.0, +)
        return sum / Double(averages.count)
    }
    
    public func getCoursedSubjects() -> Set<Subject> {
        return students.reduce(into: Set<Subject>()){result, students in
            for subject in students.subjects {
                result.insert(subject)
            }
        }
    }
    
    
}
