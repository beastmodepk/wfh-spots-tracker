# Work Spots — New Seed Research: Boston MA, Manchester NH, Nashua NH

Researched 2026-12-02 for the Work Spots seed catalog (24 spots: 8 per city).

**Method / verification**
- Candidates found with `/opt/hatch/bin/local-search` (per-city queries: coffee shops to work from, public libraries / quiet places, food + cafe spots), then each selected place was verified with `/opt/hatch/bin/places details <place_id> --summary`.
- Name, street address, coordinates, rating, price level and hours below are copied from that place's own details record — the `place_id` in each row is the source record for that row, and the latitude/longitude are that same record's coordinates.
- Every place below was returned as **not permanently closed and not temporarily closed** in its details record.
- `listedRating` = details `rating.avg_rating`, rounded to 1 decimal. `nil` = the details record had no rating (null) — not invented. Ratings marked `*` rest on fewer than 10 ratings in the details record, so treat them as soft.
- `priceLevel`: details price level 1 = `$`, 2 = `$$`; `nil` = no price level in the record.
- Hours are transcribed from the details record. Where a day is not listed for a place, that day was not in its record (e.g. Nashua Public Library shows no Friday hours; Manchester City Library shows no Sunday hours; Bonhoeffer's and jajabelles are closed some weekdays per their records).
- Wi-Fi/seating were not individually verified per place except where noted; suitability is based on category (coffee shop / cafe / library / bakery-cafe) and format. Check Wi-Fi on first visit before relying on a spot for a long session.
- Excluded after verification: Coffee & Kindness, Nashua (105 W Pearl St) — details flagged it temporarily closed; The Spot, Nashua (217 Main St) — evening-only bar hours (from 3pm), poor fit for daytime work.

Category key (new Type values, per Parthey 2026-12-02): **coffee house** / **quiet place** / **food and cafe**.

---

## Boston, MA — 8 spots (coffee house ×4, quiet place ×1, food and cafe ×3)

| Name | Category | Town | Full address | listedRating | priceLevel | Hours | Notes | Latitude | Longitude | place_id |
|---|---|---|---|---|---|---|---|---|---|---|
| Pavement Coffeehouse | coffee house | Boston | 286 Newbury St, Boston, MA 02115 | 4.5 | $$ | Mon–Sun 7am–6pm | Back Bay coffeehouse with bagels and bakery case; long daily hours for a work session. | 42.34895838 | -71.08446419 | 2842537489233679 |
| George Howell Coffee | coffee house | Boston | 400 Newbury St, Boston, MA 02215 | nil | $$ | Mon–Sun 7am–6:30pm | Specialty single-origin coffee house at the Mass Ave end of Newbury St. | 42.34759499 | -71.08838748 | 846665081471535 |
| Thinking Cup | coffee house | Boston | 85 Newbury St, Boston, MA 02116 | 4.7 | $$ | Mon–Thu 7am–7pm · Fri–Sun 7am–9pm | Newbury St cafe/coffee shop with sandwiches and pastries; latest coffee-house hours on this Boston list. | 42.35177101 | -71.07494286 | 773025807183380 |
| Caffè Nero | coffee house | Boston | 55 Northern Ave, Boston, MA 02210 | nil | $ | Mon–Fri 6:30am–6pm · Sat–Sun 7am–7pm | Seaport coffee shop/cafe with bakery items (ham & cheese croissant, pain au chocolat). | 42.35295213 | -71.04620755 | 451570416846897 |
| Boston Public Library (Central) | quiet place | Boston | 700 Boylston St, Boston, MA 02116 | 4.6 | nil | Mon–Thu 9am–8pm · Fri–Sat 9am–5pm · Sun 11am–5pm | Central library in Copley Square — the flagship quiet/work study spot in Boston. | 42.34933779 | -71.07863094 | 1490687884685357 |
| Tatte Bakery & Cafe \| Back Bay | food and cafe | Boston | 399 Boylston St, Boston, MA 02116 | 5.0* | $$ | Mon–Sat 7am–8pm · Sun 7:30am–7pm | Bakery-cafe with real food (shakshuka, avocado tartine, lamb hash) plus coffee. | 42.351741326458 | -71.071978217492 | 5333032680110883 |
| Flour Bakery + Cafe | food and cafe | Boston | 131 Clarendon St, Boston, MA 02116 | 5.0* | $$ | Mon–Fri 7am–7pm · Sat–Sun 8am–6pm | South End bakery-cafe: sticky buns, breakfast sandwich, avocado toast, sandwiches. | 42.34825812 | -71.07383057 | 366124665688619 |
| Jaho Coffee Roaster & Wine Bar | food and cafe | Boston | 116 Huntington Ave, Boston, MA 02116 | 5.0* | $$ | Mon–Fri 6:30am–11pm · Sat–Sun 7am–11pm | Cafe/coffee roaster with bakery and wine bar; by far the longest hours on this list — good evening work spot. | 42.34686104 | -71.07961219 | 410556834389709 |

## Manchester, NH — 8 spots (coffee house ×3, quiet place ×2, food and cafe ×3)

| Name | Category | Town | Full address | listedRating | priceLevel | Hours | Notes | Latitude | Longitude | place_id |
|---|---|---|---|---|---|---|---|---|---|---|
| William & Sons Coffee Co. | coffee house | Manchester | 814 Elm St, Manchester, NH 03101 | nil | $ | Mon–Sat 7am–2pm (no Sun hours listed) | Downtown Elm St coffee shop: pour-overs, nitro cold brew, honey latte; mornings only. | 42.989714412525 | -71.46335005398 | 1272115534746977 |
| Hometown Coffee Roasters | coffee house | Manchester | 80 Old Granite St, Manchester, NH 03101 | nil | $ | Mon–Fri 7:30am–2pm · Sat–Sun 8am–2pm | Millyard-area roaster/cafe that also does breakfast & brunch; morning work sessions. | 42.98641416279 | -71.465426087379 | 585979629888233 |
| The Moka Pot | coffee house | Manchester | 8 Hanover St, Manchester, NH 03101 | nil | $$ | Mon 7am–4pm · Tue 7am–2pm · Wed–Sun 7am–4pm | Downtown cafe/coffee shop/bistro with bagel sandwiches and matcha. | 42.99106577 | -71.46260899 | 1790798118462969 |
| Manchester City Library | quiet place | Manchester | 405 Pine St, Manchester, NH 03104 | 4.1 | $ | Mon 9am–5pm · Tue–Thu 9am–8pm · Fri 9am–5pm · Sat 9am–2pm (no Sun hours listed) | Main city library — the central quiet study/work spot in Manchester. | 42.99245514 | -71.45885429 | 1479649362490642 |
| West Manchester Branch Library | quiet place | Manchester | 76 Main St, Manchester, NH 03102 | nil | $ | Mon–Fri 1pm–5pm | Small west-side branch library; afternoons only, quieter alternative to the main library. | 42.98510884 | -71.47417209 | 3245665689004845 |
| Bookery Manchester | food and cafe | Manchester | 844 Elm St, Manchester, NH 03101 | 5.0 | $$ | Mon–Sun 8:30am–7pm | Independent bookstore with an in-store cafe (cinnamon bun latte, matcha) — browse-and-work format, open daily. | 42.9901409 | -71.4632021 | 1043168332999630 |
| Honey Cup Cafe & Tearoom | food and cafe | Manchester | 150 Bridge St, Manchester, NH 03104 | nil | $$ | Tue–Fri 9am–3pm · Sat 8am–7pm · Sun 8am–3pm (closed Mon) | Cafe/tearoom with afternoon tea service and scones; calmer, slower-paced cafe. | 42.995396020364 | -71.457604770392 | 1207627120364874 |
| Waterworks Cafe | food and cafe | Manchester | 250 Commercial St, Manchester, NH 03101 | 4.5 | $$ | Mon–Fri 7:30am–3pm · Sat 8am–2pm | Millyard cafe with full breakfast/brunch food (breakfast sandwiches, wraps, burrito) plus coffee. | 42.99075529 | -71.46885002 | 2648902348583702 |

## Nashua, NH — 8 spots (coffee house ×3, quiet place ×2, food and cafe ×3)

| Name | Category | Town | Full address | listedRating | priceLevel | Hours | Notes | Latitude | Longitude | place_id |
|---|---|---|---|---|---|---|---|---|---|---|
| Bonhoeffer's Cafe and Espresso | coffee house | Nashua | 8 Franklin St, Nashua, NH 03064 | 4.7 | $$ | Tue–Sat 7am–2pm (closed Sun–Mon) | Espresso cafe and creperie just off Main St; mornings/early afternoons only. | 42.76391633 | -71.46739416 | 1266058667564604 |
| King David Coffee Roasters Inc | coffee house | Nashua | 48 Bridge St, Nashua, NH 03060 | 4.9 | $$ | Mon 9:30am–4pm · Tue–Thu 9:30am–3pm · Fri 9:30am–2pm | Local roaster's coffee shop/cafe on Bridge St; weekday daytime hours. | 42.76446334 | -71.44854935 | 1043490803206319 |
| Starbucks Coffee Company | coffee house | Nashua | 10 Coliseum Ave, Nashua, NH 03063 | 4.6 | $$ | Mon–Fri 4:30am–8pm · Sat–Sun 5am–8pm | Coliseum Ave Starbucks — the long-hours, early-opening reliable work fallback in Nashua. | 42.766934470042 | -71.496346597974 | 1052944005352902 |
| Nashua Public Library | quiet place | Nashua | 2 Court St, Nashua, NH 03060 | 4.4 | nil | Mon–Thu 9am–9pm · Sat 9am–5pm · Sun 12pm–4pm (no Fri hours in record) | Main public library downtown; details record explicitly lists Wi-Fi among its offerings. | 42.76322546 | -71.46439234 | 1285767342231198 |
| Barnes & Noble Cafe | quiet place | Nashua | 235 Daniel Webster Hwy, Nashua, NH 03060 | nil | $$ | Mon–Sat 9am–9pm · Sun 10am–7pm | Bookstore cafe (listed as an internet cafe) on Daniel Webster Hwy — quiet bookstore seating with coffee/tea. | 42.71093179 | -71.44288536 | 881422224291937 |
| Riverwalk Bakery & Cafe | food and cafe | Nashua | 35 Railroad Square, Nashua, NH 03064 | 4.6 | $$ | Mon–Thu 7am–3pm · Fri–Sun 7am–6pm | Bakery-cafe in Railroad Square with sandwiches and specialty lattes/cold brew. | 42.76473546 | -71.46669446 | 469323591684183 |
| jajabelles | food and cafe | Nashua | 143 Main St, Nashua, NH 03060 | 4.9 | $$ | Wed–Fri 8am–2pm · Sat–Sun 9am–2pm (closed Mon–Tue) | Main St bakery/cafe/sandwich shop: homemade pop tarts, frappes, dirty chai; short hours. | 42.76138228 | -71.46568314 | 1500848467040244 |
| Pressed Cafe | food and cafe | Nashua | 3 Cotton Rd, Nashua, NH 03063 | nil | $$ | Mon–Sun 5am–10pm | Cafe with a full food menu (breakfast sandwiches, Reuben, açaí bowls, smoothies); longest hours in Nashua by far. | 42.78410104 | -71.50750481 | 655340246008976 |

---

## Counts

| City | Total | Coffee house | Quiet place | Food and cafe |
|---|---|---|---|---|
| Boston, MA | 8 | 4 | 1 | 3 |
| Manchester, NH | 8 | 3 | 2 | 3 |
| Nashua, NH | 8 | 3 | 2 | 3 |
| **Total** | **24** | **10** | **5** | **9** |

Seed-ready notes for whoever adds these to `SeedData.swift`: new seed numbers would run 27–50 in the order above; towns are exactly "Boston", "Manchester", "Nashua" (the town picker groups on the town string, state is only in the address). Hours above are in the details record's terms — shorten to the app's existing style (e.g. "Mon–Fri 7am–6pm · Sat–Sun 8am–6pm") when transcribing.
