module MyModule::SymptomChecker {

    use aptos_framework::signer;

    /// Struct representing a user's symptom record.
    struct SymptomRecord has key, store {
        symptom: vector<u8>,   // Symptom description (as bytes)
        diagnosis: vector<u8>, // Diagnosis result
    }

    /// Function for a user to create their symptom record.
    public fun create_record(user: &signer, symptom: vector<u8>) {
        let record = SymptomRecord {
            symptom,
            diagnosis: b"",   // initially empty
        };
        move_to(user, record);
    }

    /// Function to update the record with a diagnosis (like AI suggestion).
    public fun check_symptom(doctor: &signer, user_addr: address, diagnosis: vector<u8>) acquires SymptomRecord {
        let record = borrow_global_mut<SymptomRecord>(user_addr);
        record.diagnosis = diagnosis;
    }
}
