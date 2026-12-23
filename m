Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996733;
	b=zNXrb3f/oZ9gWaiMsP3MLisxx9w/nwsScgPcXMn5x0ylhEGZun2MIzXfddY9cbzyAoub
	 E+HwhudXdHtpuEX2S5IM4QVHcQ5mxB/eoDJM9tRzs4ibYASCkvD/oJlXLs/napcNuwtqE
	 pAvso1pWnnUPHdVjssaHxgtb5OIQfX6XKdPQj4PIUhIfusFNLpo8xsXQHSvjxL5Wz/5jg
	 CjhqyTb+ZyqsL2m4UkRo2KmBxxxU7BDjbIGan6/w+DffLq7xYt+oR8sNEp3ZWsLsabFve
	 yJy65Wvq0vgLxzqeu1BOrueq+o9fXVS9UCyJNqNhlQAAsX7yIZUlt7uxVxI/mOVG45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=I7R4F5qtxh+hEc1Ar7VpmYx4i2e76Hr7XhjH3iq2bF8=;
	b=ke+9oGyPRfiiC5g4ov5cQbadsLpp0lUR2jnW0qb2ZJqMQ23NClmbnTv4d5qbMc8n+7gb
	 zVO/udsLcCnDtzCybPkS9+9j5SqxTO4vsAz9SICAokIbrmXITlTZnQUSKKXH4lRfqQFY+
	 S0HbRcvFDDMAwnDtf58+VLur8+c0PjBjO0R+K4qmlVWJ8p0uTYx6ZZ8phyx8a+zqsaCKW
	 QwRxKA3eqPHAj+PgcTqTfKCkTiN7Tls7l5OarkuIRQq4NjSe0Q+MyeXyWK3y1L1QveWXG
	 EZX7iz14gMbc7YksZLXQCMW1ce/6omLatxY4v+H5LIfGwqnK4nqWhl4qXXQtK+mBOxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF8Ud3ok;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7D6606A682
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7D6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF8Ud3ok
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8650c6922d4so655347a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996731; x=1798601531; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7R4F5qtxh+hEc1Ar7VpmYx4i2e76Hr7XhjH3iq2bF8=;
        b=dF8Ud3okH41R8+V8EBVT/pm6w025yzVqsTkPMea9vJ1jG80mexka13aQZuTIE9IDxH
         v/p6J7mjvj1zK5xUskF5BlH4/0zhuErHO6Wl377QXwTXlNCobj+inJe3n6wDTuAryAAH
         TatPHT6EMOJ2ysUFAishTYqGLM9gia+e2qAOtLost1uJFdLGmmFTZ19napx1gYXJmPj3
         hO7qQjrEj17s+OCN4qn6p8nKwGyGogev5sqCEN7a5RThVkmIOFe/34Gwf7BbLee/7nZd
         KkJeYqlDnyE3YY6fnNJxPjZ2Fvefw7+V7cHis4Lgc0wuSCBhNIGlbkQN19M49VaScPS/
         nxiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996731; x=1798601531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7R4F5qtxh+hEc1Ar7VpmYx4i2e76Hr7XhjH3iq2bF8=;
        b=lLCb/x6h5l/aY5ABGak8nQ1OJAV27BN+5icdMJZV5hfN0Gma590GeZiVvGCW82Q3qY
         iQRNH89i8MIJHWnc+FyWhdnVr0u0nmkcjK7ClCGA4lu3JiFCZPo+bxhiLgrTB3git2gP
         EzXGZNVGI5dJ2onqANq08E3xYObRV9Phd+vdi6fh1D3UmdqfHkmMgjyj43cDOn5UCWQj
         k+JtM64vIeEW6hpO+srcV1k8ak8ctZgf01gRE0AoJB9rGMQBeEz5xCUy3ICyUFN2bk8f
         VPxpRPgJ/60nk2DKHF8qXdK+BSxN8t2erHEv5UIPOqPmbgmlNVPN31O34bypkJ1efGxe
         nUbg==
X-Forwarded-Encrypted: i=1; AL+hErF3Qe2TAf6FsHZvRPatdNN+dH4lCBkllaQ2JWC6R+k+073Knvftc1QzR4TjRB+FGT2pSA0SFi8E0AWjjOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFunz5RcWZFSPzKmZFyEzBkkC6uQX9Mqz/rntgFsFw1UcWEiRLQ
	ckedA0j8wH7eaMtkWVtskiu9ubMoMqg6MCQG7V6c4BXa1ZWieD9+YETZ
