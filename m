Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730025;
	b=nDIm0puJKGSJurtqwQh44shlDWY/YwJFz4h1s3iCGvbBuHwbb188Fr3yCG4OlHcELDNU
	 CK7mMVjKU9yBV/gxAFWutGdJy2STkezB0Wlv4mDjRGk1ITDDmQaPF+MfskX0yCxwVjNYj
	 8z74laJ4q7t8w+g5Cm84KrsMDPnqnz8HcPSBi5MpofN+JPW4I8VC6Af+1yNxnTyrbdYjg
	 QLtewX2IE21I98zSWQ0asWJkh8sy/7+iRaQWJmthsaIoz0pWXZMrwKT7SCXX0UW+y3Axl
	 ik4H3CnZqcUHvB/JzcP3p0M1pEhZYcKI1TIMXGBsq6f3MZZcCarO8tftq767kxARV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
	b=HY6YmB8sUj3POtJ6dwxt6hLbt7ZicCKhzzFPkGZpvIX2GWrfTSHVp6NcGCqb8PwcaZ7q
	 7i5wVWWzwo0iuDup4iqB8goAyv2XigYxhRK5bITa+7tO05P4+H+YAeYj4ods5hBVWD04E
	 noNJtOz+r4+4YGobYAbNJGHh19Bulo77+W6vQJvO7H7a2DORxfgsq348stuGfUNLJMzx+
	 Kuob8MIwAPgTVwsEytbZZPP9nFYLZ3ykJw71lEcacywsjnSgZaJUsvifaZHZNPduYHKxi
	 yX5AB3fNQ925rJLkwV2EXtlS+eUFsxGx5NvxZXHB/1uQGdX6mBPnUi46VxCC89rovWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5LjOUyh;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFD1606A6AF
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFD1606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5LjOUyh
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50a5ee7e950so1515038fac.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730023; x=1798334823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=V5LjOUyh6mo6hMzenkoTw1/zk/79/fWxL7Gk5CqtJuVGM9ijxe74ByUUo7VcmueEPp
         WZ6L0G4fXbIaejt7fn1WpxCwBCHeRBlLXNzJwwT2+vQBHIaPQ+ZLmjUVCTJ9sHCgsa9Y
         gyDnsVyxSd06SlC12Hmmgrz8tgz0HEfEPTXCSoBWtOEplvI18ERE6pynX4bd4pzdbcE0
         GhyKmTKsipy75i6nF6zgvpleZ8vJAm6w8DkAnMRXAO8dEph94gMhq0f7KOw20LjVWHP7
         tvir7XfNTL1GtpNWZdYBAp6DuGYz5yhDPqn17lklaZkTOrebGmPQzOgpbStE233O10Of
         9BIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730023; x=1798334823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=kXBdMFiklIJB2xePLlWRMQD1UNbAio6HjT5PzYevIciKUcrNmGiBCPAvnqF3BpQWgg
         NZ1Z5olPsKhRG32w0CNWloy2Xo6AlD7l5/mpOI9+Cbg13oJnj2/Bm4Y/pskVYVKRhRoJ
         qO4S7Nu6fQT8CiDX87sQbU7zhOTtVC9LZNbplR9lEQRVKrfYoiDxl1J7Jb3K7Rx7fE7q
         p85spFx+1nUHdsxBq3dutxo25J7SJXt1sUv5I7MR9mLfYn15gI1z+F2mD6a4Y/qH9V63
         5aCRuxkf+571rx7xiDOza+3rmnG1v3YYRi5XTSD1IeMEjH7VuBY4yTEA+BfK/MgqP9+D
         y5Fw==
X-Forwarded-Encrypted: i=1; AL+hErFDZLTurOltNPIb6OpjaILfOoNcrQObfnc4A11zd5EvVHg2nhNG8BLt8zrGC8FzEW0RqK9HPYbACc/Pvz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+S/1WQ1o1GC1iMau0PQseCTICgVhhg9JoCT6khHy3xK70MvTh
	x1GotXMF8zmfcEBSVBIyoAYLIuZ/iu2hN11VpEio8qWWEa14uBeJm2rQ
X-Gm-Gg: AZFdTZcf2UAVocXtUW0W1oG+lGS1E847+avynbf2/RcbH73G2ha5W0R/QDWsQuOtkM8
	18Ak3+MfBnsjIS/ZvmFTkVah+v5mT4nDpxy0HF0McXPEP9r9SfcSSn/xQrsObmT2nSB4+k6ZZrd
	5obHLlQXZiZ4KiRiPj0JHQKq4qzAzpR2gHNTkiIBq49nHCKSiy+z7VUkO/tdd77zvsYejCNwR29
	71GJc8DVbKT6+YbpurIIZrGGI2UyRQkHosFRmO6nNDYgKaIzvzsbNJV1juzluyB+PrPzk4nEWjq
	aERGqHlntjSO27iR0zyL7nvrH+TQEogUCmfL9ETTJMm9IHZVjnfHTq2Dit7T9u19Ro6d7WFOjPB
	8w39XsUluGG3SO1gVFAl8u2ViMEsrvq08O0+qMqthBjG+hgSNZYxkEhmRJJl1RLdxiw+8l0nJo3
	4G4c4PoUtOX+4H6FNmFie6fvnZQR3XRHLP8jeiX71ghEOX66V4sWb6pZ0cCMZ2LkhmxL2zqjeh5
	HrtcyqMVAgDUIYhCoLgrjX/ut05iW5weyJoGv4O/9mP9ZNq8WP8iFHlv6A0QJ9lqfMkS2iGuSwa
	Tfv8TD6sfDWeogaLF3Mr9v5dyyNgicGyIerorNXAJ0FC8k3BfupQE01p3Yj4Q8VZcK50yjYPs1X
	Cx8DSBbuQ+uMxDUg1WPuYRgmZCUUxzlaV1av7kr8bLGJgmhqNiSKDLDLsaRsXayGk90W2nvooBv
	FqIc129mWTiK+Sr4aDk3Bf28+H2C2yAtxWwlci/4CRjoX2jNSYAAF7jfktLno3G1wTEdVKfD4N0
	QQU
X-Received: by 2002:a05:6820:c83:b0:723:4736:abf0 with SMTP id 006d021491bc7-72edff56b70mr1711042eaf.43.1797730023523;
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:17 -0700
Subject: [PATCH v6 08/16] dmaengine: sun6i: retire interrupt state before
 reusing physical channels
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-8-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

Termination stops a physical channel and drops its owner without masking
or clearing its interrupt state. A completion latched by the old transfer
can therefore be delivered to a descriptor installed after reassignment.

Mask and acknowledge the stopped channel's interrupts before releasing
its ownership, and clear pending status before starting a new descriptor.
Keep these register updates under the same device lock used to sample and
acknowledge interrupts in the handler.

If termination frees a physical channel and another virtual channel is
waiting, schedule the allocator under the same lock. The waiter can then
start even if no further interrupt occurs.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index bb867ddc7175..a03ceeaa6f9a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -509,6 +509,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -994,6 +999,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1015,9 +1021,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
 		writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
 
+		irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
+		irq_shift = (pchan->idx % sdev->cfg->num_channels_per_reg) *
+			    DMA_IRQ_CHAN_WIDTH;
+		irq_mask = (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) << irq_shift;
+		sun6i_write_irq_en(sdev, irq_reg,
+				   sun6i_read_irq_en(sdev, irq_reg) & ~irq_mask);
+		sun6i_write_irq_stat(sdev, irq_reg, irq_mask);
+
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
+
+		if (!list_empty(&sdev->pending))
+			sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

