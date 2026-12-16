Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400223;
	b=gR8DaUYPyBESgoWLfQUORjgyGAUDWEcTzKCbkmiMk0a0HRd+Vaz2aBuE1Xxi3s20P3bj
	 B5wZun0akgDp4pUzb4xruIzz/+wXzX2Wb44+TQzveNBsLFkX0ni/OjJj2vF1lRZ2PppJA
	 A8hIfYjtb7YPjmUs4iuPNPF01j71XgyIuQ2sJ2LkFuXVnhJbndDfROSsghuh2zpwocZpJ
	 H9AEwDWQGlA7iQ0jGiGKwksJj79rHBwkX0PCRB8jGuQYTw9zR0GgYtwV9f5Em/crXTfp1
	 5XGVBqUaIGoQAjLUZ5/1XpxHD9OKCFjpzTzkpgB5IjduLCkiJnBr2fzxTfXOe4wrYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
	b=17HRn8XUL/QBgVE/jJpfhVBsxXzYCnbLCx3f9723EsS2GTlqG1Fa4DSeI0j48x23Pjb8
	 pW7s2AZy5sJFkrZpoyRrjQMMVrEzre71fQ9c7TLmtXCt61l3T7vY9R47FxlpzR84zqzR2
	 7BhQEv91zP7affSR0kjL9SfICZFYmw9qM4VArPmrV9b7GvVKf9TsubtARpS6ZU/n/ysom
	 ju7zODbkMnvVj+Ll5ntReK/IC+9YyMUswZ3MIOYzw5OUxiV+Zfw6qIu7PsgL3MrT8ZcmL
	 DrKPKAEOx5zBeY4IzHIj5QsZGSgrMqfvP25FS0UnFnPPHGS601iY0gNtegz6tq3+gxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oSJuU6/X";
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B20606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSJuU6/X
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4877837890fso871314fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400221; x=1798005021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=oSJuU6/XBbUPRNm92sC7ipZVTVNz91zCfygBwgb4DAj6crCEdIDH4mcAkEYbob3n3K
         j7jGi/SiYFI94R3G4qPQtyA2u33WjjMWw4I7J5wMNhQMig2GlWzRcuP3kzmcLHpgKR/U
         d82qBu3AtWKJBml8ljblo9IgJVJInFOssJ0ZmDaZQXjOFyhiqtP2s1/W9WmWmYEjsyny
         hWVOkPoWvjfrOMigt6FzgORgNv8vpKAUmIKzJeUExr7/laP9J8MYWNdIvHRpYuIWnw90
         VuoFw3hWy2uT5KpXzVoAbIUN8RaaqM/d6zxPGhtTRGI5NSF1SB9xLpt4zETSzgPIhro9
         VT8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400221; x=1798005021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=eBTpoef+mQIbnnxYqlACd8owc53xdGkpn4cOK2RLhgwlSxvpShjMGfDznW5yoacUqd
         CCVlc93BvZLZS1W8CGS+G9824tZdfr0HHxAXbo91d3WdxBOY5s2cPh4aLDG61XH1yHLc
         0YbqDyQB3ZBehiB7oPM8fTIyUpGTxligdOkvZ3EQybAklqTvRQdsndzKHDm7S/huvJGh
         n7IpTSx8ZXXysJeMoLby40kk+7WdLsx4tH+N0hTmh4Ia5uxt/OmcUq+iGVEIsdziA20W
         8ypy0WhIAf8Gukv/IMfOaQBLsTDr3zYj0XADgNz8QT80j16EVsX1MKwozpH4+9SJcIZa
         SaHg==
X-Gm-Message-State: AB4q+uHTq8gklBBdlgMn05InuiG2xApbGdmqcxXNlX+WHif++WyHBFPJ
	5SgoAVb8jDHXZSbDK7QUXx/BLpk4NhfsV11PS9mazXSgFHsYjZ2FF2ef
X-Gm-Gg: AZFdTZeg4oRCN0disrTvdeJRzQmKdreemZ0AlnSjOMHJYbbYS36Md5Ae1tUQVyfUDK1
	wKmMbNy07imh7HjTVXTDcz5UFscwaCVCmvHEd4fkppT+4n9cfON7JTMlM8/wF5AkdeTtrHPXW+S
	LVvCRMSPdiF4Bj89b79iFJl0dd7odcRcKC03PaI/mT96cAYEwclaE+CRVE1X3csdJaaqE5BLSWE
	qEvk/2bnXDXnHL4naDGNhB5B+bm0Y3TmU5XplZJ3nYYyu1pqw1BGnqwn4FqWz9XTnauoXkZ2JiD
	gbffNeJPAUsSxqN6k11CzBRn0ZvEIvvsmjMbDycvyOfBhroWDVqwLJb9w6QIPf/kkSL/THyPaan
	jwbMTwI6Vy0hUl6R9O5KXqFZdTsA+QE8dD7fhj/Qx8y7FVrEZiiHHPf4TPLvzZ1m6GacQTXP01G
	CC5nMbQiiYxNeRO1yK+Uy0qc5G1NtjP+RLKB44j1COhbkjQY9RgxeHahnjvEaxevWnxjCtYCVSB
	iBw76+1LhDAyH0VOIssuwud9Z7Xk3mM1gNSvn4ZThFvlmeqIFpr1w28ab0MMjW4eclpRXr82Or+
	b7D5l+yrLR2lcyuN8Q8L1wo+lDg2xdj5aA/KlfK+Nktm8KEEfkz0rUolYakHp7vCWfhxAu29EP+
	jmbRjRV4vYeOLoX//K5pQstRY4/WFeW3YkDUrY+6ZuaJljdof3imQxpNvMf7tJ4mC0RZhWkjHcm
	rCrCTjCsUBbzcSRUrCLpPYJaOH1x/oLT09zw1KtDkNhuzSI9mnC/clx1meeeWrib3qGQISucdxp
	6USISLIf2i949oEwtZC3PxS
X-Received: by 2002:a05:6870:d108:b0:4d3:7a7b:e1ea with SMTP id 586e51a60fabf-508bd494c26mr1909644fac.5.1797400221449;
        Tue, 15 Dec 2026 21:50:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:10 -0700
Subject: [PATCH v17 1/9] serial: 8250: share TX DMA completion with OMAP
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-1-24b663105f8d@gmail.com>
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
index f8378c4b5195..38cd4613752b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -381,6 +381,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 0ddcfc17b004..e3e99ea5307b 100644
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
 
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
@@ -137,7 +134,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -179,7 +176,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4fefe3e30b95..7a1cbdb58e92 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1113,30 +1113,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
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
@@ -1174,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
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
@@ -1217,7 +1193,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0

