# Showtide: online ticket booking

Spring Boot 3 + MySQL + React (Vite). Four feature blocks:

| Block | What it does |
|---|---|
| Authentication | Register/login, BCrypt passwords, stateless JWT (7 days) |
| Database | MySQL via JPA. `UNIQUE(eventId, label)` on `BookedSeat` makes double-booking impossible |
| Deployment | GitHub Actions CI, Vercel config |
| AI feature | "Ask Tide" concierge. Uses Claude if `ANTHROPIC_API_KEY` is set, otherwise a local matcher |

## Maven
The backend is a standard Maven project. Config lives in `backend/src/main/resources/application.properties` (env vars override every value).
```bash
cd backend
mvn clean package        # builds target/showtide-1.0.0.jar
mvn spring-boot:run      # run the API on :8080
```

## What's new
- **Home page** split into **Movies**, **Events** and **Sports** (cricket, football, kabaddi) with an auto-playing, swipeable featured slider (left/right buttons and dots).
- **Show times**: every movie lists its show times; each time has its own seat map and price.
- **Profile** with photo upload, **Wishlist** (heart on any card), **Rewards** (points and tiers), **Help & support** (FAQ, contact, Ask Tide), all from the account menu.
- Showtide logo (`frontend/public/logo.svg`, `favicon.svg`).

## What makes it different
- **Seat holds**: pick seats, get 5 minutes to pay. Seats are locked for everyone else, and a scheduler releases them on timeout.
- **Live seat map**: refreshes every 8 s, so you see other people's holds.
- **Ticket-stub UI**: poster cards, perforated edges, QR e-tickets, light and dark themes.
- **Best-available picker**: one tap selects the best adjacent seats (1 to 4).
- **Urgency badges**: "Only 12 left" and "Selling fast" from live seat counts.
- **Discovery**: category, city and sort filters, featured event, skeleton loading.
- **Add to calendar** (.ics), share link, toasts, countdown ring, mobile sticky checkout.

## Run it
**Stack:** React (Vite) + REST API + Spring Boot 3 + MySQL, built with Maven.

Install **Java 17+**, **Maven 3.9+**, **Node 20+** and **MySQL 8** (user `root`, password `root`, port 3306).
The `showtide` database is created automatically on first start.

```bash
cd backend  && mvn clean spring-boot:run     # REST API on :8080, seeds 8 events
cd frontend && npm install && npm run dev    # React app on :5173
```
Open http://localhost:5173. On Windows you can double-click `run-backend.bat`, then `run-frontend.bat`.

Different MySQL password? Set `DB_PASS` (and `DB_USER`, `DB_URL` if needed) before starting the backend.
Other env vars: `JWT_SECRET CORS_ORIGIN ANTHROPIC_API_KEY ANTHROPIC_MODEL`.

## API
| Method | Path | Auth |
|---|---|---|
| POST | /api/auth/register, /api/auth/login | no |
| GET | /api/events?q=&category= | no |
| GET | /api/events/{id}, /api/events/{id}/seats | no |
| POST | /api/bookings/hold `{eventId, seats[]}` | yes |
| POST | /api/bookings/{id}/confirm, /cancel | yes |
| GET | /api/bookings/mine | yes |
| GET, PUT | /api/profile `{name, phone, city, avatar}` | yes |
| POST | /api/ai/ask `{message}` | no |

## Deploy to the cloud
1. **Database**: create MySQL on Railway or Aiven and set `DB_URL`, `DB_USER`, `DB_PASS` on the backend.
2. **Backend**: build with `mvn clean package` and deploy `backend/target/showtide-1.0.0.jar` (`java -jar`) to Render or Railway. Set `CORS_ORIGIN` to your frontend URL and a long random `JWT_SECRET`.
3. **Frontend**: deploy `frontend/` to Vercel. Set `VITE_API_URL` to your backend URL.

## Ideas to extend
Real payments (Razorpay/Stripe), organizer dashboard, email tickets, QR scanner page for gate staff, Redis for hold locks at scale.
