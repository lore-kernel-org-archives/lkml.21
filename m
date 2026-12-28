Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482115;
	b=5oDgARRDd0YVlLbWFQryB3lOb2wWfg1WzPLqKyRiAqJV2jXpqQ1SpKFzS8Ae/IFR/OQH
	 R6Hj3bOgSK/3XHq6i+DHPGNxT4sa9VHi+4iMKYg9SAgn569TXkecxlTZY5TiJigwSDKep
	 HWwb9nZ7Moh9juUD3D8WAECZyKRtq0DVUaYmHTKGld9fPrbfu8/E+TJkUKETrIjNr/1Ua
	 w+M4UGQet0roB70j7AImbJn/+RqN7PpVxLIQiXrLFJ2rUicr27pQqDrmTTrdt9tRnn6OG
	 9ksttZ6mKblnjgfP4p1UY6BRfje4hc524ZzaQW22FGfyheuGhXXoHnKC5I5Wxnr+/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
	b=ARjDeOXKQB2chfIB5K70Hx7/oXpTU9+r3zrwSiicKjx7isl4uY2NEhdBv7TlTpBLIBZP
	 33ev3auYln8FvTItmGgdzZk5TagUXg0yBCCjXOpLgB3X456eaSAF/zNXpUKTg0BNrAcu8
	 B94rQ6m7ZMO+xF58Mey2c5mAM5NjcBXNAji+yBiX9SoBRCqCPbmQkiAbzOhaLjbuqr/pS
	 49nBuXbCLC6FOpTpVq+mEtTX3vAHOafJzK3VPUI+FnJK5QwQy9cVf5lhIAol/Mr8H7UFv
	 A74qe6fEHmS9YFcjrjoEBVwa7AtWBB7DX1PiJPgAolHfYOJ9c7EJces6LoLlQbRhhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=YlcwEU8K;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A20606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A20606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=YlcwEU8K
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso39751225e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798482113; x=1799086913; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
        b=YlcwEU8KDg6OgAU4etlHFD0a0o7ojKxvrzlBDgzPi4NGwNuntdF7wxvr6s64+Q2k69
         QFfOo826wj0phQTlpp/GDJdyey74q7JlmJy+qhXhscknqkvSHHa3LrhQ0MHfNVToNHpV
         jCsejcD29kac3I/5bKAwRImFc2mgsTKeVxO96niNARUww27o+Ge28rdq0B/TkSRAkkwz
         kte5VEAzgJ32ixJ0rPnCEqydIz7iLkYxcAw0+AHXLXS/8sISzClOdTW/qUpyKpSJt9c8
         wYwb+mAwp3EqruEX2Y4WbhBnJ5TNh/X95Rj0r0ctJOC2Ym73pZ9lDDBNx6JhTxTQNzgF
         pKwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482113; x=1799086913;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
        b=n6V0kbUsUU4m5kqERVr1oWojxnXqLmkjRlkm3mmypPfOlb36lQKTJSvMy0NNo7jOWs
         PBGcNogEvfUVZPNXUWkRqdJ7z+m9XcbgR2L08NUk6YsKoang0fZTbws617keUQL5wqON
         EAG2xVpoA+dd5HeWHqDCY0bs3GmWUvbakRSi/jxB/CxTm+uEfAosaeO0QCituuc/RJte
         2R7h9XJZTi+S0qjwmtcCiXC0sfEMcARS0yB7OsHT9U4Ox5sgoVtZxVPrAHAcZlltfxiE
         1gHDTpKidjZtXGDKR2vOQFFuqrfd88pxn0rQk/lzelxfw25whQPvBpnwRlGghyJ67EdK
         1qWQ==
X-Forwarded-Encrypted: i=1; AL+hErFkKgQjZRWR1qCPTvP0P2F2tAcxbkKmC66DZcOzfLHVy0jZoezvAJVbxvdyIYv95If3qFhOKhhfcdjJwRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUVl2B/ON6nVgugbKP7z6SlkmvVwA582/vGXFAYmd/mMPZE4rM
	apGkBqFJ8P9bbR3VDT65vrV7IwdbavGkqlGOUve5qthL02Atzb4c7XX2N0Bbw5DTR5NVcCiy7Rj
	geHFUFDo=
