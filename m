Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969819;
	b=3DD0J601/8KYY6pF5xYVGod8kBtSGT7ZNzyi2uYNsBdCqUOCr3W2ScaLrZBqSYyDHbwT
	 J7405eBdEYZ1bijh13qOol1T3m2cdm9Wr3kyk8cxz7P3zwHnudwv+AWkpMuz4bO1BsNf0
	 t3eQ/ec/enekq0YjfkF+6xaMhP8z6XUWNiKN/70NAMWa/tJ3aMmdj3fD0MwDLpzv09vpP
	 Yefuqu0KyxhHG8VNEGpS6NtBEUEB1Ba6lRySj3mq2iCU9IYbEx97q9HCMESBAyexAX5La
	 p7zjoDOTVRmivHqNV4+mERTuE217p0OgoWwrFspoRkP0+LVoa/wc3vf2IGLee9fdUZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
	b=ro5t6GDRokN3USezyssjPR3mHiXII1F6T9t3smXpJcHLBQ9ZpF8M8SPynlXIeIdK5+aa
	 BgtAFmtAD1OPjZrvX30omM6a72e7XIWRDnOKjchvV+P/BLbviaDxD2Zq3b46hdkMTBhqg
	 Dgvzm5Tk2UD7ooemYnacgPGE11P0V4mpJ0gqWn0D/vG/8tUwBOX7QdHs4HiFSRT6TDFtW
	 F3W28u/NAKKpsiKPDSrIL8Ua/jtGgmMFiXeeWFaHzmqyuVCRm0gmX+IyO4jhXYmDZn7ow
	 mnoBqUBo/swaUc8c97uYIa6T2YPFRygssSJ19F8J4vA4N3+yv0oIAIRWeHVimvDbrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK02QIW9;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFD3606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFD3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK02QIW9
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4621971a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969818; x=1796574618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
        b=gK02QIW9uRq1vMcmcU/5M3R3M7JcSTiMAYtPvxfhLAtyRC5ZY+GaAkaLyVEry6P91J
         NeQ5dbM5ZvRM1clFb2GSf+bdT29E1TPFKt+dqvGFd0aecekedy91uL9uy9ilMlIMG5zf
         eiLuyvPP3TXnhbK+vnLJ7wwQTi4X+wc7LWdjR4EVBQgxpmQxN/J56zne+ZVNRYdZld0J
         xMEPcST92vKpXeT1QzchRY3wTek0xYYzD8MOZkHhfwXeRMaMInELGGscSBYJ5d7oALIz
         nxemE2nuuZmUX/eMU1ZZKwG975ISe4s8SRrw3x3KGUVAnGaEaY3lqWUD+2jyLC8jWZms
         7KRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969818; x=1796574618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
        b=jBpImX3uANHnBEONlHb7N7zUheZx/LNMKgdBMMI+OtYpCvcfLnIGQoEsGsklq/el7q
         a1ANgGv1f6mhyr14hHjaPOqlZrAICKn32VD5juosVW6/r4amSPaw6wOmG4wHiHWOgScj
         0McgQrgkAwoYnq8C3SMlJZ+jUPnUTm1XnwzbrA9vs/z9FXvxDeRkpusiDHTbrTdDxmAj
         J5tVlZfTnVZcuCYWG+wyspIDk6YUCXyu4sB61qeaj3YEsdtIsxNsKvBU8O+fUObtmvTP
         fHCABK0vnqAMTyRJRCsFLdjCeXXYH3PK/XueY5cxSqVv8N/HgUAKFA0OJdfK8sxm55CI
         X5dg==
X-Forwarded-Encrypted: i=1; AL+hErGbc2izpzlKurQPv/2+Z/qL60hpqWZqE7NjSBEBssYZhXvi8n9eDOKrS12EVmPd37TL0QyoHqA4NQRxXpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1jUijnJc4jzeISzWS4nrjMxtsrrV1VZYfWkW/pVAd6gs4jhCZ
	FhtxXT3HXUmKxTPLkYJZNNTdr+2lUGW7vx7sD7XNYtbIWjPO7drH9PY=
X-Gm-Gg: AZFdTZc4wmZZT3bJs/ZLKVxy0aE3oaq7eMQq8HmBjZrsiGOnEK7mNv8W9IcEi3BA7mI
	0urcOSNSUElIMF5K+Ywg57N1+nVAxX5SnZfLzakSh9ZFv4gSvDpzX9PJOrNd4KptabOwgGac1vf
	e29G582pts9GOtml5s0ERhcclN7+9pwsAPF99mngwdxPg9F4dzpa46eyzuCPk38qpA27ZZtVyU4
	9SEov1OLg2sdftgU7iI+eo/4UuMiRZRlpj2/JTq3Zbs33okpOSqrkd9SqeDZrs3q0xS/yAv1L2m
	IHxu6vqAUZaqRHDAHXPN2ansWqW2ROXqB9sgY/WPBKK/aCNeL/J3mSQ37CBw+eRQKrRLNuHw29E
	oOWHqpoMgSrb5K1jpqJjkN0IzMZyYXahDlSpnsTxEQxOkgWUJk2KRZdWeJffa8b84U9fV+Hpkwd
	DMuLWSk8mSRmKvl+fdwLIBFUzqk1iUcfNp1p4qGcwycwHSKCMPHZUtM+8OmjCzumSxmK5rWBhw3
	VWtHiFbY4/GExX+gH4aoVMLwYNyLuF1urHRkcyDZVgMM1rxnJIRt1HY7HhQ/I9rEzU7dqc7ihf8
	GLGmm0gfuYiVSjCkbzB9K0sLlx8UAPrv3RkL5AiKPc1NehuCrzqxE3h/SLiOysPmcHQr
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr25094281a91.46.1795969818160;
        Sun, 29 Nov 2026 08:30:18 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:4156:3a44:25f4:90fb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm50140378a91.13.2026.11.29.08.30.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 08:30:17 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Walle <michael@walle.cc>,
	stable@vger.kernel.org
Subject: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels twice
Date: Mon, 30 Nov 2026 00:30:09 +0800
Message-ID: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

lpuart_dma_shutdown() releases the TX and RX DMA channels but leaves
their pointers set. If the device is removed after port shutdown,
lpuart_remove() passes the same channels to dma_release_channel()
again. This can trigger a DMAengine channel reference count warning.

Clear each channel pointer after releasing it so that lpuart_remove()
only releases channels the driver still owns.

A tool-assisted lifetime review found the extra release. Codex helped
draft the fix and this commit message.

Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when using IOMMU")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested on arm64 defconfig with GCC 14.2 and W=1.

 drivers/tty/serial/fsl_lpuart.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index e54b4c44db42..17a67805b208 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -1934,10 +1934,15 @@ static void lpuart_dma_shutdown(struct lpuart_port *sport)
 		sport->lpuart_dma_tx_use = false;
 	}
 
-	if (sport->dma_tx_chan)
+	if (sport->dma_tx_chan) {
 		dma_release_channel(sport->dma_tx_chan);
-	if (sport->dma_rx_chan)
+		sport->dma_tx_chan = NULL;
+	}
+
+	if (sport->dma_rx_chan) {
 		dma_release_channel(sport->dma_rx_chan);
+		sport->dma_rx_chan = NULL;
+	}
 }
 
 static void lpuart_shutdown(struct uart_port *port)

base-commit: eedf2cf3505c1562a2fb24f8b997056f023d242b
