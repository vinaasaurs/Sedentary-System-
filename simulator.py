import requests
import random
import time

SERVER_URL = "http://127.0.0.1:8000/api/ingest"
API_KEY = "12345"
USER_EMAIL = "vina@gmail.com"

SEDENTARY_ACTIVITIES = [
    "duduk",
    "berbaring"
]

previous_activity = None
sedentary_start_time = None

while True:

    activity = random.choice([
        "duduk",
        "berdiri",
        "berbaring"
    ])

    # -------------------------------------------------
    # Durasi aktivitas
    # Sedentary dibuat lebih lama untuk testing API
    # -------------------------------------------------

    if activity in SEDENTARY_ACTIVITIES:

        # 2–6 menit
        repeat = random.randint(24, 72)

    else:

        # 30–90 detik
        repeat = random.randint(6, 18)

    print("\n" + "=" * 60)
    print(f"STATUS BARU: {activity.upper()}")
    print(f"Durasi simulasi: {repeat * 5} detik")
    print("=" * 60)

    is_sedentary = activity in SEDENTARY_ACTIVITIES

    was_sedentary = (
        previous_activity in SEDENTARY_ACTIVITIES
        if previous_activity is not None
        else False
    )

    # -------------------------------------------------
    # Mulai tracking sedentary
    # -------------------------------------------------

    if is_sedentary and not was_sedentary:

        sedentary_start_time = time.time()

        print(
            "✓ Memulai tracking sedentary "
            "(duduk / berbaring)"
        )

    # -------------------------------------------------
    # Reset jika berdiri
    # -------------------------------------------------

    elif not is_sedentary and was_sedentary:

        total_seconds = int(
            time.time() - sedentary_start_time
        )

        print(
            f"✓ Sedentary berakhir "
            f"({total_seconds} detik)"
        )

        sedentary_start_time = None

    previous_activity = activity

    # -------------------------------------------------
    # Pengiriman API
    # -------------------------------------------------

    for i in range(repeat):

        if (
            is_sedentary
            and sedentary_start_time is not None
        ):

            sedentary_seconds = int(
                time.time() - sedentary_start_time
            )

            # Sama seperti ESP32
            sitting_duration = sedentary_seconds // 60

        else:

            sitting_duration = 0

        payload = {
            "email": USER_EMAIL,
            "activity": activity,
            "sitting_duration": sitting_duration
        }

        try:

            response = requests.post(
                SERVER_URL,
                json=payload,
                headers={
                    "X-API-KEY": API_KEY,
                    "Content-Type": "application/json",
                    "Connection": "close"
                },
                timeout=10
            )

            print(
                f"[{time.strftime('%H:%M:%S')}] "
                f"#{i+1}/{repeat} | "
                f"{activity} | "
                f"duration={sitting_duration} menit | "
                f"HTTP {response.status_code}"
            )

            if response.text:
                print(
                    f"Response: {response.text}"
                )

            response.close()

        except requests.exceptions.Timeout:

            print(
                f"[{time.strftime('%H:%M:%S')}] "
                f"TIMEOUT"
            )

        except requests.exceptions.ConnectionError as e:

            print(
                f"[{time.strftime('%H:%M:%S')}] "
                f"CONNECTION ERROR: {e}"
            )

            time.sleep(10)

        except requests.exceptions.RequestException as e:

            print(
                f"[{time.strftime('%H:%M:%S')}] "
                f"REQUEST ERROR: {e}"
            )

        except Exception as e:

            print(
                f"[{time.strftime('%H:%M:%S')}] "
                f"UNEXPECTED ERROR: {e}"
            )

        time.sleep(5)