X-Gm-Gg: AZFdTZelYaxET7dI/rTVZvXNN2m7Krm7gtc4VcFNhr56dwRjQF8SnCV1sKOmYGXp7oX
	K8U1HTt39N1AC47MKt1S7/DQsvlu2ir3A7k5djmePIPB+YA1bOZ0Iz1HwjVAjeL4tCSbpJlND4g
	shbCXBUfqngFBO5GY2NTETXpTxEJyufeRn4vl9CYGG84S2QiIFuzZ4fJLhJhWMJZ7HVpjmc1A9D
	of7RqaG/VkrlEcEDT6lC0Y3oV2UlQUDtSbVRyRL6iMAlzAUo8+YMY4/6dsY0y1QBPomyJ9F6nQz
	dc9wM1dmM5EQK1hFy9CApufWOj95QpqyVjxnEqCrGN9E6hNVF1uF2sxqUa7nxDPe/PMLqgiwK+F
	1vjYc5w8mz8uNX75VHz90yjxbdETnJ0519+R8zXzkZrKocu+ZSwSkiibhtwnUNFBNs1c4d5AfQ2
	9E9mOU8Bbkgf6nKHMGV44NklOx4lbnx+gPjRqNTTtmN8wQcPN/s23zwtnXxa0nGDT0B9TLcvFq+
	bffpFi/wKfzYqro8PCAmC53Kk5U+TPuaNvE+Imy/YDr+vubK6+MfZImSOTC3F/C0Hx2emX5uZzC
	LdCzYu47Q22yOpzOXUPMELBEgJsIVqvBqFs4qIbZqJEDD/HL2VunWWejfqgf0MaDPzt5/sfHyk4
	LPpGdrsQ6b8x/9V7fHgzqarTFYxXqmeqqQk8FDVm5JDW944BcJX8rwkr1CYg1OKWcrw6e88szVk
	aqDrLKDrMOKYEvBovrin8dZerVaWgc7EFhdm8qyu6OFuv4lfeaMwdQrICzbmy5iG8diPjTlqjMw
	O4=
X-Received: by 2002:a05:6830:640f:b0:862:e7cf:187b with SMTP id 46e09a7af769-86683ff69f5mr3061528a34.7.1797996731081;
        Tue, 22 Dec 2026 19:32:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:43 -0700
Subject: [PATCH v19 01/26] serial: 8250: prevent DMA callbacks from
 restarting a closing port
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-1-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

Disabling UART interrupts does not prevent a DMA completion callback
from running. A TX callback can submit more data or enable THRI after
shutdown has cleared IER, and an RX callback can submit a new transfer
whose buffer is about to be freed.

Mark DMA as shutting down under the port lock before releasing the
port and check that state in the completion and submission paths.
Account for completed TX before checking shutdown so suspend does not
retransmit a completed block on resume. On suspend and live
reconfiguration flush RX under the port lock before stopping DMA; on
close or hangup discard pending RX and clear rx_running even if pause
or status fails.

Track inline DW DMA status completions by task so a locked caller
accounts for them without recursive locking, even under PREEMPT_RT
preemption. On OMAP clear IER2 even when discarding RX, and on
MediaTek check the shutdown flag under the port lock before rearming.
On hangup also shut down ports waiting for carrier and flush the line
discipline after stopping RX.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Fixes: 56dc5074cbec ("serial: 8250_dma: Rearm DMA Rx if more data is pending")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 21 ++++++++++++++
 drivers/tty/serial/8250/8250_dma.c  | 55 ++++++++++++++++++++++++++++++-------
 drivers/tty/serial/8250/8250_mtk.c  |  3 +-
 drivers/tty/serial/8250/8250_omap.c | 34 +++++++++++++++++++----
 drivers/tty/serial/8250/8250_port.c |  8 ++++++
 drivers/tty/serial/serial_core.c    | 14 +++++++---
 6 files changed, 114 insertions(+), 21 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index c3fef712d42a..a41702db9701 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -11,6 +11,7 @@
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 #include <linux/dmaengine.h>
+#include <linux/tty.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -42,6 +43,7 @@ struct uart_8250_dma {
 
 	dma_cookie_t		rx_cookie;
 	dma_cookie_t		tx_cookie;
+	struct task_struct	*rx_query;
 
 	void			*rx_buf;
 
@@ -51,8 +53,27 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
+/* Suspend and live port reconfiguration retain the receiving tty. */
+static inline bool serial8250_keep_rx(struct uart_port *port)
+{
+	struct tty_port *tport = &port->state->port;
+	struct tty_struct *tty = tty_port_tty_get(tport);
+	bool keep;
+
+	/* Final close drops the last user before invoking the driver shutdown. */
+	scoped_guard(spinlock_irqsave, &tport->lock)
+		keep = tport->count > 0;
+	keep = keep && tty && !test_bit(TTY_HUPPING, &tty->flags) &&
+	       !test_bit(TTY_HUPPED, &tty->flags);
+
+	tty_kref_put(tty);
+	return keep;
+}
+
 struct old_serial_port {
 	unsigned int uart;
 	unsigned int baud_base;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ec4e69e5104e..0853f1fed038 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -31,14 +31,37 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
+	if (dma->shutting_down)
+		goto out;
+
 	ret = serial8250_tx_dma(p);
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
-static void __dma_rx_complete(struct uart_8250_port *p)
+/*
+ * Some controllers (notably classic DW DMA) can invoke the callback
+ * inline from tx_status(). The caller already owns the port lock and
+ * handles that completion. Another task must wait, even on the same
+ * CPU when the port lock is preemptible on PREEMPT_RT.
+ */
+static enum dma_status serial8250_rx_dma_status(struct uart_8250_port *p,
+					       struct dma_tx_state *state)
+{
+	struct uart_8250_dma *dma = p->dma;
+	enum dma_status status;
+
+	lockdep_assert_held_once(&p->port.lock);
+	WRITE_ONCE(dma->rx_query, current);
+	status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, state);
+	WRITE_ONCE(dma->rx_query, NULL);
+	return status;
+}
+
+static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tty_port = &p->port.state->port;
@@ -51,10 +74,15 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	 * could acquire port's lock and it might still be ongoing. Don't to
 	 * anything in such case.
 	 */