X-Gm-Gg: AZFdTZcXBxCge0GMXCTRA9fYVuV2vwv3Oh1uJTkzcTURgNoGGOTNsggfwHzJG7+Y5gn
	BALWwIhBx7845pZk8V9+vSDoOKNwbSRjS3E4LApk6WB5WFzQZZTEtdRENvKOFCp3GkSbUUn/kKO
	ny6PACEODOnoeoVYXshQy5TKIAZGyVWzZ6/zV+5Il4L7/l3H9Yqf8nSQM+WLx2kwhY1iM9YHyDF
	twiFb+CQ67QuHtuXIV1me1zlCaVbnMRXx7bbOemsZx6mKWyzvZ2D2OrgN0wNTvw9tlgwW/rNINp
	syuZT63RP7ugForUYAK0ocNValckexdlCnxSh9IwFpY2hI65HhlBAvgSvfE+AorNxKrm8/iVnIB
	8ImU5tO+PObO7jQizgC4EMN3MwMSCZPahWIbtV2qNgw7VL3X31RGyjwp+jRZ/MsSRMsGF/pPn9I
	XebfvfKQPaowf2T/fAGCGDeF7oeP+ibGNVqzweyE+NQ0QlQ9O+ioGy3MJQuyQIc0e76QMVM0+CD
	99xbqLVMxP1LJctauqQ22aeOrNO5wWnx3N9s8Ov9K0LjjsqDkmCLDig20KKpi9mn1bRp/qiiNAz
	wf0XGDXTq9r+79WVG/J50VeG4uY922pFSW1fonb8zXo09XRVtP8GbqKPfWXjadoaTsEUilHMQPg
	sU9hoz3BrzPI5Nzc1hCZqY213RpHhsq1Dfg==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr321019565e9.14.1798482112873;
        Mon, 28 Dec 2026 10:21:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm500805315e9.3.2026.12.28.10.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:21:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Mon, 28 Dec 2026 19:21:33 +0100
Subject: [PATCH] drbd: wake the receiver throttled at max-buffers when
 pages are freed
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-drbd-max-buffers-wake-v1-1-66d51564f0bc@linbit.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSQqAMAxA0atI1ga0qFWvIi5am2oQB1IcQLy7x
 eVb/P9AIGEK0CYPCJ0ceFsj8jSBYTLrSMguGlSmqlypGp1Yh4u50R7ekwS8zEzYFLoqrfG11g5
 iuwt5vv9v17/vB9k2wKZnAAAA
X-Change-ID: 20261228-drbd-max-buffers-wake-94765baf877d
To: Jens Axboe <axboe@kernel.dk>
Cc: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, drbd-dev@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
X-Mailer: b4 0.14.3

From: Lars Ellenberg <lars.ellenberg@linbit.com>

When a device holds max-buffers pages of received data,
drbd_alloc_pages() sleeps a full 100 ms, even when local writes complete
and free their pages a millisecond later: nothing wakes it. On a
Secondary the receiver thread does the sleep, so replication throughput
is capped at about max-buffers pages per 100 ms, 80 MiB/s with the
default of 2048 and 4 KiB pages.

Fix this by waiting on a wait queue that drbd_free_pages() wakes when
pp_in_use drops below max-buffers. The wait still ends after 100 ms and
then allocates anyway, so max-buffers stays a soft limit.

Do not wait at all for read_for_csum(), which asks for a non-blocking
allocation: return NULL, and the checksum based resync retries later.
Until now it slept in the worker thread, which also sends the
application writes.

Fixes: d5dd409812ec ("drbd: Remove the open-coded page pool")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_int.h      |  1 +
 drivers/block/drbd/drbd_main.c     |  1 +
 drivers/block/drbd/drbd_receiver.c | 31 ++++++++++++++-----------------
 3 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/block/drbd/drbd_int.h b/drivers/block/drbd/drbd_int.h
