"""Create Supabase storage buckets."""
import os
from supabase import create_client
from dotenv import load_dotenv

load_dotenv("/app/backend/.env")
sb = create_client(os.environ["SUPABASE_URL"], os.environ["SUPABASE_SERVICE_KEY"])

BUCKETS = [
    ("avatars", True),
    ("covers", True),
    ("verificationdocuments", False),
    ("coursevideos", True),
    ("coursenotes", True),
    ("courseresources", True),
    ("certificates", True),
    ("books", True),
    ("bookcovers", True),
    ("resumes", False),
    ("chatuploads", False),
    ("postimages", True),
]

for name, public in BUCKETS:
    try:
        sb.storage.create_bucket(name, options={"public": public})
        print(f"created {name} public={public}")
    except Exception as e:
        msg = str(e)
        if "already exists" in msg or "Duplicate" in msg or "409" in msg:
            print(f"exists  {name}")
        else:
            print(f"ERR     {name}: {e}")
