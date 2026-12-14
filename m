Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219132;
	b=vwzomv5AyDISzkYocLjxPa5gYe9EJFXO8HcS1u+awc6kYbtmWppvHLKT//4cPV5r5sf3
	 PRrnDZEPYjNoCxF99NKuSKJTxLDlSgTgjI53xwS2wqG/Zfru+FYu5dvXR9HBZAOsRj4Hq
	 TtUXiFu7Gd6beiYzjspbmZ5UjC5VHTlCSxqMdCgXqENiL5Xe5wWpvWEA9JZtA72mHF0SY
	 st+K7mWdwjga40MWdyUivi+aprsY1ZMXg0UdSRDOt5Q0LrcqdB//am1imBn3uKzTzdfNL
	 MUFaW41SX/Poh2Lpv9dnBm0+M0eXnXN9mxJM4njRSHEKwMRkJlMS7waLU0cdTssJv9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=medgLNK0k06ljslaZZNSrInJSvkZdUwZ7hq2siCN6HM=;
	b=xuDvCUsnDUTCwu/0LifN7FDqCugVFoOzfcT+sEq8yzip1p6A8lkx3YAHiwTFNInc65Yx
	 ixZNl8vDHDwAXSQmh4+wxbzYL7s9fX4/Ltr9AYpzyc4XOZqPN5fFXKGEeDmJQT1uIbZH0
	 Av2enlpnooNC/wzbwH/KOu4Q/iUl4x9a1OazxwXkNg9kIIU0Rg4rMkansj6TZihC4y2gK
	 r7PvBzG4siFZ+oJRoXar2sH6hHxp4htAKsK1nF+JFh0Dw8FEhfGD93a0XAyDvnMA6r+C1
	 XOI0oqbOqLCBCA0va5AoE4XEoPZYofINK6NATJhdHgwWAM4NV0UcyHUDCaQkCibcvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maWzEz+1;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACB1606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maWzEz+1
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57e4bd7fb1eso933497b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219131; x=1797823931; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=medgLNK0k06ljslaZZNSrInJSvkZdUwZ7hq2siCN6HM=;
        b=maWzEz+1FBecZian499Z8B+gtrkzz1YX6kgw7LPqlOOAGeLyGmhCQJ+STPQvSB/9eu
         p+uDHXP0+OfnsYfytbcsYmP8hBdvDDrCaWbMyBS0+cuTR6A5yViNg4cB2dcnkrq9b3SO
         2O1MgYyhfSbASCqzm/CedGeShWaqEByW/9hGoNl6EBu0TnGN7ELWZB9uxRTmiXu0MOIG
         mc4CXnSpV6jl4/UHC1PE5xvV+uLMkaOQtteyDBkoTnHQudr+mZYd4k93ykJJax1wBCgh
         L6DohF72FMNNUIDF3cInH7XhRngrW+GSAsSs4EWWekBhObHnJoLYL3y1S/IUySJLm5rg
         eRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219131; x=1797823931;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=medgLNK0k06ljslaZZNSrInJSvkZdUwZ7hq2siCN6HM=;
        b=esFB77RNg4/Tn7oEo39bUGGcJqlGI9bhQRj+z1V7iOdjUMuZI5pCtVhkPwFglQPXH6
         ninZnfUk6ri41cjVJwhzT3lw+l68eUbZjrMMgQ60uh1+zDqgUZ9ZU6MUvr9ZPSea0C2p
         qyJtPeNEoGJHc7lQR6EWakJWc00PeO0y/+lwh0DVBh0wmX7+An5e5WHxnnciILUWYFej
         nfuGpvjQ3azfF+MteiYLP0fb9D3JKNYAtK6uVLMKgaj9wr2uTA8eE1uovFExmxqw6sP7
         eOPZxJDqfNQC5C9yMTG4n3bb0Ua96Z8+lUu1dkgC9Ml2FPD1QHGtve2EYyg5x5HQhkdr
         lvPA==
X-Gm-Message-State: APuU4Z8YchQUSSVEhfY3vrb6Gut/tzBTVZKWlwCL4P0MdJ0Cvxj/DiO4
	Hu3d6ArJP4h1lSmTNSNSSB+aUzKag24/sKNP3aMzED71uSD2bIArLm/a
