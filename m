Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963957;
	b=ileZP2f4Ia9qhBC+Mh92uqtEdKkwOE8gjygRVT9FwDOG//McJxadc5Rmi5LAm+YleWuo
	 iEoIa6er5EJJwnHajHYHA3XrPI28n4S8oUJEUqnlhd2xEywzMYwY4kLtXqMjGtAfXq8Jk
	 RUw/SG2l9PmxM2C2VZXsaFxUq9Q2YhXtxn1dRNq08mME7dPF2uQ9ydM/L3Sy2k6GNxklh
	 UZe+jqRzP20yl7hA1hBO7iV4X370lr2SsVYCBplR5+hfds7yeP/c3IVaG05SerzguGRa3
	 FgZL0fa4d6o6VLkZNOlUo9oJrzd2H2i8Zt8rB7c1blGMAek/PXv2wjm7YeyFUQpL4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yt5FD+CWST5ZEtJDlyaDb239QtJTNJ5F07vtSr/VzqI=;
	b=JTg1lQ2Nlpiz/2cQ3SWRSRmeOYqG+mLvw4mRBRpwDtant0vQPQRQKYFzFHKDg0uRmOT0
	 I3s2eoE/PeGxthRQmiUVscuIbLT7mo/gH45uiYuO7XRqBRMShB8wXncnGumel05JOtxXj
	 CpRo9putBtUOjxJ182tWeZXOOS60tkws0DB3/7DpkHiYjJ4WiYP6NFemIzCnEgYH8LkQs
	 TfNgvCqsHxHDRrUlR64UL6Ko/zJslklBf31nQnlmbNGkb9LJDKykRghv+oTuTwl9zOpHE
	 PIvfFCzVD+r1KsQUdXQ0/LkTw66bs2K6Hdzk5Vc5gibrUjEpHPZsLMQaj/rsBiE9QcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyFlw0gn;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FC6606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyFlw0gn
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so333887eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963956; x=1798568756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yt5FD+CWST5ZEtJDlyaDb239QtJTNJ5F07vtSr/VzqI=;
        b=EyFlw0gnmGayyf5+b1rA9uN+ezjCDjPcQtTVRA4T9s3AOSSDmNPNHdKlGtMtmO5VmN
         nFF131LtEnOm3yarGDtBSeBr032PKWep1krSFqYg4NfYEOSK1i5UK3+oroJjloAb9Qr1
         rmF752iPQ6ahg805lYKg1hLJLR2rIByaLp7T70/kVdL+1dsmZP/PRkTRqn8bgQT87kBF
         AHTlZeuxaVOqKCVB81Rth/UQ8KRxQOWHklSHDyY2jFC1nSIbroqv50uGwwU56Coh79mM
         6NSumheWoXXoTUwXSqlfMlIGjjy4QCxqbL/2hjUta8eBy4Bh58TM60Q5oJg+A+Kn2Opi
         a2Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963956; x=1798568756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yt5FD+CWST5ZEtJDlyaDb239QtJTNJ5F07vtSr/VzqI=;
        b=nBWWBBii5ubAcCoLco16NdvUMkC+QfZWJ9feCWTOvBXA3UqCUHUchy9w18LzEy37uS
         YUgXwaHe3vl8AU3hgCb9AWLxuCmV386JBksbcVGuhW3/Y9o5SADe/f+QHeXm373QbhrA
         HCtIghgyRFBlXRHIg86Hz5E4r/zNw1mOmrB8Pi9/5K0ihC2sKe2opDBYJIyb6GZPuH18
         DRMGfwuFm9p6S+vyAiZMIq1exCP2viRs0QIAOvkIAHB71RndKf3c9XqFFuOd/lRFKaNU
         FhI4gDibjMaZA2jG36mbQC3UZ24xY9BQcFTkuuLbgp03lyAgV5QPZfeQN0+NrXKCkSkG
         +ZPQ==
X-Forwarded-Encrypted: i=1; AL+hErFmpU4ot9AfHD06vm2HfoiLKN6YlU4XKzO74Y4ic8bqOndXNyWuG+BLY1zQgTg+w+vXkwSPowHiFtaU0wI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpYfWOc5vw/d8zoj3ZBaqH7BtbWiHGDN/0lACdZtIhZf8d+FV9
	/Dn8sJTrH8Hu3ILa1Rr6VlE1R+1E/HHCEshEOHoobr4UoQ2fEi3PJ2Oa
