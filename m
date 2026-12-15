Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321661;
	b=c/ISnHvwgbf/VM0c6eWHiWi7hHWuh2s2NJ7fMjIIG1lz04iYU1Yq1lznrQApTbMqEgyt
	 YJfOBQBnpR//ryT6+g8SGIY5z8Tnn8PTmUX9xXJNCFYbSHjroNmg4o3zRRnMx5dUPrRch
	 JYr/J/P6f9o0aSECRUEyHdU9gZ6AHIP8mLd7BVqkBwubWhElWoZjdJ/oB5e7dHKRHsnmw
	 VCnMTQIUycn9hGvxtjaogS3596zDEOz8jbjJL0df/0UiraAOO12ZpbUc3jNqKN1ukXI4t
	 DPdywS2E12tOfmK0VKZPaQdFsJnZbs4FEC7TItLR3ipz1WInE7aUWAyrP6C+C8PBunw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ai4JfHGl9gI+UHjmICstqfev0yIezf/fKem5y26kb8A=;
	b=144NMLfDeoUE12VhxRVs606wLHM1pceZq3JQmOdN4A5wn+aZsM1yYG8WMciy8KQ8LTav
	 PP7mrOp0ivlOFP76GpqQKPib+l3QbET2IpElgZ4sky/Yu7TOv7C/rS/JKEB1XaM5FlnYd
	 I/EfoM6SSYohLEJhfTuYif1V93VAqSQ6VhJjbIi69qqsAaFnAio+WCM7ck4IxpwnPec4I
	 7US74DRmLZmxkHRPszWMnzK2pKU9bcuYkTI9NN7kHf4bsNCZT6lFCSAz+1hDWeNri1hfU
	 4fbMoTaZJ3/ycCBPuWa+k2MFfobDXz2GcuaecBR28A/IMUPtlbXvHyqwm4F5BVwuKtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmIONI6I;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2132260A3838
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2132260A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TmIONI6I
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86588998470so283976a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321660; x=1797926460; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ai4JfHGl9gI+UHjmICstqfev0yIezf/fKem5y26kb8A=;
        b=TmIONI6IKKapqZm6YVVVTIGRxBjRn4BTHKpYNiDZ/RbMXer9KxnLA6rqwidph/2A3k
         IMiMdyuIZgboU3LVhAAqO1N7cxguvsquzmNqQqBihDrKZrtUZKOhdpOKqj5g71eLBh1n
         SUpEwwTpFEDEcPjoBkbcBTENKBCAKF6ivgxBfbohUqXMhM+eIQBaVjwusvu+fIQjbR6+
         3Ll5b0hJfSGKhsXeu9EtlcJbIrrFYwRFxg009BnnbsvYODSFVV/3yLb/EcdWwXqVr8hI
         /HYUo2A1ph3gyh36j/5I/ukkmCrFVC6NI5sulgGJrr6o84iERJNVM22/p+59L/muvC5v
         Jaeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321660; x=1797926460;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ai4JfHGl9gI+UHjmICstqfev0yIezf/fKem5y26kb8A=;
        b=S8nUKnPSKq8z+Dg7DW+QRD54xo6RCzJiUNhwED85Hz5znSOLlWOmDuEvlTPlKHZNf5
         /pGO4wo3JeonGO4OZrKVkzFinWhmHxCdiuI2yUUQKmweqDx/dZpxYhh9qzvgu2G9zAs2
         bt8UP5DJjMYzKmUR5SKipuWrRVNLGi6+evNXxLkPzpbF21rBv6twmm/3Bg8/hYcenA5Y
         XwsF3MRSl2EmnXf8iWditXqeTG3Nyqq02VSPw6puLeOHrDDZe504eGEszXFDwfP9SUa4
         Rpu72XEyyuW7J7tEAziTCD43F+hyS1Eob6eElUErTsgj0r5HEw+W3BhVJREaMEmh+lky
         +xlQ==
