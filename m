Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633043;
	b=2OXIjcWQ7H73jtEVAtA1cEFjNhwqNxpUHuV2Pee1qbnLdiLWHJoPignhVNz+BVmn0W9y
	 ID/KlxRS2Et3na+hdZBC4JNSQYUjQ988FXmUa3JFjtjTFIHVBiT3zQ7pMR/Inyeht7wk3
	 47nqxWZSGx0W0c72pbdQZlPbac4yLu6L4pOaE5exTBJQ6pyCN3KQeXI5SYYy09MyeaFX8
	 nb3EUKCei9Vv6aJm7+CRihzxP9pIrKsyG9Ssy1Okbvnomkn1xL2HuUNz3oMfa5JSpLMk4
	 0gG4HhNaCUIyeTxzQcro8fsO5XGRLbTxQHjgOg2AYSCftw8ocAMUHvK5jGIbOs6jdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w3th8x5XW8fWGsWWxx8XsZaNgWpbqfFG1M719atQOq0=;
	b=A4ES1kkbqAZuTkO5eLujOxSlHNeQ537q8dxowQIBss0lyYmUZt44PkOsEvTYQln2iLJs
	 v+tJRgHBqaaYgV2aD/WrYv0mT8vKDAHrweROroq/dpc5qjUtAKATd5S9nnRE5lhoF5T8/
	 hekSxLbbrCTwm2QbobM8kc6zd9Ik3Du3V6CzENKhjmM7+0JcbiP5vRTp4irMmcOgbtsaI
	 txBVRa9vzFaaVrYo63uDdTamEhHWcS5VH19nxTZCUf8E5krnpLQJ06SnbEuUSUVMr+fP8
	 D2HKS1MvKcY0VH89vEhPAHeQ89IJk7VoG1z7+mljQ+XTd8PjIucIfO/oRiTBIle9oJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe8ra0Pj;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2040606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2040606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe8ra0Pj
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3318955c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633042; x=1797237842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3th8x5XW8fWGsWWxx8XsZaNgWpbqfFG1M719atQOq0=;
        b=qe8ra0Pj256tpE7JFbOA3pqLSlKQZcNHqg0CNcEZd0ujEoPS/euq4CRdIO8HRDwPSP
         RuRpfcUbzv2ZJktQEHwlovLWerhiAFhUOzR/a+x+3apWbzY9z8cgR1TPm9DK0d+xlLBU
         gqtgJu3I6z8guB/o+WcVz186O0+bo2lAlKpVBrs8xT2R4u5ePEp1E9VZNWzaKgc34Xwn
         5+xDZ6V7cmRU5cV83eY+7tvWapz5nUTKbjxiOd+DTHx0zpTtw2k6TwSGUepFB0bT+iV/
         OvkFmNHOIHh5cjjyd+SYrO7wtYKE788bpKOwNzfLhtBkxRVYh5sjOS6eBV+FDaXuF/6n
         UcyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633042; x=1797237842;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3th8x5XW8fWGsWWxx8XsZaNgWpbqfFG1M719atQOq0=;
        b=0IA3UyGCaNXOrWG9ZSFtZ6VBZnpDhXDOWiRh76ZXvFx9ovdyv3lLUP0SW7usA2o/DJ
         0lf6MGlcZhPPA4uZclOi0ykIH0VA5csD486cSGox8qOBrNHxY3Ma/e3jmJHWyT6VrfKC
         mkZATlMAGsdXYC/u+TEuXQnVGW1bQ0/gS43qdt2uy0YKKV3HOkUKnDQxlOB+/PwLFwSX
         WBRxFD0g2txHOiQMQyf/0b9SdgzLFNIIhMll/gwehoUMWwoGa0pzMHS+t1hPoS4mqOCx
         jKhyQf4yQri7R5AfWBhbKBqwnk/+D4vY9fgmaP+mC5eYA+P1NifcU0keVaVtFfRR+CBs
         RU0A==
X-Forwarded-Encrypted: i=1; AL+hErHF2WNYhBNq9Suwn+K8X+GCVPWTFLo8Xanu2/k9vNfI11xgsbM3itm9UL7XKPOWWXbLUOR3iXriZfv/m0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSE9H0N0G3LPCbbXoyxrrrhiSjB27E4HVAv5f6SrKyIGGozx7V
	Dw5q/UEp4GRoixYisUXJdVMEinml/jzaPCXkwGPwf4O7DW6lQ0c1l9+9
