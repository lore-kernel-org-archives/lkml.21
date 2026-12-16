Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388019;
	b=pfThTQtJsiH2CzCBudsGuOT/c/BJz8PVqjOeLPVZzoKGoNLCWa4a4MQHf8D2x3EyMFTP
	 mCAypj0yCujP/Yo1CiLRqocf2bRziEAUeBFxiasSg730nAMwOwc94nVA5mNjh1yXRIcLP
	 DPNlJShT5cNxsqrOUbVZ4GF1Qf5QX4Z3WXtmH522wxVTfP/o7QF2Z2fvekG/TUCNtSPSf
	 U2Wm+s7F1LgjEXdNGfOpGmlzgsOHL0v4CYfP2SPoLqviFgxFdw4+1CSEoDtOIcbvgQx1D
	 HTV+fnp3NBA0tyVhJw/EQrDRXxROhNKZF5sD+2tYXNM+vyAz20p20ctS+Nft8j/JtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
	b=jzXulWH+yJbpTiy0cIYRbdlnspkZVsUiUOxwrx+Zo8M67STpl8D1aoPbqEVYeFZJEjI9
	 QBW/uUVjok3Ef1LpQsXSK82dkPLy0kPwBYwALBSBemd7/ECZEvy0+Ua5M/IxE2E77xsah
	 lQf5QdJoYjZKb5DehH3jaG3lIJXRVLmrkXVPvseO/tMUKHvb9P9O5X76801NXdqtR+0Mq
	 qDf9dI1ZGPvWqqOfntRMIw7J9gqQVZwff4Rb349NByUXuSKoKGI1rZp53CO2N/WbQQEVz
	 aqZ3sVkwYV/jnLRkOqPnXgh5Js3Hta2Es23LbIT7dUfQyIyh2BrFSb3m4lRXDQoKhXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxMzyxo;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2878606A69C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2878606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awxMzyxo
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86579a5c818so970617a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388018; x=1797992818; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
        b=awxMzyxoRmM8zckDNjxi/JEeHLkEDImq0zkCD0VQUwJFVe4M08u+6clvNeUhTkmSM9
         WW0ReL5pxH/FTwZDfLU9tqTHec7zkQ08DX6ddcjqeLwAwRkv4/teQ1gsbQp2N3SxXpyR
         WZDW2BPokxXX+tyuWtaQOR9COCdD8RFMlZ4ClSRjRfG+loBeXgHgvWC83/OruOwhV9mC
         bZuvh3vt7cxY7WTKzCvdx9KvcCeQUBJWUxFN/nqSueFVa93Z8pKMBHW9/PlD39oPYfdr
         pQVvzKdQpVBZjrwW/tTswWyWXi8Po+M9Ld7klDTWzdS4IkPx+N34K37rLTTutmV9ChPj
         2aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388018; x=1797992818;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASRiNyTE+arVEpNT69XkRxJde/z1oo4YSEB2HBsSDyo=;
        b=ShkMPLG2PS6RZQFTnx+6n7siLMG82O1gbJXYuJo3X3iU8D4D+M2oEQQSfq3As2cyOP
         I+vDdhZlbaRyQZdD/3eb9dqKCafIhTaM9HnO0tCn7CqojTSzBQp9WMXIGRwzlhJ1NlsW
         Amv0FX4JPGbMS+eBH1ctIX8ktI86J11uBVjKpdJPm9/FIQqt7g/PQH0ZjURy1dv9lS/S
         Ir7zsKSpVNhxtJCn3sIoFSgAQGUXe/xTVzDULSYfv6F65k3mrxo3RQol515DiRmnkmkA
         tISfo/j1mln5aTtA1cZJXtGpUeS/AcWVy1qJDV7Kpu+XM7Oiaw1To3JN77dRlsPqhyVW
         E/hA==
X-Forwarded-Encrypted: i=1; AL+hErFMaRskDq2y2pcgs1na/AfoSxermt+44AyvV50kVh1kszw4KaWspCJUKiAtGfVi+NYlFKXxXUXK7qxC6as=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN12yYHW2QhcLkPEyWe6ZJIu1uC/eXeolkeWjtJ5GHQuh9G0sj
	C9J4Yp/UTfos2aUJfGfhMyIS7DZPz0jPGzaAISgkHHZ55EOgMXQZ/1AD
X-Gm-Gg: AZFdTZchyI3xzUhNM0TotejDzgfkB8pAWlTTaRnvzoQ/IdDfp0eMXWS3kmkxVprmCqu
	sRPVDQLScABcx9/iWT847zxJh4Yw8nQLoiZL0NiPOxV0mOjzRTp6vBHE1ot084zojrFedHxIbFY
	2dNXHIR2WKCGzSzqVnxEfPrH2XKzMeKkbnpbPc07Qvl5Rm+SYafQ6f7siX46JtuApXU+zR1hCr/
	O1GNsQAQLNd1XSHJ6fWF9wYx/2fDmv5q1oA86h0BTsfA+CojQBes096MuMLZrFqvlu8zKMt8ivp
	z8dwOLntitT5zMIEF5fJn4wL7VqimKXINuh14uR4rkIYtaC+h0/5uubYLRinPT6PmKuuh2I6Ub3
	IW/ZyQjsApidtPUb/nzhnRURnTDfzzBPlZ+2u3EnRvj91hPcNl8nUsyOicwZWqJaXxAVpox4ZMx
	LRnS0fKUNKaNEkNAfQzHuzm2/8zzb8mWQvUGIZ1aIGmJsxfi9qHfRTKqxuwIZFi/S/BPfHEifed
	ndq6YOFvkWRkbXyF4Jx2wzWeULYIGguTbJvgqvhqG1rAHj3w1glK4zfccnNXdIE1kWzHRGVU4AG
	YRTD0YJXLJXb7JfiuA1imx+msjnBX53MbtVVj2ZVy40q6hN5TE1T9Vi1gUGt6ZI4AjrZOkSNSg+
	2iRRMG+VGbjyuPFUvAa+ubXCrk+h6yT+0pelDxo11TmAAdF4LinT0cqQaQYJ6LhkeGwniPNqTB4
	cz5J1fEseCZ2Rlsf0cwb3BJwkTJ2KgGA40mtD+tjBw4gcr67ucbJZ3cMG7VI/Az0+g5rWxMNojd
	jY=
X-Received: by 2002:a05:6830:44a6:b0:862:a48e:24d3 with SMTP id 46e09a7af769-8661cc69d72mr669296a34.18.1797388017931;
        Tue, 15 Dec 2026 18:26:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:47 -0700
Subject: [PATCH v2 10/16] serial: 8250: limit peripheral-controlled TX DMA
 to one block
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-10-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
index f05742bc007c..05f07f42140d 100644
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
@@ -134,11 +134,11 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
 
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

