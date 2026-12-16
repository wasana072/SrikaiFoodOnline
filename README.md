ตัวอย่างการพัฒนาซอฟต์แวร์ขายอาหารออนไลน์ มีลำดับการทำงานดังนี้
1. สร้าง SRS โดยใช้ prompt
   "คุณเป็นผู้เชี่ยวชาญด้านการพัฒนาซอฟต์แวร์ ช่วยแนะนำการสร้างซอฟต์แวร์สั่งอาหารออนไลน์ ชื่อว่า SrikaiFoodOnline โดยเริ่มตั้งแต่เขียน SRS ที่ระบุทั้ง functional & non-functional requirements โดยช่วยเขียนไฟล์ docs/SRS.md จากนั้นแบ่ง sprints ให้เหมาะสมตามแนวทาง Scrum"
2. สร้าง Scrum board ที่ Srikai Food Online Project
3. ที่เครื่องคอมฯ ตัวเอง สร้างโฟลเดอร์ SrikaiFoodOnline เพื่อเป็นพื้นที่ทำงาน -> สร้างโปรเจกต์ SrikaiFoodOnline ใน VS Code โดย กด Ctrl + Shift + P แล้วเลือก Spring Initializr: Create a Maven Project > Dependencies: เลือก Spring Web, Spring Data JDBC, MySQL Driver, Validation
4. ทดสอบ run project ด้วยคำสั่ง .\mvnw.cmd spring-boot:run "-Dspring-boot.run.jvmArguments=-Xmx256m"
5. New Project : Hello World โดยไปที่เว็บ https://start.spring.io/ > set ค่า Java, Maven, war, properties, JDBC, MySQL driver, validation -> download .zip มาเปิดที่เครื่องคอมฯ โฟลเดอร์ SrikaiFoodOnline
6. ที่เครื่องคอมฯ ตั้งค่า application.properties > spring.autoconfigure.exclude=org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration > สร้าง index.html
7. ที่เครื่องคอมฯ กำหนดค่าใน pom.xml ให้เขียน JSP ได้ & ลง HeidiSQL เพื่อสร้าง db: srikai_food_db > เขียน JSP, Java => run localhost
8. push ระบบไปที่ github
9. deploy ระบบโดยใช้ free host: Render  และ free DBMS: TiDB โดยที่ Render deploy จาก Github ได้
