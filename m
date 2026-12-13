Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128674;
	b=cQv/Aa+RjIqxCkMKFPhfgpkHa4WTlLzVUCahNTcMJ3SEP9vXYTZ2+ifjNxfDxGtHz3cz
	 SXhdRpdVlMvIXLJPA/Ftgt3hfzkpX6VAtJDMg346Snn2QHTiPTpkoQUSL1H2xSomy/+y9
	 ZmR+GmuivKRiwwmrpMA/FeS0l8N88jMzjJ43NDJ8k12u3S0NCLvl7VaFBZ/Dd14KKdwSF
	 1j73IxmYrEC2O6TJIs4r2VQe4ga1lkiuDf25fpSLze1+EnUYIq3Eqg4EO6rV8oByDtK9t
	 FNgOGYzRihLijrXvuZloY691QDJ0JESZrkZSCTecZS0sWNiYTduUjnB742bpcWWSd7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
	b=zSTERwpIFHIgFNXAui27mfZ6RrSuqlMtnbtlJtA2Vy6HP5O7+V2kw2UfCdgJLSjYKT15
	 dLvEfu/8exdY0yEDK+xtWV4P5Uei9Dvc4qazqpCILBPpgBrohA7meV823Ma8BKsBvKkXv
	 uj8vscYA4WffybF24ZzizfySi1t1NuajFMUH7aqCOvmOkCZQR7xvRUdT/tz0yzAvJdvah
	 Zp1+bbb1Izn8JE9nTQsCao93U9xSOIUR2D9fJxX4P5ALesuCk5uTLeKqqkUhaN7rUHpkn
	 JjD6UwtsZqjDyxKXX5b88Jgm7OmAEkdkE3LnciWCCmQgiSX33QPrxEdK4CfcZLqeZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdN7HjBs;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF00D606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF00D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdN7HjBs
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so10700895ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128673; x=1797733473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
        b=qdN7HjBsVAm5IxCTIqbcQGtXkyHS3TXLZlJpxX8kY4CMI5AtUkw6HZQIovIA83nkYM
         OojSsAPAfhLO3foMgwMjo0h7IZkgXR3hfXaEPGdxcfLmFf456jbWVZLqyxKjqfWaOE+6
         mxqceYf/UTSM1pw1RQFPIveWjFcpl4PdjKiKjMV7u+wALnfTmR1cmVGl63IWFwTGMb2h
         yiOIOy7zXjeRzBGMaUCdzNr4KFSaPzlAp3VEs0Wyv2QUyy5OWuR1XxhT3JSR1wEfx1OS
         yorefTGe7zFxC4TqaxiF0w8/Ep5zjg2G28b1/e4aX6/oo5BD78oLu6n/t1XAaJf2ceBm
         //5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128673; x=1797733473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6zHTe6HEiBGYCUST7pM0XkOlRA/QRDBH0pnvLAMiPE=;
        b=a3k+8qllYB9Fl2IDEQYBy1JwqHtItISCt9hJ6h8B9YPEyjCHunb5CGnbQIYEWpil4E
         +NWxk4JlTITht8WRTmxDgSBqhEw5XvpoeuRJoUxVKxQae3K6YrMDxN+ggskOfXrSwgNe
         RWnRS0pU9Elx4zxPVutWRY8mQu1sLT57oAZOiCZMkL2sY6TjoneRB7dAOuAkAiekdlvd
         InEW3NGsEmQGXCDnJNECPFTm+Y/unKEbWMY3KI57hjvzTHy8DoMNF7R6FaCvpxjeMm4V
         4IeELgXL0CUEtu1qKxVtRPublyaZzExyKJSvASQASyvZdTZwps1GRBcjyI8QR/a5UjId
         e9PA==
X-Forwarded-Encrypted: i=1; AL+hErE7Wu1HauZz3OPOqhZyQmgvGaGRx/s6k7UDc89/ScePskfPzSQ6qMRHnBbmAaTYAAcytu+4dJdospFqik4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C99+WAiP3bPPRk1F1waMJysQyQrFRDE0OUA4fLKKB6nCOmtNY
	DgkZVLl5Wxf6IfGbtBDIBX98gP5gT348U21dKMc8YNHf/uk8XlBNpIj8
X-Gm-Gg: AZFdTZdYhcSBwBjokQg7jXh5DV8BNFe5g2HJI+O3JHCXAXkVkJqltssXaN5EUsaO14X
	LJN5HGlh2P2azCxasC2jREkI6lhqwafKqy3/FIyV2s6tyHbdB/vPzagLpWJGpJKUY9tC5sMl166
	jITBNYCckd3Vpqhz9l1rxNk/BPDeLY1e4duR8NVvXomg8IfMP0EO59rDlGMk81dtAVjRl81NWem
	gaNSEcOwDMHeVdxCIk7c0ZnOor0JrNxoqcGQYPzRxfRaBpVucVTblPuNZjEuNmwll8vDI/RvBIn
	HX9xXk1u4tfDFdwtUYZ7pm9ZqEavrRPVeJM/fS3Cg82r/8s43mrm34c/bnns5Qf8R4t8Rim7csX
	Bxz88ha3Zb4QR+s93IKRYjaIFc9LpMxvsih0/Cgtvt8jJi3Yb3M2EgVtZQJcMM5N5yv0MZnKAFd
	4r4hLE4pLVJIg2ovmJZIJLPxJVy8eX32vMUKe967UcJNSkT41yOTgKzCBC9cul/Q9g7rEdjkBm5
	JNRmKw61o+XEzE9Nn4njkhVKMKckUY5mCiAJP74117ejuO4OEsn/LeEomb6xYfLf6XuoSgRhqCx
	YfeZUr6oqN7M6Xfqd76yRYLaf8/agb8OBjF5DzVqTr0yn4gCPekTo+tfCGHSctfrETxtpqtm0X4
	XYc0LFJU4JzoBvaHnGQ0=