X-Gm-Gg: AZFdTZeo58CDpjdABpo2nc1tI9HOXJvKKkhV8TpDWPyhdcCslOjSM4J6DVWIkcxTi/+
	z0dmhpMGh2As6qgPQCqKpx0BYG89gNCat0BlCjP1cFY9oIHD3E7X1hycGIvNw1UKLodxyO8wu0k
	lP/hSZEO7Lx0ziA4dGcUxZJtbVeyggUbOaHHdxsGJhfwBcfAnnOAO6WrknLaS9FLs3iKdqrPU/t
	LNbH+KxlW1+7P6TwUbcRD3cubjxW5lhF67uPPkd2Yl8tqseX8hygC9gG5JcHhNS/WvlKZO/epqL
	zRVKkANhC3zR0Ww/uMDvM0zorxxVezTY6wZxTJoXmHcpLF6XP25vbE7Xo/rrYirQpVFHOfLxedW
	OMPW0g9+h5oO5Ay8aRpIWmHSsp6HfLP2rkpPi3vFKpC4cpjYpi6jyHtogCISKrSCYxL790Doe32
	t4lBbeb79668DoSWsDC9OH7scPRgS1PrvOjAO576vdf+Iiwxxq2khL2i0aG3dME7NZTzrWxR1nm
	/roF5GRHBFeBBQGQEW0lCiVuDKcHJnt3Yh3246Av3i3mBKF11q25J4kp8nYsI3KUxOkHzGFlRlv
	nyYsme4nrPdS2tDTHqg7P+Zno05yzPgWO6kRxQb3p1NwWNd12b07DrFF+di0L+lKH2RdCQRVUXM
	CozrB56N0c+ErjnOI0HwFgZn9NwBUs+NjvIgfw9s1/ndLsNRPkLAE5eu6yHk6ErnIIHyhlRyUZp
	Ko3OQIg9y5XS+2iOQnnmw=
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr14102197eec.14.1796633041330;
        Mon, 07 Dec 2026 00:44:01 -0800 (PST)
