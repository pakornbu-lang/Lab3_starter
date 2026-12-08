# Lab L3 · answers.md (TH)

ชื่อ-สกุล: Pakorn
รหัสนักศึกษา: 67110577
ลิงก์ repo: https://github.com/pakornbu-lang/Lab3_starter.git

## Q1 · Requirement → โค้ด

เลือก **AC3** (Student ID: ตัวเลขล้วนและความยาว 7–10 หลัก):

- **บรรทัดใน `lib/validators.dart` ที่ทำให้ผ่าน:** ใน `validateStudentId` บรรทัดที่ตรวจตัวเลขล้วนคือ `if (!_digits.hasMatch(text)) return 'Digits only';` และบรรทัดที่ตรวจความยาว 7–10 หลักคือ `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';` (อ้างอิง regex `_digits = RegExp(r'^\d+$')`)
- **test ที่ตรวจ AC3:** ใน `test/validators_test.dart` คือ `AC3: student ID with a letter is Digits only` และ `AC3: 6 and 11 digits are rejected, 7 and 10 are OK` ส่วนใน `test/register_page_test.dart` คือ `AC3: student ID errors` และตรงกับแถว `AC3` ในตารางทดสอบ
- **หาก requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี”:** แก้เงื่อนไขความยาวใน `validateStudentId` จาก `if (text.length < 7 || text.length > 10)` เป็น `if (text.length != 8)` และแก้ข้อความแจ้งเตือนจาก `'Must be 7–10 digits'` เป็น `'Must be 8 digits'` (รวมถึงอัปเดตเคสทดสอบความยาวให้ตรงตามเกณฑ์ใหม่)

## Q2 · Event flow

- **ลำดับการทำงานตั้งแต่กด Register จนเห็น SnackBar:**
  1. กดปุ่ม `FilledButton` (`Register`) ซึ่งเรียกฟังก์ชัน `_register()`
  2. เรียก `_formKey.currentState!.validate()` เพื่อรัน validator ของทั้ง 4 ช่อง (`validateName`, `validateStudentId`, `validateEmail`, `validateYear`)
  3. เมื่อทุกช่องผ่าน (`validate()` คืนค่า `true`) จึงอ่านค่า `name` และ `id` ด้วย `.trim()`
  4. เรียก `setState(() => _count++)` เพื่อเพิ่มค่า `_count` และสั่ง rebuild widget ให้แสดง `Registered: $_count` ใหม่
  5. เรียก `ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registered: $name ($id)')))` เพื่อแสดง SnackBar
  6. เรียก `.clear()` กับ controller ทั้ง 4 ตัว (`_name`, `_id`, `_email`, `_year`) เพื่อล้างข้อมูลในช่องกรอก
- **ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง:** เพราะ `_count` เป็น state ของ `_RegisterPageState` ที่ผูกกับ widget `Text('Registered: $_count')` การเปลี่ยนค่าใน `setState` จะแจ้ง Flutter ให้ rebuild หน้าจอเพื่ออัปเดตตัวเลขบน UI ส่วน `showSnackBar` เป็นการสั่งให้ `ScaffoldMessenger` แสดง overlay ของ SnackBar ผ่าน context โดยตรง ไม่ได้ขึ้นกับการ rebuild ของตัวเลข `_count` ใน state ของหน้านี้

## Q3 · ลำดับการตรวจและค่าขอบ

- **ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้:**
  1. ตรวจ **ว่าง** (`isEmpty`) ก่อน เพื่อให้ผู้ใช้เห็น `'Required'` ชัดเจนเมื่อยังไม่กรอก แทนที่จะขึ้น error ด้านรูปแบบ
  2. ตรวจ **ตัวเลข** (`!_digits.hasMatch(text)`) ก่อนตรวจความยาว เพราะถ้ามีตัวอักษรหรือเครื่องหมายปะปน (เช่น `66a2345` หรือ `-661234`) ควรแจ้ง `'Digits only'` ก่อนที่จะไปนับจำนวนหลักหรือตีความรูปแบบตัวเลข
  3. ตรวจ **ความยาว** (`text.length < 7 || text.length > 10`) เป็นลำดับถัดไปเมื่อมั่นใจแล้วว่าข้อความไม่ว่างและเป็นตัวเลขทั้งหมดแล้ว
