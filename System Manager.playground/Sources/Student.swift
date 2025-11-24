//
//  Student.swift
//  
//
//  Created by Pablo Garcia Bravo on 07/11/25.
//

import Foundation

public class Student: Describable {
    let name: String
    let age: Int
    let email: String
    var subjects: [Subject]
    var scores: [Double]
    
    public init(name: String, age: Int, email: String, subjects: [Subject], scores: [Double]) {
        self.name = name
        self.age = age
        self.email = email
        self.subjects = subjects
        self.scores = scores
    }
    
    public func describe() -> String {
        var desc = """
        -------------
        Student:
        Name: \(name)
        Age: \(age)
        Email: \(email)
        Subjects: 
        """
        for subject in subjects {
            desc += "- \(subject.describe())\n"
        }
        desc += "-------------\n"
        return desc
    }
    
    public func assignSubject(subject: Subject, score: Double) {
        self.subjects.append(subject)
        self.scores.append(score)
    }
    
    public func isApproved() -> Bool {
        var approvedCount: Int = 0
        for i in 0..<scores.count {
            let subject = subjects[i]
            let score = scores[i]
            
            if subject.isPassed(score: score) {
                approvedCount += 1
            }
        }
        
        let percentage = (Double(approvedCount) / Double(subjects.count)) * 100
        
        return percentage > 60
        
    }
    
    public func getAverageScore() -> Double {
        var sum: Double = 0
        
        for score in scores {
            sum += score
        }
        
        return sum / Double(scores.count)
        
    }
    
    
}
