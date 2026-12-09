Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853849;
	b=2hKEWpx+kBhRALi/7PHz+fzqDHezv05rbeMbP4fBQLiHqG4WSSfsVy9+6cPCRGwLXmNI
	 LxVaY3iuEeMvemFfaJtbBbCQqZ+SQq7ysFOJKXmaqzGWIsCR49kG27338dTADRLSxcqSS
	 g0keIGtyt/5hRZ+NLSL4HiQFRq+fAja5Dae9xLqTDIZhPq/I7IvFFPHicQWwflKERK4kx
	 3459LY0QL+Vp2RU1SnyXmuxRHOY9HBbC5TQGfNlwI3kkIKUx90fM7KDbFIoc5isTUgZ9y
	 WgSfZPuCWrzCsknRaqyIo/esFosiqk0EA5DvwO7mZRrkQl04fY/iGjJhGYAdm5uivCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oDhQoYPLo03/h1LVYk8tMeM5U3zaT2IYGq/WmZC9lv8=;
	b=IQpcgedc2lke1MHCEVsebnMZIt5Rekkl8VrObDb166ei450c1IZPIxpmG3Lar0LINABe
	 +sEejGRWeIbBLFYW6KsqrWiz98pMj80UF+WH+UtSQPgiUK6sXJ7LYQFni5h6dIJP25nmv
	 zNbRNEfaiGyFc1NQ11WnsPwub9wGeKZ1z6KbBCqfPhM7YA5ue/JV31ejiNYuFugWfLGAy
	 423IMNcbGhz9Jasz9+e7o06GKauTXre68pC6eGve9zIWgQdhniwcuMeAfyUI/kMBfvh/n
	 dsIUdISKufP/TPAlmjMvpoVRWmHKmRgJgEtnOW+oT+2JjVXjb4Czrkdvi0Txbtam16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkJEPZjs;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC329606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC329606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkJEPZjs
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71bf012f440so32243eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853848; x=1797458648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oDhQoYPLo03/h1LVYk8tMeM5U3zaT2IYGq/WmZC9lv8=;
        b=dkJEPZjsSf5JXF2i8FrOH+TuhcvaIFrWXJQN0frz/JvB4RWxNxGn0an8Rh4xFz9R+J
         8Qm8shTLQv8jSjofuYBqinu+UuXIKFtAUkbDEIPiQDrd1hNzB/y2kxTUtNgN4T5xvxJ3
         4xT2GuFrqyLR5+NcivWR3UkFmH0WN/4nvpYZ6SzBr2KAMWdRMN5GUQCbpLTtbc7z/pPv
         GOh2+BpooITsmR7ZhCglRGuSASAPUICjWMT1D28entyx3ctx85klNGJ4XjNsh/jqGXRG
         +Ct5npJo1ZQO4KDBaNMnmaTmcJZdtiRDwZflR6RlE6XlwV8fN6nO9OlwaxTHchkJF16o
         QYBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853848; x=1797458648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDhQoYPLo03/h1LVYk8tMeM5U3zaT2IYGq/WmZC9lv8=;
        b=ynX3jlY2jIpzVVtiwJU71Y3u1WfTTKg+dqklpPcszwZ3Bjh3kO3P3NpeFMjgzmXgtl
         sWohRib+7EpYEHqyD0o6iY1PfI7r/S4IuvhP9WaBNqd4xcJC+F2bcwWabT4/F7AXtR7/
         Zkx7sqYzd5b3OQV+8pHcEbnMTWvUDuV2l1WgirqrQEfsBIegKiyDtlfwi3MYDVMHH8ql
         43a2jUmDccpC9wD/JyXtnxCQ4iWRwZNXyK180ENDklgG84eM+urkaHAHO/ktGpiv7krc
         O+ZnB85mfzbLD3QIxcnxHArA4e3L33pMlkdQJ3vbRqfAaiMAx9KQVbGKnOkyP15hAzj2
         x6ig==
X-Forwarded-Encrypted: i=1; AL+hErEekqD9iixbE9kfErCfPN4kNw6yqMgK+0l9CdxFG6FwcfVrMbpBP8hGSikb8ldweOBe50MIqRsVyWPEojI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RZ5EMEVPdLHFCHinnPrryYLI4XW3kCmZ8WfkIqq1W8YCVQr0M
	OViGjqkbT7CIoS0/Oym51UlsHFxQRAvxUe/hESWTWuJ80lSQE+2bHSJ4
