Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996738;
	b=UgDDj8q/Fcd7/8LG2yqQzHXZvXj0Qw4g7DVoijzlH12pY7t1n3FRtdJ5cwrg01whqPRD
	 TuQMn+fXipQ05b0mldBnq2Jvh2b0KYcfo0dlI60vptSMKRUnyvsn0zd6qdrXpqyfnbinv
	 L2Ku9JcNtlyGlLXqamVdjoQw4cw1ezFWDf2adCWS0+jfa12ANMjTDnFN/SDiINiUp5Qbf
	 vy1FTCZwU5UP+PcontlebO8uiKjhBvqD4vsBMUT/51QLXm0cCf/ilhBVRHWXlV7tC/C9M
	 cQ40//86jjxwfXQ37RxZpAuPZLO+ED4ylEtG3svHhCUFIxyKF3Bv9RIVbG5qNYTDJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pq2RTg87HwACDj69JpMTLIkwQbVwDmniavhNytakUpI=;
	b=436I9LHodIsqZ7LLsMfyTKHir9Dv6wlpIhAxm2QnRQZfbUbg2TlwU5MWjaXkZWFj5GDU
	 tRPyveLG6YMX9KduRrC6rZzbszcTOzmX4NByClxoksSZCu+h+M+aitCizJNdWV2xrm0yE
	 f8j3zygTaenOoS8XSZJxYVNOIs6OGChg6F8/S5Kgb5WSqpGTW90rJjurYJmPw4lZst+y4
	 XxJ4hQJaHvuR6vmDiPJPfIqGQLpXhw6kyWtFaY6fAJcebgLoru/zpNpvi+B/cA6W00WRk
	 7DHM8YKeYL/4bvvPH0Joio5VrUl2CzP1bCgnpk7ixYyYNzybLy0oToQQyuBYPQKDouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl44N+0V;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE09E60A2625
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE09E60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl44N+0V
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8668ee26fc7so479460a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996737; x=1798601537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq2RTg87HwACDj69JpMTLIkwQbVwDmniavhNytakUpI=;
        b=nl44N+0Vpz4dOUAgl83PyPgbzg43iY3KxID7/Jh3lnK8XyJQTh+SJhyAQ8uQG+qQok
         gMnapaW6k1Wq5S+cLsXiScM1xk6UHJy7OIED8dKhFughzgQhD2av0WSmbiCizUqfmYOP
         sAXV/GX1sKYf3oYjEn9WM0yMAToQDMHr1icqucmUkYec6S42gAM4a0D9Vjg34iFmfFYq
         9y9Tps2GlKvV3hSsZ0uDQ0N5b1iZc0OAhsegIF9zUlZ6JVFqaWCYHorgm+yvCxcopi40
         nzKuBEFajI2+PYbYNzNrbHyY9uUqEPm9z/fKw17Z8mCBMObyEOG1TIKxljEKBmOoGW3L
         lZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996737; x=1798601537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pq2RTg87HwACDj69JpMTLIkwQbVwDmniavhNytakUpI=;
        b=Vfc3b+6bDNUA1TJ+OTuPBCawOUEvzXMzOL7aFRn1dmXNsNVAIGwv0b4P+eJgaAqOvt
         kJa09S9oOQgUTHasVXMbaDw4KeZRCenXEEWJoFOHNHVjaoHMZsbonLKFbpLRe6UOkRKC
         Zemu1E+uoJ1hteeWMrPnfE9iRtOUdoaBnPVFORfhu/KUhnuWA9PiOUTtlQCpaeKw9Hrx
         vOoDUT+G4b2hGOr/qsuaeCdhWjzcZoVsS+MTguA4IHHN3YuTj/b4QL3ueXE1RNiMErZE
         SCs8H++fVthF/mwhC+sxCKgOA74ND7mIsGkkcoohpaMUXHuJl0UxENfh3D/oZY5Piss8
         lsvg==
X-Forwarded-Encrypted: i=1; AL+hErG0CKo25MqT8HE8dsQzg+ZdONeHA5mLwKuP1c02jZkfyTMdYCnrM12XPTVrzDEa9ovDPtpwRfka6tEFTY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqmzwlCs/pg5INpkKrM5+uTW5ph9PztJK0M3rDfPbz2kWxvfG4
	RyeZOJ/+fA6vGxfII09X52ibfCOzEvJiTISafm2HAEp34uYZAGV/jjbp