X-Received: by 2002:a05:6a20:7d99:b0:41d:ec38:6c57 with SMTP id adf61e73a8af0-42341815fd7mr1671180637.40.1797128672860;
        Sat, 12 Dec 2026 18:24:32 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-95-40-187-104.ap-east-1.compute.amazonaws.com. [95.40.187.104])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbd95a4sm242393a12.13.2026.12.12.18.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:24:32 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	John Ogness <john.ogness@linutronix.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH] serial: 8250: Pin runtime PM across RS485 stop delay
Date: Sun, 13 Dec 2026 10:24:23 +0800
Message-ID: <20261213022423.117892-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The RS485 stop-delay hrtimer is not marked HRTIMER_MODE_HARD.  On a
!PREEMPT_RT kernel it therefore runs in hard interrupt context.  Its
callback takes the 8250 runtime PM guard, which calls
pm_runtime_get_sync(); if the device is not active, the runtime PM core
can wait and the callback can sleep in atomic context.

Commit 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
removed the irq_safe runtime PM flag which had previously made the
callback's synchronous get safe.  The generic RS485 stop-timer path was
not updated at that time.

This is reachable on UART_CAP_RPM hardware, currently OMAP, when the
hardware falls back to software RS485 and a nonzero RTS-after-send
delay is configured.  After the last FIFO byte is written, the stop
timer may be armed and the TX runtime PM reference can be dropped
before the timer callback accesses the hardware to deassert RTS.

Keep an atomic noresume runtime PM reference for the armed stop-delay
window.  At that point the device is already active by the normal TX
or stop_tx reference, so no synchronous resume is needed.  Track the
reference with a new rpm_held bit and release it from the stop timer or
from the em485 destroy path if the timer is cancelled first.  Use an
asynchronous autosuspend put, which is atomic-safe.  This preserves the
existing RTS timing and avoids sleeping in hard IRQ.

Fixes: 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 49 +++++++++++++++++++++++++----
 include/linux/serial_8250.h         |  1 +
 2 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..f2812bd2d016 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -585,6 +585,7 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	p->em485->port = p;
 	p->em485->active_timer = NULL;
 	p->em485->tx_stopped = true;
+	p->em485->rpm_held = false;
 
 deassert_rts:
 	if (p->em485->tx_stopped)
@@ -608,14 +609,24 @@ static int serial8250_em485_init(struct uart_8250_port *p)
  */
 void serial8250_em485_destroy(struct uart_8250_port *p)
 {
+	bool put_rpm = false;
+
 	if (!p->em485)
 		return;
 
 	hrtimer_cancel(&p->em485->start_tx_timer);
 	hrtimer_cancel(&p->em485->stop_tx_timer);
 
+	if (p->em485->rpm_held) {
+		p->em485->rpm_held = false;
+		put_rpm = true;
+	}
+
 	kfree(p->em485);
 	p->em485 = NULL;
+
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_destroy);
 
@@ -1356,16 +1367,30 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
 			stop_tx_timer);
 	struct uart_8250_port *p = em485->port;
+	bool put_rpm = false;
 
-	guard(serial8250_rpm)(p);
-	guard(uart_port_lock_irqsave)(&p->port);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (em485->active_timer == &em485->stop_tx_timer) {
+			p->rs485_stop_tx(p, true);
+			em485->active_timer = NULL;
+			em485->tx_stopped = true;
+		}
 
-	if (em485->active_timer == &em485->stop_tx_timer) {
-		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
-		em485->tx_stopped = true;
+		/*
+		 * This reference was taken in atomic context when the stop
+		 * delay timer was armed.  Release it only after leaving the
+		 * port lock, although the async runtime PM call itself is
+		 * also atomic safe.
+		 */
+		if (em485->rpm_held) {
+			em485->rpm_held = false;
+			put_rpm = true;
+		}
 	}
 
+	if (put_rpm)
+		pm_runtime_put_autosuspend(p->port.dev);
+
 	return HRTIMER_NORESTART;
 }
 
@@ -1388,6 +1413,18 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	 * AND flush RX FIFO if required.
 	 */
 	if (stop_delay > 0) {
+		/*
+		 * The hardware is active here: serial8250_start_tx() has the
+		 * TX runtime PM reference, or serial8250_stop_tx() has a
+		 * synchronous reference.  serial8250_rpm_put_tx() may drop the
+		 * TX reference before the stop delay expires, so keep another
+		 * reference until the timer has deasserted RTS.
+		 */
+		if ((p->capabilities & UART_CAP_RPM) && !em485->rpm_held) {
+			pm_runtime_get_noresume(p->port.dev);
+			em485->rpm_held = true;
+		}
+
 		em485->active_timer = &em485->stop_tx_timer;
 		hrtimer_start(&em485->stop_tx_timer, ns_to_ktime(stop_delay), HRTIMER_MODE_REL);
 	} else {
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d91c0477be9d..c4811b94c131 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -103,6 +103,7 @@ struct uart_8250_em485 {
 	struct hrtimer		*active_timer;  /* pointer to active timer */
 	struct uart_8250_port	*port;          /* for hrtimer callbacks */
 	unsigned int		tx_stopped:1;	/* tx is currently stopped */
+	unsigned int		rpm_held:1;	/* stop delay pins runtime PM */
 };
 
 /*
-- 
2.43.0

