//
//  ManagerError.swift
//  
//
//  Created by Pablo Garcia Bravo on 07/11/25.
//

import Foundation

public enum ManagerError: Error, LocalizedError {
    case studentNotAddedError
    case subjectNotAssignedError
    case reportNotFoundError
    case maxStudentsReachedError(max: Int)
    
    public var errorDescription: String? {
        switch self {
        case .studentNotAddedError:
            return "Student not added"
        case .subjectNotAssignedError:
            return "Subject not assigned"
        case .reportNotFoundError:
            return "Report not found, there's no students added"
        case .maxStudentsReachedError(let max):
            return "Max students reached (\(max))"
        }
    }
}
