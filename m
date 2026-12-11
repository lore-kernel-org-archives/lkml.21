Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000418;
	b=EQ2ShzP7LjVE4HslI9S6wBykzpwxGlyu/aQUsLcpvqxM0zP6j2/9tICsEdfBr4/sVkJM
	 ebhuYzAIBsL14Sw94qSDPRKYIATbBR8tBixrPdq+KMz6feduNYXNIedNID1wIgIoMB4JN
	 r6dRiOehn3OM2kewYXaLor/NQr6SRjtsQ6KhghY/oUrWjFJ4aQL87XQ+oiG41iiFooxWC
	 EFFDGn4c0pIAqydIH3cnFo2DtuMbKeVdCXW0xnk3KfMIJT+qCeOtN1phDKMgDr+OEPju+
	 1uJiOQyNhP9Llnan7DqDrkrxuMh9ZhHaOO/6pH6EundcSKcuOsVVmKSVXpg6uBQO75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
	b=Ry1Rzg3FkjVlzOXPzi5Yenj4bo3OoNLcWRfXNDcxcBGG7FZ77uI7R+ssg36evdoDs7kG
	 nmkBHuiPHDRWsdzhHE6nNTcUvcdLRGEOdcPGvA6oqBxHScaogiSdWoN7i+6l3Z4KlKosU
	 nnGmoSqi6M7ig5PJHBwTu7ELLnNhpeTqKpGyFOdREodwNIq5vqmptF2nChdQdN1uEF5YL
	 s/Aq7YTiKAjEnclM8/YOxc3pvZWP/xPnYbUy7sDBSB9LgWY1p5SIggbrz7+tXSc1+h3yF
	 BNg/6I0GECuAMq1xB7NvWM73ICWpbHEtEbvUYxdjSL9fA2VTQm7L38aw2RUDIKWNLuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="h+/7zqZj";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6C3606A6A1
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6C3606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=h+/7zqZj
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso493854f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000416; x=1797605216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
        b=h+/7zqZjos9hoXZxCjRGM4Cd3G/Oj+eS5HlDnvh3YtpEcWkUiw1Vz96ahTVGMcZXFK
         ZQk2nQ6+lVY81uFA7E1sLTL8jvJPmaxm5RUmETSebS3w8kmPaDk5/xoyRgV0rIj+i0t4
         wQX6LdDbAig46disFyr8vHhZ2fiYsKIg1ZUjbgMzrql7u3h53QzLO7SXkuoGWOyN8ESx
         4l2WL1Petknhqgq9VXhTUI/8qf6qotfgR4sf6QXxttqFjqQf2TqoWFF5eOCRKlr8JLKT
         8r86H+Z1HcKCfTstIqDXXsdQkeojsR6qvvYC88CAZ1SIP/gI0gg5ToRUkvhDBtyFJhtj
         BShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000416; x=1797605216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
        b=F7h9BswLt3tTPNNqELNmeuCl6C3p20s+kGGoNjm2oaW7vKYVUp6TMxZKOC9UJ+fKWX
         xDyc+bxClNIz99WLZ1xW35oulObWWE7NMEiBDWCDQf2Zjy/LzR6j8AhDv0XzXZvXUiAl
         /XBkvKMTrDAGGEtm8ngyHAdHtp/xKrrjrS6nez+1gzWv1MFF3bORxWA1eOhazX4Qs4NO
         OCO/a3wwYCIjUpykDDWGXR30Gyl4Q5DGa7Iegcsx8g3XNi4F5THzjdxsrSmL/gJD7TS+
         dCSoke7wlj8E9D9M4Tg0AnqOXlIAzUP/TJPGCteVHUm8MyBeLWm1F7qWZdTNNNPqLnvM
         3FFw==
X-Forwarded-Encrypted: i=1; AL+hErHInFuKgonAEVC1uXVIw35fPEBROwtdrkwfQh8uTLaWgG3ruZL0oTbwwA7YBXmoYn6E6txwRL+cpJ+Hi6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEXVti/f/kIs/gI9AcqTlUQk0OwiWjh0ZmJgHqL8jpyVc4jopa
	m9AL564VOzOtSEfsCzmAGdib5c+AARJJHqRQZiZQ753t6oTMXDkiD/Eto5RGFgXRGVw=
