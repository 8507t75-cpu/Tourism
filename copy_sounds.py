import shutil
import os

source_dir = r"C:\Users\Pc\Downloads"
dest_dir = r"c:\Users\Pc\Desktop\flutter_application_1\assets\audio"

if not os.path.exists(dest_dir):
    os.makedirs(dest_dir)

files = [
    ("صوت علامة صحيحة_ اجابة صحيحة _علامة صح ✅.mp3", "correct.mp3"),
    ("صوت علامه خطأ للمونتاج.mp3", "wrong.mp3")
]

for src_name, dst_name in files:
    src_path = os.path.join(source_dir, src_name)
    dst_path = os.path.join(dest_dir, dst_name)
    try:
        shutil.copy2(src_path, dst_path)
        print(f"Copied {src_name} successfully")
    except Exception as e:
        print(f"Error copying {src_name}: {e}")