X-Gm-Gg: AZFdTZdPMoLeFXK0bLPF4mQGP8qkeDmzt95qCxdKl0xuQBd7uGzdNz95OWC0wGtPe6j
	/GOpn62Qy0+j6KeYojnnIPlDaJ6uICp3WUqNR6/lbL34O4mhqxJ4rmgVAMDUBjSZOsWeA3NkdIw
	yUspBvZbAKeGduriGm5ORpTsGjnPoVitSnTayEc/SQJBQi+40VcdqAP5/f7JOwXBkgR9jpPQr++
	GsBxPLaD/BSQG5EfxUxmxdNvYpjo3G58jgpDzFMbzRHpcD/5wmgXHvs+UMYLPaVoo8loWA1+LUc
	WfJoAyHxx9cJCuGQABs42x2lgDXUHz7BlaMli1TbEqc5PFwysIdednNo8z1FmodV8ooKzxmHS3w
	XsKNhJSAZbCHpDF+mRY/sJJYE4//e4iLxHxrycY2v+OMfsZoQH2Aslxy2Kd9HTryjL4QNiPhJ2D
	LdPXTL7zbuFvV2dmOs8AEtXfMZPpwpgfhj/7c52sVxAsFePllK+ZZlZXxP0h23CSKzxKX7rTRIp
	f0NCwRnqvVkLrRURqf1c19tt5Hkb1G0uY+/BFbcXgWhdqAeInNh72rUgSjfNsxd0Wx4JDSdk5B6
	mG/QItkzla31tAhKslpj/RRZ2TebzTmkuiivVzCar2bMVs1Do9MV9g7NVChCNJEEoy2iIix6DKr
	CZg==
X-Received: by 2002:a05:701a:cbde:20b0:15b:7f7a:730d with SMTP id a92af1059eb24-1c9ba3536f1mr2410168c88.28.1797963955858;
        Tue, 22 Dec 2026 10:25:55 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm33702823c88.12.2026.12.22.10.25.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:25:55 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Stefan Achatz <erazor_de@users.sourceforge.net>,
	Armin Wolf <W_Armin@gmx.de>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	=?UTF-8?q?Beno=C3=AEt=20Sevens?= <bsevens@google.com>,
	Dmitry Antipov <dmantipov@yandex.ru>,
	syzbot+f9e658c7d32bcc47bd92@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: roccat: fix sleeping in atomic context in roccat_report_event()
Date: Tue, 22 Dec 2026 18:25:45 +0000
Message-ID: <20261222182545.683359-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

roccat_report_event() is called from URB completion handlers, which must
not sleep. The two commits below made it take cbuf_lock and readers_lock,
which are mutexes. Armin Wolf reported this for a Roccat Ryos keyboard:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:591
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/7
   __might_resched+0x1a0/0x2b0
   __mutex_lock+0x67/0x1020
   roccat_report_event+0x44/0xe0 [hid_roccat]
   ryos_raw_event+0x3f/0x50 [hid_roccat_ryos]
   __hid_input_report+0x129/0x1f0 [hid]
   hid_input_report+0x11/0x20 [hid]
   hid_irq_in+0x104/0x1f0 [usbhid]
   __usb_hcd_giveback_urb+0xa0/0x120 [usbcore]

This is the mutex_lock() for cbuf_lock. syzbot found the one for
readers_lock.

It can also hang. roccat_read() holds cbuf_lock while it copies a report
to user space. If the completion handler interrupts it there, the handler
waits for a mutex that the interrupted task holds, and neither of them can
continue.

Turn both mutexes into spinlocks. Some host controller drivers call the
completion handler in hard interrupt context, so take them with interrupts
disabled. roccat_read() must not access user space under a spinlock, so it
copies the report to a buffer first. If the copy to user space fails, the
report is now lost, as in evdev.

roccat_open() powers on and opens the device, which can sleep. It now does
this before it takes readers_lock. The open count is still protected by
devices_lock.

