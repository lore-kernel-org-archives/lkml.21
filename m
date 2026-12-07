Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676387;
	b=47BdhkSaKsQgeaRQLmnwR3C6dpv8mrx9lDjwDGPXgs8rOfE3YfU0sWt8RojrS5dOLYo6
	 iNQyat8nLbfiaT1GKF9eGox08QPRF93vR28Yge4km1q4gXi1WCOFEyjt5FGXi6BVcQj/H
	 6JYb1ct7kQ6ohDKZHRUUnv0LIODjenfnr3j3bpB9CcvLp2jrzxjPIGtwA15a3PNiNpMjl
	 LNSWmLc+hbZRpxW55kPOIfFdDLkdfE9tkQjzjJHQTGPZVRWbIdEOOeYSE+9aqzzX6DNk3
	 eKj+sffAB+WA4UNv9WYjIRcC+rcXYaDzgb5IzmjCdcv7jGISbx2s5aebGwfheoQ80oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
	b=U6k7BCcAJ4CJCXSlVWXW2C+kHBFHIl8WQ0PU5pLCJ0II3HBti7CtNhex4JmZbTg4cTnZ
	 zz7AQPTVHO5HtW46tKT3zWjqICcVbm2xtVJzxqsk0/eocbR9AqL4tx3vfeeAwnrX+YDv+
	 VyJDVWefTzJKh6pKnrOBq36gXSx/Q5iLgK+UuQ7JqOExje5Qj/6d0iuX6z+K0n5ftfbmE
	 GkslJJICVz+POOIQBrMPE82sa084uZUEdZH0/GucMsJnIPwjnfa4z/qFwAJxLi6/y9txI
	 ih82XS/jY+somFVXhQfdOM5rjSXmz0OeRS5v/UatjVZVwSxQt7W/VSlp2LbN/d95jZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHaqpG6V;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F7B606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F7B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHaqpG6V
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862a19300b7so1254708a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676386; x=1797281186; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=xHaqpG6Vo1ZnuYpiyZcWPpQB7Fr6mp3fbc0nTyOVjiJYmmI8HH9ADhuMkwAOlZVpU1
         5yxrK+HgESHJRXNwIC8qbxurr61wqQl2gR9fA6/D5LyAiBf7LrW6dED9opQ6wKm0zY5H
         2jp2SqoN5rnVEvuE9QYR6/i2LugRC2xREB/il+vio78pJ/+dBWEP+LAvwspG1tV5iKya
         asAlGnr1fnd/XIK8PNozc5K7OAs5Iy1cP+Jd48zYHGCToD4SnLOn0hvMCjcZzHGG7XBJ
         YTHASprvkNyHdiclshcuYsn7CqVyEaRzuTtxswF+B8IH6Qy5xqkC3zEiafYsnRmmBmnv
         PFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676386; x=1797281186;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=q6dCrEX7HMENZ3Shn9jBgpft+xAlc61HOjX5JQ7tVgMiqCnCRuYRzod9k+58WJtmR9
         Gqv/bHUvQlMsXLmcpukR78E6gjFCw62qhdifXC+jI6NAx+SnN21vMW4AB9NHBXCZ9Wf2
         MmmNiYghIXs5WutCNwnQNFZ7b/22kZgKTk5HZM8yh+lmwjkCY/XearGVvW3AAvXHtnbj
         phhll38cpDXbcoEdKE6dSlrBNs65TeJUBAGPzYSqYzRbX6Ivht+PJk0d5JWNFitwbqF3
         TbAPNjVEXaiDDyFlyDzfGObVQ2uiKtodhWy1q52dO4MfWM8Aw6VABpQWZrvtBCkv5QIK
         lXCg==
X-Gm-Message-State: APuU4Z/QCWyURjcHi3uCaKA3/ZkzkvzZ3Xp3vOZQjEruD3cOyF9FYIV9
	sK1hOFiu75GtxCOfgOsjbXwTnmpzocga2v9vvlsDpmlKHFmlsDkrjauc
X-Gm-Gg: AZFdTZdvWxEDkDrNZpTOibJWz9ydhhmQyHxZRExj7fhbTn5FgVQvqwu5uak1DFQ5B8n
	yH/o4Mii9cXZsEBdziL1a/9/LIPwV6MHAOFOu8IXh0Q7+zlQ/ZCcF1uK7kgEIvM8Zp4DIMMaQU3
	YbbGvvrQtDbe/Y11KitOMHbQt76OV33PMTwgoLD8QI4J5kiVL70FTV1igqi5l38HaVqkpJ1V09b
	lcqgd7ueH8rgpJVw0ybXPN4LwPw6Nqq5p0Dp5w8AxjQwjBLPKJSsbS7YZjDHNFcjaJc2cSsIXLB
	4yEIc9Yqvj/zLhXcgPu9DO0khg+PZVtP54KErCIfDCH6v1tjNQ+pXlmdhEYmeNEA/nvN8MlDTqI
	+rgK17h7SV4RcACeqr7+Ys2IF+9HDOakSUsShQRP4wI735gOU4iHk7oCqvE1r97lQ1y+TfTih2K
	4gNGsBbRlBzUXd/k98I/Pqh9jD5XoCE0Tgm0tEWJJbUwwbD1NeWev2480VAMM+409Y1IwOBClt+
	y3mxpBNdQMBgoaIz0yzM/GUZVRHsFFCU39zsq6KNytAEi/h/Bn22m9BNdRYEunZo/cBt2cd9N3i
	HHOoC20R2o1NMG5C/yiepGwZVQhqGWov2r4XbO6ZCoNHnIMNA2GJ5o2kMTGmsTcLRNkE3+RaQrQ
	dP19CTH8WAZ4cM8NUmQasembOV3oUQlFfYkrj40b5cLUQN1gdo10eM7Oe0wdjQ6C5xmL7RnZy1e
	OvSS2VjWdy9/YKgF+PxxlhAcHtuKyKgQgaV1FGLgD9yF1mX7oTGoSRSw==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr13494726a34.4.1796676385877;
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:13 -0700
Subject: [PATCH v15 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-4-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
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

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index cb4b95bf7113..66f277eeb438 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -770,24 +770,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1314,6 +1314,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