X-Forwarded-Encrypted: i=1; AL+hErH9TvHMKDVQN9Oov620sqW2MGIBbe/OqrfKu/FfY2/9AAbapMmty3NrgzvOQduS1tXySHzakU6rQLkV52s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Gx7+GfoT+FUV3n1rLJYLNJeX9ZfvU34zZ2ooHZ+28BjTkat5Z
	iDYh6v9XmgX6ZEruqwTr00l9JLhk6CM8bcmiRRttziUhPTP2cAjwslPG
X-Gm-Gg: AZFdTZdogPohx7KJQd7F7OD3P5E02o2BHkt5iI06dNnaiugII0JKckZTMBMn5BFsNJo
	HSx5AEsmBxektTaqzBgiRZwBAUqFEZNIHVLV4iJxTjRlVNalvRRHVoKUea+ubT0+A9SQdKUITxp
	ymBOsohaGcukRQ/rpnrR+YxQIqHnPbCSAwUyZqyW8iCBMuOTCUv+w7VdECY/o+hvwDvYIbAmYMr
	VPugNyLSUxIb/xB7mS2s36VMpboNOhczRMFp1UecUqJuE38BvD3dFkEb/O0P8zeHuX9aGZfD6ra
	ydzkOc8q6wZD+jBbRhYmeJs5lDWILfFtJklIo2AqQy/LfM869vANVOBJJtR0iWE1EuugRUKxbAh
	O4qL9CJkYl6TDvYN9x7HZAtTfILDwOrrrRqBk98poNfXit1zFUjaLDl0b6kVRrR2KR7VADfIhl0
	IMYmaI72/gUwgKBrqfI+nJwSMyh8S+3o7VLU9gCGJYihjn7ECCPLRg4IMd1YVHxEnkUEptFlDR0
	UsEdPJl5Z0N88uuXm+Vc8i+BE+EFtYFzzj0lrTB6Upz5E8ulujSxUdJddMU4MltJXT4ukLv0r/0
	Hg2LS15LNoY49aGRExqPOwK+qCD55ZYANXETN8h6cOF0I52WExgR647UXZTw+q4FID7lH1Z+pym
	SGz0HYlhh6iewsnqc4XMe1tCTOahFgali//q5wfKjKR5G6wBbIhGwhfflMqiP2+3LxCOe2V6Tn6
	WeJiELWMJOcNYpPKFff0ixU3ghr5KQ0pDfC0NyJOPhU3tXc6EeIyyrEAZA7+5HrD53EjtXqSQzB
	+/q
X-Received: by 2002:a05:6820:3399:20b0:71a:efbe:ef1e with SMTP id 006d021491bc7-71df9ebb14emr716364eaf.8.1797321659986;
        Tue, 15 Dec 2026 00:00:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:39 -0700
Subject: [PATCH 14/16] serial: 8250: keep RS-485 direction through TX DMA
 completion and flush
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-14-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

A flow stop can switch an RS-485 port to receive while DMA can still
refill the UART. Conversely, flushing the transmit queue can leave
the port in transmit mode indefinitely if cancellation suppresses
the callback that requests the final TX interrupt.

Wait for DMA to finish before checking the transmitter and starting
the post-send delay. Do not extend an existing delay on repeated
stops. After an asynchronous flush, synchronize the cancelled transfer
in a worker outside the port lock. Block new DMA until then and drain
the worker before releasing the channel.

Route restarts through the port's start_tx() callback so new data
respects the current RS-485 direction and pre-send delay. If there is
nothing to send, arrange a final TX interrupt to finish the transfer.

On OMAP, request that interrupt for software RS-485 even without
runtime PM. Keep servicing it while the shift register drains. Apply
deferred register changes without dropping RTS back to its idle level
and wait for running IRQ handlers before releasing DMA.

Fixes: a26503092c75 ("serial: 8250_dma: terminate correct DMA in tx_dma_flush()")
Cc: John Keeping <jkeeping@inmusicbrands.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 39 ++++++++++++++++++-
 drivers/tty/serial/8250/8250_dma.c  | 50 +++++++++++++++++++-----
 drivers/tty/serial/8250/8250_omap.c | 76 ++++++++++++++++++-------------------
 drivers/tty/serial/8250/8250_port.c | 11 +++++-
 4 files changed, 125 insertions(+), 51 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index b866ecef3988..59b37f7ec6f8 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -18,6 +18,7 @@ struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