X-Gm-Gg: AZFdTZe2GsNxtJJSYa+0beasrwdXnFGZ6IEqw+kAWwP3p0Y2Nkm2Ywl7BHIJ4oJGPZx
	+7l1o9igpLuQlaOVj635Ar0d4NaeZK4L5QppIcGXrCYYX709JeF5soXSaI3qaCDkmxxEgCcgfBO
	v7DutF+nRQZFhzQdxyybYXWq7Qln0Bd/x9AmC+pKVlLs1Lui7VAz7f/IzaehqZDyF1wKopVdAqz
	JUeAi/N9GSxTRr75qokenlZe6qXTeGB4SieRM3T1EyS2tvAvI6uEryonGcOQghF8ry+7t5DMazo
	gkLZnMCDFIY8NyG7ZKeMCt6toABgKHfMcKXIcOjtFxz5BrF3TiGa8Bs8uGzY5gGqjyAIyaxPEOM
	GFBe1ar62AmfugbmuI6IpnArbGPajBa5Np/3OuIS7UinD9t+sEYQ86MTTBXSgGfCLvgzzh0ayyw
	rgal1C+Mjp6f9uFTOOv+qRGtQOZDxcBM2U3lZjC6FHUr9pPDeEp6KsVSpGQHzyouZscnyYc46QZ
	5tCmD6ZuwjrSa4Lm3GW28WYEon3Kcb4goAmWuFQBlsz0bKejHD9VZx1aec3kV185RSOzKbrw27C
	QcFWw7uAqqKaN1gmrKV0cJW9QTZ3UWTah0DZY0RkmW3i0TJNMpEdTynTxr7eeRgR0MoPopSiChA
	jj3Bnu41MURWLswHNX8cfZgOvwDgkPW9uWg3yViUXMvjZL8nxZlda5q1hTEHlNHQViTrkidYFjJ
	56s17W7w7DXSFJZXbNU2WbnotEJMhmzfsRU/RBpvAeYvTJ3CutS+YvI/RjBAJN0pPK36+f2spVv
	aw=
X-Received: by 2002:a05:6830:411e:b0:864:9bdc:263 with SMTP id 46e09a7af769-86684041a26mr3890489a34.22.1797996736939;
        Tue, 22 Dec 2026 19:32:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:48 -0700
Subject: [PATCH v19 06/26] serial: 8250: share TX DMA submission and
 completion with OMAP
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-6-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

OMAP duplicates generic TX DMA submission and completion with slightly
different FIFO accounting and restart behavior, and it syncs the TX
buffer after dmaengine_submit(), ignores dma_submit_error(), and falls
back to a full PIO burst immediately after writing a kick byte when
submission fails.

Extract serial8250_tx_dma_submit() and share
serial8250_tx_dma_callback() with OMAP while keeping OMAP's transfer
sizing and initial-byte kick. Sync the TX buffer for the device before
dmaengine_submit() and unwind on dma_submit_error(). When OMAP writes
a kick byte and submission fails, enable THRI to wait for a fresh
empty-FIFO interrupt before letting omap_8250_dma_handle_irq() service
one PIO refill via tx_err.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Fixes: 31a171328e87 ("tty: serial: 8250_omap: add custom DMA-TX callback")
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 +
 drivers/tty/serial/8250/8250_dma.c  | 84 ++++++++++++++++++++++---------------
 drivers/tty/serial/8250/8250_omap.c | 70 ++++++++-----------------------
 3 files changed, 69 insertions(+), 87 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index dc996461cd1d..cbd793e4c41b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -396,6 +396,8 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
+			      unsigned int nents, unsigned int count);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 615475c03997..ffca3dbcab2d 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,17 +11,16 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+static void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	dma->tx_running = 0;
 
@@ -30,10 +29,53 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
+}
 
