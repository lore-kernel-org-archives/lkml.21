Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321660;
	b=1DmV5/gCzlwty/Y82kEWZgMHl/pfVV+BylweD8ZC/Q5GJtJc+dhHNPOo2w3zsvPJytAL
	 vPCp6FetOEcxbpQo72f1lYTf0/JD8ype/G0LKigUp5INUVgEezv8fumWXF535QqQn/5Cf
	 1WNteYWe5EcfaDtVFG7zpPTq+N/UjzxU6LhvjUfLSobxsihhFvQ4C1yc/lhn0A5Cr1RI7
	 na3r2cXYeVOSmDJGiRi4zB4ZbGUfNp3TKep5H8bm3l5985GjQxA38zqz2EDNX7WnlSxxX
	 yB5yt0dsDjaCenvJzNKBFOpjIWtLzXzyeTvbK10e2qZGRDI0J+4Y4C+MCpDXnzyJ3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
	b=CVe1/0KLYLZOGIMipE3XghZkk6UZ1ZkTvdKTMHn1zhDaNlNmL3fVcOa80fvF0Qnrmjec
	 PHSzleefZHWk5ciAJpVW8wHRkQPtVHNsBOolKo7VFHnVmqR0kI+Qge8XaYWgDmN/288bt
	 j4VkSpHsRGAbSNHo56KXhgpLF7DGzp08/4DhBXSSLDtRQ6Eu7vcT7+Ke2dwps6EHMIwAP
	 XtpXmqJmCAGLak68VpVBNGDAf5XoTaXgPDtajZ89WUGaEuT49RRy2v/L13cdIMyAQufnp
	 teyi89Fx/HYjG1kK3Pk7FdO6eC0lD9iTOTkuJak55t+aTp3e48a/lx0PU11YaQricpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmegG1u9;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF2060A382B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF2060A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmegG1u9
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-716c0217635so473400eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321659; x=1797926459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=AmegG1u9qgf3h4M4dgxRrn+dJEm2KmjEUIhjPYinLgoSU3JcA4hdCet8bQkpcMN9Qk
         omYe6KfauqUt/rWBHFo4PtH+5EldKuhRafw0x9AEDzLsMWizCUByXoGJZD0Y2P6UlNNb
         zIM5xNagsiwk1QGYtkNkuB0ZiCSvM/DoJskKPV4gM9fx2VMjk9F5LhKutO3GoKvjjxNy
         VSm0Gr9ybvp3Bcm7ghX5O8Qee0+d2V7MIGJ0ts4K/5KEiYNgTptTxbA4HFfUirx9QVsC
         fuvnmNTWfXjvYVcLnMIX6ZCKWRKcK7IT599A5La+WXBmouT+SZWVOosk4FTMvx7L2Dq0
         9mAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321659; x=1797926459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=SDjVLGzQZ7AraoThIol68Q/QJQ7BRBUfcT0KiaQtaZsfVTTGi9NhPisy1V5+xVW2Jz
         UFy6vCes3imdzlaEKyV8TgDZOU08KCf2JjBXZMMm5tS5ifM0jzdkqIBzuN3x5VRybt98
         CdBFxfk8sfMgg3hQ9EhwofmXmpQFCzEATTKbO3oHAKcCgPpnhcvYogcg/88YD7UqP4eV
         wPi5LZMCMHdXeWO7XJQpQQElfqOO68VCsU60ZU3vn9fkrCSWCwXcNz3rtV4qJAr8sWg0
         wfDthm2ubakRxD7bNb5ELqTR2yp0VnK/hmJETpav+ctS5cdeZgRbjPbed6WSYYEkXFn9
         JHxQ==
X-Forwarded-Encrypted: i=1; AL+hErFz3/Mwn34wkZlIpZftOm3M8TXBAbbPUSmk5lyWBbrMg6/oyTBkBB5+SiGESHz+ca/1OijInJrEkx9ruwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/dgDuhMHxta1c1sVUR5WLDTKMb4MgZWMVWoPve8tYdfJPcDQE
	Q/Zea8fy9BfH4RnKIZ8zcX2vKjR3MZgkWM3gvMHiV4Ygl+4M0umGMLU2
