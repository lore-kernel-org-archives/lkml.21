Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321655;
	b=tv/Efg2TjEoUgDqtlmHcSXWQQBNx47Q+t9oCswOvVWkQ73+OId+XyrSt9nCJwfsWewbz
	 NtTRxDFZ1C1T3bgBICSepy4nAzmlmjawC3vz/HJjmSsxE+MOfJXTPprzAZZnal1U8AZUr
	 DQKbtn9JsoeGo5Orlmo9o1TYpc8Gazvuj2NC3+Y0mqQ8mzRRq932aqgiiC3zcsZcg12Db
	 33wfWBxlNZ3YfUem7qgyfAxWJMFzLotVXZgVevW6uOv4st7AxSC5yG/55ns6LtfOlzmwZ
	 Lu9JDKHFnhdF3++f2xgbvByBG1THpFVKYHudfY1pmMEHkKeCF0VXrcGgNV8IiWpSmDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
	b=5UIm8bCudLQoz+C84frZViUq4Q/JMzxWYBPuMQN1cbYPXzeU7xF7QpnsFnar39tNY7C0
	 /pSdqcpzpEgQtbPyXF8RpI7jlUEEU2pDFYPnL32ZfdIovLfWCdLDK6yHCnADMLitA7YJm
	 ME2+TcOEJkgMYHGa5YX1AeoVY6M/gT3uYYJalfaYMSEJP9x1K6sjrcyfYDKWaV8e7Ckzr
	 Uk1NWEsBuJ15vKL12TENPDd1JSX59HKCPlwIBQlJSQ9sFoSgQJcXaCH+CGCHAZP182hle
	 ryNwftoxvEZAABTLpDgbJuSmzCAVgXiLO1H54XqBM3hIatXHXKmImLG5zpNEGMB+zuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuSpxoEh;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC2C60A2626
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC2C60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OuSpxoEh
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8649b7326adso264419a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321654; x=1797926454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
        b=OuSpxoEhHni1U3E6iVBlCX7xkywadtdlo6NxFVvxS7E3ZNA8YDCBwkSRKGCyIDxv2L
         yWCQu9Vy3C8rS+0lKGKl3yZwPZEKGkQ0RdtKrEHZlwLkXrbAYUdSWYP8cNsdeMrg22F2
         O/FKYWyCd4PpzenwO8CGG8ynlTZaocB3+g1wHb0zwd7mvdrqqxDb9Sjeqlg1Nqhr4WEw
         lYJejoZBGfLr4fgyZFhIkLZmNIGvPm/olkXwkr+WMrsBCkzsScep27BZgis0ONzojdGV
         uOqJC8WkVkhnPoIJnpaDss1V7ebpc9IEHj+IGCAhP8t5ghbG0IJtNI8p/t751f5TTnQX
         OHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321654; x=1797926454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJJw8s9lFMyFW/tbZvDvYcaAlc5A3TQn4StkL7XrduM=;
        b=hKt6hvD6l/Lz0Iz1cAWAQLdpAPJw2QspKUzzXTjnG/eVmi1SP5UfCZn3N5PdC2o1iq
         HlE36lAUB28G2HZ0cvHYq/iSHdABMzrT9qYIPKbaSWwZ0UusprQOAoVPphLe8KiDuIVg
         CLnef/JzLWesxkuvpk+np4QwmAUUftbM47siaKmiwgPFDxPm0C8pMhcZdMuks+zD4j7K
         1oE+2IFQySw993C42tUfk94+k4+i1epJYbYe5Ij5kPTp2MGoDEqzRbickcwGhG5DuhAO
         75BZCWHqpi4w6KIRAduJo73r4snOAZ8gWjG0OJdTIIJivdw3MIVW6OOmUycBaoAQX+xp
         NTow==
X-Forwarded-Encrypted: i=1; AL+hErGiGLOVmAz/CLEshEG567RN0mMcGVAxM7pmNwqn4uXb8fvsU75VEaOVTHefPEvpTne5//2NrohiZB+ukNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o3w2nK7uAMKxwSvfgOQdv3YzOZOORnI2lXy6OiZIgH0Q7Yrh8
	Oa4KqucSF82nURJGzjjBb/Sj00Z7efBucGxfzjgfFxMPOAykQdeWMV6cUA7sBhQQxCI=
X-Gm-Gg: AZFdTZdfRIJ2SCNNyT14hXRDElC5iAV1IigFs+7bgfUrl7hrA3LzlgGgRHHAe/xaJ83
	Yu0EHUWjNqAzZ/Th+XckyB2w5MruVE3LkLWXSev6GC5A2uFaDN94WBeXiyxG017kweVpJxEcArS
	CLd/7NjKbVDQ6U4ITrpbi7Djy4P3xvdghUcA6TBYDIOROYZx8jyw6aPlicENdPTm2YNakUqJIKf
	/9vv0VNAOLx0fJKgJzXsJhddLdDwrI9L2G1aGYeVtOlCHBcxgm5bFNv6ql/i3r/Upmgqwhso9Ek
	IGa1Ml0ipllcF5D+i0pwLEt4rJbRunGJY7LDYHKPMDeVVfyzl+opg+x4bZChmw0At4kZTd332sT
	EMTL8tMS1Mk9Z1LXN/N/lUuO+i8X9q/6t+g3zE3ZncuParxVfGiTHSS3OxZhIMLaVXxq588cO2z
	uZd8DU64Dt28xbLaz/vxUZe+FXijato3TfkxlCFd9AZ67MIyDnnjcfj9JokwUFjoV5Bq80RDssw
	sz3C4N4qO0ufCa+wP00DrsVUbZvLPc4nO16FpRmwfvYM1QtWpDLusunPoOi/RzRHjvcCZ/91LJc
	HtgzO3Q291nSpokcOVgXP5aj+iLepK+NLPHVPuSOZpZDnfI+tbKEECLDoYCHNGUiYXst/31/KyB
	LbY4ooXDhtOajlt6D3ruTTsQGVj4i5TmRLTis4m5+SP5xeJRnl1OOSJceb51r4VweR+7MTj/YUS
	5nvtSwVKdy+bb9w6ag39OKcPisUN6m+5ii6Ahj5PDI1EmU8Cag6GZD4qtZAbUGxmCB+Z3ZzIQGK
	GTe
X-Received: by 2002:a05:6820:c91:b0:71b:1324:ce4 with SMTP id 006d021491bc7-71c623b3e94mr8408581eaf.34.1797321653775;
        Tue, 15 Dec 2026 00:00:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:34 -0700
Subject: [PATCH 09/16] serial: 8250: calculate TX length before preparing
 DMA flow control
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-9-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Ferry Toth <ftoth@exalondelft.nl>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 711d5e4c0ec8..f269fba5cae1 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -111,8 +111,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -123,6 +121,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0