X-Gm-Gg: AZFdTZfMpsIcrKVcQ3m3A2zZD2MVoh0FZPgPyZ+LRksMbyUvw8BBhBCijm8yQCiKdzV
	DSxW9Yzn4trQq7G5layo/VsoBKNT4zHo7AUbKJ0KIN3yPuMMNX3NxoVQhpjUbL831N8SkP42eYG
	rDKpb95ZQJpSDhLFFQXJMDufO5faPUfStkNZaQ5UKwfe/Sb1B0EuL7VJQ0wI3yMQbksEmQLmhAi
	z/14aaz11AfVKAjyWM6DDqVN+9OGPzYx+rZ1w907Cetyn/8JIUi9MVtAyhQdTkuwf7AjZZbh6DD
	t8fr2uWiGcVW5M8DA3g7SAFR3cRBM7RnmOIXRwCFbOS0hyAkPlwzYbpgE35kYb5fPxYeayU025f
	K4f2C+YQ7W4QDZ15YORvLsCfyRI9Wg2xe6g4WBBsYUpnZ/lV4syFJu4DD7YAWRbAjnDu4EZ/Aaj
	Shdyc2TARba5fnLjBbf9SDLgd/e8o8QGqK4e0Q0YeX9wTs09EofVcmREPeycboFMsDv9ctp3Pv5
	ZoD4LkYcfOfWAp4anKSiui7xu6yVjfCIJ3OFYE1b4PkEkSOQVokOvZNWDRaCQS04cXSCME5lvp2
	peRkr0kr+0w+Sr1PBctKXzZBDGk8tJfbVz1NT1cibKJYWEfDVNsgVWhf7FPpVjbuUVCwSNPtZJz
	tJawTCJ1EQk/kg4xNVQjmuOPTH7OjHaErbFkYH1GH/MCbU8F286yCbHsc2aS9Sghue6ACbQ5SUS
	zpYslvYJ9NYRTIosinX/Oc6i+PaObC4hNR6RW7iVgAtibRzjcNYCdGz6kH/yqZ7otBMfVb8XORv
	RkS7S4Xh3Q6WyObUoxDLjAS
X-Received: by 2002:a05:6808:1a1e:b0:574:16ef:89c6 with SMTP id 5614622812f47-57fedc107f9mr5939833b6e.35.1797219131318;
        Sun, 13 Dec 2026 19:32:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm5247086b6e.17.2026.12.13.19.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:32:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:32:06 -0700
Subject: [PATCH v4] serial: 8250: release the transmit PM reference on
 shutdown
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRTW6DMBCFr4K8rvEPNEBWvUeVhQ0DuAFD7YESR
 bl77SC1UVep5Fk8z/jz05sr8eAMeHJMrsTBaryZbBD5S0LqXtkOqGmCJpLLg+BSUr/o0SCNz9R
 AS/nKKW50HqnvF2ymL0tXQRtd8Uo0DZRtQQJqdtCa7f7N+2nXgfMBNUZ2nNDKA9VO2bqPV4gXF
 opa2DC2e+Nxcpe7zVVEzD8dhSMoh7LKVasyrcu3blRmSOtpJNHRKn+hkudPQmWAtpmssoMsc2i
 Lv9DsASr4k9AsQHNdFIXIuACQj9DbHp6DzyWsCvdE9/DQARyTHnH2R8Y6g+kZnIUhnVzH5kUzX
 49sMHbZ2N6IM6xz0J37mHUaZPKT+el2+wY+4BrNHAIAAA==
X-Change-ID: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A hangup can disable TX interrupts before the transmitter-empty path
releases its runtime PM reference. The UART then stays powered after
close. If software RS-485 is waiting for the pre-send delay, the timer
can also start TX after shutdown.

Block new TX under the port lock. Invalidate the RS-485 timers and
wait for their callbacks outside the lock. A late TX interrupt must not
consume bytes queued for resume. A TX DMA completion can account for
the completed block but must not submit another or re-enable THRI.

Return an active RS-485 transmitter to its idle direction after masking
interrupts and releasing DMA, but before the final FIFO reset: the stop
callback can clear and re-enable the FIFOs. On OMAP, wait for any
running IRQ handler before releasing DMA.

Release any remaining TX runtime PM reference under the port lock and
allow TX again on successful startup. On removal, hang up the port
before freeing its RS-485 state.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Restore the RS-485 idle direction after masking IRQs and releasing DMA,
  before the final FIFO reset.
- Stop late TX interrupts and DMA callbacks from refilling the transmitter.
- Link to v3: https://patch.msgid.link/20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com

Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com
---
 drivers/tty/serial/8250/8250.h      | 11 ++++++++++
 drivers/tty/serial/8250/8250_core.c |  4 +++-
 drivers/tty/serial/8250/8250_dma.c  |  4 +---
 drivers/tty/serial/8250/8250_omap.c | 18 +++++++++++-----
 drivers/tty/serial/8250/8250_port.c | 43 +++++++++++++++++++++++++++++++++----
 include/linux/serial_8250.h         |  1 +
 6 files changed, 68 insertions(+), 13 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..587c430ac10d 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -234,6 +234,17 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
 extern struct serial_rs485 serial8250_em485_supported;
 
