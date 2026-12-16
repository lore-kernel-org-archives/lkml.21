Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400236;
	b=GmFIby4EsKCm9mv7MetFurpweFCPXP71vNbCL7G9aiCxewzI3ihxL8QQtutm9SNp24JX
	 UAMhaaephsrqy3mtQ934ENdfqvwVlGV/6oSllSJZmEGOJ616qdx15vl2T6cozWut3K20r
	 6RIziAYz4nGuqX0NM2sIKj3Mnk8SeIqRrDr70GuiWpL9inB26V1Cy1LpfupbGytG5tmx4
	 LP8FDWIbk7haALkS4L9GItf6i5NlwcO1lVbgGXCnD18OsSPTZ71jFwuYUGhdYWOxzxphJ
	 dLRMlzzWoJdKy5DifxF7Kv0pLhCQsKbO+Cy/AV/qckzpkC9mWb9raFn3lUw2B9/fSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
	b=wWACIL5a9mUsrxseWkwBe3dqMOzutAsm15o35w+uhwfzpFAWQkzKMYEp8nK5exskJPsy
	 WI3h/6FNidbgMXCZJNodItrVSQ1hSa5+CqxCac3wLNo1kp1gLGY4UJtI4jh8FYIOU+TDf
	 EwE31jYc4zxhPnuafhx1wIUljMp7rRffQTgCoONVbkmzv+DD3XzXwvLnpVCrb9yhSV9fs
	 8doC0YI2mhet1oa5ojaSVqazz43XXnYhZOZFECsIJ40b8h4V/ahmDD94SLKlceRYCRq6Y
	 IN0rowaJ8Dd6EEI5BXXVafhhop8DY+j8bvD9ZR1L5GF+bZkYsg5197hxLpFUXkiZNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgQ4uZO1;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC11606A686
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC11606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgQ4uZO1
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-50a3033c316so33683fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400235; x=1798005035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=FgQ4uZO1CEF1/xfmqmea/PFqT2gQMCJxY9i7/MrJpJcH0I0E3MWztZcrdaTtVY5pAd
         J+S4es3cT+tCjbJFremqwJt97bd98FR1wTtbQM/z8XoUBHkKCeYIeHm5CJfFjGXski8Q
         GqBrrAZpZQGUDlOJrjVMStftYeB18d5WtSmk9WNpR0Hzy22mcarBbgZmOlabwxaUdnXQ
         uUmfMPU1emLv8aktus0dqmVOvRsdZD1N+B45EXNGxnHuObaXs8geuiYpdmHU8msDL1wY
         FMYzUy8zr5qdejlwhEad6uPzvnlkMd10JYLkVghXE8ViTPhV1umnkda10Pnw/DJpHXjr
         /YhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400235; x=1798005035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=G8UsGh+GXDmc+Osg4AISINB9T694j/V92kxY94eF+TW2Xgo2qpHNz+ZMIaGyOe4YTm
         oDuGplbwKJqHuyYulNxJq51mDzQjaoUdBuPoedKuN4TmdFMD5kCJoFp/9HSR3pPmiubo
         jyzRhhJ+dN1xQN9JDki1byCau8A0XeRC2NjlhXE2EQ5CYeRWSmzrJmQ3Nginz2kHnxoC
         NV9fEGJm08arCZMWnpYNXvAvZ5KP3/MlSf75SObGWllszs5PcQEOELni9we7THH9vURp
         IO8s8K+xMZi4vBvYoJbDClB7w8OwI9vZApUmaDv5heuRGsh+McBV7BFvj8rILnR/0l7R
         LxeQ==
X-Gm-Message-State: AB4q+uHTJsk9lZs862iTrgCn3sDH++ZW8Saaruhf/p9akwWChOiAJnj+
	R4PSY+cVeIPOeQTkD5tn0vDuVDehWBYfrC1RvnjEzxXH/JuvDrwLvPdt