index 20899a0d7e45..5a8958fdb5b1 100644
--- a/drivers/block/drbd/drbd_int.h
+++ b/drivers/block/drbd/drbd_int.h
@@ -902,6 +902,7 @@ struct drbd_device {
 
 	struct list_head resync_reads;
 	atomic_t pp_in_use;		/* allocated from page pool */
+	wait_queue_head_t pp_wait;	/* pp_in_use dropped below max-buffers */
 	atomic_t pp_in_use_by_net;	/* sendpage()d, still referenced by tcp */
 	wait_queue_head_t ee_wait;
 	struct drbd_md_io md_io;
diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 38026d38aa38..22eca5bc214c 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -1974,6 +1974,7 @@ void drbd_init_set_defaults(struct drbd_device *device)
 	init_waitqueue_head(&device->misc_wait);
 	init_waitqueue_head(&device->state_wait);
 	init_waitqueue_head(&device->ee_wait);
+	init_waitqueue_head(&device->pp_wait);
 	init_waitqueue_head(&device->al_wait);
 	init_waitqueue_head(&device->seq_wait);
 
diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434dc73a..203fda71f03e 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -85,17 +85,14 @@ static struct page *__drbd_alloc_pages(unsigned int number)
 }
 
 /**
- * drbd_alloc_pages() - Returns @number pages, retries forever (or until signalled)
+ * drbd_alloc_pages() - Returns @number pages
  * @peer_device:	DRBD device.
  * @number:		number of pages requested
- * @retry:		whether to retry, if not enough pages are available right now
- *
- * Tries to allocate number pages, first from our own page pool, then from
- * the kernel.
- * Possibly retry until DRBD frees sufficient pages somewhere else.
+ * @may_wait:		whether to wait while at or above max-buffers
  *
  * If this allocation would exceed the max_buffers setting, we throttle
- * allocation (schedule_timeout) to give the system some room to breathe.
+ * allocation: wait until pages are freed, for at most 100 ms, to give the
+ * system some room to breathe. A caller that may not wait gets NULL instead.
  *
  * We do not use max-buffers as hard limit, because it could lead to
  * congestion and further to a distributed deadlock during online-verify or
@@ -105,20 +102,18 @@ static struct page *__drbd_alloc_pages(unsigned int number)
  * Returns a page chain linked via page->private.
  */
 struct page *drbd_alloc_pages(struct drbd_peer_device *peer_device, unsigned int number,
-			      bool retry)
+			      bool may_wait)
 {
 	struct drbd_device *device = peer_device->device;
 	struct page *page;
-	struct net_conf *nc;
-	unsigned int mxb;
 
-	rcu_read_lock();
-	nc = rcu_dereference(peer_device->connection->net_conf);
-	mxb = nc ? nc->max_buffers : 1000000;
-	rcu_read_unlock();
-
-	if (atomic_read(&device->pp_in_use) >= mxb)
-		schedule_timeout_interruptible(HZ / 10);
+	if (may_wait)
+		wait_event_interruptible_timeout(device->pp_wait,
+						 atomic_read(&device->pp_in_use) <
+						 drbd_get_max_buffers(device),
+						 HZ / 10);
+	else if (atomic_read(&device->pp_in_use) >= drbd_get_max_buffers(device))
+		return NULL;
 	page = __drbd_alloc_pages(number);
 
 	if (page)
@@ -149,6 +144,8 @@ static void drbd_free_pages(struct drbd_device *device, struct page *page)
 	i = atomic_sub_return(i, &device->pp_in_use);
 	if (i < 0)
 		drbd_warn(device, "ASSERTION FAILED: pp_in_use: %d < 0\n", i);
+	if (wq_has_sleeper(&device->pp_wait) && i < drbd_get_max_buffers(device))
+		wake_up(&device->pp_wait);
 }
 
 /*

---
base-commit: b4157e095cd34c055d821541deaec9dab2d71209
change-id: 20261228-drbd-max-buffers-wake-94765baf877d

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

