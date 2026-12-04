Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378607;
	b=hMgwvP9Prij5mburrN4ZhIsyK49iF6W3uj0hhjbPg6b/ALIYRh2//WA1yMVY+Zt1D4XW
	 DdRwi0FCnxZEQh29KtmTmX+nZ7v3oqS1i+TrbCg3DTFI3cNDJvHw5UnatNMjuo/Gm8ss1
	 rfBBYYqdz7GQzgcbo6MwSfXurzlkkX2w+VUst7Q3xfMur3t9XxKxn99O7tqjHk6CQJOap
	 Xf/QNpCPC20XXW44DfpRlFgqP1nPGVlI4/cGxjlyA4DJvOm4+4WWEwE2CjX89GbVD0Zl0
	 6EPEH2q5XpBqNSpF16ufaAkZ8HYSoYFkyyUqJYTHRsjndpRXBbdDH0JfkUQ3+25WjDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
	b=XIefUDKuzgYypnzWgPO6b/ltOkWzkPwWa2xXzj6X/FMsIdaZHdKGrGAmAwBih/ttYS0O
	 LAFxWyvY2SoSNsVRG/a0vOjK5wyXD2bXw489Yl2DiFBWEVCBHjtUyCfeci6zJ+Xl9Z9At
	 m6ItkaEvJ9n5SA2Qw5+fXUiU5SQv5Q7P0DBEzkMRpYBz17agbJM5whjvU7Ct11ne9Kwir
	 Ll5f6VN0os0vGlM8I2dKr3+MwPNk1BpbKCm3iU7ZGcOAWGFOtXP03g7xsyJOAbsYcJu1k
	 w4dTiDZnWr1rsMbwTRkubd1gNgi9P5mjWSXO6ViP3FCxb++Q/wag70D09DvyHFrGLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObuYWfOY;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C8E606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C8E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObuYWfOY
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57e49de1d8bso412259b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378605; x=1796983405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=ObuYWfOY9qymAgA/TMprtEl7Sgt213yjfEWu6O1IX/OIuxqaM7A6kR0aGotCM37C61
         v3m0FQFxoXtrwEz2xvJDM1UaqWyaEZenJoxIpUineTyoY6O2MdjocvRKl66rpiH7cuM3
         gK3epoiR3+r/93MlitDHbE3G+dNgpRHyYG5lnW18ecbSeJsHMQvCzZfvta2scvvXxo9Q
         sPV70XUV6IeHtydggdlY1IFSDnJJ0uXPtzuj89xImV2LzgDt8mr8k0Xu/vngR6u+eqtu
         AKUhrF4qDq1r13taYDrv9Ry9F3c4oiwXqe834Dc9JMru717bQa8mHmmm7RLBPc45CRSE
         1fuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378605; x=1796983405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=fkYeRntZJYRNkSvBSgyvXRqzLGwvr85iqPLu276MouPjWUFBjfwOTGYnvvovQ7aUwN
         EFOQrwwOahsmDp8+JAnL+7qc0gyhnoveiXlCMgR6hLxTmOf35H+Ra9w5D0fnoXC3uQfe
         cmd7DYMGbvX6+ospzwTPxwxURDiyRCfAcbHlXWsVA0VhV5xSXGmzD3G9CxzJvmMCJe4c
         P07fGQWrnp8LFN+Eabytucnj+sNlknFmbUNZ/JK8srK+tjxyGre9X1Rpa+DgWrKBtJfE
         px9Sn8uDwQFiDwknDmyu/h2P3Ri11Xr/Z9h3c57ldv3KiM1ipw3DmOfoFR9L515LCORB
         BBsQ==
X-Gm-Message-State: APuU4Z/NIB+EoHi73ssn+UMx5nOezIyrLy+MziBWYVszNH8a21x9TWQp
	xFwERYaUNO98erpeK/0VK0XFI9qrvajaIJqjQQtLL6dX7TSTqkuYnl6/
X-Gm-Gg: AZFdTZcfB9NRuwFS2mIn0a8JKgCS8AHNyM5zXlPRBOuoLEz7JXGvC1fdNVYExWrFk8k
	gUfuv4nDwjaoDB7+L2uRkBSuqzZtRF31QC+Mu7ln0/YKF37K9BzS4thpRTMKIfr4x92PFO1/YMp
	hVgT213ynf3kgpDg1gu65xWgEkPkNyewWrfCpzlQcbH67fp5Jx1prSFSsyDiPgOOgOH+sYn4RJ6
	ecO4SbX3fN0kUmeebSs2bM2cCjTTphbvx2oLuLLUVSCPakphctYTPc/wqxxOPbmxXA9uHzomCqE
	PakZTusdmnIglhlC0Ex3Y3J0km3r4QHuv+vp8V76QaWH6vZwwQQa90lGG4tSry2OFyxKFlx3h1X
	xNlzOF717/bkaJs/pCVTTIisXSHKhHb7v7sP1nBVzTs9HEF5RPWyAUpGECrtKxEkBs1eodCHGzB
	TAnAp6V+PHRg/iWlDPJpo3mU89lYvn/juGYfvk9m9Yb+4fh6UpPEpKaLEclBG3XZdQcQLw5Z/KT
	OsZrpYoe1IcVDYh6bK9Ck7jvaXkyoI32njDLZRzTAOiikD0qgG38zithSYJ0qOw0EK79BT9O7e0
	xuXN7d/BCLOhyAYWEpxej0H7pm7vSEMacCg0Y4Tq4+ADi5FCsHfqBrw05TM3lL4OHfnwfZgCQXO
	ss87DKA8HJf4qERZ8K0yIwGLlRKvSZcR6bgwnO3HVdHvCFhJzRTxVCxiZiiwO7RJnorh4Pz1f3u
	EbgAN0LCuaDLtT6irapN8xI+Dc+bUrP6+HU3M8d0izzz3HtvMwXnaPGFo=
X-Received: by 2002:a05:6808:4481:b0:572:8f69:6b0b with SMTP id 5614622812f47-57f206020a4mr1321728b6e.25.1796378605313;
        Fri, 04 Dec 2026 02:03:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:12 -0700
Subject: [PATCH v14 3/8] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-3-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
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

Moving RX DMA locking out of __dma_rx_do_complete() left the DMA
completion callback calling it without rx_dma_lock. Shutdown and runtime
suspend flush RX under rx_dma_lock but without the port lock, allowing
these paths to overlap the callback's buffer accounting and flip-buffer
insertion. RX submission and UART interrupt handling also require the
port lock.

Take rx_dma_lock inside the port lock in the completion callback. Hold
the port lock around the shutdown and runtime-suspend flushes, matching
the existing interrupt-path lock order. Assert both locks in the common
completion helper and the port lock at the flush entry point.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index d18dca27a4c2..5e8a5aafdb6d 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +900,7 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
+/* Context: port lock and priv->rx_dma_lock held. */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +913,9 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+	lockdep_assert_held_once(&priv->rx_dma_lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -977,7 +982,8 @@ static void __dma_rx_complete(void *param)
 	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
 		return;
 
-	__dma_rx_do_complete(p);
+	scoped_guard(spinlock, &priv->rx_dma_lock)
+		__dma_rx_do_complete(p);
 	if (priv->throttled)
 		return;
 
@@ -995,6 +1001,8 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	unsigned long		flags;
 	int ret;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	spin_lock_irqsave(&priv->rx_dma_lock, flags);
 
 	if (!dma->rx_running) {
@@ -1811,8 +1819,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (up && up->dma && up->dma->rxchan) {
+		guard(uart_port_lock_irqsave)(&up->port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

