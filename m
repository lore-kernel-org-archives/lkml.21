Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917333;
	b=I/ufGbCprWqoJAJrm6tRhD8IKMrDBjpXZe18KXKFgna7tbEZj5pFLpVeMzwgAZN0rKna
	 vlXursJqj5tGWYn4kD71vZVlLjeMfgSV9RXQ2V4wURAS2HveoNNcdmY3ijWuiccSTLh7S
	 3lI3gmdRJEU+vH0Z+V0/6XFoh6p60X1qs5i+hLu8VRzy5jkgBmKOI0SVmwcXCh/brENbs
	 sR5shdnWqYrQ6j/NsN8Ffdq0lPedBVIJU+Z//Tm4+VMdKPLG17m1iuxPWKw31Dqpq0Dto
	 XNtrJik50wqT42IYAukOl69/Ihp45x+ggQPmHwrhuK2P9/BXFcN97xxHVawgoiyXW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
	b=11V0QG7yI8IjIN8gMRdGhYWvfhg7fSVc3C+1TTjKVa4ehvJMJj5WNj4FB6aGfd/y7W56
	 Kn2870jEyoRkwid8FGJA+ozCgZATEw/fnb2pDOmDNbsfR2x87TcmQvY/Ji8Yt+2kKM2u+
	 vjKrE+wou6SiE6zdfOUzyQr75hyanI/Tz1iuiQ/iFRUY5laUi7FrhM/8ho0hc1PcWYqNd
	 UXiQAl7NltJttQbJn28gBcP9Y4tw6TXOsxnXURjgeWMdB8Dky7Gbj3a//6aqyAMJX2O6+
	 X8Ta+mxhXef0LY3cUezvTVc3hoJPAZTj3WarFWZoHiftlf7r1zwZwwputFQomZKam9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbPj7bJ0;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A13F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A13F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbPj7bJ0
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-843b6f8e2c7so14866a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917332; x=1797522132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
        b=jbPj7bJ03J/XdVbkPBjBRKHYuPzsxr7dMIpfjLBYyrJTKJyflvFz5VmeFPfpbjRI0l
         Yo5fZGPVK+rlZD9xvlX4aZUPGwX4gIof9plRGg+CaRtm7Cxezl4cJTqtdDZCyREm8kMI
         /fA9JYprGSs64+R0k1O/3IKJzSWLwYj2ESNdiGtsiHUzCwLuvL7da5y4EHqhDzpJTRyZ
         cRkq3jsFKiMkdBvw3+lD5/a1NXyrS1jE/4LXBkmSmNHgi+0xFhwoIq2VvG3/GOkgtulq
         tHB5XAPASMip/wRheH8pYGG+LsGJhJFa2apR/THdhfKQDxoEufRjYjymLwMKxtNmJVU0
         5I6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917332; x=1797522132;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
        b=cVUS+0qgbouWAjAZIfrlFjtMm9wkzCxu8XA3rluj2GUMiEbW+E7GuhoXI6hz4Oqgij
         gvMbaIcNWDMIMv4pGNBK09QOjubB9c61G4iAUAPXWvBlsrWwVmSmCeZoTCKNfQ+IHxcW
         HmJq60wooq4bsmeh6jOXZ4JRWqjG4/nAGRdE4GZNw+vwT9T43LU+ZCpmGcDH8X1dKsAw
         E7k442kENM3JyW1sqY4Oj2Jml0wcT50aX9HzCLECwlO2/a8PHIX7WpRemhgZYKl6r4RY
         9Pn99XEh5azcKX3CGhRl265e5a9+grBHMganL5P5w859PouO3EBnYzUlI1l5HjCR3L25
         NtFA==
X-Forwarded-Encrypted: i=1; AL+hErE9H0QWMmVrX2eIh+p2bqELR9VFW//6HK5bDqLCkfHbePTQME5ZuF2SVAKhXbwUJtrf1Y6obNk3zMqFUvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uNmikoh1GjoXbkiVjyTeLmuncFW2/iEwFmxV/rk4J2AQ1/PPj
	i7T07KTheQ6bhbeBAqjaHObMvpMpS+iPEADti3GrIKauWNZ3gLPy/teYUBvNaw==
X-Gm-Gg: AZFdTZd+nQZbFFOd9fgUUrntguXMHdW8OTdeSPQE287txp0/RwzQE3I13nMXNgXIHNp
	KwdsYjGisjpcsfWLngkM3/ZrsUJ1E10xA/D9/QvhaFa0Jj0u0w5f/A+yUXcvg3JS4kk4q+EZaBx
	1yPjWPXPvcIq3PHcapetXx+n7Is0tzJiTVyrYS9s6pQjT7Ux+I9P9Dy6CnSrd16vmz1SqkbbqjP
	soyX6B3THH/Q1Zccq6zOfsDt8fXTee4WlQeF5eVyqhAR8oN9LtnJdifDVxybRFe/YeT8R8uxaHn
	52gaHj3BanA2dfCTl0kAIKyhxRqjubBm0k32TloqTsIo5AlFBZTPfGFfN/FZTl91cy4CkwsInNR
	WV5Q0opVSvBAYogTNkXNGnIUetHNBiHrEiXORODlcfiOx7LsivFstAQiEb1O59aGkq4Mkuu9Avj
	m9XkXxbZkLbWK0d5O5i2RlaQCtu89FzY/j/QBreaToxCiGX4bZFcfLUu8rhS7m3WaoBggIk9YAE
	LOmTVfarmCYCRiQEnZUWhefydfMb4wq1eHBBjv0dGU19LCgn2zfassmt5DpJe7WX4+1uLPyETF8
	piTvhxyDZ+V+8aIT3gP66yBOMMpZaxK5zNzbzoxIi/r13HC+TN4DeyHrFceSKSZlOYzZwDzXjWx
	0erH3nGgU+okpjxN94azkWcBe5ssEjrgS9UrI0yXLkiP3a+Jq6Nr/Swp0pwoRql5l8TSWDSMcZQ
	s=
