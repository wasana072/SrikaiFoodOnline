# แผนการพัฒนาซอฟต์แวร์ตามแนวทาง Scrum (Sprint Plan)
## โครงการ: SrikaiFoodOnline
[ทฤษฎี Scrum](https://wasana072.github.io/software-process-models/module4.html)
---

## 1. ภาพรวมการบริหารจัดการแบบ Scrum
* **ระยะเวลาต่อ Sprint (Sprint Length):** 2 สัปดาห์ (10 วันทำการ)
* **จำนวน Sprint ทั้งหมดสำหรับ MVP:** 7 Sprints (Sprint 0 - Sprint 6 รวมระยะเวลา 14 สัปดาห์ หรือประมาณ 3.5 เดือน)
* **พิธีกรรมของ Scrum (Scrum Ceremonies):**
  * **Sprint Planning:** วันแรกของ Sprint (2-4 ชั่วโมง) เพื่อเลือก Backlog และแตกงาน
  * **Daily Stand-up:** ทุกวัน วันละ 15 นาที เพื่ออัปเดตงานและแจ้งปัญหา (Blockers)
  * **Sprint Review:** วันสุดท้ายของ Sprint (1-2 ชั่วโมง) เพื่อ Demo งานที่เสร็จแล้วให้ Stakeholders
  * **Sprint Retrospective:** หลัง Sprint Review (1 ชั่วโมง) เพื่อทบทวนและปรับปรุงกระบวนการทำงาน

---

## 2. การแบ่ง Sprints (Sprint Breakdown)

### Sprint 0: Foundation & Architecture Setup (สัปดาห์ที่ 1-2)
**เป้าหมาย (Sprint Goal):** เตรียมความพร้อมด้านโครงสร้างระบบ การออกแบบ UX/UI และสภาพแวดล้อมการพัฒนา
* **User Stories / Tasks:**
  * ออกแบบ Wireframe และ UI Prototype (Figma) สำหรับหน้าหลักทั้งหมด
  * ออกแบบสถาปัตยกรรมระบบ (System Architecture) และฐานข้อมูล (ER Diagram)
  * ตั้งค่า Git Repository, Branching Strategy และ CI/CD Pipeline เบื้องต้น
  * เตรียม Environment (Dev, Staging) และโครงสร้างโปรเจกต์ (Frontend/Backend)

### Sprint 1: User Authentication & Merchant Onboarding (สัปดาห์ที่ 3-4)
**เป้าหมาย (Sprint Goal):** ผู้ใช้งานสามารถสมัครสมาชิก/เข้าสู่ระบบได้ และร้านค้าสามารถจัดการเมนูของตนเองได้
* **User Stories / Tasks:**
  * พัฒนาระบบสมัครสมาชิก เข้าสู่ระบบ และยืนยันตัวตน (FR-01)
  * พัฒนาหน้าจัดการข้อมูลร้านอาหาร (เวลาเปิด-ปิด, ข้อมูลร้าน) (FR-02.1)
  * พัฒนาระบบ CRUD สำหรับเมนูอาหาร หมวดหมู่ และตัวเลือกเสริม (Add-ons) (FR-02.2)
  * พัฒนาระบบ Admin เบื้องต้นสำหรับอนุมัติร้านค้า (FR-07.1)

### Sprint 2: Customer Discovery & Ordering Flow (สัปดาห์ที่ 5-6)
**เป้าหมาย (Sprint Goal):** ลูกค้าสามารถค้นหาร้านอาหาร เลือกเมนูลงตะกร้า และกดสั่งซื้อได้
* **User Stories / Tasks:**
  * พัฒนาหน้าแรกสำหรับลูกค้า ระบบค้นหาและกรองร้านอาหาร/เมนู (FR-02.3)
  * พัฒนาหน้ารายละเอียดร้านค้าและระบบตะกร้าสินค้า (Cart) (FR-03.1)
  * พัฒนาระบบคำนวณราคา ค่าจัดส่งตามระยะทาง และหน้าสรุปคำสั่งซื้อ (FR-03.2)
  * พัฒนาระบบจัดการที่อยู่จัดส่งของลูกค้า (เชื่อมต่อ Google Maps API) (FR-01.2)

### Sprint 3: Order Management & Payment Integration (สัปดาห์ที่ 7-8)
**เป้าหมาย (Sprint Goal):** ระบบสามารถชำระเงินได้จริง และร้านอาหารสามารถรับ-จัดการออเดอร์ได้
* **User Stories / Tasks:**
  * เชื่อมต่อ Payment Gateway (PromptPay QR, บัตรเครดิต) และระบบ COD (FR-04.1, FR-04.2)
  * พัฒนาระบบแจ้งเตือนออเดอร์เข้าฝั่งร้านอาหารแบบเรียลไทม์ (WebSocket / Push Notification) (FR-03.3)
  * พัฒนาหน้าจอจัดการออเดอร์ฝั่งร้านอาหาร (รับออเดอร์, ปฏิเสธ, อัปเดตสถานะกำลังปรุง) (FR-03.4)
  * พัฒนาระบบยกเลิกออเดอร์และการคืนเงินเบื้องต้น (FR-04.3)

### Sprint 4: Rider Module & Real-time Delivery Tracking (สัปดาห์ที่ 9-10)
**เป้าหมาย (Sprint Goal):** ไรเดอร์สามารถรับงานจัดส่งได้ และลูกค้าติดตามสถานะการจัดส่งได้แบบเรียลไทม์
* **User Stories / Tasks:**
  * พัฒนาระบบจ่ายงานให้ไรเดอร์ใกล้เคียง และหน้าจอรับงานของไรเดอร์ (FR-05.1, FR-05.2)
  * พัฒนาระบบอัปเดตพิกัด GPS ของไรเดอร์และแสดงผลบนแผนที่ฝั่งลูกค้า (FR-05.3)
  * พัฒนาหน้าติดตามสถานะออเดอร์ครบวงจร (ตั้งแต่สั่งจนถึงจัดส่งสำเร็จ) (FR-05.3)

### Sprint 5: Reviews, Promotions & Admin Dashboard (สัปดาห์ที่ 11-12)
**เป้าหมาย (Sprint Goal):** เพิ่มฟีเจอร์สร้างความน่าเชื่อถือ การตลาด และระบบรายงานสำหรับผู้ดูแลระบบ
* **User Stories / Tasks:**
  * พัฒนาระบบให้คะแนนและรีวิวร้านอาหาร/ไรเดอร์ (FR-06.1, FR-06.2)
  * พัฒนาระบบสร้างและใช้งานโค้ดส่วนลด/โปรโมชัน (FR-03.2, FR-07.2)
  * พัฒนา Admin Dashboard สำหรับดูรายงานยอดขายและสถิติระบบ (FR-07.3)
  * ตรวจสอบและปรับปรุงเงื่อนไข PDPA (หน้า Consent และ Privacy Policy) (NFR-02)

### Sprint 6: Testing, Optimization & Go-Live (สัปดาห์ที่ 13-14)
**เป้าหมาย (Sprint Goal):** ทดสอบระบบอย่างละเอียด ปรับปรุงประสิทธิภาพ และนำระบบขึ้นใช้งานจริง (Production)
* **User Stories / Tasks:**
  * ทำ User Acceptance Testing (UAT) ร่วมกับกลุ่มตัวอย่างลูกค้า ร้านค้า และไรเดอร์
  * ทำ Load Testing / Stress Testing เพื่อทดสอบการรองรับ Concurrent Users (NFR-01)
  * ทำ Security Audit และตรวจสอบช่องโหว่ (NFR-02)
  * ตั้งค่าระบบ Monitoring, Logging และ Automated Backup (NFR-03)
  * แก้ไข Bug ทั้งหมดและ Deploy ขึ้น Production Server

---

## 3. Definition of Done (DoD)
งานแต่ละชิ้นใน Sprint จะถือว่า "เสร็จสมบูรณ์" ก็ต่อเมื่อผ่านเงื่อนไขต่อไปนี้ครบทุกข้อ:
1. เขียนโค้ดเสร็จสมบูรณ์และผ่านการทำ **Code Review** จากเพื่อนร่วมทีมอย่างน้อย 1 คน
2. มีการเขียน **Unit Test** และ **Integration Test** ครอบคลุมฟังก์ชันหลักและทดสอบผ่านทั้งหมด
3. ทดสอบบน Staging Environment แล้วไม่พบ Bug ระดับ Critical หรือ High
4. ผ่านการตรวจสอบ UI/UX ตามแบบที่ออกแบบไว้และรองรับ Responsive Design
5. อัปเดตเอกสารที่เกี่ยวข้อง (เช่น API Documentation) เรียบร้อยแล้ว
