import socket
import numpy as np
import cv2
import time
import threading

HOST = '0.0.0.0'
PORT = 8080

# 只保存最新一帧，size=1 确保显示线程始终拿到最新数据
latest_frame = None
frame_lock = threading.Lock()
frame_count = 0
t0 = time.time()

def recv_thread(conn):
    """接收线程：专门收数据，不做解码"""
    global latest_frame
    buf = b''
    while True:
        try:
            data = conn.recv(65536)
        except Exception:
            break
        if not data:
            break
        buf += data

        # 找最后一个完整 JPEG 帧，丢弃所有积压旧帧
        last_start = buf.rfind(b'\xff\xd8')
        last_end   = buf.rfind(b'\xff\xd9')
        if last_start != -1 and last_end != -1 and last_end > last_start:
            jpg = buf[last_start:last_end + 2]
            buf = buf[last_end + 2:]
            with frame_lock:
                latest_frame = jpg

        # 防止内存无限增长
        if len(buf) > 200 * 1024:
            buf = b''

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
server.bind((HOST, PORT))
server.listen(1)
print(f"等待 ESP32 连接... (端口 {PORT})")

conn, addr = server.accept()
print(f"已连接: {addr}")

t = threading.Thread(target=recv_thread, args=(conn,), daemon=True)
t.start()

while True:
    with frame_lock:
        jpg = latest_frame
        latest_frame = None

    if jpg is not None:
        img = cv2.imdecode(np.frombuffer(jpg, np.uint8), cv2.IMREAD_COLOR)
        if img is not None:
            frame_count += 1
            elapsed = time.time() - t0
            fps = frame_count / elapsed
            cv2.putText(img, f"FPS: {fps:.1f}", (5, 20),
                        cv2.FONT_HERSHEY_SIMPLEX, 0.6, (0, 255, 0), 2)
            cv2.imshow('ESP32 Camera', img)

    if cv2.waitKey(1) == ord('q'):
        break

conn.close()
server.close()
cv2.destroyAllWindows()
