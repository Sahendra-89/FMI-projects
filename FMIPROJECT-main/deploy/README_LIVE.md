# Live Deployment Guide — Farmer Merchant Integration (FMI)

## Separated Project Structure
- **Frontend (`FMIPROJECT-main/web/`)**: JSP pages (`index.jsp`, `registration.jsp`, `login.jsp`, `contactus.jsp`, `about.jsp`, `adminzone/`), CSS (`css/style.css`, `css/adminstyle.css`), JS, and images.
- **Backend (`FMIPROJECT-main/src/java/`)**: Java classes (`dbpack/DbManager.java`, `Connect/SmsSender.java`) + JSP controllers (`web/controller.jsp`, `web/adminzone/admincontroller.jsp`).
- **Database (`FMIPROJECT-main/database/fmidb.sql`)**: Exported SQL schema & seed data for `fmidb`.
- **Deploy Package (`FMIPROJECT-main/deploy/`)**:
  - `fmiproject.war` — Ready-to-deploy Java Web Archive
  - `Dockerfile` — Container setup for Tomcat 9 (serves app at `/`)

## Steps to Deploy Live
1. **Import Database:**
   Run `database/fmidb.sql` on your live MySQL / MariaDB server to create `fmidb` and all 5 tables (`login`, `farmerinfo`, `booking`, `enquiry`, `news`).
2. **Configure Database Environment Variables (no code edit needed):**
   Set these environment variables on your live Tomcat/Docker host:
   - `DB_URL` = `jdbc:mysql://<LIVE_HOST>:<PORT>/fmidb?characterEncoding=utf-8`
   - `DB_USER` = `<LIVE_DB_USER>`
   - `DB_PASS` = `<LIVE_DB_PASSWORD>`
3. **Deploy Application:**
   - **Tomcat Hosting:** Upload `deploy/fmiproject.war` (or rename to `ROOT.war` for the main domain) into Tomcat's `webapps/` folder.
   - **Docker / Render / Railway:** Build and run using `deploy/Dockerfile` from the `deploy/` directory.
