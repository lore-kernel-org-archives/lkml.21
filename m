Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219053;
	b=nHjrI1zwXz79oUW0DThWqEhmpt15hIEO9bWXoRRMieFCdSyvTEwPpGZ48sVU7spNfXbw
	 v1xvLr155S0hx6l7CQJprwNneHHkE7HHnjLpZgfIHm7q0oatnqau9yiwiabSYOcAU3kow
	 kkoI4AJzzX4kMYqqyLJu8ulFt8AbCig7p9qlLCm7K972K7ujaPNnH2TxTVcCfipmwnPC6
	 ZwocP/UPl4eKX1l/hKXRJl3phk05QNKUE8SDZupWhT8I85vM/+/xkZDey8W0y5oRKsjcH
	 OYwId09ihCUx5vICzPdreWcFcwC06Aki2bA81u8HeZc6hH9ubBii9V8PJYbafJIgLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
	b=Qity5/eJopPGhszZBgaY5goDQX6YYHWlDmk15BiTBSK/Mb/QeqSdLIrmmd9xo3PX212C
	 JlwlxGHRZrfCz6XmjOMgQQXwpIktxS9fYuGggCTl3mJZ1UYh2BeIkvXWH2o1PoiHi0UrC
	 Kc9Prphp8tzWfpd4ahzGjBnQ6L/19ptElqpwBPw3qT5OAmdqzct2PTD4a2y8Q4+LqcOyd
	 4ULqhdanSjfTVE3Whzg/wEy4ULSZj/jv7WpdCI4Lc/M0udlbWBF/hbxGSVgPj5R0rPkiM
	 nMHB2gZWkpHUHQFcdcs+u9nqVIbBUPqta5Z6icHI0Kuj8/AgVxwyw/6jkIFZX4nRltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGKUMK7v;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E299606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E299606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGKUMK7v
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-483c607ccb4so1536358fac.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219051; x=1797823851; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=lGKUMK7vpITC88jWT8ql0muuR+AzMZ/pjzekHVha7ixFkgOAcFXxyJxEP7Ugi3nF0W
         S/WpD5Zbh+jbukUT+cC57bGVT1dudqyXdw6hD2MAT4RIzUybe2fzazPALy7Pphxfkivi
         i5XJJn6O6qLoqZNuob3jQqsaiVFpn2AkAnYZGvS07rjmyhXdx/KjaB9fdHA1Juo2wpl/
         MxtgwavY9182WSVZP5GNCuNBd1AArgHAzNSxsZCwr5DAk+pLBLOXD18MU6AvyvPQiTK1
         pSl2Rlx6dUFwxzNaAjMeRu59Orh8e5NToTjp6vK9yPOwnNpd6/SHzHDPeflvyTzhmAvX
         1I1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219051; x=1797823851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=rWajeYPOXvV8lLOlmUSOBNewv9FxaAyEU00rnCOkE/Pg3ZyDWFVDZghXuN6SDPKh2u
         XXi2SGw0gWEsNRbu99vQCkt3v56ViduL9q7LNc1yTbZAE4jtz980RujcgKDj3Fbs5q15
         uLsZqsHV7Q3f5AtGKthFiPgilXsivkQ1wSFY5RQjXTRHh54Wv1kVKWlHFyZBputFS+8k
         IZ39tMm4MOs8RJDYx5Fvu8m4sI1ZBeLyYsSeQOIp9grw/1yGIprKyNsitMKEBqvUhaZc
         5yGQQ3AOQEG4BEgU34Al7W6DyF7K5TprgdI33oxDf1czENvOHQ+LoEMNuQZpDEIKA1e2
         mAjQ==
X-Gm-Message-State: APuU4Z9vFcaYEln7TgcW9YuMrll4YVQREuCx89xcgkO+Op8kbgTUSoMz
	fXkgygu/pj8o/M3OgddI+AVSQGJDaNEgD2YZss0tJtZ0dzkfCT7ejKlB
X-Gm-Gg: AZFdTZfsaklixRc1FC1lmOyjG3eo8sLdwHs7zmLJwM8czGjn813phZQR1Ey2Sf3i3GU
	coecMoH4dXySynEe3vZQM9p1asbPEM+b3GiiPK3PwXNGtSkgtnAPb3Ai1WsOUP5Lzr88ZukBqb6
	WGVFUU1jRV9Db5FoSgEkHTRLtcUOqzoRSrXQOvq7r540gjegf4wk3NhWVFTQZaOki6sCLgjBhwN
	NZgmgrCAoNGhdEOat7xmCVo2qq/KpXT7gK+B4kFWpVNUJuN6ZWdNSL8JlmCIeWGBOIrH/XQdjBW
	syRujZW0eUGwPCHu/YKq+zjdiu7UUuzu3zuEJqx53PGKVy3317zl/wuUeqXNUvpQI6834ZbeHTA
	ZFMzmRVbdiJxkhn6F2VOMoAx7Unu1FsplSURXIviCuTnp5GlI4Ki9NW3/NJSGKoVKd1ofWMHuFQ
	TcGuxKE+tdM5yVirQwBph5e9C20S0ZiuwU8jSn0SMZAtsJtXIAHS+ACzoZBoJoQBJIQRL1w0NsO
	6XQEvVFb+JKJdu1B3/Q1AbhG/Ybhl8xpGjdNisE/nN/q+hqqMmJKy29+tzPoGERVM/dJaohojVP
	eAboCoV/v2S4YenocoCf4YyMpLr2tzAJw4w7jXUtlsHEFY1vtZw4qfwpaQ3PP8e6jL3yQH4GjJa
	7tzT5xVvYmw+JZL9LB3tw+FdLxf0XUGECuLcEwZ9CIsQvu0w+M9CPpHIjB0EQ4UxDixVman9K2f
	SGnm4AHUOZqWlT7vGNzAO1twClgm1i/qE64WeLzQT+dcDClslSe71rWsVsgXBr7RVbg5TFnSF4r
	FAA
X-Received: by 2002:a05:6870:80c7:b0:4a6:d647:9bb3 with SMTP id 586e51a60fabf-4fef62255bcmr4637612fac.57.1797219051313;
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 20:30:44 -0700
Subject: [PATCH v5 1/2] serial: 8250: calculate TX length before preparing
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-1-954aa7c4fabf@gmail.com>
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

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..2dc47adafec0 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -110,8 +110,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -122,6 +120,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0

