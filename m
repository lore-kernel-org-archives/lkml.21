Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131121;
	b=FbLnjzKga2mUNolvIY8p9KIiisCAwQvofSJfjE78H3B8DWXU67PpnF2X9fOUyR+bZw20
	 Lo/3prMXPaFvOUqYknyt6RuowAOV27x6tN0PkXA8w9mK1cvzjYordo3ALaCwO2RfZlS4a
	 G0B0dlVOSgGrvepVCS4nTAuQHnXsQtq/s1WdqF8LJW7cHNm+XxDjyWnpHxmZK7ivrhK2W
	 x2NEAyCUWu15NADBd7qnJ9oV03qoqA14nsab9JP5Bqrh4vcfPQLYGOXKwIC8zDwaBED5W
	 k4VBoDcmuzSTDOqrDQjsIkroQ4Vn2z007pl0O2+tLygYW/Ij61CNOfqJulSh9HhE57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C0bEXzdsB5thtuaHk2wJgjGPV3vG8NflAGVQKdLNW/s=;
	b=EvYh55WX/QJVZQg8n69Xjk0VAWQ+3ofCiiXD7QsLqkgfEC2v1dn41HREyHTQvDYP5z/a
	 pRoww4CBW3x1A9rGv6153gNFkhbj7pYWPvnvxRYK2hHn5dkezFNiPMbjfKuT5q3NjSEWU
	 xpZczLT/DLyNbd7iyJDLUchwY7jqxSJBIU0Ijhj52ACtWt+o0BD8aM1FQOju9dEjayXPD
	 b+zBpSN3Bq2y63GUwAmHoiQ+Fc5WbCAJygsAtA+D2nO4FM1rjPAdisvai/Xs9iChav2/A
	 IK0iwp6kxQPZQTUbojcMYMpskrLj+ArvS+C6rKE0N0exy+qFm+7yrpDQuvTN7AH4C+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1lO1brL;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57266606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57266606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1lO1brL
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cded697ba49so908984a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131120; x=1797735920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C0bEXzdsB5thtuaHk2wJgjGPV3vG8NflAGVQKdLNW/s=;
        b=C1lO1brLzdNCLsHVz0dpkZAeZC6Xtkb97UcbGZTxc2V86BkfnQyQ7HZeI4t81qPBCn
         Ys6wOxQJoCeXkE+dwFsJe2MsMy179liswzYp+T55xLNZs/fhU78ANV+dkD6VyvpmMjyc
         8KcGDSrPeIRAtVRANQiAAx1fy7ywuqy90CsQ4LpODd2yR02Slm+Byxi6dSKjE7NPwa9Y
         VFwgiPb+lrvKQ7emC+75yW/Myo11q1/VV0l8mWqMLZpI1X+GXY5V61fhQMdSnyDRfsoA
         aGWB3tyUJ3qsiu3mhs9AozEVgXdMkK+VS7r13jHftV+XQmBXvtthovHx8YadjY28O0ip
         wndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131120; x=1797735920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0bEXzdsB5thtuaHk2wJgjGPV3vG8NflAGVQKdLNW/s=;
        b=c5BzaSwcPtyC9AM+tnmf5JcB8uc7ZbnnaAfHvrlE5d69ZgcNXCneppiM+KFPlLngzA
         rbOP2MQ36SN3UH/UgvJ7f9ZAADfk3peAT/uioi1icUvZN1eO/Ac+gPRNXqd/WxPLdWNE
         ApdzRK+graQAFuAJkzA3+Pt3xm8cZxPBKHhWlgDQfKRyJgYMIHTLkTMNS7XoBXtUsnau
         0la085DPVWGG3ixG7iIu0a6uei8AUVlWDtGbe+zx0YolWoFEdF95fP56UXrctAbIQPph
         c6FP+tVXL1/9Cd6I+uPvyh1i3deU3Ts0Pgqlo/mWwMvEjsxpvr54F0QxKEL66dFc39Tr
         4u1g==
X-Forwarded-Encrypted: i=1; AL+hErFDct4a8N6Uvtvckysj0I0+/B1jsx6s2iI0e4vQ9FxQd4zmYt1cPTLHe6pjFskPRGFhLcpMMe5/BX95ueE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/ApF7YS2vswKbkTPcY1+KTRG3Altb7SAR3HQ3YfTVGD5B580r
	dKSBvWUNrzxLG46f9CB1onoGwjsqTGw6z1qDaR6ehBt06DQcNDUX1ch0