-	uart_port_unlock_irqrestore(&p->port, flags);
+int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
+			      unsigned int nents, unsigned int count)
+{
+	struct tty_port *tport = &p->port.state->port;
+	struct uart_8250_dma *dma = p->dma;
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	struct dma_async_tx_descriptor *desc;
+	struct scatterlist *sg;
+	unsigned int i;
+	int ret;
+
+	lockdep_assert_held_once(&p->port.lock);
+	sg_init_table(sgl, nents);
+	nents = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents, count, dma->tx_addr);
+	if (!nents)
+		return -EINVAL;
+
+	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, nents, DMA_MEM_TO_DEV,
+				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc)
+		return -EBUSY;
+
+	dma->tx_size = 0;
+	for_each_sg(sgl, sg, nents, i)
+		dma->tx_size += sg_dma_len(sg);
+
+	/* A provider can start reading the FIFO as soon as we submit. */
+	dma_sync_single_for_device(dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+	serial8250_do_prepare_tx_dma(p);
+
+	dma->tx_running = 1;
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dma->tx_cookie = dmaengine_submit(desc);
+	ret = dma_submit_error(dma->tx_cookie);
+	if (ret) {
+		dma_sync_single_for_cpu(dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma->tx_running = 0;
+		return ret;
+	}
+
+	dma_async_issue_pending(dma->txchan);
+	return 0;
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_submit);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -109,12 +151,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
 	struct tty_port			*tport = &p->port.state->port;
-	struct dma_async_tx_descriptor	*desc;
 	struct uart_port		*up = &p->port;
-	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
 	unsigned int			nents;
-	int i;
 	int ret;
 
 	if (dma->shutting_down)
@@ -137,32 +176,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 
 	/* The RZ/N1 UART signals the end of one DMA block at a time. */
 	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
-	sg_init_table(sgl, nents);
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
-					   UART_XMIT_SIZE, dma->tx_addr);
-
-	dma->tx_size = 0;
-
-	for_each_sg(sgl, sg, ret, i)
-		dma->tx_size += sg_dma_len(sg);
-
-	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
-				       DMA_MEM_TO_DEV,
-				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		ret = -EBUSY;
+	ret = serial8250_tx_dma_submit(p, sgl, nents, UART_XMIT_SIZE);
+	if (ret)
 		goto err;
-	}
-
-	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-	serial8250_do_prepare_tx_dma(p);
-
-	dma->tx_cookie = dmaengine_submit(desc);
-	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;
 
@@ -181,7 +197,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 649db95daa9c..b88e0db5718a 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1108,33 +1108,11 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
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
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct tty_port			*tport = &p->port.state->port;
-	struct dma_async_tx_descriptor	*desc;
 	struct scatterlist sg;
 	int skip_byte = -1;
 	int ret;
@@ -1172,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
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
@@ -1198,42 +1176,27 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		skip_byte = c;
 	}
 
-	sg_init_table(&sg, 1);
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, &sg, 1, UART_XMIT_SIZE, dma->tx_addr);
-	if (ret != 1) {
-		ret = -EINVAL;
-		goto err;
-	}
-
-	desc = dmaengine_prep_slave_sg(dma->txchan, &sg, 1, DMA_MEM_TO_DEV,
-			DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		ret = -EBUSY;
+	ret = serial8250_tx_dma_submit(p, &sg, 1, UART_XMIT_SIZE);
+	if (ret)
 		goto err;
-	}
-
-	dma->tx_size = sg_dma_len(&sg);
-	dma->tx_running = 1;
-
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
-
-	dma->tx_cookie = dmaengine_submit(desc);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	dma_async_issue_pending(dma->txchan);
-	if (dma->tx_err)
-		dma->tx_err = 0;
 
+	dma->tx_err = 0;
 	serial8250_clear_THRI(p);
-	ret = 0;
 	goto out_skip;
 err:
 	dma->tx_err = 1;
 out_skip:
-	if (skip_byte >= 0)
+	if (skip_byte >= 0) {
 		serial_out(p, UART_TX, skip_byte);
+		if (ret) {
+			/*
+			 * The kick consumed one slot. Wait for a fresh THRE
+			 * before allowing the IRQ handler a full PIO burst.
+			 */
+			serial8250_set_THRI(p);
+			return 0;
+		}
+	}
 	return ret;
 }
 
@@ -1339,7 +1302,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	serial8250_modem_status(up);
 	/* RS-485 can leave THRI enabled until the shifter is empty. */
 	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
-		if (uart_tx_stopped(port) ||
+		/* Give a failed DMA submission one full PIO refill before retry. */
+		if (up->dma->tx_err || uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
 			serial8250_tx_chars(up);

-- 
2.53.0

