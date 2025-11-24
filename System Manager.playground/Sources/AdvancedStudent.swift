//
//  AdvancedStudent.swift
//  
//
//  Created by Pablo Garcia Bravo on 07/11/25.
//

import Foundation

public class AdvancedStudent: Student {
    let extraPoints: Double
    
    public init(name: String, age: Int, email: String, subjects: [Subject], scores: [Double], extraPoints: Double) {
        self.extraPoints = extraPoints
        //Calling the constructor from the parent class
        super.init(name: name, age: age, email: email, subjects: subjects, scores: scores)
    }
    
    public override func describe() -> String {
        var desc = """
        -------------
        Advanced student:
        Name: \(name)
        Age: \(age)
        Email: \(email)
        Extra points: \(extraPoints)
        Subjects: 

        """
        for subject in subjects {
            desc += "- \(subject.describe())\n"
        }
        desc += "\n-------------"
        return desc
    }
}