+/* Call after stopping TX IRQ and DMA, before disabling the FIFOs. */
+static inline void serial8250_em485_finish_shutdown(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	if (up->tx_shutdown && up->em485 && !up->em485->tx_stopped) {
+		up->rs485_stop_tx(up, false);
+		up->em485->tx_stopped = true;
+	}
+}
+
 /* MCR <-> TIOCM conversion */
 static inline int serial8250_TIOCM_to_MCR(int tiocm)
 {
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..5b1b01136008 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -941,12 +941,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
+	/* Hang up the port before freeing timers used by its shutdown path. */
+	uart_remove_one_port(&serial8250_reg, &uart->port);
+
 	if (uart->em485) {
 		guard(uart_port_lock_irqsave)(&uart->port);
 		serial8250_em485_destroy(uart);
 	}
 
-	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..0453987b316a 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -17,7 +17,6 @@ static void __dma_tx_complete(void *param)
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
-	int		ret;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -31,8 +30,7 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	ret = serial8250_tx_dma(p);
-	if (ret || !dma->tx_running)
+	if (!p->tx_shutdown && (serial8250_tx_dma(p) || !dma->tx_running))
 		serial8250_set_THRI(p);
 
 	uart_port_unlock_irqrestore(&p->port, flags);
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a01a3ed99380..d0b76985e362 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -784,11 +784,14 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	disable_irq(port->irq);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
+	scoped_guard(uart_port_lock_irq, port)
+		serial8250_em485_finish_shutdown(up);
+
 	/*
 	 * Disable break condition and FIFOs
 	 */
@@ -1089,14 +1092,19 @@ static void omap_8250_dma_tx_complete(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
+	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(&p->port);
+
+	if (p->tx_shutdown) {
+		priv->delayed_restore = 0;
+		return;
+	}
+
 	if (priv->delayed_restore) {
 		priv->delayed_restore = 0;
 		omap8250_restore_regs(p);
 	}
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
 	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
 		int ret;
 
@@ -1315,7 +1323,7 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	if (!up->tx_shutdown && (status & UART_LSR_THRE) && up->dma->tx_err) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..70baecab9aa1 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -653,6 +653,8 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
 	unsigned char rpm_active;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!(p->capabilities & UART_CAP_RPM))
 		return;
 
@@ -1375,7 +1377,7 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
-	if (em485) {
+	if (em485 && !p->tx_shutdown) {
 		u16 lsr = serial_lsr_in(p);
 		u64 stop_delay = 0;
 
@@ -1536,7 +1538,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (up->tx_shutdown ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	serial8250_rpm_get_tx(up);
@@ -1686,6 +1689,9 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	struct tty_port *tport = &port->state->port;
 	int count;
 
+	if (up->tx_shutdown)
+		return;
+
 	if (port->x_char) {
 		uart_xchar_out(port, UART_TX);
 		return;
@@ -2400,9 +2406,18 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
 static int serial8250_startup(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
 	if (port->startup)
-		return port->startup(port);
-	return serial8250_do_startup(port);
+		ret = port->startup(port);
+	else
+		ret = serial8250_do_startup(port);
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		up->tx_shutdown = false;
+	}
+	return ret;
 }
 
 void serial8250_do_shutdown(struct uart_port *port)
@@ -2427,6 +2442,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 		serial8250_release_dma(up);
 
 	scoped_guard(uart_port_lock_irqsave, port) {
+		serial8250_em485_finish_shutdown(up);
+
 		if (port->flags & UPF_FOURPORT) {
 			/* reset interrupts on the AST Fourport board */
 			inb((port->iobase & 0xfe0) | 0x1f);
@@ -2463,10 +2480,28 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 
 static void serial8250_shutdown(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		/* A CTS change must not restart TX while the port is closed. */
+		up->tx_shutdown = true;
+		if (em485)
+			em485->active_timer = NULL;
+	}
+	if (em485) {
+		/* Both callbacks take the port lock. */
+		hrtimer_cancel(&em485->start_tx_timer);
+		hrtimer_cancel(&em485->stop_tx_timer);
+	}
+
 	if (port->shutdown)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
+
+	guard(uart_port_lock_irqsave)(port);
+	serial8250_rpm_put_tx(up);
 }
 
 static void serial8250_flush_buffer(struct uart_port *port)
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d55bce4d4709..5583c9b47e9d 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,7 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			tx_shutdown;	/* TX stopped across shutdown */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */

---
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