X-Gm-Gg: AZFdTZeEZ3dGN56B/nULN4/XaehkUU90/kx2SQNfjuDZDjAFHRcbvQeY7Q9shYpN+40
	l2j1Pb8ihd25WPuuWPySzPiBkwnvX43empvQL8GwXorrU/abmwDNkLkA4kI6bxisEDOkk1R85qr
	OoU8/QSfXssqwVeXMm8er4jDSnTz+rV4jL3qrYQVhne1tZU70+3Xbk6Mk8Bs25i8exZrxAr0Mnw
	fIOycKMndliWtzlntod/PGMEfLVcBNHemHgGK6fz35MdOPH5+nsaVmP+84rUPnK5JHk3PdsFJzK
	3HrJkxxZ3qGTPP7w38izeEnZc1sab/DBSl8Cw+ZHa3VLR8ySJ4U4XWGv+C8BszTa5kOy7fpJfT7
	5CusOqyHMXe9PNezbRMuTaBBNOfcuJoFsYX6xqBxaE5aozGJjf8ZpPKTq8bCjWAYIMPyj7uilhU
	VD59GH6p2TVTCD6TcznXvEX0bHLWoQG15PRicxlQNB8zJ4NLbyrc74AQbqXPE3gbActLa7bx/PM
	/G3qh1W/xcJ47Xu1ySZEp+xAYGnsh5u6HZcwW1BUjXO2qZDVfrncN/hXeciuu70Tn0pmyn4yhHd
	MCmx4Lwv9/a2VwA+r5fecg/rvfA3CW7BQ9iHQD/E1gBcgNfr5zCvr/mTO3aKIacnC7cMK0ETUcz
	qZQRySphXepTk
X-Received: by 2002:a05:6000:2505:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e33ef3d94emr5110363f8f.31.1797000416274;
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:53 +0100
Subject: [PATCH 3/5] drbd: shut down remaining device timers on teardown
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-3-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bin Luo <luob87709@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Bin Luo <luob87709@gmail.com>

drbd_init_set_defaults() initializes four timers on struct drbd_device:
resync_timer, md_sync_timer, start_resync_timer, and request_timer.
However, drbd_destroy_device() only calls timer_shutdown_sync() on
request_timer and start_resync_timer, leaving resync_timer and
md_sync_timer unhandled:

1. resync_timer is armed for SLEEP_TIME (HZ / 10) in make_resync_request()
   and make_ov_request() (and for jiffies in after_state_ch() and
   drbd_start_resync()), and is only deleted in drbd_disconnected().
   Because adm_del_minor() allows deleting a diskless secondary minor
   while the connection is still active, resync_timer can still be
   pending or running when the device is torn down.

   Worse, resync_timer_fn() queues the embedded &device->resync_work
   directly onto connection->sender_work without holding device->kref.
   Even if resync_timer were shut down only in drbd_destroy_device(),
   the timer could fire after adm_del_minor()'s drbd_flush_workqueue()
   and before drbd_destroy_device(), leaving &device->resync_work
   linked on connection->sender_work after kfree(device).

2. md_sync_timer is armed for 5 * HZ in drbd_md_mark_dirty(), and
   drbd_md_sync() / drbd_determine_dev_size() only call non-synchronous
   timer_delete(&device->md_sync_timer), so it can also remain active
   or running when drbd_destroy_device() frees the device.

Shut down all four device timers in adm_del_minor() before flushing
connection->sender_work (once the device is committed to deletion), and
also shut down resync_timer and md_sync_timer in drbd_destroy_device()
to cover direct destruction paths such as module cleanup.

Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_TIMERS
enabled using a loopback DRBD pair (two loop-backed resources connected
over 127.0.0.1): 5 cycles of Primary/Secondary replicated I/O data
verification + Online Verify + DRBD_ADM_DOWN, and 15 cycles of live
DRBD_ADM_DETACH + DRBD_ADM_DEL_MINOR while connected during active
VerifyS / SyncTarget transitions, all completing with zero KASAN,
ODEBUG, or Lockdep warnings.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_main.c |  2 ++
 drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index fd83fc492a79..38026d38aa38 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -2155,6 +2155,8 @@ void drbd_destroy_device(struct kref *kref)
 
 	timer_shutdown_sync(&device->request_timer);
 	timer_shutdown_sync(&device->start_resync_timer);
+	timer_shutdown_sync(&device->resync_timer);
+	timer_shutdown_sync(&device->md_sync_timer);
 
 	/* paranoia asserts */
 	D_ASSERT(device, device->open_cnt == 0);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 5c8a3ab326d7..c0eae7e913d4 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4483,6 +4483,16 @@ static enum drbd_ret_code adm_del_minor(struct drbd_device *device)
 		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
 				    CS_VERBOSE + CS_WAIT_COMPLETE);
 
+		/*
+		 * Stop all device timers before flushing sender_work so a
+		 * firing timer (notably resync_timer) cannot queue device
+		 * work onto connection->sender_work after the flush.
+		 */
+		timer_shutdown_sync(&device->request_timer);
+		timer_shutdown_sync(&device->start_resync_timer);
+		timer_shutdown_sync(&device->resync_timer);
+		timer_shutdown_sync(&device->md_sync_timer);
+
 		/* If the state engine hasn't stopped the sender thread yet, we
 		 * need to flush the sender work queue before generating the
 		 * DESTROY events here. */

-- 
2.56.0

