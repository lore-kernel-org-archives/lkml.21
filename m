Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388020;
	b=cevXIWHuRJnOgGpeTTegZk7Yjd76NgQnEEmhtd6qPXdU20mDm5eQizOo1hJbQ8aSlowC
	 8+jFl4XFlka3TX/EQctvE9BpTSPZ1VBl2MP8qbPrpCmzNf1E4IUOpe+xg8MMQA8CiWxyu
	 6l1ffNxOVM5JEvuPITsnMjX2GLBtsR5viEMBY4B0PfI4jkX75Z82EK8MRFyDXA5UPhWK2
	 +L/BJ3qGjg0SgLBYMSUNSd8mVjUVKSTAJvWW/GiABdl/xjQHg/6J0yG0He/UQ9+FF5LmM
	 OvoAfkS+3shF/TAjVkMTeQ8LTbmN3687kGipKQjubRVw1dqpUaO9RN6nv+IshShwqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RdpAvHA+jBADI8yAj+D/MQboP/z3ocqmSVdzbc0zHY8=;
	b=yjmHmO6HRcVtvU0SVKUegj+1P4CajVIz3NJ3GHvka4PC2HHkLIDaPmw1Qy9dvn36wdjw
	 cFl4OY7CuqSLW6WaYlEVMcytI0Tk48G/Ct4xMWFimDnoXO6UFuihzE7MCmOR1q7RSiK3d
	 Vr3V4tKdj1RMgqIJ/kgG/SyqvBYAMO0gJlFd659dYZSbgV56t02O+JIE+14pXTeYumm9C
	 1GkGiZji49Njv0Bj/uzoPZqEGlTj4TtTUdMzjYsN1DnF4RKeSst5Q6iGS79X9QXGEQOhT
	 fJoFuj1FUVNSwfdanLkPWm/mvhl58d2sjMBfx8QpLCoF8Elahv09rD/28x2OsBxmuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPqmVPF5;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD24B60A2603
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD24B60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPqmVPF5
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71b47eede22so1163362eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388019; x=1797992819; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdpAvHA+jBADI8yAj+D/MQboP/z3ocqmSVdzbc0zHY8=;
        b=QPqmVPF5HWCovsG1nbRaImg8B+3+QmAlT3D48mglaiWg6SJ+G+w6xqHtFkbfDrKBcc
         HLF9xqLY+DlfNK9hOpcrI31tG5L7yAiGTYPU33tmKSZ48ycXv3o6jqHBMhLbwk7I9mbF
         4+gHTzHqjGNDLr/DTd7LywvJlbMCb++BIvt+kFnXw7mrXpmpWwY1cn4cJgIZqhGgK+Nb
         AFUEJeGWApGIEztjicjGSsgo4RfCLaleqQcpkSRsmf7JW0nk/eoSEfdydAySTwZszLv7
         T0tAYcEg8cs7HY7mSLVKF32YiUr7VzN21eJYyd7V7tulSI1LW7ZNGMgla2UjYBGtFNMO
         F26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388019; x=1797992819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdpAvHA+jBADI8yAj+D/MQboP/z3ocqmSVdzbc0zHY8=;
        b=SGIqD+qlTwr310NsAkR0CFGDDBs4iS2oUknX8MALmuajzf/nJaU++nby83XPT/9dIr
         dv7daQGzFHZgLxFK41q4gUuR8A670ze8Mff6O9IflmURsXcqSkVukmQ0ndTxCXrnau3x
         cfqc6Kgzty8Mfsy0Sm2lwPYXOtqKICZdgb00UHkaQb+S8NL2iwDaWao3lmMpRdkai0Up
         M9lNq0Sf1/2xS70JsHFq3KdkGmmfowDbPwnVjwSLQlqlOq4HaochUZ8SYHUmkkU3BfAm
         HiEpDWmxczodQVIyiZMjewRuAh6HyCY4w7CHHf8/mi0RFjyKS+9zXutQm5XAsr2ODQuI
         9HPg==
X-Forwarded-Encrypted: i=1; AL+hErFZMSDZGbhnaDM0kSg66Trxe6S3u/3vbu8BmM0HODxaIBXgpLKcUF3UEga9UgrdnkD9j7ssZ6G/B91nqxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEglsptwBgUhHDju3Cha9ku1+avK1y8M9T0jUYe5Xmw7bSjmx3d
	K3M/D8IDC/QzNKOpo+9haN0cz1fd47fIJ4f/E+XvbrhAafUBoYU3RlYN
