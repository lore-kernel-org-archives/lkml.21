Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219053;
	b=IdNSJv0NlM+84BuybaoEjRztP6l99UJJ2CtTA4+uW88Qdmii5j5C/OX4w3nqDwfof4WZ
	 mFVsxL0Z6tMd+dqfz93+CsPtymBoy5347lOCA/zHb/6TZDJgQHtY5gV9MdE//pss/Qd7V
	 KL6sj5DaFv9YRnwJMsJdL+sN4z+gSfoUDP9fidpbIBh+wQ51Ljea7IbCfaliKp+/cyu38
	 vmidJYLwa7MzE/za84pZ/hW1gXv8Q5Mn8OMIA19BFV1EJGWwZfKb9RAxK0nKzpuxNKMca
	 bHHwVgHVZBK1vcTDtG1I/BFETj13ogGRdyyElZwDvfJ9kSjcCFAHiG7JeJ1cQJDIuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
	b=KUTTol2a6LsQujthhiVnqmWvh9gyCHVj6rC9ri1njG1On93cTXtGtbHs4yNPof+l0sne
	 jFN6atkIOm0dqydGEvJL1d1rsVdT6h/QZMW+S3zkGtEPIoX73Rwpoe3Xo9N5JLneSc/pe
	 wEM7DKu+dDwVBfNzHdW5u4lRGwX009NAacNpkjf8aceipgxk/i893U0OdOrl0GAoaRi2s
	 6yzkKLA9seHMmbsDJ2TNSoCzjGe5KHjpfshY+TX5Rkp4aaDlbUJ+2B2afd84XS5fvNzVR
	 tKeAWGFXPAkig9GniRfK0PU9k3R3mfkwaT58y5gwriJEUsMJ6+AruMMbqwcdxE4MeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktrCa9Dl;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E337606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E337606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ktrCa9Dl
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4d113bb814eso2526292fac.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219052; x=1797823852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
        b=ktrCa9DlJt+jflAhp+qkhgGQ+J7lVuSCpORBHqf87SSbECRtrjlSOe3gbcmVc7WXzx
         /Fbm4VwazYlNTwVb0x4a4khzLm9YShA3mtgOpbdnEi0js/+hg3UpctqEoQaDJMlrOC78
         MPGJRZpq7MoYvfFhVbwnKelzs74TmkYbPYC6hT1u9dmzl2VrPbzJY8ZQTnzzoV3QyM41
         27pBHSkkEqe8lcWGFvvsrH10oCOjo0dhv3dp7ir4diSYQI1lvnsg4u4lKlRG9pa9M1nR
         csY/hvh90OzdGi8sZS5D337wxiyXkfj203i/oWmT9/pxy3OiPMBueD4lnrKW1ApMTeOy
         4o3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219052; x=1797823852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBlhJzHXxnZgUIAWudaRWhvSSxjrvAAeYedJb8Wchag=;
        b=L0lom3q07FN8ZQsGEFShorUfy7KgnpzJ3FkH/1ZK3QS0g/RbJGzMZr+7hGHyclg4yY
         wbMYe2T2cKc7Uv8nMt3idvnKFP+Sujuc3PGA7lkPzHnolUTjYzzRSmf+4UxQJV9pJDe4
         Rv5IyqbqitQVuvXuDDfbff5mwmBMeyVerLhWUjR4Mp4qwU6OQe4oTP5SxiGMr04BPAwX
         85IGwVJROoXehjh0IH7Nv9P2cyDeJV/ov377TgGJ6LZhORdQRoPRcwH0ww9BTpS3mOGd
         7fD6xVv6xsz/U55/VlygzemQtk+Qxe9D72/8OLHJtwhKNMiRA1EQFMo/MbCWDpsTlK7I
         /dtA==
X-Gm-Message-State: AB4q+uHWI4LjF21qgYBxbI87yBseC98UmP1jK6jIBUs0NIHsYPd5RUma
	ZVD+2cH0wEnSnB5aouCus86vNDKXwNIKNponbaiSWCyLMdjYH3vTl5OC
X-Gm-Gg: AZFdTZdaLkZuov+emjjjnMuaEUuDwAm1X77VhR5axsH5sEzoN7o5wi1hQsgbda4UiNF
	SS4FkrLg+pDMHP1f9Q3eTKqzKWEYDC6ffle07j+Kd2WLdXjeoPR6M5byGG7b7Sstd9RmfsGdSYj
	Xe5AJEKwrbnAPDxqCuwH+U7HCEA0tnGgoSR17RaOkvPScHcp+YFf3hWhT1OPST/EK4AUiurBmsr
	ig+SacFflxGV8//vmWkdFqxixDuC0XE9qAmJ6PqTAJatFMURxTvo/1fnB0ouLZ8jKeMM1j6sZGG
	YuXdv2ATpvsx20XRxMCNGR8p9YNG9Zph/HaVUVDovxSwlNqtRXpOQCkZl1ehDApkDI5W6Tyr7N0
	p88TN8jMAhyC5KmqirQVXnnmDAfUdpJRM9YD0S+SriTz6F7vdRgxufCTSPffAVaIDB5fh+byWzt
	1OmiHrWd6B1oKVwWs1COdr9I3VDTJlz6YVOz8WYQyu5CRsMfVWa6MFm69wyr9XkAebJcx0Z//DM
	YBGPBo2Tyt3rrp+J57BOv5X9bJflwIL/w1DfMM59qXWPPYcMGyzl7sX9FEGvvAeLNUWjJc2Gfdf
	GHJwaZyN8qCdb7nZl+4p0oCWkV9zjpXYJ8tSaOdaBWda+AZJM2FgewAWO3A2wJW8X/hDo0bp7af
	VYnm/TSxwInVW+wje/IFAKLJfM1XIpChNiqopm6W26KadS1Ksq4zCXobEwe3z8xqapqGSZ5HY9l
	n1jGZKt+GOU60Xy8m+KzRa4MxYgeoi/Phau90VSjRYc/QLyXXDWeLQqFtd8ewPM3TmuZh8bQKOF
	vXo4w==
X-Received: by 2002:a05:6870:2394:b0:462:ef7d:2a4c with SMTP id 586e51a60fabf-4fdb2fae58cmr5091086fac.8.1797219052303;
        Sun, 13 Dec 2026 19:30:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:30:45 -0700
Subject: [PATCH v5 2/2] serial: 8250: limit peripheral-controlled TX DMA to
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
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-2-954aa7c4fabf@gmail.com>
References: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
In-Reply-To: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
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

Fixes: 59449c9dbdaa ("tty: serial: 8250_dma: use sgl with 2 nents to take care of buffer wrap")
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

