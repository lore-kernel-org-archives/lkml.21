Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947604;
	b=l1i1Ulq7uYOoUI0uyWeJU3yhDyxhCok+HibkaHuHdMHkrXeaIB2gbFKqOAf3/xQOIuEE
	 MTZfikUMVO0EOej4kquwvdlRnzjdimSzjJ0OyXRzz+8PSfbl6n8LCBIl0CD0h0ptTkklj
	 htijcaYxiwv0lS5D2IILGlYUZA7ouvxLpXYw0q7qAY2KFhQU+aZlOvuidMfGaE7ev27dQ
	 lb+tN7cs82w3+t+SIlPcVUpICPJaNyoOUyRnkuCFEYYxQF9KSXRh41zsH5y8+Hyr/gCNU
	 HTPvLWq7RY2pSE/pFAy2YReB7+0o2uYsu7uWfGUez/ogN3CvdV7vz3SGVZ4+j0ZiF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qVeTarDQJ/aVo3JJODCRzGeMSkNROJABB5q6H7SySRg=;
	b=dRUUf1dVPeuYOsc3r5FMvx+vBTK1yopnHlrc3yQC4BO3YI0oLHg7pdn9G+jP+VDJ6kSZ
	 FfPeLyFNLEj258p1mXI5k9HG3o5d0XYlwAVtfkXX1+RImyaJkaqcS4fRYQEPEosbMUYZY
	 1ad0WJ0tnHNRECLw6MuxJ53BoorTChEi2LxmSf9NP2UOwnNUtxEQnPlIHSYkR10Iuyws0
	 /gVu1qGM42oSKbgy2RgejWJS4rC6CFjcI9RpMYfKsRddyuHpuea3QfAqq4hPelaymk1Ka
	 a/hyPKfV1uqwioWD/gPBmAN9uJXkUVXlYcpuwdnJDHHmjd/PRPgdmQwxWEkQQcz4Cfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tb/XTirT";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A909606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A909606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb/XTirT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so1362277eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947603; x=1796552403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qVeTarDQJ/aVo3JJODCRzGeMSkNROJABB5q6H7SySRg=;
        b=Tb/XTirTL8MhRSzMusHV2dj98E7dU+ypPWQsZfpvGhPBIaMbsINJBoFi6O6RpB60mc
         HhYtQt6MUxOJaAA4AsspYiAWIwtuXMdzLyr27LUxGpKk+9C+05UC0/nbqRmLUFIo5nr3
         rOhCoxv1av8x/pSmSFqC02/u0fhjgrgcSP2bx0ZQOkAWkt55awMi4MAclg2gZv/L/BiP
         +87cl/LFia0xwGweGfsZTHP2BOXjMuignK8VNow1IRkVNlTklZjRelBhMGXJtibMYgmL
         Ek9qYYD7KkAwjjgmh7YKkUNmHoYKJNC15SWFsUD6Zj7V4d6nZpJdgLtxwWAAmRoTiBBM
         hDRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947603; x=1796552403;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVeTarDQJ/aVo3JJODCRzGeMSkNROJABB5q6H7SySRg=;
        b=MxWFh5/IlycG5/ItHh2nFvUibFihN42nRmR0ihsjJnCF0W2UU0IzLnQ9XXtxsPImpc
         Ggt+iSKWxUAUrkCK/4niSKSjLee8TdsAJZzlJU0A1kwvqJabJRk4cHck7kM9DrfQesPx
         VK23C5rTlOzWvP/+Tq0gGAqcf+GnSJZEN5J9YjZ7nsSQGTOUeOmigybhnb0EXBUkiAri
         sLbS4y7Pn4/wEzjEvwKQWF3Lhjl8xpgRYtEsscfzdNrls/zUyO/37V9tMjBLZEBr7s5V
         mBorWRoT1BRQWFG8jtdxgd7sh8g3klHWmLLHTdbueFoPdrceYMM1I2ezCN6F8N5uMDrK
         6P5g==
X-Forwarded-Encrypted: i=1; AL+hErG8TzBIsV/Ei2FHuNngKxMAC8NecoZycVraDSIejgg2jdo3IJXa9DvDC2MUipOvMZZoa6/wfeF6Eh96Iok=@vger.kernel.org
X-Gm-Message-State: APuU4Z92c+hwKCB91bAbaq81DdDRxNKb/dg0u2dw4G0dT76wmJDhGYVw
	ZwrLt4v+wd+Pkkfo4WIOv3e0mlC+t4U9x3bsIJMUz2SegkhnJU1eDifpdm3cMHvQ
X-Gm-Gg: AZFdTZfYs14TTcT6tem/a1+2NCKzJ3uHp99YCKRodWPT+nvjOyqwZgnQF4uRjyQNa+G
	5wQkPZEGVT/HQ/uCJ/8xq8/q3o3P6+tWjLsTGgHOVaBA0Nob+ltzCX5LP3Hbhh+OQD2sIBPUYo5
	8VaPEOyzfVandkHc5CUOyXmN+Uncu7ngtdGVVtAIslofLiPD8cePdbqMnXmI9QtI8yn779rJwbP
	zWtFEsV40qHT6BXOEZARdR5HiKH87vdSSmGlPBtO3zXhOqnlB73tmJD3l8rq3uUgejFUL3ac2nb
	ZOfbTCWXDhPdcYovUQLrvG0NY2xy4e91nGvX0th/zTKbh4ukjo278QH64cPhjnHuomqnkFGDOC/
	On/rOLc7FfjyANxVJFLJ2+o6/3t/rJ7qBDNLF13wCT1RKHTTZRg0hl1SOfmiHrzEdJ905DDjT8+
	uld7PM/mKqxthHC7ey11Y+2KVRoGpiFtB5rwpyJk4EB3j333Wp/NBLGHw+R1ZQyiEL37CkZBCNg
	SCCXNLheklLqp5pjUyDCFPGnm3nCe/ORQZuhXQzZeP+a4befHrwVV8S/BpiKr8R4DYy5t0Jrc62
	pw0EZCQcRaAD/psE2tvbBRQDieUu1sdLTiEYtODJO/tSuaCmlGJADNhs7cV1wLbiQ05Zuui/z4I
	2h9IvM+osFOsykhZ88YSC3BhXf0nO2wsXxocHcQXYF6KQzLUa5Cs3LktaNeN4t0zf5AsUUCDhxT
	c=
X-Received: by 2002:a05:7300:c3aa:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-385c28baffbmr30932583eec.17.1795947603325;
        Sun, 29 Nov 2026 02:20:03 -0800 (PST)
Received: from localhost.localdomain ([47.147.141.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm108772972eec.10.2026.11.29.02.20.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 02:20:02 -0800 (PST)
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
Subject: [PATCH v7] media: siano: fix URB work teardown
Date: Sun, 29 Nov 2026 02:19:55 -0800
Message-ID: <20261129101955.939-1-rohithmatham@gmail.com>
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

Fixes: ebad8e731c1c ("media: usb: siano: Fix use after free bugs caused by do_submit_urb")
Reported-by: syzbot+0d6ef2b7ceb6014d756c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0d6ef2b7ceb6014d756c
Reported-by: syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9fe09db3795456e0b442
Tested-by: syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Signed-off-by: Rohith Matam <rohithmatham@gmail.com>
---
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

