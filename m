Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946577;
	b=DFXXEH3kZ5LRWopDeLJTne0gjYN1Jm3hBmwTT//PVhb8p1LXmLjWuIlrCOjpftgxX+u6
	 /B8+jZYGE2zZyJgLM/KWz8Vayv/y7nKx1fO3BkFJJI5pG9/RE4OgK4nPmb0V6+tvc/ZkZ
	 dwDmMq5d1Fws6PJ/eTvGBBrdkyRobzhL397zMf9nNUlWnX31XmVijY7px+9TjKcp7wWar
	 cl1EDZZGDX7DSebHslcEgWNqMmYfRldA4a7Fh6MqoEJdx36eJK98SSH94eWQdSJ/wRvi0
	 JH8SdvXaEng3FhieqI8zJF12YlVJUtM2eD0xe+bXdFwDiatWPnPgWY0kh/rMm84hxFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
	b=2jZay7EkDAGro0jZmHgyuUESNSpy9J/1b4z682QB4rDAtg1q78eZHActN1Pb/79Ptw4K
	 poNhJxHz6QuBmhEa27ndR4wJJvlDrPgSdAgrj08FF/yfgHw2USOkNALZbKSUzFCW/75Zw
	 FfZSPJE4kphgtg6C1C+vmqih9YHrAfVQ1HJD5x9lQqx1QHja2WROixf0oTNCJaNg0HOAu
	 NuvNpYaUpWRIP3Z2X8aGpAIkxAXCsxLRdo8AUl6or9hXc69rgDnQed11Q6pQgZ97SuIMK
	 +Aq8RFw8bcp07RSGsl8OraqQT1ZVYeop0Ee0XGJD1GzOwy7Beb2lGJwWfxGgwTanHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyARVUgM;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1547606A681
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1547606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyARVUgM
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8643d995067so54043a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946576; x=1797551376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
        b=UyARVUgMo68wjJCTTmOwcTjDfV+FSFDeCI4sx2Ao9D/gZPMvE6RgkdA3iF53sU6pGR
         U5SYON/LDDtww/WeLBqEkVGCI14iLff+7iApabhbxT8fa5nmkeGWZMhMHgApBq+rVdbM
         W5kIoNU/Y1TIxxudVXAMFKp+/JLbABEsB/6OjO0hfwOMPP5QzYrB+fE3bYDwbmFENpWP
         DuxfywK/Rqz+YkYJt4Apj7nKdafvzIhJA1n4euEWmAti7Qw2vzEhH18Do2BONWxYwcbC
         RkT/GW9yJ2GnBMktNtDwsChE77eT9aeO1uvGEPa7+KESwNDOEc0Kc+zm2AyayDk0GL/Y
         fKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946576; x=1797551376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RANLf9W4p7c7JCLeEs3lcxf1oeLbrz7a6ugGN4Shmi4=;
        b=KB6Ezh68C4Bv0cevP1QaWOO7x1/Fncie5oI138Dhz9qj4ppOMaMBaX5K1YqPpKhCgc
         3pmc5liQPcqTkMyhgXDEZrKtrpyUx0z+l+acXa3G4/6Fre3zx6KXavoj2kzYxINXn0sh
         OTeUbTCGQEyjQX3cNiQNtoeyOV+y6UjGhFJ1bGmqdAoo0Zfw2E0SWCwQgAaR7mFX/HYc
         AmfzMkPtdYN5cLUZfuDbsnc5N6anF6xxqyVHqiUxMVHHZqrpLos57yzwaFgBa+51L32O
         TFyGZPS4pd4gIx+PTqDtbtME96m/rBAadpb5YcVbjfjW8CyJbwowxPmhcVlSj8lsUpt0
         al2A==
X-Gm-Message-State: APuU4Z+ffz/HtZGYnlfV2yhbPi7sIRZ6OCex/ZaQjkcRTyfJxmw4L9Mn
	5p2PK/kzV+05wUrSL/zaGgGub2XP+PLjk1BbIIF4VjA9pKMGmEoGmoFF
