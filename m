Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996746;
	b=qGcpKOw5J30wY/5vBlVHiPsEfXhuMAHiQiB3x/qmcqS/XGH2aAUlpE7JIKqGRUmItOud
	 PgmdaEBiQzrQ0tSetWDerHhN7Dg3n5gO3FYEUQtvJmLq4B32Cd+chMO8y8+tU6YDpPpoV
	 IkZ+8J2b6hqS1un26dUGUVy08xsnWsyVk/u4GPAY+U+qsauTVltXR4fRJQ0Mb7lStCI9H
	 WTT2nObcN/4IpkDx1s5KOydvlzW7ZE6ltJSCJPTDQuscP4pRYIT4zqalya7s70A7w1y2l
	 RyilUuakTvHvk+8H4xvQ5umRq6l4XYWACp5FgZeed3SXmJogRQ3KAwWRu4nNv5lA6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=r1l4BKfjWiKOxzkcbWm8xoLHa1xt+UegRdl/16YVBq0=;
	b=J0B0fPmO02Prw8uNuemhXxyFdYwMkb02/G+bw+DHN1czgPlgkg7GdBcxD70lAyBz4T+3
	 RSVH1ip16DrYAdnOsoz3z9uvzyEgymohO8wzjhrED56+UYjn+9bdCRqudU42R6Pr0+oGj
	 cPl8mLIoPmduBI0bwzulpIujnk8uZZZrwAa5WwQMQtzFoFosO8R6rKuhvtCWPLzV570hn
	 1FyoWng4Byci1J6Ku9AV3lUQ0ePwNJLggJ4aS/ySjpP1mNFsS5s5cImi+OMoXS+ub3TGO
	 gJaecYZrQVGVwyEWnVhX4G+/NKj+qLL2oTS2A0zPB24ZvsBAjint+DlZV9GHQcGSAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9VUYmYn;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E9E606A6AD
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E9E606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9VUYmYn
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8661bde0190so946404a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996745; x=1798601545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1l4BKfjWiKOxzkcbWm8xoLHa1xt+UegRdl/16YVBq0=;
        b=V9VUYmYnY4l62g6QemPznCec9qTRzXIW4phbP7YRkU+Nf5V+aGr+AtntwSPATgBBKJ
         u6nYQvTlc9D4z8Cd9BFhGvbMds7jaQd6KY3EuJR6A3/fpv4hJTiQxEHb/fevH5+6olep
         1OdxH6HQ3lZrOxh9wixjdUJ1mo0HM8xIsgnmtLVAhPvwYZoWsoB25rX/DPqucugNFGcS
         zXVYJ+dJo2IIu2JaVBBCi5esFnH4UlRPNk1XqbdXz1thAk99K6/RXO4TZSjCL4jz2iiu
         xA64swNnu9RqEG1guB2lB8t/GEWkj+ZNBWb0G63sY7BbFuCACVNyKgTNkxMjwexxNFsH
         a22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996745; x=1798601545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1l4BKfjWiKOxzkcbWm8xoLHa1xt+UegRdl/16YVBq0=;
        b=h2VnGZ9IZdOnIaQPDBK0KroNgLTxsZXEBlCJy4hJVkBoiJnSVnWRm4NZN8AqpJeR4E
         5pVuf3iLumb31UXElWQtdQq8qteOjzI2hhRklLcDLPTWzrUI217p9ibPoaHa+M0Lc+iw
         cOcQNDO9i2gLVIVST/Qq6SvvISgQgjQXJRGxG2kU8QZu0EU+akRfNR5sXk32fJGJezAo
         0ddhD/DMhUNvCE2K7Tt5wnh/ud1RkxV7mi8pcE8jdLt2d7r7Udgm144T/w/Ps6icknjk
         3wunhcubo+MVpX/zoRZ6StKpk1i0dMUnYXNeqMcpecbp0XIsnAQ+ekD325MtIvqZUwwX
         SUPQ==
X-Forwarded-Encrypted: i=1; AL+hErGCWx5qZRFhvmBSwokqAQLW8116fTvQkViTWLieiEkAq43rv2/41mqk1JOAd78SFl7FkNNuUytLhWjLW2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWoB82XKM0Ivvt2I5r3PyY2U9KikbxMZKdXfzgxZYJvygC7O9S
	5ixlKGzTEwYOAACosEC7S19ZXhESK470cMmPMMoNNxx75KlioJ6zLkeB