+	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
 	/* Filter function */
@@ -48,10 +49,14 @@ struct uart_8250_dma {
 	size_t			rx_size;
 	size_t			tx_size;
 
+	struct uart_8250_port	*port;
+	struct work_struct	tx_flush_work;
+
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
+	bool			tx_terminating;
 	bool			shutting_down;
 };
 
@@ -394,7 +399,39 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	return dma && dma->tx_running;
+	return dma && (dma->tx_running || dma->tx_terminating);
+}
+
+/* Called with the port locked after DMA completion or cancellation. */
+static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
+					     bool force_thri)
+{
+	struct uart_8250_em485 *em485 = p->em485;
+	struct uart_port *port = &p->port;
+
+	if (p->dma->shutting_down)
+		return;
+
+	/* Apply deferred register changes even if TX stays idle. */
+	if (p->dma->finish_tx_dma)
+		p->dma->finish_tx_dma(p);
+
+	/*
+	 * RS-485 may have been reconfigured since the previous transfer.
+	 * Leave a pending start to the timer, otherwise use the current
+	 * direction and pre-send delay for any new data.
+	 */
+	if (em485 && em485->active_timer == &em485->start_tx_timer)
+		return;
+
+	if (port->x_char || (!uart_tx_stopped(port) &&
+			     !kfifo_is_empty(&port->state->port.xmit_fifo))) {
+		port->ops->start_tx(port);
+		return;
+	}
+
+	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
+		serial8250_set_THRI(p);
 }
 
 static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 48f0bc0e3a56..b867ab1570de 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -17,13 +17,15 @@ static void __dma_tx_complete(void *param)
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
-	int		ret;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	uart_port_lock_irqsave(&p->port, &flags);
 
+	if (dma->tx_terminating)
+		goto out;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -31,12 +33,7 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down)
-		goto out;
-
-	ret = serial8250_tx_dma(p);
-	if (ret || !dma->tx_running)
-		serial8250_set_THRI(p);
+	serial8250_tx_dma_restart(p, true);
 
 out:
 	uart_port_unlock_irqrestore(&p->port, flags);
@@ -102,7 +99,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
-	if (dma->shutting_down)
+	if (dma->shutting_down || dma->tx_terminating)
 		return 0;
 
 	if (dma->tx_running) {
@@ -117,7 +114,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
-		/* We have been called from __dma_tx_complete() */
+		/* A delayed start can expire after TX is stopped or emptied. */
+		if (p->em485)
+			serial8250_set_THRI(p);
 		return 0;
 	}
 
@@ -159,9 +158,23 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+static void serial8250_tx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, tx_flush_work);
+	struct uart_8250_port *p = dma->port;
+
+	dmaengine_synchronize(dma->txchan);
+
+	guard(serial8250_rpm)(p);
+	guard(uart_port_lock_irqsave)(&p->port);
+	dma->tx_terminating = false;
+	serial8250_tx_dma_restart(p, true);
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	int ret;
 
 	if (!dma->tx_running)
 		return;
@@ -176,7 +189,20 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
-	dmaengine_terminate_async(dma->txchan);
+	ret = dmaengine_terminate_async(dma->txchan);
+	if (p->em485 && !dma->shutting_down) {
+		/*
+		 * Cancellation can suppress the callback that requests the
+		 * final TX interrupt. Don't change direction or submit more
+		 * data until DMA can no longer refill the FIFO.
+		 */
+		if (ret)
+			return;
+		dma->tx_running = 0;
+		dma->tx_terminating = true;
+		schedule_work(&dma->tx_flush_work);
+		return;
+	}
 
 	/*
 	 * The callback might or might not run. If it doesn't run, we need to ensure
@@ -322,6 +348,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
+	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 	scoped_guard(uart_port_lock_irqsave, &p->port)
 		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
@@ -342,6 +370,8 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	flush_work(&dma->tx_flush_work);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 351db98bacbc..40c2193bfac2 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -297,13 +297,14 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	struct omap8250_priv *priv = port->private_data;
-	struct uart_8250_dma	*dma = up->dma;
+	unsigned int mctrl = port->mctrl;
+	bool transmitting = up->em485 && !up->em485->tx_stopped;
 	u8 mcr = serial8250_in_MCR(up);
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (dma && dma->tx_running) {
+	if (serial8250_tx_dma_running(up)) {
 		/*
 		 * TCSANOW requests the change to occur immediately however if
 		 * we have a TX-DMA operation in progress then it has been
@@ -352,11 +353,18 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 
 	omap8250_update_mdr1(up, priv);
 
-	__omap8250_set_mctrl(port, port->mctrl);
+	/* A deferred restore can precede the final RS-485 stop. */
+	if (transmitting) {
+		if (port->rs485.flags & SER_RS485_RTS_ON_SEND)
+			mctrl |= TIOCM_RTS;
+		else
+			mctrl &= ~TIOCM_RTS;
+	}
+	__omap8250_set_mctrl(port, mctrl);
 
 	serial_out(up, UART_OMAP_MDR3, priv->mdr3);
 