- **ค่าขอบที่เลือกและเหตุผล:**
  - **Year (ช่วง 1–8):** เลือก `0` และ `1` (หรือ `8` และ `9`) โดย `1` และ `8` เป็นขอบล่างและขอบบนที่ถูกต้องตามเงื่อนไข (`Must be 1–8`) ส่วน `0` และ `9` เป็นค่าขอบนอกช่วงที่ต้องถูกปฏิเสธและคืน `'Must be 1–8'`
  - **Student ID (ความยาว 7–10 หลัก):** เลือก `661234` (6 หลัก) และ `6612345` (7 หลัก) (หรือ `6612345678` 10 หลัก และ `66123456789` 11 หลัก) เพื่อทดสอบรอยต่อระหว่างจำนวนหลักที่ไม่ผ่านเกณฑ์กับจำนวนหลักที่ผ่านเกณฑ์พอดี

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ           | ผลที่คาดหวัง                         | ผลจริง                                                                      |
| ------ | ---------------------------- | ------------------------------------ | --------------------------------------------------------------------------- |
| AC1    | ทุกช่องว่าง กด Register      | “Required” 4 ช่อง ไม่มี SnackBar     | ผ่าน — ขึ้น “Required” ทั้ง 4 ช่อง ไม่มี SnackBar และ count ยังเป็น 0       |
| AC2    | Name “ Nok ” ช่องอื่นถูก     | SnackBar “Registered: Nok (6612345)” | ผ่าน — แสดง SnackBar “Registered: Nok (6612345)” (ตัดช่องว่างหน้า-หลังแล้ว) |
| AC3    | Student ID “66a2345”         | “Digits only”                        | ผ่าน — แสดง “Digits only”                                                   |
| AC3    | Student ID “661234” (6 หลัก) | “Must be 7–10 digits”                | ผ่าน — แสดง “Must be 7–10 digits”                                           |
| AC4    | Email “nok@mail”             | “Invalid email”                      | ผ่าน — แสดง “Invalid email”                                                 |
| AC5    | Year 0 แล้ว 9                | “Must be 1–8” ทั้งสองค่า             | ผ่าน — แสดง “Must be 1–8” ทั้งสองค่า                                        |
| AC5    | Year 1 แล้ว 8                | ผ่าน ไม่มี error                     | ผ่าน — ผ่านทั้งสองค่า ไม่มี error                                           |
| AC6    | กรอกถูกทุกช่อง กด Register   | SnackBar ช่องว่างหมด “Registered: 1” | ผ่าน — แสดง SnackBar ล้างทั้ง 4 ช่อง และเพิ่มตัวนับเป็น Registered: 1       |

## การใช้ AI

ใช้ AI (Gemini) ช่วยเขียนและตรวจสอบโค้ด validator และฟอร์ม ตรวจแก้ error ตอนรันทดสอบ/บิลด์ และช่วยสรุปคำตอบของแบบฝึกหัด

---

# Lab L3 · answers.md (EN)

Name: Pakorn
Student ID: 67110577
Repo link: https://github.com/pakornbu-lang/Lab3_starter.git

## Q1 · Requirement → code

Pick **AC3** (Student ID: digits only and 7–10 digits long):

