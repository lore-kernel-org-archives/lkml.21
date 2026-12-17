Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521684;
	b=ZlFMdus/4XeJynvVS6enUgDePyV3PN5YMF6Le0pcbcKix22fI+v11D2gD88IFR5WnZPV
	 fCUpQIkSL01cEexfi+x7ZM59fOWHAQu14VMllKvJo9xBj5gEMhGqwVk5bylBGbP5s3mGQ
	 KdQj+lsI+sea5lTwPqt1SaD+kObl35BxgfO10Kr9QZL9O768sjQG9flCwov4+sj7nEPH3
	 dyzNNjptqQjiepATBc9mcGSF6ZqEAL9iZoou7rXhFVStXYVO/2dKoiiyy3J2CgxPOjWSo
	 NS4etv6MaOfsWH/wmVVf/AxGECLwXP072qvZQBCrpWQJmpQZFH78ZXVZf+YA1svWPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HpCWzjCU6c8+iHEwUiVxHo++/kYXbr4gKm+QWiU1fk=;
	b=opV2cAW2zSslXdm5Nw0dmoIH2JLZGsq4NrfAUlhlLXaMQ8JmgfMpJFKgToGJzWmYe+uS
	 hYM9TTeFfm8/Sr/B0qO7EXu2cVlCwIJDCQ8EUsG4E4so8xFLGbN6bPvoYhG3DWvtp/cic
	 0xJv8fcrcHzIhKEUbJmRidJMVWHd2jcgCVEbpFXtgLIYoP37KkeM24CJ9aK9J6EKkDaA+
	 RvC0xvraKvg8Tcp1+TSAPMgduOZkd7P5XpwW5BKsv4iDKuz4X9PlTgE2yYQquoVgNIT/1
	 ZOs5rN+flASuGWaLZ6Wu6Le5MlA2MxXeLlQ/CIzT7SZaLTHmZfyWh5X0c9X9rDKsxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eny752b7;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FC7606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FC7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eny752b7
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf160dso712658c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521682; x=1798126482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2HpCWzjCU6c8+iHEwUiVxHo++/kYXbr4gKm+QWiU1fk=;
        b=eny752b77b1nY9BuxdqmJxzmCrpTghFECSv7oyZAKLPXL0MZPCu1cUH+y19VDbTYk8
         tPXIVAx1kHQCOtdc9+c487YVJ6CMODCUv2dljo/+/yQZ65hoyc09+MiygME9ouUUZxPx
         US7q17dxQRfj1tEjUmnkilZ9taBx2DPXbMOV7uYc0fo05bKxNthFojDnTF31Jq5T+RdU
         pvYod66/nkFUNpl3jKvxlBbjLco+Awvelp0Vv2NVjOtMzqnlliZp0VJzPeKm9UW894UX
         qcRJaOCdyIl46D43E+N451vbdKXkgMGTBilrVs1MzF29Y8As9ccISOp+4AnXnSRB+7i4
         7rdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521682; x=1798126482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HpCWzjCU6c8+iHEwUiVxHo++/kYXbr4gKm+QWiU1fk=;
        b=bSrxOQlirSIf9qeurRDl9TVYZjglKrwvItBxTj2rHWtt34tuAHCZnrV+GS1Qfx/F13
         SsrFL6ZrjanRJvgsi3tnO6nGo6N8CLYkNxezF16TFX9438A8BNr8cvyQMt25xmiD3/io
         kimBeWQfgwJZUoZT6ntzPu0Rz/V07gVrH50EOJmGMLrkSXR1aqVRcbYFpFK2OOZmFWwV
         I2qS/EqQSFi/7/CG3EYBBZsAnw4LfPh+M0vFYZSYTuwdhRic6Tj1/fcArgHZjB1PjKKx
         PBK+Buua/fUFxnIyYqvttI704dJwPyW9KF8HCtAiTzYoZE/qoKV6fqyfxzKdtKyIcWEK
         LpmQ==
X-Forwarded-Encrypted: i=1; AL+hErHcGeGw6xnLW9qq47xNLUhLDsw9/wPnjCAm+MgzMHX1eOS3OExUCWYyGhQBt4zfMNwaLXklRl1u3rG2lbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPPuXWiocwOJ4iCFJhkleCMN6QEUhcx8Dc3IcuVM0nef71c+80
	nzXtpzFi3xATV8at5Vmeo3YA9DPjL81hhVUKbzCt2uaiUZIDclUkyHEx
X-Gm-Gg: AZFdTZdRBWEMiuO/zr0s9EXZnmXDz3f5cWesu+2HTdsOvW7wftpJHclKovLAtcQ30Ty
	f1TOpiw9d4/iAW+QB9SJ1WbGZ7DawlEWJ0HzslgDIBF68NRtezfLai2cQ7a5u99PZNBY8wcHJjd
	ujlxZMH0RWduHp/mQCtT/z7gfnHxic8PLVTZu23u2JtYuxUa9tAIch1aYHt3qdKaiwdss3gHDuG
	ED+5CC9itMaGOu1s0ll88mjHdve6wdpH5/dqAnB5RntS4EniPcEjuvFP8V2d8xJGhzPjMqW1WDJ
	9xgrHt2VuGOJhJpasmNZbieBYD8xsKnp7gIpBcTP/GxW2oe+KcoRfX2DYKOYtymhagbUnvXP3Gh
	quVeDH5SGIHWuVmGKHT6LAHosKgCYMB9MMvG2sdJtA4/ZLQF8D32J6FxqbovBvoXogGGvuKoKw0
	0lxOmUFxcr4hrDNIczHmFMp5uoQkblfJLBG4AfnPg+EIbtzn9C71EU8mQSenIkmH9AB4arh32Sm
	LKRuoCW6XKyen+zebHwUOBLchq3nNzy+0adIxqflyMef3XblnWi4YhX8OFxyej4kKR80YEdgf+U
	Z5oFFejvtZ5dnFmswrTcMJuLjlxoo6YkM9f99fsuLs8Yba1Ek4r29eGO0OE=
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr1985879c88.17.1797521681839;
        Thu, 17 Dec 2026 07:34:41 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm17728384c88.12.2026.12.17.07.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:41 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Thu, 17 Dec 2026 23:34:34 +0800
