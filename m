Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400227;
	b=cpQYFhOkGISIww6rPUImh52KCFjCInnFygxCAjBRwomIB1vd4wP/zvdnlKS8oPJbZEfW
	 jAg/29/Ww+CWgEkEI7pcdO6TRBt3+1qsbY9ir8RzklGfBvj/loP8Uz9EfYA3dlfCB9ArX
	 1NyCOcJ0Hxk2WWz9OsXAP+eddsevzOn2dOo3/5fCumxIlnd2jClNN0VPJBKhLjpP3eyZN
	 1XNWFeT/SvNKPPmzKHEgUrw9pQhPbDTHoC3nkedYIv62vqFpaj+VGootNKgiZf7LDQhAe
	 el29gYlXLZqgKm4pz3hkDPn+lqyPn4Cotjs1CS6d6VB9pAxVyJBva1ZZsqTpU0Lk07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
	b=DJFcIBMf7tM9fmJhqTZv2Vb0C7+X6+ksdXoagt1F8vKohPUcgayanjzyz8RDh+uP7dU4
	 9KSPeOEOPHTWa2pK62va4gWBkINeJmH3WS4k1ebGUXyOw1dO8CcllFLEMek+Esyh/ZYVf
	 BRZ5vE7Qfh0pimcrPv3yWOBfrZla7ip3r8u0OzXUdDUkdUdik5UaEVTxJ3fLInynlfYE2
	 yXKQB5Tc9CSlTFVrQXEnAA4v+sAs2KQagkMmYCcTlzyZPJ4Zt1uByv77x03tNR/7yxj3U
	 nWsOpeBu2T5zaea5GxRvVkqdtSP1B2ucOSx7Cc65olKREDWfw5+EbhVeWqSomBdCEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1CR6mRm;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4A7606A687
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4A7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1CR6mRm
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4b28d7c729fso1006059b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400225; x=1798005025; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
        b=Q1CR6mRmTYxUucKqnBxXbpFF7HZ/bWKT/Ac75NN+7toUtKJywQqVwnHs68l5LAlHjj
         ReHbIShv3G1IjuXFq8gHc0FjzkAk0Oj7xl0J5fUhzVlIV3O15oiuIZiS1v2Z9/qrYe/j
         H6WsTkJ0MnayWvjdp8jOMlWTE3v6JCw4th6fcC5AU+f1mI8Sr+Q21fYsq/yCxqMqXzzA
         kjy3vkZHYo4YDUx2HBb7NQsLjVYjuPPSklkNgyRkY+IZjgO0U8NaDX4mfcV0b/pJD1rv
         W3uwRbqHG0RkS+Setg/LGV7MeCBcx8nyZwzuk+IJENFKwPs5N9ZpdbnC1dhiMnb91X1r
         YWKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400225; x=1798005025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
        b=eymW6SpnQFDD91wmjOu+Bi5QDGV00x4i5YHbu41tbubmbcJi1G09fsfVW4Zh2Oh3YY
         h3h0PA9GBSZq4ArwBT+i1LzNVAOqm3O5rkiQdGyEsiVPYcwP+XYnBR1omhewjr7E53R1
         RSienvFWhtP7e/LXNqpmMbYSm6W1Zbwgo3CHXmzupamWPxN7WR+J5bJzK08P7cFyQ4cS
         LwUuR3OkOiyeMFm50Y/QtO2SXhz1jN1PlBZO6SjT2z4gLUxYR7QlPyrwudQiCGkggQWA
         9dAKt+DqmAzj/ieo0IpaMDGoHrEr4Y1k7cQvBlnTLOej/TGpF/W/uLe2M+dWRhrFmRL1
         j8cg==
X-Gm-Message-State: AB4q+uFA+bCDHYqtyXEsibSjmykRklLjmzHqipXH4pmHvpq3OPetUqNp
	y0vDmJgej2wFtDVmpQA3Psip4JSuLg7K9KdzuiQ2qcWXiJRbCwP5FJV/