Received: from localhost.localdomain ([47.147.141.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm44581728eec.2.2026.12.07.00.44.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:44:01 -0800 (PST)
From: Rohithmatham12 <rohithmatham@gmail.com>
To: mchehab@kernel.org
Cc: hverkuil+cisco@kernel.org,
	hyeonjunhong330@gmail.com,
	duoming@zju.edu.cn,
	akpm@linux-foundation.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rohith Matam <rohithmatham@gmail.com>,
	syzbot+0d6ef2b7ceb6014d756c@syzkaller.appspotmail.com,
	syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Subject: [PATCH v8] media: siano: fix URB work teardown
Date: Mon,  7 Dec 2026 00:43:53 -0800
Message-ID: <20261207084353.28974-1-rohithmatham@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Rohith Matam <rohithmatham@gmail.com>

smsusb_onresponse() reinitializes the URB work item immediately before
scheduling it. If teardown races with a queued work item,
cancel_work_sync() can observe workqueue state with WORK_STRUCT_PWQ
still set and trip the workqueue warning reported by syzbot.

The teardown path also has related lifetime bugs. URB_FREE_BUFFER makes
USB core free a smscore-owned buffer, and a work item can submit an URB
after usb_kill_urb() has already returned. If that submission fails, the
worker keeps ownership of the smscore buffer and the streaming pipeline
loses an URB.

Initialize each work item before any error path can tear down the device,
remove URB_FREE_BUFFER, stop resubmission before killing URBs, and kill
URBs again after canceling work so any URB submitted by an already-running
worker is completed before buffers and the device are freed. Return the
smscore buffer if URB submission fails.

During teardown, wake workers blocked in smscore_getbuffer() by adding an
abortable buffer wait. Then cancel work before returning any URB-owned
buffer to avoid racing with workers that are still using surb->cb. Guard
the wakeup because early probe failure can call teardown before coredev is
registered.

smscore_getbuffer() waits in an uninterruptible state, so the existing
wake_up_interruptible() cannot wake its waiters. Return the buffer to the
pool before calling wake_up() so both USB and SDIO waiters observe an
available buffer when they wake.

Fixes: 564246fd3ff4 ("media: siano: Fix coherent memory allocation failure on arm64")
Fixes: ebad8e731c1c ("media: usb: siano: Fix use after free bugs caused by do_submit_urb")
Reported-by: syzbot+0d6ef2b7ceb6014d756c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0d6ef2b7ceb6014d756c
Reported-by: syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9fe09db3795456e0b442
Tested-by: syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Tested-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Signed-off-by: Rohith Matam <rohithmatham@gmail.com>
---
Changes in v8:
- Add a Fixes tag for the commit that introduced URB_FREE_BUFFER.
- Explain why the common buffer wakeup change also affects smssdio.
- Add Hyeonjun's Tested-by from the QEMU reproducer run.
- No code changes from v7.

Changes in v7:
- Rebase onto media_tree master at b4e3c4b6a36f.
- Add the October report and syzbot Tested-by after the reproducer passed.
- No code changes from v6.

 drivers/media/common/siano/smscoreapi.c | 14 ++++++-
 drivers/media/common/siano/smscoreapi.h |  2 +
 drivers/media/usb/siano/smsusb.c        | 56 +++++++++++++++++++------
 3 files changed, 59 insertions(+), 13 deletions(-)

diff --git a/drivers/media/common/siano/smscoreapi.c b/drivers/media/common/siano/smscoreapi.c
index 017629e3c..23be7347d 100644
--- a/drivers/media/common/siano/smscoreapi.c
+++ b/drivers/media/common/siano/smscoreapi.c
@@ -1644,6 +1644,18 @@ struct smscore_buffer_t *smscore_getbuffer(struct smscore_device_t *coredev)
 }
 EXPORT_SYMBOL_GPL(smscore_getbuffer);
 
+struct smscore_buffer_t *
+smscore_getbuffer_abortable(struct smscore_device_t *coredev, bool *abort)
+{
+	struct smscore_buffer_t *cb = NULL;
+
+	wait_event(coredev->buffer_mng_waitq,
+		   READ_ONCE(*abort) || (cb = get_entry(coredev)));
+
+	return cb;
+}
+EXPORT_SYMBOL_GPL(smscore_getbuffer_abortable);
+
 /*
  * return buffer descriptor to a pool
  *
@@ -1654,8 +1666,8 @@ EXPORT_SYMBOL_GPL(smscore_getbuffer);
  */
 void smscore_putbuffer(struct smscore_device_t *coredev,
 		struct smscore_buffer_t *cb) {
-	wake_up_interruptible(&coredev->buffer_mng_waitq);
 	list_add_locked(&cb->entry, &coredev->buffers, &coredev->bufferslock);
+	wake_up(&coredev->buffer_mng_waitq);
 }
 EXPORT_SYMBOL_GPL(smscore_putbuffer);
 
diff --git a/drivers/media/common/siano/smscoreapi.h b/drivers/media/common/siano/smscoreapi.h
index d945a2d6d..f8a9e6ef7 100644
--- a/drivers/media/common/siano/smscoreapi.h
+++ b/drivers/media/common/siano/smscoreapi.h
@@ -1117,6 +1117,8 @@ extern void smscore_onresponse(struct smscore_device_t *coredev,
 
 extern
 struct smscore_buffer_t *smscore_getbuffer(struct smscore_device_t *coredev);
+struct smscore_buffer_t *
+smscore_getbuffer_abortable(struct smscore_device_t *coredev, bool *abort);
 extern void smscore_putbuffer(struct smscore_device_t *coredev,
 			      struct smscore_buffer_t *cb);
 
diff --git a/drivers/media/usb/siano/smsusb.c b/drivers/media/usb/siano/smsusb.c
index 0fdc2e095..98ae94e19 100644
--- a/drivers/media/usb/siano/smsusb.c
+++ b/drivers/media/usb/siano/smsusb.c
@@ -58,6 +58,8 @@ struct smsusb_device_t {
 	unsigned char in_ep;
 	unsigned char out_ep;
 	enum smsusb_state state;
+	bool streaming;
+	bool stopping;
 };
 
 static int smsusb_submit_urb(struct smsusb_device_t *dev,
@@ -71,8 +73,14 @@ static void do_submit_urb(struct work_struct *work)
 {
 	struct smsusb_urb_t *surb = container_of(work, struct smsusb_urb_t, wq);
 	struct smsusb_device_t *dev = surb->dev;
+	int rc;
 
-	smsusb_submit_urb(dev, surb);
+	if (!READ_ONCE(dev->streaming))
+		return;
+
+	rc = smsusb_submit_urb(dev, surb);
+	if (rc < 0 && READ_ONCE(dev->streaming))
+		pr_err("smsusb_submit_urb(...) failed\n");
 }
 
 /*
@@ -143,19 +151,22 @@ static void smsusb_onresponse(struct urb *urb)
 
 
 exit_and_resubmit:
-	INIT_WORK(&surb->wq, do_submit_urb);
-	schedule_work(&surb->wq);
+	if (READ_ONCE(dev->streaming))
+		schedule_work(&surb->wq);
 }
 
 static int smsusb_submit_urb(struct smsusb_device_t *dev,
 			     struct smsusb_urb_t *surb)
 {
+	int rc;
+
 	if (!surb->cb) {
 		/* This function can sleep */
-		surb->cb = smscore_getbuffer(dev->coredev);
+		surb->cb = smscore_getbuffer_abortable(dev->coredev,
+						       &dev->stopping);
 		if (!surb->cb) {
-			pr_err("smscore_getbuffer(...) returned NULL\n");
-			return -ENOMEM;
+			pr_debug("device is stopping\n");
+			return -ESHUTDOWN;
 		}
 	}
 
@@ -168,20 +179,34 @@ static int smsusb_submit_urb(struct smsusb_device_t *dev,
 		smsusb_onresponse,
 		surb
 	);
-	surb->urb->transfer_flags |= URB_FREE_BUFFER;
+	rc = usb_submit_urb(surb->urb, GFP_ATOMIC);
+	if (rc) {
+		smscore_putbuffer(dev->coredev, surb->cb);
+		surb->cb = NULL;
+	}
 
-	return usb_submit_urb(surb->urb, GFP_ATOMIC);
+	return rc;
 }
 
 static void smsusb_stop_streaming(struct smsusb_device_t *dev)
 {
 	int i;
 
-	for (i = 0; i < MAX_URBS; i++) {
+	WRITE_ONCE(dev->streaming, false);
+	WRITE_ONCE(dev->stopping, true);
+	if (dev->coredev)
+		wake_up(&dev->coredev->buffer_mng_waitq);
+
+	for (i = 0; i < MAX_URBS; i++)
 		usb_kill_urb(dev->surbs[i].urb);
-		if (dev->surbs[i].wq.func)
-			cancel_work_sync(&dev->surbs[i].wq);
 
+	for (i = 0; i < MAX_URBS; i++)
+		cancel_work_sync(&dev->surbs[i].wq);
+
+	for (i = 0; i < MAX_URBS; i++)
+		usb_kill_urb(dev->surbs[i].urb);
+
+	for (i = 0; i < MAX_URBS; i++) {
 		if (dev->surbs[i].cb) {
 			smscore_putbuffer(dev->coredev, dev->surbs[i].cb);
 			dev->surbs[i].cb = NULL;
@@ -193,6 +218,9 @@ static int smsusb_start_streaming(struct smsusb_device_t *dev)
 {
 	int i, rc;
 
+	WRITE_ONCE(dev->stopping, false);
+	WRITE_ONCE(dev->streaming, true);
+
 	for (i = 0; i < MAX_URBS; i++) {
 		rc = smsusb_submit_urb(dev, &dev->surbs[i]);
 		if (rc < 0) {
@@ -401,6 +429,11 @@ static int smsusb_init_device(struct usb_interface *intf, int board_id)
 	if (!dev)
 		return -ENOMEM;
 
+	for (i = 0; i < MAX_URBS; i++) {
+		dev->surbs[i].dev = dev;
+		INIT_WORK(&dev->surbs[i].wq, do_submit_urb);
+	}
+
 	memset(&params, 0, sizeof(params));
 	usb_set_intfdata(intf, dev);
 	dev->udev = interface_to_usbdev(intf);
@@ -467,7 +500,6 @@ static int smsusb_init_device(struct usb_interface *intf, int board_id)
 
 	/* initialize urbs */
 	for (i = 0; i < MAX_URBS; i++) {
-		dev->surbs[i].dev = dev;
 		dev->surbs[i].urb = usb_alloc_urb(0, GFP_KERNEL);
 		if (!dev->surbs[i].urb)
 			goto err_unregister_device;

base-commit: b4e3c4b6a36fd76f57bf3e48638f68ddecc54ba4
-- 
2.54.0