X-Gm-Gg: AZFdTZeK7RkixPpLNAu6rAO3cl9mFwHAu6zgiPPe9BicjaScdeabucMXidgoIaC0iCp
	dERpQ+o9Q6av+Pf/MYiUCxydE3W9RrT5+lr9rUZlDIFJY8EnTtPgOXT1bLj4skVa1nD6mvTVlqC
	UmEtYX7i1qI4ZeA2fNukOYlvUgkn/RZApi+j1ZWzFyO93gxsGXbBrKdPOSEL39kacCwNAdI3T5r
	65F4zPOTSl5xt4/ZGGMBtTJFgNSa45tzUV/dNlmi/4s/ZxpMsWOyfLURjBWIEwU90w5fvALzCSP
	xwwfcKjafDu38YDuIOA1LaT9aECDPqC7hR9wNZSNuxpS+ifHX7tkeKVjphRZp5YdMkGgppOKAYo
	0DbL6Q/dHyGuujo59ny+/js3eBUfbTpDRriuUKZFW5jq18aVjR8UVqeQPVSj9v0zmG5DbpbcZhC
	NcO22Y6/iSKt1xNxqvo55kKc/ubFDrY7y71VYj+8zta1Udz/2gpxmQ4633fpYnrW47tD18lXCNU
	uHEwQCf0WGXLHwOL9r7VU8zawTa5rTOE+RZbvWl0lS9K+mALl+EsrVdQy30j64skUW7ODyx6vNV
	zE73GSaqAQqAReiXv693wjv1Ka4ig0RyPKHaZq/oSWGjgpnNG5w61vzh3Y/mJDofLGYfg1LnUFp
	Pd+TNY0Px2WYfnWDDyvg=
X-Received: by 2002:a05:6a21:4ea2:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-422f4142807mr2564236637.51.1797131119625;
        Sat, 12 Dec 2026 19:05:19 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe782fsm274594a12.22.2026.12.12.19.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:05:19 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	andriy.shevchenko@intel.com,
	hvilleneuve@dimonoff.com,
	u.kleine-koenig@baylibre.com,
	ilpo.jarvinen@linux.intel.com,
	whiteberg@arista.com,
	john.ogness@linutronix.de,
	ansuelsmth@gmail.com,
	wangfushuai@baidu.com,
	crescentcy.hsieh@moxa.com,
	matwey@sai.msu.ru,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Cc: baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH] serial: 8250: Fix RS485 timer cancellation deadlock
Date: Sun, 13 Dec 2026 11:04:58 +0800
Message-ID: <20261213030458.123667-1-shanshanzhang711@gmail.com>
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

serial8250_em485_destroy() can be called from ->rs485_config() while the
UART port lock is held.  It calls hrtimer_cancel(), which waits for a
running hrtimer callback to finish.  Both em485 hrtimer callbacks take
the same UART port lock, so the following lock cycle is possible:

    CPU A: ->rs485_config()
           hold uart port lock
           hrtimer_cancel() waits for callback

    CPU B: hrtimer callback
           waits for uart port lock

The wait path can sleep on PREEMPT_RT and busy-waits otherwise, so it is
not valid under the interrupt-disabled port lock.  Simply changing to
hrtimer_try_to_cancel() is also insufficient because a callback that is
already running may still dereference the em485 instance if it is freed.

Detach the em485 state under the port lock and mark its timers stale.
Queue a work item to cancel and free it after dropping the lock.  The
callbacks ignore detached instances, so a still pending timer can fire
safely while waiting for cleanup.  Re-enabling software RS485 returns
-EBUSY until the old instance has been released.

serial8250_unregister_port() flushes the cleanup work before the port is
removed or potentially reinitialized.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_core.c |  1 +
 drivers/tty/serial/8250/8250_port.c | 62 +++++++++++++++++++++++++++--
 include/linux/serial_8250.h         |  3 ++
 4 files changed, 63 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..0337646edd7b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -235,6 +235,7 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 void serial8250_em485_start_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
+void serial8250_em485_destroy_flush(struct uart_8250_port *p);
 extern struct serial_rs485 serial8250_em485_supported;
 
 /* MCR <-> TIOCM conversion */
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 42319843cb5b..685ce7b0fcf7 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -951,6 +951,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 		guard(uart_port_lock_irqsave)(&uart->port);
 		serial8250_em485_destroy(uart);
 	}
+	serial8250_em485_destroy_flush(uart);
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	if (serial8250_isa_devs) {
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..ec331ebaa124 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -33,6 +33,7 @@
 #include <linux/uaccess.h>
 #include <linux/pm_runtime.h>
 #include <linux/ktime.h>
+#include <linux/workqueue.h>
 
 #include <asm/io.h>
 #include <asm/irq.h>
@@ -522,6 +523,7 @@ EXPORT_SYMBOL_NS_GPL(serial8250_clear_fifos, "SERIAL_8250");
 
 static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t);
 static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t);