-	if (port->rs485.flags & SER_RS485_ENABLED &&
+	if (!transmitting && (port->rs485.flags & SER_RS485_ENABLED) &&
 	    port->rs485_config == serial8250_em485_config)
 		serial8250_em485_stop_tx(up, true);
 }
@@ -781,13 +789,14 @@ static void omap_8250_shutdown(struct uart_port *port)
 		if (up->dma) {
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
+			priv->delayed_restore = 0;
 			omap_8250_rx_dma_flush(up);
 		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	disable_irq(port->irq);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1080,19 +1089,30 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
+static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
+{
+	struct omap8250_priv *priv = p->port.private_data;
+
+	if (priv->delayed_restore) {
+		priv->delayed_restore = 0;
+		omap8250_restore_regs(p);
+	}
+}
+
 static void omap_8250_dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	bool			en_thri = false;
-	struct omap8250_priv	*priv = p->port.private_data;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
+	if (dma->tx_terminating)
+		return;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1100,30 +1120,7 @@ static void omap_8250_dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down) {
-		priv->delayed_restore = 0;
-		return;
-	}
-
-	if (priv->delayed_restore) {
-		priv->delayed_restore = 0;
-		omap8250_restore_regs(p);
-	}
-
-	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
-		int ret;
-
-		ret = omap_8250_tx_dma(p);
-		if (ret)
-			en_thri = true;
-	} else if (p->capabilities & UART_CAP_RPM) {
-		en_thri = true;
-	}
-
-	if (en_thri) {
-		dma->tx_err = 1;
-		serial8250_set_THRI(p);
-	}
+	serial8250_tx_dma_restart(p, false);
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p)
@@ -1136,16 +1133,17 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->shutting_down || dma->tx_running)
+	if (dma->shutting_down || serial8250_tx_dma_running(p))
 		return 0;
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
+	omap_8250_finish_tx_dma(p);
+
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 		/*
-		 * Even if no data, we need to return an error for the two cases
-		 * below so serial8250_tx_chars() is invoked and properly clears
-		 * THRI and/or runtime suspend.
+		 * Let serial8250_tx_chars() finish a PIO retry, switch
+		 * RS-485 direction or release the TX runtime PM reference.
 		 */
-		if (dma->tx_err || p->capabilities & UART_CAP_RPM) {
+		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM)) {
 			ret = -EBUSY;
 			goto err;
 		}
@@ -1328,7 +1326,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	/* RS-485 can leave THRI enabled until the shifter is empty. */
+	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
@@ -1572,6 +1571,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
 			dma_params = pdata->dma_params;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0cbeb417acb6..aa96d08bc16f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1387,10 +1387,17 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
-	if (em485) {
-		u16 lsr = serial_lsr_in(p);
+	/* A repeated stop must not start or extend a post-send delay. */
+	if (em485 && !em485->tx_stopped &&
+	    em485->active_timer != &em485->stop_tx_timer) {
 		u64 stop_delay = 0;
+		u16 lsr;
+
+		/* DMA can still refill an empty transmitter. */
+		if (serial8250_tx_dma_running(p))
+			return;
 
+		lsr = serial_lsr_in(p);
 		if (!(lsr & UART_LSR_THRE))
 			return;
 		/*

-- 
2.53.0