X-Gm-Gg: AZFdTZehtCR5S7lxOn2tojFU160o9N2l8b+WWGTx7f94rvlrC+V3C1tCA4R3aZToRVZ
	KzPrTqQ01EjTkdGic3fztePMOb59ew9nueOpQk9SAxTmA3VV42REYg0KBNvPDzmgPrHWayMGPzI
	SLtihM9w1HF9+cG0Zt57dQKrAuFfMLvcIbw50jB0Je9F3+aVuxckVA7OyIyACW6ur/XPNIp/iQV
	k/7ABunqcaE6/GAy9hajReASJB0+K/b5kTletZgzroKAfy2R2SkKy8kmiTujBwsADCZW15AQPfQ
	dDnOYLZYyl5pwm5PGyQhSfXx8veJ1r+QFTozzzkjtaM0ZRCZI4REkGfPf8fZyGrTwO5GPLiR/I+
	Q0LU+1M8dYZrGPe9R5uMBZQMcJClWevd7NDdzriPMsYtb4zfcGaigWOICgoqjSeQ4KO5cfV0J2U
	5qQ/Y2u0zGDSbjJEdb+AMvbU+HHycSxoyTLQoRaxsu2OzporsoiwttSEejCeNMsiTINzD5nFBnM
	BXC31WU80o/sutHxv9PhtGfEtYFhz+4KknoJwB6OhcXi6vNqJMXskFy4xg0qdmzmVgdKYLfH+8O
	II8yLuBqe87yVYQ4aG6YGu+2fQ8Rl4hq0yMbiHta8oHVyC3trzH5gZvUseQSd4c2GeInmNPBkjc
	K70c5K4xGQpgP8QaxnviHlCDSQMfkWlIFOqr5Wjg+AooAz/rPE5Rul/ab6Wbnf5HnxHEg3Esl+O
	YR0qDTJwLH5hLrkQwPGTQl7up5BAojJtIqtSeNQRKalCL7h9VpJdO2NGPtEQ8R8zYWbmucu9o+U
	Mg=
X-Received: by 2002:a05:6870:3189:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-508c5483cd8mr1950330fac.24.1797400234703;
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:17 -0700
Subject: [PATCH v17 8/9] serial: 8250: centralize RX DMA callback entry in
 8250_base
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-8-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the
same module as the channel lifetime management. Keep the generic RX
callback separate so descriptors submitted by the generic receive path
still use its own accounting. Serialize the MediaTek RX shutdown flag
with the callback under the port lock.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 20 +++++++++-----------
 drivers/tty/serial/8250/8250_omap.c | 11 ++++-------
 4 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 47c5fd704af4..d3700b8cfd2f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -23,6 +23,8 @@ struct uart_8250_dma {
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -416,6 +418,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d53ee4d525d4..c9b2bbeae2d7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -127,6 +127,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (!dma->shutting_down)
+		dma->rx_complete(p);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index c6809c02383d..1fe0644aff14 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -91,22 +91,20 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
 	int copied, total, cnt;
 	unsigned char *ptr;
-	unsigned long flags;
+
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
-	uart_port_lock_irqsave(&up->port, &flags);
-
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
 	cnt = total;
@@ -129,10 +127,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	if (!dma->shutting_down)
-		mtk8250_rx_dma(up);
-
-	uart_port_unlock_irqrestore(&up->port, flags);
+	mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
@@ -148,7 +143,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		return;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -217,8 +212,10 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irqsave)(port);
 		data->rx_status = DMA_RX_SHUTDOWN;
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -508,6 +505,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8b8ec7d4f06..208284ba01fd 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -992,17 +992,13 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void __dma_rx_complete(void *param)
+static void omap_8250_rx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port *p = param;
 	struct omap8250_priv *priv = p->port.private_data;
 	struct uart_8250_dma *dma = p->dma;
 	struct dma_tx_state     state;
 
-	/* Synchronize UART_IER access against the console. */
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1081,7 +1077,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -1563,6 +1559,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->tx_dma = omap_8250_tx_dma;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0