+static void serial8250_em485_destroy_work(struct work_struct *work);
 
 void serial8250_clear_and_reinit_fifos(struct uart_8250_port *p)
 {
@@ -571,6 +573,10 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	/* A previous instance is still being released by em485_destroy_work. */
+	if (READ_ONCE(p->em485_zombie))
+		return -EBUSY;
+
 	if (p->em485)
 		goto deassert_rts;
 
@@ -604,21 +610,41 @@ static int serial8250_em485_init(struct uart_8250_port *p)
  *	The function is supposed to be called from .rs485_config callback
  *	or from any other callback protected with p->port.lock spinlock.
  *
+ *	hrtimer_cancel() may wait for a callback which takes p->port.lock, so
+ *	the timers cannot be waited for while holding that lock.  Detach the
+ *	instance and release it from em485_destroy_work() instead.  A later
+ *	serial8250_em485_init() returns -EBUSY until the instance is freed.
+ *
  *	See also serial8250_em485_init()
  */
 void serial8250_em485_destroy(struct uart_8250_port *p)
 {
-	if (!p->em485)
+	struct uart_8250_em485 *em485 = p->em485;
+
+	if (!em485)
 		return;
 
-	hrtimer_cancel(&p->em485->start_tx_timer);
-	hrtimer_cancel(&p->em485->stop_tx_timer);
+	em485->active_timer = NULL;
+	em485->tx_stopped = true;
 
-	kfree(p->em485);
+	WRITE_ONCE(p->em485_zombie, em485);
 	p->em485 = NULL;
+
+	queue_work(system_wq, &p->em485_destroy_work);
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_destroy);
 
+/**
+ * serial8250_em485_destroy_flush() - wait for detached em485 instances
+ * @p:	uart_8250_port port instance
+ *
+ * This function may sleep and must not be called with p->port.lock held.
+ */
+void serial8250_em485_destroy_flush(struct uart_8250_port *p)
+{
+	flush_work(&p->em485_destroy_work);
+}
+
 struct serial_rs485 serial8250_em485_supported = {
 	.flags = SER_RS485_ENABLED | SER_RS485_RTS_ON_SEND | SER_RS485_RTS_AFTER_SEND |
 		 SER_RS485_TERMINATE_BUS | SER_RS485_RX_DURING_TX,
@@ -1360,6 +1386,9 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 
+	if (p->em485 != em485)
+		return HRTIMER_NORESTART;
+
 	if (em485->active_timer == &em485->stop_tx_timer) {
 		p->rs485_stop_tx(p, true);
 		em485->active_timer = NULL;
@@ -1546,6 +1575,9 @@ static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t)
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
+	if (p->em485 != em485)
+		return HRTIMER_NORESTART;
+
 	if (em485->active_timer == &em485->start_tx_timer) {
 		__start_tx(&p->port);
 		em485->active_timer = NULL;
@@ -1554,6 +1586,27 @@ static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t)
 	return HRTIMER_NORESTART;
 }
 
+static void serial8250_em485_destroy_work(struct work_struct *work)
+{
+	struct uart_8250_port *p = container_of(work, struct uart_8250_port,
+					       em485_destroy_work);
+	struct uart_8250_em485 *em485 = READ_ONCE(p->em485_zombie);
+
+	if (!em485)
+		return;
+
+	/*
+	 * The port lock is not held here, so waiting for a stale callback is
+	 * safe.  It has already seen p->em485 != em485 and will not touch the
+	 * hardware.
+	 */
+	hrtimer_cancel(&em485->start_tx_timer);
+	hrtimer_cancel(&em485->stop_tx_timer);
+
+	kfree(em485);
+	WRITE_ONCE(p->em485_zombie, NULL);
+}
+
 static void serial8250_start_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -3236,6 +3289,7 @@ void serial8250_init_port(struct uart_8250_port *up)
 	struct uart_port *port = &up->port;
 
 	spin_lock_init(&port->lock);
+	INIT_WORK(&up->em485_destroy_work, serial8250_em485_destroy_work);
 	port->ctrl_id = 0;
 	port->pm = NULL;
 	port->ops = &serial8250_pops;
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d91c0477be9d..4a073532d3cc 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -11,6 +11,7 @@
 #include <linux/serial_core.h>
 #include <linux/serial_reg.h>
 #include <linux/platform_device.h>
+#include <linux/workqueue.h>
 
 struct uart_8250_port;
 
@@ -173,6 +174,8 @@ struct uart_8250_port {
 	void			(*dl_write)(struct uart_8250_port *up, u32 value);
 
 	struct uart_8250_em485 *em485;
+	struct uart_8250_em485 *em485_zombie;
+	struct work_struct	em485_destroy_work;
 	void			(*rs485_start_tx)(struct uart_8250_port *up, bool toggle_ier);
 	void			(*rs485_stop_tx)(struct uart_8250_port *up, bool toggle_ier);
 
-- 
2.43.0