- **Line in `lib/validators.dart`:** In `validateStudentId`, `if (!_digits.hasMatch(text)) return 'Digits only';` checks digits only (`_digits = RegExp(r'^\d+$')`), and `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';` checks the 7–10 digit length.
- **Test checking AC3:** In `test/validators_test.dart`, `AC3: student ID with a letter is Digits only` and `AC3: 6 and 11 digits are rejected, 7 and 10 are OK`; in `test/register_page_test.dart`, `AC3: student ID errors` (corresponding to the `AC3` rows in the test table).
- **If the requirement became “exactly 8 digits”:** Change the length check in `validateStudentId` from `if (text.length < 7 || text.length > 10)` to `if (text.length != 8)`, update the message to `'Must be 8 digits'`, and update the length boundary tests accordingly.

## Q2 · Event flow

- **Order from tapping Register to seeing the SnackBar:**
  1. Tapping `FilledButton` (`Register`) calls `_register()`.
  2. `_formKey.currentState!.validate()` runs validators on all four fields (`validateName`, `validateStudentId`, `validateEmail`, `validateYear`).
  3. Once valid (`validate()` returns `true`), `name` and `id` are read with `.trim()`.
  4. `setState(() => _count++)` increments `_count` and triggers a rebuild so `Registered: $_count` updates.
  5. `ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registered: $name ($id)')))` displays the SnackBar.
  6. `.clear()` is called on all four controllers (`_name`, `_id`, `_email`, `_year`) to clear the inputs.
- **Why `_count++` needs `setState`, while `showSnackBar` does not:** `_count` is component state rendered by `Text('Registered: $_count')`, so `setState` is required to schedule a widget rebuild with the updated count. `showSnackBar` delegates to `ScaffoldMessenger` via `context` to present a transient banner rather than updating a state field inside `_RegisterPageState`.

## Q3 · Order of checks and boundaries

- **Why `validateStudentId` checks empty → digits → length in this order:**
  1. Empty (`isEmpty`) is checked first so blank input immediately reports `'Required'` rather than a format error.
  2. Digits (`!_digits.hasMatch(text)`) is checked before length so non-digit characters (such as `66a2345` or `-661234`) report `'Digits only'` first.
  3. Length (`text.length < 7 || text.length > 10`) is checked next once the string is known to be non-empty and made only of digits.
- **Boundary values tested and why:**
  - **Year (1–8):** `0` and `1` (and `8` and `9`) — `1` and `8` test the valid lower and upper bounds, while `0` and `9` test just outside the allowed range (`Must be 1–8`).
  - **Student ID (7–10 digits):** `661234` (6 digits) and `6612345` (7 digits) (and `6612345678` 10 digits vs `66123456789` 11 digits) — they sit right on the boundary between invalid length and valid 7–10 digit length.

## Test table

| Type | Input or action                | Expected                                | Actual                                                                         |
| ---- | ------------------------------ | --------------------------------------- | ------------------------------------------------------------------------------ |
| AC1  | all fields empty, tap Register | “Required” ×4, no SnackBar              | Pass — “Required” shown on all 4 fields, no SnackBar, count stays 0            |
| AC2  | Name “ Nok ”, the rest valid   | SnackBar “Registered: Nok (6612345)”    | Pass — SnackBar shows “Registered: Nok (6612345)” with trimmed name            |
| AC3  | Student ID “66a2345”           | “Digits only”                           | Pass — shows “Digits only”                                                     |
| AC3  | Student ID “661234” (6 digits) | “Must be 7–10 digits”                   | Pass — shows “Must be 7–10 digits”                                             |
| AC4  | Email “nok@mail”               | “Invalid email”                         | Pass — shows “Invalid email”                                                   |
| AC5  | Year 0, then 9                 | “Must be 1–8” for both                  | Pass — shows “Must be 1–8” for both 0 and 9                                    |
| AC5  | Year 1, then 8                 | accepted, no error                      | Pass — both 1 and 8 accepted with no error                                     |
| AC6  | all fields valid, tap Register | SnackBar, fields empty, “Registered: 1” | Pass — SnackBar shown, all 4 fields cleared, count increments to Registered: 1 |

## AI use

Used AI (Gemini) to help
