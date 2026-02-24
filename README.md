# JSON ↔ Dart Object Conversion

A simple guide demonstrating how to convert **JSON data** into Dart objects and **Dart objects back into JSON**.  
This workflow is essential for working with APIs or structured data in Dart and Flutter projects.

---

## 1️⃣ JSON → Dart Object

**Purpose:**  
Convert a JSON string into a Dart object to use type-safe properties and methods.

### Process Overview:

1. **Receive JSON String**  
   - Usually received from an API as a JSON-formatted string.

2. **Decode JSON**  
   - Use Dart’s `jsonDecode()` to convert the string into a `Map<String, dynamic>`.  
   - This allows Dart to access key-value pairs.

3. **Factory Constructor**  
   - A Dart class (e.g., `User`) implements a factory constructor `fromJson(Map)` to create an object from the Map.

4. **Use Object Properties**  
   - Access fields like `user.name`, `user.age`, `user.height` safely in Dart.

**Key Points:**  
- JSON keys map directly to Dart object properties.  
- Ensures proper type conversion (e.g., int → double).  
- Allows structured and type-safe data manipulation.

---

## 2️⃣ Dart Object → JSON

**Purpose:**  
Convert a Dart object back into a JSON string for API requests, storage, or data sharing.

### Process Overview:

1. **Define `toJson()` Method**  
   - Each Dart class defines a method returning a `Map<String, dynamic>` representation of the object.

2. **Convert Map to JSON String**  
   - Use Dart’s `jsonEncode()` to transform the Map into a JSON string.

3. **Output or Transmit JSON**  
   - The resulting JSON string can be stored, sent to a server, or logged.

**Key Points:**  
- Object properties are serialized into JSON key-value pairs.  
- Enables round-trip conversion: JSON → Dart object → JSON.  
- Works for single objects and lists of objects.

---

## 🔹 Overall Workflow

```text
JSON String (from API/file)
        ↓
   jsonDecode() → Map<String, dynamic>
        ↓
Factory Constructor → Dart Object
        ↓
   Use Object in App
        ↓
     toJson() → Map
        ↓
   jsonEncode() → JSON String