X-Gm-Gg: AZFdTZeU3x5DxeJkPkRlc+J4NRwoz9S7mp5+uWKHv7Yw1no2t4v7hulGkKfE5TpcPhi
	AN6dskjOu9FIOXp/bYtqCFCLAoSa99zqV/i0BSQrl0QyQQLM/wr3wlZSBhsXKciLx3xKqCcO/pf
	erdDHbyehOB/XidynQ9UzKgv+yS1K1Cw7EbiSXGhmE3XRFhkU0yK4NxnlAgAdAUStvpTl99WFvP
	IFF4cnu6XRqxfn8Nsh7HVCylP6Lb052C9ujGpnhKepetxB+2welheBmBzOEJF+5fTAJmuPcCapN
	lGi9ALQEdXObjEKIYmvMFMhdeq1TGWB+7NUSLP5ANByuqLsELDUEH52SdLxQIyPDPbsO68uKXBg
	uB9qVF4LLnrneyo+Nc6o29hEeQsvMvlvphlQZq//H0oU7cjFVUdYm0LaPyrPTfqIbnDNJD8bStF
	8KMgXD1Ko9gZ9wCvdNd0QnzjgkUyF+8jVnv8seqCemd5vH9TMLJyf5IxrDYdSbbxULubzRpv0TR
	bwcsnk5BjFEM7zrB6ljiKpd0Po6KxVeQjb9eMwe9xCTylmZpZEWli3acWAzCQrkaSVINkBl/9GR
	wuEzRZHKYNtuJ0tHRvI2U/GPBnhByU6Xfxzam9Nt7G39UXE6MACDBqBTuC42D4yFhOYqNlxUmRM
	uXj5hO8r1tgRVeLELVFmB538F3Ru0O6g1dleAeFu72mAR8j3A1R0e6GhQwYud/vdemxj2ahNX0h
	cw8TFP7w==
X-Received: by 2002:a05:6820:1c8b:b0:71b:cf5d:a83 with SMTP id 006d021491bc7-71c29bfeaf7mr3626449eaf.52.1796853847774;
        Wed, 09 Dec 2026 14:04:07 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d96c8aasm3297437a34.18.2026.12.09.14.04.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:04:07 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Wed,  9 Dec 2026 17:04:05 -0500
Message-Id: <20261209220405.68881-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Commit 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism") merged
acm->work into the single delayed work acm->dwork so that RX stall
recovery, RX error cooldown (HZ / 2), and TX TTY wakeups all share
acm->dwork.

When a bulk-IN URB completes with -EPROTO or -EOVERFLOW,
acm_read_bulk_callback() schedules acm->dwork with a delay of HZ / 2
(500 ms).  If a bulk-OUT URB completes while that cooldown timer is
pending, acm_write_bulk() sets EVENT_TTY_WAKEUP and calls
schedule_delayed_work(&acm->dwork, 0).  Because WORK_STRUCT_PENDING_BIT
is already set on acm->dwork, queue_delayed_work_on() is a no-op and
leaves the 500 ms timer unchanged, stalling tty_port_tty_wakeup() for up
to 500 ms.

Because acm_tty_chars_in_buffer() returns
(ACM_NW - acm_wb_is_avail(acm)) * acm->writesize (>= WAKEUP_CHARS while
even a single write URB is in flight), any userspace writer polling for
EPOLLOUT (such as pyserial with a write timeout shorter than 500 ms)
sleeps on tty->write_wait and suffers a spurious write timeout even
after the URB has completed.  Sharing acm->dwork also stalls TX wakeups
behind synchronous usb_clear_halt() calls during EVENT_RX_STALL
recovery.

Move tty_port_tty_wakeup() onto a dedicated struct work_struct
(acm->wakeup_work), matching usb_serial_port_work() in usb-serial.
Keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork, and
cancel acm->wakeup_work alongside acm->dwork in acm_disconnect() and
acm_suspend().  Because schedule_work() already re-queues running work
atomically, the EVENT_TTY_WAKEUP flag is no longer needed.

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 16 +++++++++++-----
 drivers/usb/class/cdc-acm.h | 10 +++++-----
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..94c2106 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -608,8 +608,14 @@ static void acm_write_bulk(struct urb *urb)
 	spin_lock_irqsave(&acm->write_lock, flags);
 	acm_write_done(acm, wb);
 	spin_unlock_irqrestore(&acm->write_lock, flags);
-	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
-	schedule_delayed_work(&acm->dwork, 0);
+	schedule_work(&acm->wakeup_work);
+}
+
+static void acm_wakeup_work(struct work_struct *work)
+{
+	struct acm *acm = container_of(work, struct acm, wakeup_work);
+
+	tty_port_tty_wakeup(&acm->port);
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +639,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1421,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1654,7 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1692,6 +1697,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
diff --git a/drivers/usb/class/cdc-acm.h b/drivers/usb/class/cdc-acm.h
index d245e60..1578b54 100644
--- a/drivers/usb/class/cdc-acm.h
+++ b/drivers/usb/class/cdc-acm.h
@@ -80,13 +80,13 @@ struct acm {
 	struct mutex mutex;
 	bool disconnected;
 	unsigned long flags;
-#		define EVENT_TTY_WAKEUP	0
-#		define EVENT_RX_STALL	1
-#		define ACM_THROTTLED	2
-#		define ACM_ERROR_DELAY	3
+#		define EVENT_RX_STALL	0
+#		define ACM_THROTTLED	1
+#		define ACM_ERROR_DELAY	2
 	unsigned long urbs_in_error_delay;		/* these need to be restarted after a delay */
 	struct usb_cdc_line_coding line;		/* bits, stop, parity */
-	struct delayed_work dwork;		        /* work queue entry for various purposes */
+	struct work_struct wakeup_work;			/* work queue entry for tty wakeups */
+	struct delayed_work dwork;			/* work queue entry for error recovery */
 	unsigned int ctrlin;				/* input control lines (DCD, DSR, RI, break, overruns) */
 	unsigned int ctrlout;				/* output control lines (DTR, RTS) */
 	struct async_icount iocount;			/* counters for control line changes */
-- 
2.39.5 (Apple Git-154)