X-Gm-Gg: AZFdTZdvsuuM+RsQMBiWIYMJTvbFn2ab2Hhlo35495T7P1OKy/UcVFgpnO1LRHrOptD
	25qiTL+v1HVyP64aIoJpwjEgKshKkTQQkMqXce5toOGNkSt9fqes3oxjzuWr58W4KbOAT12h0XJ
	FYHP4E58hwXTLk6xoMQaf0//+mPp0TjDhlRilwJOdN5QM5OESjv2Z9RP+c5EZGxeteCm6Yjdafj
	gPgTFTDFnSK+svBMJW6Iy0H3X4vioJz01pFX7d628rUQdCcKJoXuFzKpKTN865M5QehshNuHSws
	8nt8V1pjoMWHppm2wemO5c9oFt9lZrnJIm8JjGIfPJQx+A4cDBcpSi+Gs6J5iEJNmrP9RBzK3wt
	PE6YaoT93ap0lMAgEvKUie4tJPkwvjl1vrrffrqax0IR57GI6DByy9/SmvsXhWLWoVJwIID6WVf
	6dx+ANo9y8Yy0LMiuxAKd2OgnukbZTuUAs0D3wHoR7axAM3wNpl0TIzWBNQH4xoVcmaCu3JyLoC
	ocDHe/0BB80F6KqkSN1b1chSSedALx/s/KU/1ofjgKKcUUY1b9n+3eK3rA/73SA+dXWDFtAblXC
	bZZTg7dwMm3zZr71Hos+ViP4nQt42mn8TTCgXeGa2J00VwOtH8WNKYARoYsd12QnSIKSuUC9B2K
	xcM3PaOPlr6TxklKh7ouwpqX+odrToUTIjATZZ3lxka0oYmyNtRuoZwFXb+0/BxOg13ze8B8SK5
	m36+cxz2jzCBh6pWHk+3kvCIDFbUFhRD8/lp1wejrzr6gis0f1+GrN7bdiYrNKSrndojxHnD66K
	bI=
X-Received: by 2002:a05:6830:43a7:b0:85c:4897:f2fa with SMTP id 46e09a7af769-8645bf9e31dmr1373337a34.28.1796946575917;
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:49:06 -0700
Subject: [PATCH v4 2/2] serial: 8250: limit peripheral-controlled TX DMA to
 one block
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-2-e955a693166c@gmail.com>
References: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
end of a DMA block too late. The UART is programmed with the sum of
both FIFO segments, but the DesignWare DMA controller uses a separate
block for each segment. A transfer can therefore run past the end of
the first segment and stall before completing the second.

Prepare one contiguous FIFO segment when the peripheral controls the
transfer. Limit its length to the DMA provider’s maximum segment size
so the controller need not split it into smaller blocks. Arm the UART
after descriptor preparation succeeds and before issuing the transfer.
The completion callback advances the FIFO by that block and submits
the remainder, including any bytes at the start of the ring.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 2dc47adafec0..a0330c6e3b39 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -91,6 +91,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	struct uart_port		*up = &p->port;
 	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
+	unsigned int			nents = ARRAY_SIZE(sgl);
+	unsigned int			size = UART_XMIT_SIZE;
 	int i;
 	int ret;
 
@@ -110,18 +112,21 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	sg_init_table(sgl, ARRAY_SIZE(sgl));
+	/* A peripheral-controlled UART signals the end of one DMA block. */
+	if (dma->txconf.device_fc) {
+		nents = 1;
+		size = min(size, dma_get_max_seg_size(dmaengine_get_dma_device(dma->txchan)));
+	}
 
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
-					   UART_XMIT_SIZE, dma->tx_addr);
+	sg_init_table(sgl, nents);
+	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
+					   size, dma->tx_addr);
 
 	dma->tx_size = 0;
 
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
-	serial8250_do_prepare_tx_dma(p);
-
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
@@ -139,6 +144,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
 
+	serial8250_do_prepare_tx_dma(p);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;

-- 
2.53.0