X-Gm-Gg: AZFdTZdH2E7u0HNBHcIx2fhcKpiKwMxgqaxm30rJ8oqQOVBMGSLs4knYHT0HKK45I6N
	ZCfkU0gbL/k0eXWHk2sEwrMR+2F23AhV0sFv0cAAAo0Q+wtS2kOwoZYq2VVStnEZ2LwXEpXHByM
	yB/nBl9Lg9vXbaiOk5CDOzs1HmmcrHBBWXeU60PdmuV/jxT4ZIvo0PG36UcNp2uqtxj5AiCLOPV
	7e/haRzBtQocQ0poQvsyfZRdD1iwfeQBZAzcUuJUn2ceo3mfRZKoX9n41mqhbPLIflTJOgIPIXb
	tA2wrY/1ULP3Fa0YGqWb3POTUGElMUGJ5Im6IDlChC/ozpSVo4ziOHNIHNyBhksjMUrh6eMIJKt
	U0azgVfNr0CACUGgcIusUjTxRlufCNq2YJOxnNI2oOiABiP8tpViX/Pg7333puIdKmqECYzpy2T
	ju3IcT90NybBxMgKiX1Np07NfqYYdTJPbftzfkTNCXHtw45mkfB1u1AyrGkyZRd5ZhuldgDlbZM
	5i+cCi4KU/KKE4sO6NRod7uoSI06w3SUnNOagT7WHP6heXYfMKL+9cpVr8Me/F3BWfGH423Vylh
	DvcgsnHCYt0UGU1Xyjovirk+QeVGgwDlQMIM2X5M432YyYmK1J5xmnCPVDHaWOW3QOJgfORV5Zg
	Pg2iIRGB8ys5/C4NA7B/pE2os/87DQT6iGB5MmFg2fYT5XNIqBJDSWm14+mvkIzeO9v65RdS+zz
	fQTMgQdAzcbhUkDvYMKvGsW40uEQrH5QdbhRCpFCXF36D50Mt244+Zwwfu5I+51sm5VjRS2eVxB
	v0=
X-Received: by 2002:a05:6808:518a:b0:573:3cbc:9775 with SMTP id 5614622812f47-5824266fb73mr1023619b6e.27.1797400225127;
        Tue, 15 Dec 2026 21:50:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:12 -0700
Subject: [PATCH v17 3/9] serial: 8250_omap: serialize RX DMA completion and
 flushing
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-3-24b663105f8d@gmail.com>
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

When runtime suspend flushes RX concurrently with the DMA callback,
both can account the same transfer and insert its bytes into the flip
buffer. The callback holds the port lock, while runtime suspend relies
on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and queue a delayed autosuspend attempt.
With a zero delay, returning -EBUSY alone does not schedule a retry.
Disable the retry work and drain it before unregistering the port.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 64 ++++++++++++++++++++++---------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 7a1cbdb58e92..818524da0d7c 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -146,8 +146,8 @@ struct omap8250_priv {
 	u32 calc_latency;
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
+	struct delayed_work suspend_retry_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -630,6 +630,14 @@ static void omap8250_uart_qos_work(struct work_struct *work)
 	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
 }
 
+static void omap8250_retry_autosuspend(struct work_struct *work)
+{
+	struct omap8250_priv *priv;
+
+	priv = container_of(to_delayed_work(work), struct omap8250_priv, suspend_retry_work);
+	pm_runtime_autosuspend(priv->uport->port.dev);
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
@@ -922,7 +930,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -935,6 +942,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -1016,15 +1025,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1033,16 +1039,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
@@ -1054,8 +1057,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1068,16 +1069,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
@@ -1096,9 +1095,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1516,8 +1513,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1609,6 +1605,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
 	flush_work(&priv->qos_work);
@@ -1622,6 +1619,7 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1775,13 +1773,22 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
+		if (pm_runtime_enabled(dev))
+			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work, 1);
+		return -EBUSY;
+	}
 
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
-
 		ret = omap8250_soft_reset(dev);
 		if (ret)
-			return ret;
+			goto out_unlock;
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1791,8 +1798,13 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (flush_rx)
 		omap_8250_rx_dma_flush(up);
+out_unlock:
+	if (flush_rx)
+		uart_port_unlock_irqrestore(&up->port, flags);
+	if (ret)
+		return ret;
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