X-Gm-Gg: AZFdTZc0/sKM9xnwYpLPH/Aw9bBuSkyNtvd0vFGUSvNI72D3xe/02SIzoDmJjsREryU
	ChuIjpoQ4+wSmfHIcaxTfMkaAzxXeH1YEWK4IcSICcDx0LJ+10hdZSM10L92VBBgD/Nixzum36F
	PLwthzVpld61PSWFP9EIHlqQmY1T3yt0A03ZE0CNo+wHkXcf20CLzaDk9hMStlGda0IDwzMm2Qg
	79MypYaQgHu/kUDmXXJzjn3h16F4ZEmavaxgVIDF6oSZiyExL/IhmvAVZCQ9FZyU1oyN/zXfeSl
	+CVZFksBmy6vM+uIbdV/3SiV2VCuWxjtn7TOlvnZWCE9qmfCiuyWmO7COi3buHy5ImTDNH95KtS
	fpRb4vcwRDk62NZstask0njqPEp5TWFNnH60E68k/HhUx8cqLTirxLEMehgJT/euuDZXzIEPowp
	mzdI2niAZACyBwQo+cKJz0PSRYPlM4IPH+cjIcLH9Ku+vJMv8wl49k9/hw7mE7LxDxSgQNBY1Bd
	uES/uRkCe7/Cg3yBGMSUAD8Kbw2z9BY2kJKrJZIQx+yr6wpdwTjE37HxjQCjH/EK/pzYWfJKCVN
	goW+wuM+RM2oxSPqgpwWdhiJx5Pkz8UZYBV8mIwkHKWDqx8bYjIR3nn5qEwU++Dhp8N9N+8x8Dt
	9R6xDwHxRea6tfUhUc2RMW8FABMxfK4ci2VjVbQZVxtKw8gj2UxpLQKWZ/OZyBdRZdcL4TDZOrq
	Rxk6MXLwlCckWTJEeHyNdSPWufHeHi7OgW+tBiL85qbm+4J+41ON3+M260cKuW5C+T0961iOahl
	8Q=
X-Received: by 2002:a05:6830:439f:b0:81f:acdd:bd0c with SMTP id 46e09a7af769-86683ffcd54mr3648132a34.12.1797996744837;
        Tue, 22 Dec 2026 19:32:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:56 -0700
Subject: [PATCH v19 14/26] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-14-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>, Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
X-Mailer: b4 0.17-dev

In omap_8250_shutdown(), clearing UART_OMAP_EFR2 before disable_irq()
can let a concurrent interrupt handler still running on another CPU
observe changed timeout settings or submit new DMA after shutdown has
begun.

Keep UART_OMAP_EFR2 untouched until disable_irq() has synchronized
in-flight handlers, and short-circuit omap_8250_dma_handle_irq() as
soon as up->dma->shutting_down is set under the port lock.

Fixes: 9e91597f2423 ("serial: 8250_omap: provide complete custom startup & shutdown callbacks")
Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3 SoCs")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Ujfalusi <peter.ujfalusi@ti.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index bb5dbad7901f..f32d60c6a0d0 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -956,8 +956,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 		port->status &= ~UPSTAT_SYNC_FIFO;
 		if (accessible) {
 			serial_out(up, UART_OMAP_WER, 0);
-			if (priv->habit & UART_HAS_EFR2)
-				serial_out(up, UART_OMAP_EFR2, 0x0);
 			serial_out(up, UART_IER, 0);
 		} else {
 			up->lcr &= ~UART_LCR_SBC;
@@ -966,6 +964,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Stop retries before synchronizing the IRQ; neither path can rearm it. */
 	cancel_delayed_work_sync(&priv->irq_resume_work);
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 	scoped_guard(uart_port_lock_irqsave, port)
 		unmask = omap8250_take_irq_unmask_locked(priv, true);
@@ -973,6 +972,8 @@ static void omap_8250_shutdown(struct uart_port *port)
 	if (unmask)
 		enable_irq(port->irq);
 
+	if (accessible && (priv->habit & UART_HAS_EFR2))
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (accessible && (priv->habit & UART_HAS_RHR_IT_DIS))
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
@@ -1455,6 +1456,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	lockdep_assert_held_once(&port->lock);
+	if (up->dma->shutting_down)
+		return IRQ_HANDLED;
 
 	status = serial_port_in(port, UART_LSR);
 

-- 
2.53.0

