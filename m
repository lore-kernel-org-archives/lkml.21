Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379415;
	b=L7n2qJtdyMuS6kXJ1VQFAtQRxJ5GwyjaoMI7jjHUEE6IKyrgblwPJIKRh8iu7NsxOzFi
	 A+R7yHQuBcF3ARumf90dTSxqZWY3wd5VBrYOpM+X/TangyWAuQ1CyVZRT7/2LDRELJQRQ
	 slvEBiVch82H9khIXtvxopbbC1eYmurM/m4IcbZ6L09n9Nx5sDSF+jD1W3jPUGiemBrSy
	 WEsS0vuKmqzCHLU2d+Y5D3tY6GDyQIlHzLLULSH1dyOLVX/cIceRjuEdF9FrqfTbZfYGu
	 MYq3g4nbybnJcYy/L6QV1HxuCxaWcBEA2tofewU0kbwNpx/b6OBZvMC69xSfnftrcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
	b=ULyBDJ66yxHucZeMnp7YdkQNcNBOU+Nnevbd0r5yKhwghQGlJx9Nkdr9YXjTa3hVDpRN
	 cMdFcUHGy9kkVUB92eM+AIjQTD3JaS1TBsXqaijVMkDYi9VBq6hgr+9QIHYHmolsQNzk3
	 7k4z9z1/ERscx37iGGef8dSGgho64hHqTQc1wKeT1I/dJh2wWMSw4ObPd6UCQWdZApLvn
	 8bEQNThUmozgXF4eXF172bTVKY/bSYac8s1Ad3RgQCg95KidsU5i/TratR0EV+da6ONBl
	 eflKn10l6diKu3CEw2U4ZL0W1fd3r3qEYO+3/L2RXjMWFIngfjtOntoj4vOv+sw7h9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMClgPiE;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A29606A69E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A29606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMClgPiE
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86288992de5so843482a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379414; x=1797984214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=DMClgPiEWd91+PaQ1eVFQwbv+T79z3zvcrWUxs9cohDbTTfx9uaUUKFeJCeIc4SyvP
         PWKoE3uUFcstthr5VaZz78JGg2CSvKs1z379zSLyO3qr1y2RyoD+IGR9uB/45w17aW0z
         XkN00G4aczEhmZuNaM6QjLzyvOetjmOsFbenS5iuBR3LhK+b6x1vWLf4/WyZZB9Rl80z
         3pLWC5PvmLwfLOcpNsG74HUWF3el69djemC3DiOPPDatVmf7R9n/vvCxJ/oIgN8nZqX9
         H18NV9Q6xZc25Dca5WS/jig/+xrtqJkW3835NWUE0YWMFSCGy1UYw4tDM5kIN3iZ9SPk
         G1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379414; x=1797984214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=EKV3eIAz0JU7iIzI4gLcvpebAK35lOT6A5q0Y3413PsffyyaLxwtLS1VyxcSoByZD4
         VAgYRJOH9OXNBIWNFKzRKhgSqytlqpaPRsGuJjD8zEV8o1AMrX3+5hstnQjEOv+nccSd
         PNUrw5LEmiM9YpU1NeOONPSDpJfUWIX3u1W48rZLK/lAdfxS0m3Xcacl49cY435HX4Jp
         0m4zK9PXMF3I25wC5hOFL/GAxML4B9/ym+vJatfjoEB/vQHdX6BIqpHiTTw5A15lNauh
         /C1L+lchVKtC/pMZQ6nxIENO7wBUAABIi7hKbKzI/59JXrDA2t6qGPlVdhfLhdl/q5R7
         FH4g==
X-Forwarded-Encrypted: i=1; AL+hErG905bcsaMmvPkEBNZkxU+3RX+49xYOxPXx939xjAtNup7/iD865f7PAHA/pIdd9fedxMVcW0zLqKZolgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqlAnXXEdy2uDbEH/aAboPGvPFvc4rxlECx0XKuL13z0O/DW/D
	T2kHT2GzApzljkBqIO0gh1NAXhGK0CJ4MHnFBySwOVUw6LhUlVkSo1S4
X-Gm-Gg: AZFdTZe4bO4wtRUNHRwC3oMirutJbCCQRI0SfvAqBNl4vOEDetSLCWBiZxm8mrQKE2+
	zJXeHoteUEP4cU/RvHjONcA8W6PuN69cbklkmrtRmZ7DW7twr/7ScT8GY0VeVEr8zonIlWFhhEf
	GRikb4xr4g23l6EUIbbP+UnICVKCw6/Je5tJlwFROKE86L9Z68dv9iuJwNuTDpRNAYjB1yx+ohq
	3Mfatho1p7yD9s5kzuYiP9/jCR8oxFyBc8lGV87uVAp7ozeaSlybOn0OUViZBl2W7NynSX8qMsX
	CawfU6gJPeeohWBxsqB7uQqisX3hvtepWrKu969QAOFNCHXdkuSC+AKQXtgpN5rae1HrOQuvjGr
	VsGuz7OO7YlmjJ4dpXCMTqF3FWMqjMcO0e0On+vYJXeQynEjL40T9O5JDOOihnJLCTlDjgmZ5Jf
	ahEvQEbJYisRbfcYRg9980GGpo2Dk2xEA6/tj4D62k4MiOTBiKOokWMFTlzbsIaL64vxM1rdQmQ
	xWg58TS2iZZLcOFLsJGMM61xOmN4lqrv9s8WGcMJ32807rapymMnv5o9mjNI4mDMJijti/OcI3F
	JcTRvnUE8wayGzWs7mXNmgwoGwRgQaph/fPaN692OP0Rdtnn65pJ/bHThidg7zC6QH2yNJECLu2
	pG0aZiu39p53D/ZZCQwVED1ENgd7wlY4v2OrkRV0aCNJs+hPNTrza5jCbLSq2n9iotAHCbG/8Lt
	MPihoj9l4V0cPEPypKrSSWGKQy6zVrRVONQ+fYxHBncOVqo5wYCTriRKbef8PI9owveU7u8bgJj
	yPYb25Usd0Uv0FJgMElok0s
X-Received: by 2002:a05:6830:1e6e:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8661cdf729bmr182377a34.17.1797379413559;
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:02 -0700
Subject: [PATCH v5 03/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-3-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index a57f530c6f70..885cb237b2b9 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