Fixes: cacdb14b1c8d ("HID: roccat: Fix use-after-free in roccat_read()")
Fixes: d802d848308b ("HID: roccat: fix use-after-free in roccat_report_event")
Reported-by: Armin Wolf <W_Armin@gmx.de>
Closes: https://lore.kernel.org/all/6b95752e-831f-4d70-a435-e404ee423be5@gmx.de/
Reported-by: syzbot+f9e658c7d32bcc47bd92@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f9e658c7d32bcc47bd92
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested on 7.4-rc6 with KASAN and lockdep in QEMU. A test program emulates
the device with raw-gadget and sends one event after the other. Each event
has a sequence number, and the readers check the order and the content.
  1. A Savu mouse with one reader.
  2. Two readers, two threads that poll, and one that opens and closes the
     device.
  3. Like 2, and the mouse is unplugged and plugged in again.
  4. Like 1, but each copy to user space has to wait 20 ms for a page.
  5. Like 2 with an Isku keyboard, and two threads write its attribute
     actual_profile, which reports an event from process context.
  6. Reads of 0, 1, 3 and 16 bytes, reads to an invalid address, and reads
     with O_NONBLOCK.
  without this patch: a warning about mutex_lock() in roccat_report_event()
                      at the first event, in every test. Without
                      panic_on_warn, the reader of test 1 hangs in 4 of 5
                      runs, after 243 to 4308 events.
  with this patch:    no report in one minute per test. The readers of
                      tests 1 to 5 got 1006413 events, none of them wrong
                      or in the wrong order. Every read in test 6 returned
                      the right length or error.
A reader that is too slow misses events, as before. The completion handler
ran in softirq context only, and no real device was tested.

The automated reviews of the recent roccat patches point out this problem
too.

AI tools assisted with the analysis, the code and the changelog.

 drivers/hid/hid-roccat.c |   61 +++++++++++++++++++++++++---------------------
 1 file changed, 33 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/hid-roccat.c b/drivers/hid/hid-roccat.c
index 4ed8822..bbe2990 100644
--- a/drivers/hid/hid-roccat.c
+++ b/drivers/hid/hid-roccat.c
@@ -47,7 +47,7 @@ struct roccat_device {
 	struct hid_device *hid;
 	struct list_head readers;
 	/* protects modifications of readers list */
-	struct mutex readers_lock;
+	spinlock_t readers_lock;
 
 	/*
 	 * circular_buffer has one writer and multiple readers with their own
@@ -55,7 +55,7 @@ struct roccat_device {
 	 */
 	struct roccat_report cbuf[ROCCAT_CBUF_SIZE];
 	int cbuf_end;
-	struct mutex cbuf_lock;
+	spinlock_t cbuf_lock;
 };
 
 struct roccat_reader {
@@ -88,8 +88,6 @@ static void roccat_free_device(struct kref *ref)
 		kfree(device->cbuf[i].value);
 
 	devices[device->minor] = NULL;
-	mutex_destroy(&device->readers_lock);
-	mutex_destroy(&device->cbuf_lock);
 	kfree(device);
 }
 
@@ -100,9 +98,14 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 	struct roccat_device *device = reader->device;
 	struct roccat_report *report;
 	ssize_t retval = 0, len;
+	uint8_t *tmp_buf;
 	DECLARE_WAITQUEUE(wait, current);
 
-	mutex_lock(&device->cbuf_lock);
+	tmp_buf = kmalloc(device->report_size, GFP_KERNEL);
+	if (!tmp_buf)
+		return -ENOMEM;
+
+	spin_lock_irq(&device->cbuf_lock);
 
 	/* no data? */
 	if (reader->cbuf_start == device->cbuf_end) {
@@ -124,9 +127,9 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 				break;
 			}
 
-			mutex_unlock(&device->cbuf_lock);
+			spin_unlock_irq(&device->cbuf_lock);
 			schedule();
-			mutex_lock(&device->cbuf_lock);
+			spin_lock_irq(&device->cbuf_lock);
 			set_current_state(TASK_INTERRUPTIBLE);
 		}
 
@@ -145,15 +148,16 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 	 */
 	len = device->report_size > count ? count : device->report_size;
 
-	if (copy_to_user(buffer, report->value, len)) {
-		retval = -EFAULT;
-		goto exit_unlock;
-	}
+	memcpy(tmp_buf, report->value, len);
 	retval += len;
 	reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
 
 exit_unlock:
-	mutex_unlock(&device->cbuf_lock);
+	spin_unlock_irq(&device->cbuf_lock);
+
+	if (retval > 0 && copy_to_user(buffer, tmp_buf, retval))
+		retval = -EFAULT;
+	kfree(tmp_buf);
 	return retval;
 }
 
@@ -167,9 +171,9 @@ static __poll_t roccat_poll(struct file *file, poll_table *wait)
 	if (!roccat_device_available(reader->device))
 		return EPOLLERR | EPOLLHUP;
 
-	mutex_lock(&reader->device->cbuf_lock);
+	spin_lock_irq(&reader->device->cbuf_lock);
 	avail = (reader->cbuf_start != reader->device->cbuf_end);
-	mutex_unlock(&reader->device->cbuf_lock);
+	spin_unlock_irq(&reader->device->cbuf_lock);
 
 	return avail ? EPOLLIN | EPOLLRDNORM : 0;
 }
@@ -195,34 +199,34 @@ static int roccat_open(struct inode *inode, struct file *file)
 		goto exit_err_devices;
 	}
 
-	mutex_lock(&device->readers_lock);
-
 	if (!device->open++) {
 		/* power on device on adding first reader */
 		error = hid_hw_power(device->hid, PM_HINT_FULLON);
 		if (error < 0) {
 			--device->open;
-			goto exit_err_readers;
+			goto exit_err_devices;
 		}
 
 		error = hid_hw_open(device->hid);
 		if (error < 0) {
 			hid_hw_power(device->hid, PM_HINT_NORMAL);
 			--device->open;
-			goto exit_err_readers;
+			goto exit_err_devices;
 		}
 		kref_get(&device->ref);
 	}
 
 	reader->device = device;
+
+	spin_lock_irq(&device->readers_lock);
 	/* new reader doesn't get old events */
 	reader->cbuf_start = device->cbuf_end;
 
 	list_add_tail(&reader->node, &device->readers);
+	spin_unlock_irq(&device->readers_lock);
+
 	file->private_data = reader;
 
-exit_err_readers:
-	mutex_unlock(&device->readers_lock);
 exit_err_devices:
 	mutex_unlock(&devices_lock);
 	if (error)
@@ -238,9 +242,9 @@ static int roccat_release(struct inode *inode, struct file *file)
 	if (WARN_ON(!device))
 		return -ENODEV;
 
-	mutex_lock(&device->readers_lock);
+	spin_lock_irq(&device->readers_lock);
 	list_del(&reader->node);
-	mutex_unlock(&device->readers_lock);
+	spin_unlock_irq(&device->readers_lock);
 	kfree(reader);
 
 	mutex_lock(&devices_lock);
@@ -274,6 +278,7 @@ int roccat_report_event(int minor, u8 const *data)
 	struct roccat_reader *reader;
 	struct roccat_report *report;
 	uint8_t *new_value;
+	unsigned long flags;
 
 	device = devices[minor];
 
@@ -281,8 +286,8 @@ int roccat_report_event(int minor, u8 const *data)
 	if (!new_value)
 		return -ENOMEM;
 
-	mutex_lock(&device->readers_lock);
-	mutex_lock(&device->cbuf_lock);
+	spin_lock_irqsave(&device->readers_lock, flags);
+	spin_lock(&device->cbuf_lock);
 
 	report = &device->cbuf[device->cbuf_end];
 
@@ -303,8 +308,8 @@ int roccat_report_event(int minor, u8 const *data)
 			reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
 	}
 
-	mutex_unlock(&device->cbuf_lock);
-	mutex_unlock(&device->readers_lock);
+	spin_unlock(&device->cbuf_lock);
+	spin_unlock_irqrestore(&device->readers_lock, flags);
 
 	wake_up_interruptible(&device->wait);
 	return 0;
@@ -361,8 +366,8 @@ int roccat_connect(const struct class *klass, struct hid_device *hid, int report
 
 	init_waitqueue_head(&device->wait);
 	INIT_LIST_HEAD(&device->readers);
-	mutex_init(&device->readers_lock);
-	mutex_init(&device->cbuf_lock);
+	spin_lock_init(&device->readers_lock);
+	spin_lock_init(&device->cbuf_lock);
 	kref_init(&device->ref);
 	device->minor = minor;
 	device->hid = hid;
-- 
2.53.0

