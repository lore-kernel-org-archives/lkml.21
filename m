Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321656;
	b=Uff5ZrtuYk8uZ+Tnqz7mYUl4WqUXD23Ic+piT6FJx8DvlCIaM4F7pQDzK6NkE82r620G
	 S+reBfiODsDA/jBll2oyQG+LA7y2QC9yz4y3Efddosd/Yo9p1vh0bvotDaAoqwGxHUOLw
	 qju3k2h/Z4hyI0WKYQ0LSVOwlcBUOnPK2bTrzbbnNFM3ufvg1ZU2wzks+7NlAoBWW81FK
	 wIOoAz2nFl8EgihxCWvJCi+D2eZpWcoIrbr0YzYPnHS6039fD+1D2VhMIW3nF0PEeM13+
	 aGmZQ4jC9GzlFh6pm/F7U+4oOf8S3TsdVgs/R+oD+RWJOnzfJZSeZpI58DO+ckbQ0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
	b=jhww/ObMFbmoufb9092uuP2afG/cxScwcr0ZmLffewI3zWL2eKPhaVWFuFPc7Yl6i8df
	 CgDDmgmroEMaxpk7yFAAGmiJ48fTc8VpVdHrpyQMOk60mNgDDyaBrHKag4Je0P0d4gNJU
	 Z9NzTVdPqEJj3V+Ppf0kd6VlOybJe+gXpOEpi9vEfP3Cu0UeZoQ0OyZjYybnyTPxBLOZp
	 C0jl+ufX7pjBJL0fXXfcQJQtLE7IwQjwPPYsROcWkFHUw6HYBSXSQQzl3CAR30B7ZFlbP
	 yX3RFVB03h1DB6JSbuIbbrvFW41V1z9HVqfjvGuOTWvIbTNx4YCDKBMhX3DAQH7kiAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvzGUQBp;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6C960A3801
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6C960A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvzGUQBp
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71e022635e7so27581eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321655; x=1797926455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
        b=VvzGUQBpQkXUrkzPNcad55XBneWdRhlqRyDCzxnDY2IikoGdcUBcP25DTkGEcfpbmc
         kj29182EhS4HWEisWepfTDwR+ARMkoNeGDOdbLmnssJpQA4c9Cz2/6c01n2SIZRzhvfb
         QN6BUY5ruAdtw8iZHjWxACTJdTAfOOOnyylkFHG624SJnMw3qKYvSYfkDCOIP9H3TrXT
         jLEDOL+L1gLzI2FPa8NpQRUpn7YrLddkB1PFfenHSY7zynPbIDC53MLHe52LAqHqZUd4
         thc88L2JipWwXV4x7aPN/6hOrCgc2a0SeCIPsehRYTDOAgMuerWBEo2ZwU24+tSdNr1O
         89Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321655; x=1797926455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvJAtIaX+Epm1K+bp4IJ+/73MMsLVYKGiZwu1DpOtQo=;
        b=PxAEspAmQ8QRqjrlW4IuYqJ4+WbwFzQUvNEl1iytHyJ9Gp5ZgYgd1Hx1A+TByfyeAv
         hzXUGPpNGQOb2dFrWE/K6khGy/iG3WoDs0uqobIwf9jDUUqLMS+39P8Nh4CnmKO2Ly1g
         LPgluqoZfFtTKrxtX7ChPKRlPmoWtJ0C9prlOp35JS6oi+n8MrRzS+w/OgwlC1gQoO2L
         ofx7Hg+YP5sPqJYP/ZjxckN/xXCyNECLtwJ68+oAkLco8k3RxBcqw7CMUgRA16ssiCmZ
         o2v81Wmu6IYOHJXspmQ21LNO6GGcPIxFFGqfIYakcsNihXVFuGph9jMBEe8/O6tJWwdI
         S0Qg==
X-Forwarded-Encrypted: i=1; AL+hErFCgwof55NXC4odkMp45Nf0LlI4qTvKKk/5q/gfx7hmD4tvnhTmrGvr1DQn7zrLga38zNRf9dZPbnWzG28=@vger.kernel.org
X-Gm-Message-State: APuU4Z/e85mXYVG2SRHcaIkH8L/T62XBbSGXYRvhe81mND7kGa/VppT7
	uJ02sX3Ot31x+jC7jBJsWZBYGCs7dHk4X3f5dSSpqcDZOjLCiRusTPG6
