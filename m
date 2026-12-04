Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378604;
	b=fZyS5yN1v/TPYngHGpeu9dw7/FoHF0QAq4rM+fOZgRhtAP0AjKOEsSD9rXOVZO1XG4qE
	 +YPJOZGDLd5xeehx152c+KOBB79mJr9BMabtJiR/g/nDZSca7RmYpN8VQqn7JnDKJqbRZ
	 wN+CbeRUYeyarsyMTSVl/reFn65WXhsorrbn3klBGt9EHK5TgGjjFrcNdyw7QSyV/mSOs
	 vDXfYAwrboSJ5Jlh/aJlyuge7qMgmSCGkd3uGgmGFcMFbnVErLG6FdTKkciV6Xb3GseO+
	 6EXQzwtJRjfCqUwJHvx/gjYk1HdrtD5GbZUk2vHLzNxpv0XUX8LVB2r6JPRvNXNsqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
	b=FLS5Ub1XJosvWwuaoY2pOSbr4S/jZfHz7crgGHLdHQwZVW1jCUMAMZczBvxneDjnMesy
	 FQ9wY8Qq/qjs4b3/tc/rjY4zuADJx5KBpS8Uxjp2EeyKnRET+51QDHNz0NHaUqljqKnwD
	 ayAxhaSZe8P6t3d2zDP4s+W7y/HjC4PzrpMmI9+4672h6FNUx0ETDdz6ymBxIC4mOHfKh
	 CYZjuNKpHVyiM78Jfj0TlZ7I+xzAVukqK4MjOWvcMVLvptT4RQ15Ue2qHp6MWDwmUOJiV
	 OpjDXgdrYpQvMF/iPOnoRnOwgDrzCdTmhpYuWVjmpCTbXrn/htPIKQ7K0g67s5cLvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8GuTzdC;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D540606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D540606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x8GuTzdC
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57728d87699so322427b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378601; x=1796983401; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=x8GuTzdCkFg6xb/s3oYf0O/ouwMEIvyDJa4hZiwdSJeHcZIA7qAcC1w56oWPI7ozxO
         OnILzVOvWhfvFhpz2cK9jM3w0UEtc0xJki+SQcrRtBisOowqjdgDA7+dJmYnFMcCcRoI
         xatsbQRfOaQ9Mblfn//Ww4ntjUs6PGAwoi+XtjzPQmD86uej3Gis4rTiUzsj84IOe4Vb
         Y3VjQAxlOW+CIiNVy74XbCTq91k/ZjaLnj2h/bipZVB/PUyQJy4WrJlqOnzAyI2tg1VS
         gUjj1OjXH2jfq+IDiwtd3nrKErSUoC8kYR3gniUOh9BfycyfwTWePy2iH5rMzS/0n34w
         9/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378601; x=1796983401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=Y4Z+bqLq6AY85IkVRRtC6sU7xKDrDXzTbgv7vEwApSBi7cXCiH6JCpzSBuTYqoaHnc
         lF9dlTf6/41LqGHYNcaDw1c9U4TjVbyHHUJA1EhZQqNiRsxduOV/kfViOrSjq6AlOFif
         jFryESqPEA089n6z4hqb7s5hscg9L+Yjh50TFFEqxLbh9jlwexgwUTGv1aD9Ldg5EvKT
         WUSXdzmOrTldbl1hGvkmafzVMY0TiWtTDLvPHdnUI+YuNz4Clzk/N3Q2+xlSsb4RBLU4
         caTVMxk+41NNJJOFxhM8usj72Oq2abeeoFt3w5NEx5ie25P8FnsRRg26OjLlef8PITXg
         YMxQ==
X-Gm-Message-State: APuU4Z/ODbevp12Dt/vf2rPpVwqnMzN3Lc7Jd9pY6cxB6aqMRicBKS+V
	tJ42pcGcjLl314arcao4gGg/P60984pJ/sJydeoUz1h7lL7+BSAkrH5R
X-Gm-Gg: AZFdTZc6GRL8dh1LMQg74IGJmAyePiPnfE3jW2IQ3Tu2FfwbMKOGz9lU08ZlbE2wz3q
	RRbWHSrp4Q7E/C5Dw+r1U9H/I2NAhwHwF2eIXZS1KeQXqYwjaEVlEaxo0WYYkYTtgVpOhO/RU3u
	ldo3nYiq1GB9Vf4d+IGC/w87K82dXfYAewdZyDJXnnEOErggQnfPI3UagjcYsAM898AobkAgJf+
	kJCIXU1MW84S3Sielh54+pafbTFMFpk9MeuwiDfBmsTATmGU1djGFxHxe6iIKdSOKdOIx3DqZJt
	/Q+OK0ic6fa4zkxX2SxM0dvi9n95GpYYlSMhz4KC+DzXIS2o5MACARucl8XOWwG/yLOANHUuH/2
	RyV2N+4pahgnVQ5I6oLoiHv5oJyHIydD/0vR38OoZVltoAa1wwHMVqjqSJwHLuYwD09CjRAAqcq
	8j1tAQ/hCt4t7Y3ZJLRsePJQ6BWzxy1XyTxBmfn4pwa9D8EjOEB+Ubzxec3RkwDM/R31z94o01W
	avGeuGV6D8/5FCJJeKuvLLfchJjIQKjPZsPWQkINToakayZuP69ubwYvQEwCrF2EZzR251tnwLI
	ZdTmtRbH1HVolpuQhOdRzrVqi1pei2gNrdboRXV3RhbUKHQRWhQ7PoS/4ixuCKTUMll4ZmySWCo
	d9NtEq/gIMHddMSv7+zBRyKtnjKgI9tLSnvwK0XErK5LV9M3zhHLT5XimO8QVouI/1kHXPm8TmB
	6yFEIBil7Ds+FEsikAmX2GJQPojV5BCc6kZ/Y6ZjY9JZm9hKZLW6pSiSE=
X-Received: by 2002:a05:6808:c168:b0:567:f784:f939 with SMTP id 5614622812f47-57f2080c652mr1167827b6e.51.1796378601345;
        Fri, 04 Dec 2026 02:03:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:10 -0700
Subject: [PATCH v14 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-1-b691fec8097d@gmail.com>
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

Separate the port-locked completion processing from the DMA callback
wrapper. Keep the shutdown check and locking in the callback, and retain
the existing FIFO accounting, delayed register restore and THRI handling
in the helper.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4f672b037102..d18dca27a4c2 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,18 +1080,13 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
-
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
@@ -1123,6 +1118,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_dma_tx_complete(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;

-- 
2.53.0

