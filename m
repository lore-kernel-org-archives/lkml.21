Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938598;
	b=g2ev4oUY71hjbWK9Nbh4zq5o4WHoiPgQTAdpNurEnQ3eNkXK2vOLaPQkrS8cejarMst2
	 HpKoZagHCpmFwRYmkL6BW42pyvY5fk7Il9cUHAqrpGKNfNwNTY3cRs83epWzfuSAe0Dto
	 8fmRGFzKx/snrEc1qWLF4WR9ITGinDRAW6Xgl5wl/I10JSsm8TD6I8Nt/iOm7wbELCZp/
	 QxTvJIylZqLWBn7uVtGNHJPYh2g0hxNcXSsGSsH18zOH0wkeGofZIMZtWP8yxvtF+VcEY
	 wZtNJ0nKzlpErMTNJwyLm1jPz5MkvcM1xb5/zUu0ft+2SZkRZSb0Kh/zCXG0ZKF8+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=P55AsUWEjufmSrzBBmUWKe6kiMNN5DC2FtT3JTlpV6E=;
	b=Z6rZ4nksDPG9+5GcYxDe3+SFX7zjaF6wBwYPDy9BZLVfqXBW9hgQ+Vpop7xTu8dmmiqZ
	 j6dnvtORIZpDLoeFYj38tluS9HY4cI8G1X7ptoK53N+sX3Gn42ul7GnqXB0+Bb8uRrjQG
	 CKeFU/t7DTcITtLQ9wioAC+pND9Gt46f9ZUqxQo5Hisaxwl37iO/X5CEtQN3IZnU25Pn9
	 vOunfF3WkiX8PwsZKUDzfdoipjPu1+wYgmvBrGZReV/O743nerkqYk8MEpGUIQ7yeu5k9
	 gh9t3ALA52HKwrnNYEjvykrzobkwLfN0S8dB0t8HOJ+fbAmxGKDcHPfys1bMsr1r4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trVJQVAo;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE38C606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE38C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trVJQVAo
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ab5e64742so175828eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938597; x=1797543397; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P55AsUWEjufmSrzBBmUWKe6kiMNN5DC2FtT3JTlpV6E=;
        b=trVJQVAoGbZw7sVVYDOI1ZXXl+SCL33skJehFvpshqF5AeIrY3RrSk+a5bS/lYHZbi
         XFTcRPCFkW1KNdLyJWL7io9TOSdbQpJqpVPyPK65Y+BqHrixYvzqNrRRPr6FixlsWgQT
         qtuATbFuHk2Cebrn3YrpavzjC8DEsnHznRceIESOItGmYXTpnI47c/GdEzClZmNQCDsx
         bOVRhQzO0X6fsglvcP595riaCbDKIk0qK8a8tLA5hf5oJqRrXWbt9jMwr5Rb5WrB+BMb
         tWiNON0S1/u1slUQy63dqiVehxKiBudha+O4J8LrmPTKa9vsE5T0jgfS3u3bFqJ0J21y
         k69w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938597; x=1797543397;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P55AsUWEjufmSrzBBmUWKe6kiMNN5DC2FtT3JTlpV6E=;
        b=dkYTbwvIBynbTmL77edRPgYVQabuHCCrZh7fecetOY9qgKuAWjd4i6EqieYqg3REQA
         +RxGI4A5HJuwjYYgdpLcY1VnKKV1TROmZIZTPo81gSN7EwN3QwFGj6aliNqspmPDVFr6
         6Ni5mbyrusVTs6HQIPtayz51D24dEFy8NqAdhdaDcJ4yoQEIkootNf92JHKAyBce1HAy
         Ck3KuOpkJJ9C6VZDXnwNlX3WXkuckf1JUNMbLGQ2SBTfxm/+ehLSnjG3IXsiaC9Hz1EH
         8ajYbRQcfw96eEX4luuUPXahWfJJ7NJCeQNWNYUXAFXHFxR51DY1I89lcY6ig+UDidsM
         64dw==
X-Gm-Message-State: APuU4Z8MPYLNhdLfqHqpDhrOYNiBAkruDfu03zDOU1FREjFyOUpxW327
	RRR5scMVu1AomimcC7s+sJsEmuqN5GvrFliLlsVUpwn9Oklf07cBeHSg
X-Gm-Gg: AZFdTZdISKgbQTmCR7EXtPhf2sfefJ1ZQh6i1aUky8luvodV+2wlwOyvOYrT17kiAEh
	idGtloztXlobhpnRSsA2TVduZAQO0DsckmeSKE2NpI8XAGH7Ni5IrfqGlc3RFHBVtnCQQ6bpX9O
	e7wj4qj68lJ0lmdxyslmCMXkBH3HxpC3HNhTI/VhyWYiTbrFNvtdJNEWVuCReLjCEdNPawDwDgL
	jzMZVcs6gyfrzfscSA1fHgEHdQ5hhoGK7ZcvotrvCckjTkjBNEfiJugxWYcAEMeeiKQoBk8rXRm
	GY0gNMFHB9S01RZsJFUOoAU7I8ZHdnpvEfxt2WkDA+vcKLcGObqpxQUeN4YUu1AoJvEqCxUj2C7
	7gKtR6Hlguq1f7F85GGiPOg3/dJll2KjreDqewq52CITMuxVVg6pktBkoTXk97Ye3TQc6W2uwZf
	dGDVG4LsuRniDGfBA+9P39rLhVO5lmSb+6WV3oDIyj3IJzO7pPp6gCZipj0z3Vey3mZ7+EQ2rP/
	AqZ4LJZxa9NylLv67xLVq2idue7OFi6QClItLFh9tYrB10BwZ9dDa3gdvd8tVoWxmTLISZctSp4
	VAyPd6mgSxDnrOupr7FUcm2Z62QZT4uowSzWzXk0Obi3U4bwiWddHROeFSsHTfPReIdRwt7Yt9e
	mZ57hCLr2gnOdm5SNSMSgugKsNejbPBMZS/9zqLs2x/mKV6IJzsCWGcvTS5RIj8J7avqEvHe7S9
	zXXdVYf9C41U0foa+BxjstctzDOs6OrTInK+FuL1YNef++Bih/P9dTxtm4LG8L3iYvr0LpX/2lu
	Nim
X-Received: by 2002:a05:6820:184c:b0:702:31a1:9049 with SMTP id 006d021491bc7-71c4cf4b865mr260478eaf.36.1796938596856;
        Thu, 10 Dec 2026 13:36:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:26 -0700
Subject: [PATCH v16 3/8] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-3-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When shutdown or runtime suspend flushes RX concurrently with the DMA
callback, both can account the same transfer and insert its bytes into
the flip buffer. The callback holds the port lock, while the flush paths
relied on a private RX DMA lock that the callback no longer takes.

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
 drivers/tty/serial/8250/8250_omap.c | 68 ++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 27 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f89eaf9962e5..8f328246fac3 100644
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
 
@@ -622,6 +622,14 @@ static void omap8250_uart_qos_work(struct work_struct *work)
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
@@ -771,8 +779,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +908,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +920,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -992,15 +1003,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1009,16 +1017,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1030,8 +1035,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1044,16 +1047,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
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
 	desc->callback = __dma_rx_complete;
@@ -1073,9 +1074,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1534,8 +1533,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1626,6 +1624,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
 	flush_work(&priv->qos_work);
@@ -1640,6 +1639,7 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct uart_8250_port *up;
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1795,13 +1795,22 @@ static int omap8250_runtime_suspend(struct device *dev)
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
@@ -1811,8 +1820,13 @@ static int omap8250_runtime_suspend(struct device *dev)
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