X-Gm-Gg: AZFdTZdbhWvckyYF+p8HDeMiFy4xyHeqg8Z7yEkSuXCg38hVrqelHtfdU4mnBPxb3OF
	Dbh1aQamty6yeOBYhqayVnErjY6bS2/LQ5ph/jhJjz95D6HwWyghxlPZI9CFGxWBoT2Nio+X1ie
	Wr6AUdhCaIdNFSjIkVrE3QgNvPNtNkX+r0XAyH87wGtJwhdZUkuT6KyUebmjxmvoKe65/yIvJhJ
	TGARhPe+B3flTXmHdtlQdZoqcmpGYGIQCMxcBX7TwkVt1NnCeDGNLCpOnHe56lds+VCiW+gM0Uv
	OQLP4lO9ZOtuIYAsMcfS5IZAP3mKcmfAmBPV2f4yXNyCesoV6OGqosI8Ha8hOjB3cofw8OOmPaS
	cP+Ln+4BOn/DPfjp0nyn/mu7N6jaoiKonBwJYkhZAmgqNmJ+bfUjD/AbTLTb1yG4BrP5Yw/AQHu
	7rpkP3ItbpD+DAV9ktDlyew5CLDuPd+/djWFksCrAH+mM/rAm0VNhpZcqjF0HvM5kMRAB+otVfb
	Ez7vMVSp0TBB7p3js8UqsF88HJIspr4VkV65rcgEB5uVoPJ3ASTgJm2gYVxugNCfyN7qI/HcEWp
	2bqHX+ZysG2pQHY8FMI9Gqu/gbELjzbLo+/iQiUw38GMcfnc15RLgKDZvGbHVF6j0r+TRCkXED0
	19002JILUaEpeiuCVTu0roD2msAloX+jp2e4ZkCj2nQ97lZIZOvZngUjHxMzR+RcNNGdB8VKcMR
	QhsFeNCD+xN0Wj7RVQp8Y/Sb5N/PWUfRESJWObOmqN0BwzJ3HnF+1xQeleaV9jGRZPQLpi1DeIx
	Brft6Zk8AMlGshOh+wBYglt
X-Received: by 2002:a05:6820:811:b0:71a:ee31:7b7b with SMTP id 006d021491bc7-71ff3a38e0cmr757691eaf.38.1797388018787;
        Tue, 15 Dec 2026 18:26:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:48 -0700
Subject: [PATCH v2 11/16] serial: 8250: prevent DMA callbacks from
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-11-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock before releasing the port.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Account for completed TX before checking the shutdown flag. Suspend
retains the transmit FIFO, so leaving a completed block in it would
send those bytes again on resume. A flush already sets tx_size to
zero to suppress accounting for discarded data.

Suspend keeps the TTY open but releases the RX buffer. Let a late
generic callback deliver a completed block once, without reading the
line status or restarting RX. A timeout handler can also reach the
port lock after shutdown starts. Its explicit flush pauses the DMA
transfer, so use the residue to deliver the received prefix before
terminating it.

On OMAP, set the shutdown flag and flush RX under the same port lock
used by the completion callback. Otherwise a pending callback can
start another receive between the flush and the flag update, leaving
the new block undelivered when the channel is released.

On MediaTek the RX callback checks the private shutdown state before
taking the port lock. Shutdown can win the lock after that check.
Let the callback finish copying the received bytes, but check the
common shutdown flag under the lock before queuing another transfer.

Reset the shutdown flag when requesting channels on the next open.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_dma.c  | 29 ++++++++++++++++++++---------
 drivers/tty/serial/8250/8250_mtk.c  |  3 ++-
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++++------
 drivers/tty/serial/8250/8250_port.c |  2 ++
 5 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 7c337a03ef4b..fd4d10526b54 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -52,6 +52,8 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
 struct old_serial_port {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 05f07f42140d..ad0cab1ddc36 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -31,14 +31,18 @@ static void __dma_tx_complete(void *param)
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
+static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tty_port = &p->port.state->port;
@@ -55,6 +59,11 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	if (dma_status == DMA_IN_PROGRESS)
 		return;
 
+	/* Only an explicit flush can consume a paused transfer at shutdown. */
+	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
+	    !(flush && dma_status == DMA_PAUSED))
+		return;
+
 	count = dma->rx_size - state.residue;
 
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
@@ -73,13 +82,10 @@ static void dma_rx_complete(void *param)
 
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
@@ -96,6 +102,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +194,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -214,7 +223,7 @@ void serial8250_rx_dma_flush(struct uart_8250_port *p)
 		return;
 
 	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p);
+	__dma_rx_complete(p, true);
 	dmaengine_terminate_async(dma->rxchan);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
@@ -313,6 +322,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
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
index 6280cb615b27..73c9a3a5964c 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
-		omap_8250_rx_dma_flush(up);
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -780,6 +778,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma) {
+			/* Prevent a completion from rearming RX after the flush. */
+			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
@@ -963,6 +966,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1024,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1088,14 +1096,19 @@ static void omap_8250_dma_tx_complete(void *param)
 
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
 
@@ -1122,7 +1135,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..326554739ef1 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2417,6 +2417,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}

-- 
2.53.0