X-Received: by 2002:a05:6830:25d3:b0:806:d79a:c932 with SMTP id 46e09a7af769-8643c55b92amr4941855a34.20.1796917332226;
        Thu, 10 Dec 2026 07:42:12 -0800 (PST)
Received: from localhost.localdomain ([66.244.70.40])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm5985731a34.1.2026.12.10.07.42.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:42:11 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Thu, 10 Dec 2026 10:42:09 -0500
Message-Id: <20261210154209.78149-1-chinmay.singhania@gmail.com>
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
(ACM_NW - acm_wb_is_avail(acm)) * acm->writesize (typically >=
WAKEUP_CHARS while even a single write URB is in flight, e.g. 1280 bytes
on 64-byte full-speed bulk endpoints), any userspace writer polling for
EPOLLOUT (such as pyserial with a write timeout shorter than 500 ms)
sleeps on tty->write_wait and suffers a spurious write timeout even
after the URB has completed.  Sharing acm->dwork also stalls TX wakeups
behind synchronous usb_clear_halt() calls during EVENT_RX_STALL
recovery.

Move tty_port_tty_wakeup() onto a dedicated struct work_struct
(acm->wakeup_work), matching usb_serial_port_work() in usb-serial, and
keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork.

Keep EVENT_TTY_WAKEUP in acm->flags so that cancelling acm->wakeup_work
in acm_suspend() does not lose a pending wakeup event:
- Set EVENT_TTY_WAKEUP under acm->write_lock in acm_write_bulk() and
  return -EBUSY on autosuspend while EVENT_TTY_WAKEUP is pending so
  runtime PM does not strand a waiting writer before wakeup_work runs.
- Clear EVENT_TTY_WAKEUP via test_and_clear_bit() in acm_wakeup_work()
  before calling tty_port_tty_wakeup().
- In acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
  and EVENT_TTY_WAKEUP is still set (after system sleep), or clear
  EVENT_TTY_WAKEUP if the port is not initialized.

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
Changes in v2:
- Keep EVENT_TTY_WAKEUP in acm->flags (set under acm->write_lock in
  acm_write_bulk(), cleared via test_and_clear_bit() in
  acm_wakeup_work()) and close both PM races spotted during review:
  * Return -EBUSY on autosuspend (PMSG_IS_AUTO) while EVENT_TTY_WAKEUP
    is pending so runtime PM cannot strand a writer waiting for wakeup.
  * On acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
    and EVENT_TTY_WAKEUP is still set (after system suspend), or clear
    EVENT_TTY_WAKEUP if the port is closed (including ALWAYS_POLL_CTRL).
- Link to v1: https://lore.kernel.org/r/20261209220405.68881-1-chinmay.singhania@gmail.com

 drivers/usb/class/cdc-acm.c | 27 +++++++++++++++++++++------
 drivers/usb/class/cdc-acm.h |  3 ++-
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..054fc98 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -607,9 +607,17 @@ static void acm_write_bulk(struct urb *urb)
 
 	spin_lock_irqsave(&acm->write_lock, flags);
 	acm_write_done(acm, wb);
-	spin_unlock_irqrestore(&acm->write_lock, flags);
 	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
-	schedule_delayed_work(&acm->dwork, 0);
+	spin_unlock_irqrestore(&acm->write_lock, flags);
+	schedule_work(&acm->wakeup_work);
+}
+
+static void acm_wakeup_work(struct work_struct *work)
+{
+	struct acm *acm = container_of(work, struct acm, wakeup_work);
+
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		tty_port_tty_wakeup(&acm->port);
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +641,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1423,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1656,7 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1679,7 +1686,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	spin_lock_irq(&acm->write_lock);
 	if (PMSG_IS_AUTO(message)) {
-		if (acm->transmitting) {
+		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
 			spin_unlock_irq(&acm->write_lock);
 			return -EBUSY;
 		}
@@ -1692,6 +1699,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
@@ -1710,6 +1718,13 @@ static int acm_resume(struct usb_interface *intf)
 
 	acm_unpoison_urbs(acm);
 
+	if (tty_port_initialized(&acm->port)) {
+		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
+			schedule_work(&acm->wakeup_work);
+	} else {
+		clear_bit(EVENT_TTY_WAKEUP, &acm->flags);
+	}
+
 	if (tty_port_initialized(&acm->port) || (acm->quirks & ALWAYS_POLL_CTRL)) {
 		rv = usb_submit_urb(acm->ctrlurb, GFP_ATOMIC);
 
diff --git a/drivers/usb/class/cdc-acm.h b/drivers/usb/class/cdc-acm.h
index d245e60..6291c61 100644
--- a/drivers/usb/class/cdc-acm.h
+++ b/drivers/usb/class/cdc-acm.h
@@ -86,7 +86,8 @@ struct acm {
 #		define ACM_ERROR_DELAY	3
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