X-Gm-Gg: AZFdTZe8Rw8MFBT/Zzi+UzoNfTpjoc27CYDpLEoS+dSmSR0ZjWNaE/F0/Fq/vDsqYxJ
	loUGmExy7ii2KpM+qlXOydxfFXkrc4kSqDm0Y4qjJBJ3OJ+sEXVpxNZF94eZUndGO39UnUa8s0Q
	XXh9oh2Qsn0o+OfdjTTNswZMr6Gai3pTlxvcOQS/YPqWdv9kYxX7tF7PrXI+9zKcnzOzcujBQeo
	EXnRR1Hl3RiCU/zzPmjRskxotK9Ny3w7hPTtLpRHZVL+I4D5qpf216vYEDSlC05gZ4QEzl7TGcH
	fUG0bPZwHgRwLG0D0ih5wCnc5//u42pua5TPeoDSacxHdVKy5L7LnHWcPdQq9GsgYVzyrtx1hez
	Rr2PwogEhAZ0iMGh1W7osir2hB+rwJxJbHGvObwV66+P0R9iPZQ7yWsnXswhoPi/FeJ0hAnIur7
	dulT0gfj0BzYUANLX0ZZDafbezOgVsU9DdtQoU79d7zPGPoyNW/JG+Py+hnfD7Lnz/07y2sQ/vj
	AmtSKRJSAjbXSNCu/wYVGnJ0KcC7HZjuNFtYUVYjOK89pnWGABUQPXPm9DMBwmTX1C3ttx5j6ic
	d+3Caw9OUqhJlxvH4jY0ThnPzVhfsaGCsto+Uwbk/vm8mrF7lvIcoBKWb9mblK0pnxcfXXI+Q7X
	1ADsGX/DU1y66AGg7EcTjJv3rKaPkR0HhsCa6LtZ3ENT87gG+l3j13Mu88xLEnF90OgLH2QRFjy
	8Wr67PPTUT5lT1rk9jARUg3eKZ5dHShbsw4IrfoJtg3Kdd85L5neH2IziGkKsaAOo6sYcij4pHu
	jUy
X-Received: by 2002:a05:6820:2207:b0:71b:df4:1b35 with SMTP id 006d021491bc7-71c623ae440mr7390945eaf.49.1797321655098;
        Tue, 15 Dec 2026 00:00:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:35 -0700
Subject: [PATCH 10/16] serial: 8250: limit peripheral-controlled TX DMA to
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-10-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
X-Mailer: b4 0.17-dev

When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
end of a DMA block too late. The UART is programmed with the sum of
both FIFO segments, but the DesignWare DMA controller uses a separate
block for each segment. A transfer can therefore run past the end of
the first segment and stall before completing the second.

Prepare one contiguous FIFO segment when the peripheral controls the
transfer. On RZ/N1, the DMA controller allows 4095 transfers per block.
The only longer segment is a full, aligned 4096-byte buffer, which
takes 512 eight-byte transfers. Limiting that segment to 4095 bytes
would force byte accesses and a second transfer for the last byte.

Synchronize the buffer and arm the UART after descriptor preparation
succeeds but before submitting the descriptor. The DMA controller can
start a queued descriptor while handling a previous completion, before
dma_async_issue_pending(). The TX callback advances the FIFO by the
completed block and submits any remaining bytes.

Fixes: 59449c9dbdaa ("tty: serial: 8250_dma: use sgl with 2 nents to take care of buffer wrap")
Cc: stable@vger.kernel.org
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index f269fba5cae1..10e224aaef02 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -92,6 +92,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	struct uart_port		*up = &p->port;
 	struct scatterlist		*sg;
 	struct scatterlist		sgl[2];
+	unsigned int			nents;
 	int i;
 	int ret;
 
@@ -111,9 +112,10 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	sg_init_table(sgl, ARRAY_SIZE(sgl));
-
-	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
+	/* The RZ/N1 UART signals the end of one DMA block at a time. */
+	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
+	sg_init_table(sgl, nents);
+	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, nents,
 					   UART_XMIT_SIZE, dma->tx_addr);
 
 	dma->tx_size = 0;
@@ -121,8 +123,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
-	serial8250_do_prepare_tx_dma(p);
-
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
@@ -135,11 +135,11 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	desc->callback = __dma_tx_complete;
 	desc->callback_param = p;
 
-	dma->tx_cookie = dmaengine_submit(desc);
-
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
+	serial8250_do_prepare_tx_dma(p);
 
+	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;

-- 
2.53.0