X-Gm-Gg: AZFdTZduM/3EHVAj2OSYrT8N/ezT9gmVO8CLmNIF9x12f6rQCrUMOhrzAWHBRxgRC1R
	C7c8XPFgQ2HfhqJFl8YB1ddahtl8BMbGyy+GApGJZ7QEsloeit40vXNKP2uMaxjO3oefljCl3+2
	TI7FpD96aURcT+4+D9G2p1DlNRta6DPv4pPkRFnnZePfsWJOC/0eFmT1L7fRDzrDMoB8adATYbv
	/A2iELC03qDS6vgyguGYHI0OxPoIeGYfhNpTfBKYc/RuQUKknJ+qLd5dwWs4gWndF7OKoCvkzfi
	oYlhvLB6+f1T0PR+Y4z5rB0yKGEVbFSWvAzQOXvXPsN9yKhmMD8SIoeg/X819PQYXKGwyVPNpU1
	4nu+hDS/CZrFYk+EWIo0zwuOT8ViyW091ks7qkiFJ/zAMRfR2pO1+D2I1o7NM4ICZlv09Zcrstb
	YvcxkxV0hC4xR3i9VR5e+RfIR43lKcVTWIfzj6mcUTD8yGUXGS7gx8oORD3b5otm+g+fFXMWoXE
	G9h3aD83sEJBEMbYjWjHUFg14PLEXKBrzvNHi8oiDfC4QZv5YIVwbJ7u1rrI/5gnfg+Qw0J0euP
	Of8O6xp4CRBp3oHxVl9A7IdAC1kDXhp1vW1ZJ7iU7mSrBnn7Fh/S7WTRS3URMmKOvguwSBZZ8XS
	0mR4lbq5fpjriykPkx+jgTg+6kDKo+4yte24tD2Ni1KdYKzgHCyKZTk453jxd11z5JfNIWpMOJp
	wp0zLhc3vlrWJuMNODRGo7qQz0+3xfmQkNfKWAnO4W4GaZgCiV5AzdvNq4GY/qgHWC0o/FgbTfX
	4xeYey1Il8CvdV6fJ3+YVmn2Q==
X-Received: by 2002:a05:6820:80c4:b0:716:f261:d8c0 with SMTP id 006d021491bc7-71db0b95733mr1023960eaf.2.1797321658721;
        Tue, 15 Dec 2026 00:00:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:38 -0700
Subject: [PATCH 13/16] serial: 8250: ignore stale RS-485 timer expiries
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-13-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

A delayed RS-485 timer callback can start transmission or switch back
to receive before the programmed delay expires. While the callback
waits for the port lock, another transmission can rearm the same
timer. Comparing the timer pointer alone then accepts the old expiry.

Check under the port lock that the timer is still active and has not
been queued again. Clear the active pointer before acting on the
expiry. The TXEN workaround can call __stop_tx() synchronously from
__start_tx() and arm the stop timer. Clearing the pointer afterwards
would discard that new timer.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: "Matwey V. Kornilov" <matwey@sai.msu.ru>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 326554739ef1..0cbeb417acb6 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1325,6 +1325,19 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_stop_tx);
 
+static bool serial8250_em485_consume_timer(struct uart_8250_em485 *em485,
+					   struct hrtimer *timer)
+{
+	lockdep_assert_held_once(&em485->port->port.lock);
+
+	/* The same timer may have been rearmed while we waited for the lock. */
+	if (em485->active_timer != timer || hrtimer_is_queued(timer))
+		return false;
+
+	em485->active_timer = NULL;
+	return true;
+}
+
 static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 {
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
@@ -1334,9 +1347,8 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (em485->active_timer == &em485->stop_tx_timer) {
+	if (serial8250_em485_consume_timer(em485, t)) {
 		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
 		em485->tx_stopped = true;
 	}
 
@@ -1482,15 +1494,6 @@ static bool start_tx_rs485(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct uart_8250_em485 *em485 = up->em485;
 
-	/*
-	 * While serial8250_em485_handle_stop_tx() is a noop if
-	 * em485->active_timer != &em485->stop_tx_timer, it might happen that
-	 * the timer is still armed and triggers only after the current bunch of
-	 * chars is send and em485->active_timer == &em485->stop_tx_timer again.
-	 * So cancel the timer. There is still a theoretical race condition if
-	 * the timer is already running and only comes around to check for
-	 * em485->active_timer when &em485->stop_tx_timer is armed again.
-	 */
 	if (em485->active_timer == &em485->stop_tx_timer)
 		hrtimer_try_to_cancel(&em485->stop_tx_timer);
 
@@ -1520,10 +1523,9 @@ static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t)
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (em485->active_timer == &em485->start_tx_timer) {
+	/* The TXEN workaround can call __stop_tx() from __start_tx(). */
+	if (serial8250_em485_consume_timer(em485, t))
 		__start_tx(&p->port);
-		em485->active_timer = NULL;
-	}
 
 	return HRTIMER_NORESTART;
 }

-- 
2.53.0

