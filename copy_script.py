import os
import shutil

src_dir = r"C:\Users\Pc\Desktop\img"
dest_img_dir = r"c:\Users\Pc\Desktop\flutter_application_1\assets\images"
dest_vid_dir = r"c:\Users\Pc\Desktop\flutter_application_1\assets\videos"

os.makedirs(dest_img_dir, exist_ok=True)
os.makedirs(dest_vid_dir, exist_ok=True)

files_to_copy = {
    "عجلون.jpg": "ajloun.jpg",
    "وادي رم.jpg": "wadi_rum.jpg",
    "Petra.jpg": "petra.jpg",
    "البحر الميت.jpg": "dead_sea.jpg",
    "العقبة.jpg": "aqaba.jpg",
    "جبل القلعة.jpg": "amman_citadel.jpg",
}

for src_name, dest_name in files_to_copy.items():
    src = os.path.join(src_dir, src_name)
    dest = os.path.join(dest_img_dir, dest_name)
    if os.path.exists(src):
        shutil.copy2(src, dest)
        print(f"Copied {src_name} to {dest_name}")
    else:
        print(f"File not found: {src}")

src_vid = os.path.join(src_dir, "jordan.mp4")
dest_vid = os.path.join(dest_vid_dir, "jordan.mp4")
if os.path.exists(src_vid):
    shutil.copy2(src_vid, dest_vid)
    print(f"Copied jordan.mp4")
else:
    print(f"Video not found: {src_vid}")