-	dma_status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	dma_status = serial8250_rx_dma_status(p, &state);
 	if (dma_status == DMA_IN_PROGRESS)
 		return;
 
+	/* Only an explicit flush can consume a paused transfer at shutdown. */
+	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
+	    !(flush && dma_status == DMA_PAUSED))
+		return;
+
 	count = dma->rx_size - state.residue;
 
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
@@ -71,15 +99,15 @@ static void dma_rx_complete(void *param)
 	struct uart_8250_dma *dma = p->dma;
 	unsigned long flags;
 
+	if (READ_ONCE(dma->rx_query) == current)
+		return;
+
 	uart_port_lock_irqsave(&p->port, &flags);
 	if (dma->rx_running)
-		__dma_rx_complete(p);
+		__dma_rx_complete(p, false);
 
-	/*
-	 * Cannot be combined with the previous check because __dma_rx_complete()
-	 * changes dma->rx_running.
-	 */
-	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
+	/* Deliver a completed block on suspend, but don't rearm the UART. */
+	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
@@ -96,6 +124,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +216,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -214,7 +245,9 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 		return;
 
 	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p);
+	__dma_rx_complete(p, true);
+	/* A terminated cookie may later report COMPLETE with no valid residue. */
+	dma->rx_running = 0;
 	dmaengine_terminate_async(dma->rxchan);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
@@ -311,6 +344,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3b6444f42221..c6809c02383d 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -129,7 +129,8 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	mtk8250_rx_dma(up);
+	if (!dma->shutting_down)
+		mtk8250_rx_dma(up);
 
 	uart_port_unlock_irqrestore(&up->port, flags);
 }
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 181916d964f9..a8f7b3751d35 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -767,12 +767,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
+	bool keep_rx = serial8250_keep_rx(port);
 
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
-		omap_8250_rx_dma_flush(up);
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -780,12 +779,25 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma) {
+			/* Prevent a completion from rearming RX after the flush. */
+			up->dma->shutting_down = true;
+			if (keep_rx)
+				omap_8250_rx_dma_flush(up);
+			else
+				up->dma->rx_running = 0;
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
 	disable_irq_nosync(port->irq);
 
+	/* Discarding RX bypasses the normal end-of-transfer unmask. */
+	if (priv->habit & UART_HAS_RHR_IT_DIS)
+		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
+			   ~UART_OMAP_IER2_RHR_IT_DIS);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -963,6 +975,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1033,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1088,14 +1105,19 @@ static void omap_8250_dma_tx_complete(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
+	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(&p->port);
+
+	if (dma->shutting_down) {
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
 
@@ -1122,7 +1144,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5647ea54d585..3aa7973abc83 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2424,6 +2424,7 @@ static int serial8250_startup(struct uart_port *port)
 void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	bool keep_rx = serial8250_keep_rx(port);
 	u32 lcr;
 
 	serial8250_rpm_get(up);
@@ -2433,6 +2434,13 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma) {
+			up->dma->shutting_down = true;
+			if (keep_rx)
+				serial8250_rx_dma_flush(up);
+			else
+				up->dma->rx_running = 0;
+		}
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 0b588273f947..5b7895a5bb57 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
+#include <linux/tty_ldisc.h>
 #include <linux/slab.h>
 #include <linux/sched/signal.h>
 #include <linux/init.h>
@@ -1878,11 +1879,14 @@ static void uart_hangup(struct tty_struct *tty)
 
 	pr_debug("uart_hangup(%d)\n", tty->index);
 
-	guard(mutex)(&port->mutex);
-	uport = uart_port_check(state);
-	WARN(!uport, "hangup of detached port!\n");
+	scoped_guard(mutex, &port->mutex) {
+		uport = uart_port_check(state);
+		WARN(!uport, "hangup of detached port!\n");
+		/* An open waiting for carrier has started RX but is not active yet. */
+		scoped_guard(spinlock_irqsave, &port->lock)
+			if (!tty_port_active(port) && !port->blocked_open)
+				return;
 
-	if (tty_port_active(port)) {
 		uart_flush_buffer(tty);
 		uart_shutdown(tty, state);
 		scoped_guard(spinlock_irqsave, &port->lock)
@@ -1894,6 +1898,8 @@ static void uart_hangup(struct tty_struct *tty)
 		wake_up_interruptible(&port->open_wait);
 		wake_up_interruptible(&port->delta_msr_wait);
 	}
+	/* Discard RX queued after ldisc hangup. The tty lock excludes reopen. */
+	tty_ldisc_flush(tty);
 }
 
 /* uport == NULL if uart_port has already been removed */

-- 
2.53.0

