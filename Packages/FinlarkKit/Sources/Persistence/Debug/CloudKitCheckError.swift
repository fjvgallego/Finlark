#if DEBUG
    enum CloudKitCheckError {
        case sampleValuesUnavailable
    }

    extension CloudKitCheckError: Error {}
#endif
