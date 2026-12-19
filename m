Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654801;
	b=hn4z7SyD+PyGYIhgEKj3WQukBC4C4B8gH/uyG8yoe3w0ciwylGogUiGJobwukuw4Wvg4
	 HrGTc99eCe5/WR+5WVC/rZ+2JIh428tYKp2MYcyhwFLpKcbqZq4NU/zol754jEmqmn1e2
	 njFVLAY1sX2BZJdCe31AMD2cEajzJnk9Q4HpQSW39UwrbcnizDiic+/0ICLYDmVWwRJxq
	 QTOLsP5N+//D3PvomPDPfWO3kelukTCWdQ+GTcohJHbUMLOX8Z4v/fKuTiMbIZavnUxIE
	 rccACCo0fWmo4Z0LvPet55rOTecjYeLbyqEr0rTdKJW/GXGm/K/jscUd41p3HH7Mgyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
	b=dtDiOriL5fewukt2PH8Q2SyM1DEIq8hJ2ayR8jbZOznmngxwhUZX78jgU3O54t4f+UH3
	 MQxXh3lePcD0Xnh+FZ5i7YarHqjgBYHgdRSVLLsn04NhP9lq1Qwl35eZRapeNlM/R/G1k
	 6eGC/WxsGZQmYnij9d7AAgYPo//UDmgg4YJv0yymjqTIXn2MZVxUnoaOPgaYRTxtb+DIC
	 ybSaKhQLODvln93yi3FqKgVgTtDQh5pouOv4x3RfNu5eHL9vn9xBhBzSA4x1f+sxsQLTj
	 xNQkZ7NtoULtqJr1xSFpFuJXX7EMpObR6Xf0b9s4NHYHMvK2r+p2rC8/mgjmxdBhAaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rm/5UH1z";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1146606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1146606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm/5UH1z
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71ad5f20016so1796176eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654800; x=1798259600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=rm/5UH1z//b01n0l7WTfBtgc9Tm1d3KoIK5jjNt/SeoEwd7xrCDE0wawdnOxFPM5yO
         Ks9IWntlL3WDtwmLDWa7rhRY1tMWxL+qDkl4u6DkcTKSur44lsKVNPYS7obzgH4iRpZv
         R5KSDF96ES/MMzB47a7DdmvTrybre9PF1uyhUfVhPXXUJt/vVA9IZeJjVP202T8IFT3h
         xIA7Vt6yfhr4ru0qDOl703fRlTXDsoR3UWEo+DCNk+vGTn3GCs2QWcmeVW24ZqfJh/My
         /GXuK4Pb2j4zWJzhlZ0tf3I8yXePBbsIJPcfnKtxpWujihi+mL5SdRr1irR44WA/OYHn
         5Fow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654800; x=1798259600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=euyubT1pF9umA6MzTE2J3Yxnvn/sWaGrRfpj0N8LUlvBZgrZtqqj69gs7sJ0XUxVw+
         Ivy42UreVPJG1NX2L/U3ATss3EnN2IH28FsfQ0fbOJ/1NoPbmCVx4xwRcjXC4HFaFm0Z
         NOBTMYtmlE4wnc+0rSyUhRE98GeeS0RaZKrnG957pU3M+hfEXeodjyN+vvZ3tPMScGOh
         9ag8vbfiTg+e9IDsQdOcX7yNMnEcyABcGOnSzt2CYrAi/Qz7rk6u5g/sogpUxh+mwNa9
         lFUVy5WgaOgALvOK+rvx1So9O1lBqUM8xsLgodZGNthP9vRvHnUe19wbhH3H90/DL8I1
         tzMg==
X-Gm-Message-State: AB4q+uGWsMeH5F8eNweHhAPPJGkD0axShua5pd/MRq0iztjlxgk2KQge
	JKRGP3EwmLE4lBZS5tzs6gtdzHy+PO3EOfZXgtYhtAcMOyjgP226M1dA
X-Gm-Gg: AZFdTZczDY8OhmlyD3kjwq/cgWfzrpK1Cdj7R6HphnLBQ4lgWeupob3z471eEktyg2k
	KHWzVOD6TQ5smM1TkPIvu/pz8xcu4oDaMVRiPlDTvqYr7riI2jFt392NhAEqVjz5qgMR5OeHYUj
	YmHAiu05dgh7Dh1jpM9P+C6Gvya0hZvSYfUoiHE6a9NW2lE4QRmsnlCkk4jZozrGg3YIUnt/U4J
	uN548PfbaD532pa2oeMh1dJGQexQUCYzpZ1sI+3znE0/pEptvleKZwlwXJapD44QBkPTBeLYXIm
	lVmc24r9o52dF+Hsa/mDk4qw3rxQJ8uw720gN272/4wGO5Y9ZL5zLVSg8nZ/mTdi6ehIye2eWAr
	k0FZTTo9iD+Es2PK8tZt7q99/4+B4Z/mQmZ7uf+ZlXEnCD85BOReMsH8avQ6g7oZbPJMFn+9M+X
	nI2vU4q+SITs4aDiDpDhEVIi7MqcPMwtBIuwi3WqJeba2JH+ae/uMp0/r6WF+FfwO/h5hg1JC1H
	16qrs0aIvB9lKVjyOAUJhnR016LmgA1XwlYAGjJlBwOwTzkbFavz9ulyL5/5oWkHsrdR06XaiM8
	uM3cDdVwhsM2hjrWUqG91IOiqz12jG71vlO+9R8TRR+6/QW6ScAK4fQnuZlQiKVMoTxN0Z1f04E
	GRsUsDMLd/K2cFE976Ia2No0F1ESEPsKcFVcCRjtxGahm1K0juPlfE1srRFtsURL+Zmpro9zG9Z
	9/Fn+c3Z9GrDlQRli8VkPCN7ZODWGFiBq6gxbRryDApSJaLneNQxUHz2YY1LAanrW1Q4zNMTrq6
	t3b
X-Received: by 2002:a05:6820:f012:b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-72eca93e403mr295037eaf.45.1797654799680;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:57 -0700
Subject: [PATCH v18 07/15] serial: 8250: share TX DMA completion with OMAP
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-7-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The generic and OMAP callbacks now use the same restart helper. They
differ only in whether to request a final transmit interrupt when the
channel stays idle. Share a callback in 8250_base so both paths account
for a flushed FIFO in the same place.

Keep the existing interrupt policy: request the final interrupt for the
generic TX implementation and let the OMAP implementation decide when
it needs one.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_dma.c  | 17 +++++++----------
 drivers/tty/serial/8250/8250_omap.c | 30 +++---------------------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 2620f3408955..24e901a9a6e7 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -407,6 +407,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index accdd112bc19..f7117d89206f 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,20 +11,19 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->tx_terminating)
-		goto out;
+		return;
 
 	dma->tx_running = 0;
 
@@ -33,11 +32,9 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
-
-out:
-	uart_port_unlock_irqrestore(&p->port, flags);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -158,7 +155,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -201,7 +198,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 45ab1ea5f505..3039773b1b30 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1122,30 +1122,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 	}
 }
 
-static void omap_8250_dma_tx_complete(void *param)
-{
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	if (dma->tx_terminating)
-		return;
-
-	dma->tx_running = 0;
-
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
-	serial8250_tx_dma_restart(p, false);
-}
-
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1183,11 +1159,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from serial8250_tx_dma_callback()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * serial8250_tx_dma_callback(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1226,7 +1202,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0