Message-Id: <20261217153434.3949054-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

uvc_ctrl_add_event() calls uvc_pm_get() and uvc_pm_put() while holding
handle->chain->ctrl_mutex. Both acquire dev->status_lock, establishing
the lock order ctrl_mutex -> status_lock.

However, uvc_status_start() and uvc_status_stop() wait on
dev->async_ctrl.work (and uvc_status_stop() can call
uvc_ctrl_status_event() directly) while holding dev->status_lock, and
uvc_ctrl_status_event_work() acquires chain->ctrl_mutex. Subscribing to
a control event with V4L2_EVENT_SUB_FL_SEND_INITIAL while async control
status events are arriving triggers a circular locking dependency and
can deadlock:

  WARNING: possible circular locking dependency detected
  repro_20_sub/165 is trying to acquire lock:
  ((work_completion)(&dev->async_ctrl.work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560
  but task is already holding lock:
  (&dev->status_lock){+.+.}-{4:4}, at: uvc_status_put+0x1a/0x60 [uvcvideo]
  Chain exists of:
    (work_completion)(&dev->async_ctrl.work) --> &chain->ctrl_mutex --> &dev->status_lock
   -> #2 (&dev->status_lock){+.+.}-{4:4}:
          uvc_status_get+0x1c/0x60 [uvcvideo]
          uvc_pm_get+0x2b/0x50 [uvcvideo]
          uvc_ctrl_add_event+0x120/0x1d0 [uvcvideo]
   -> #1 (&chain->ctrl_mutex){+.+.}-{4:4}:
          uvc_ctrl_status_event+0x3e/0x120 [uvcvideo]
          uvc_ctrl_status_event_work+0x19/0x70 [uvcvideo]
   -> #0 ((work_completion)(&dev->async_ctrl.work)){+.+.}-{0:0}:
          cancel_work_sync+0x69/0x80
          uvc_status_stop+0x39/0xb0 [uvcvideo]
          uvc_status_put+0x44/0x60 [uvcvideo]

Call uvc_pm_get() before locking chain->ctrl_mutex and uvc_pm_put()
after unlocking it when V4L2_EVENT_SUB_FL_SEND_INITIAL is set, matching
uvc_v4l2_unlocked_ioctl().

Fixes: a03e32e60141 ("media: uvcvideo: Turn on the camera if V4L2_EVENT_SUB_FL_SEND_INITIAL")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/media/usb/uvc/uvc_ctrl.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_ctrl.c b/drivers/media/usb/uvc/uvc_ctrl.c
index d2f722b..e4173ea 100644
--- a/drivers/media/usb/uvc/uvc_ctrl.c
+++ b/drivers/media/usb/uvc/uvc_ctrl.c
@@ -2298,11 +2298,20 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 	struct uvc_fh *handle = container_of(sev->fh, struct uvc_fh, vfh);
 	struct uvc_control_mapping *mapping;
 	struct uvc_control *ctrl;
+	bool send_initial = sev->flags & V4L2_EVENT_SUB_FL_SEND_INITIAL;
 	int ret;
 
+	if (send_initial) {
+		ret = uvc_pm_get(handle->chain->dev);
+		if (ret)
+			return ret;
+	}
+
 	ret = mutex_lock_interruptible(&handle->chain->ctrl_mutex);
-	if (ret < 0)
-		return -ERESTARTSYS;
+	if (ret < 0) {
+		ret = -ERESTARTSYS;
+		goto err_pm;
+	}
 
 	if (__uvc_query_v4l2_class(handle->chain, sev->id, 0) >= 0) {
 		ret = 0;
@@ -2315,15 +2324,11 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 		goto done;
 	}
 
-	if (sev->flags & V4L2_EVENT_SUB_FL_SEND_INITIAL) {
+	if (send_initial) {
 		struct v4l2_event ev;
 		u32 changes = V4L2_EVENT_CTRL_CH_FLAGS;
 		s32 val = 0;
 
-		ret = uvc_pm_get(handle->chain->dev);
-		if (ret)
-			goto done;
-
 		if (uvc_ctrl_mapping_is_compound(mapping) ||
 		    __uvc_ctrl_get(handle->chain, ctrl, mapping, &val) == 0)
 			changes |= V4L2_EVENT_CTRL_CH_VALUE;
@@ -2331,8 +2336,6 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 		uvc_ctrl_fill_event(handle->chain, &ev, ctrl, mapping, val,
 				    changes);
 
-		uvc_pm_put(handle->chain->dev);
-
 		/*
 		 * Mark the queue as active, allowing this initial event to be
 		 * accepted.
@@ -2345,6 +2348,9 @@ static int uvc_ctrl_add_event(struct v4l2_subscribed_event *sev, unsigned elems)
 
 done:
 	mutex_unlock(&handle->chain->ctrl_mutex);
+err_pm:
+	if (send_initial)
+		uvc_pm_put(handle->chain->dev);
 	return ret;
 }
 
-- 
2.34.1

