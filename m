Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730029;
	b=B1zfmqr+dI/lf8jy1MIFR0DDTXI/iUzE6VQ/QGpb6NdbA1EdhSS/MKuQ3NklBpMqGio/
	 tjIKprpDV7vm88K9qsc9JDv1EcoJy4XtyY0iG0el50LLqyKzJs11HZWKCYKwDCK7djKuB
	 kVTdFt9fi8hfpV/P4YYs/qBcQl5v3Cm33C/2meAX8IzZvuS+imVHkn538lPf2QJBw6wgq
	 1z6QFOWCRw+VGfw+U5D3MhErZJ1d6KDT1rOLkaxLNQqMRqMhDLWLvhTobDOlFEwWUtzNc
	 PI+Vrl+gA0bn/KqbymO1dtJPtGj48G4cGOYzpJm1qrgnBUy1lnLbY9jnRv4drnQzbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
	b=fC/f+khng5c78FA3NR/C/nObi/I5d+I87FK4qh0uvpVzc5pIdtP/OxGzSQOr2JbJ9gJu
	 2IWhhQfgayXJSmsVzp/zOC8OT9lFYKJshwrzDgYQjnu4HmBcM/77LybWdVIV28IyuTTAk
	 5RVsl+zap74sd6R8Wn2pfL4BL8P5hMDwyFtVPHWoF2d2FZeEzzvsPdaPFEvyWYoGeBySE
	 qHgbdMN9OmLB5a7reWvezVunkWDrvelwdv2t2VBMALkR3cwiMirBXTgwKGngUZ965xaKj
	 /ztI0soGBwo8TM9FljgeeFH0W9KVr9rBc621UaY8ZJG8iQpRm+rosaYUfcyV5Jcp8Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+xwf32n;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0539F606A68B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0539F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+xwf32n
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86579a5c818so1898787a34.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730028; x=1798334828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=B+xwf32nThlACxOn2vJOvXez+cOWpmkYukI/DYVKKfvqsSnv+2TIWruxKc6IqCmbPb
         qPBGYDCLT2HuxkiFqznDNF+r66Q7VEYoseXFmoEnsAJ/tpq1sPP4qHEC+vjF++uEyooG
         SXcZv+XvrCAf0xA3Kbhnzsd+bO0AjRm10G7s+8y4E7dBzuDII/+X8zvSQ3+btU2oC4um
         dx8RkLXNXrBixzzxq1Vwz0bk6Y1aOUAjBNCZc4v7B8hLqurux0KDmZ2pJuFLhnxY8JO3
         Loc70P1C0DJXPYK2mf/6ry8SqI3fyX/6oIV+H/7y2tFjXPPY+Da9ShWEylKcqjAm906Q
         zCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730028; x=1798334828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=rG6B8/9AF5OZwxTBpDtbAY1N4/Cmz5GDeBkCSPajb9fYsr4yfY2IlsLeyQOTSwGiBn
         F7lXJgSLEjvXbO2RrBXIhlwRGn7v20zqXSYDmuymO7iv3hOG8jlo5WcP2jDYFPZqp4D6
         w3+2dvwy17+gipSt/MKMkwi1jyk9Dvuei3b71AB62QLiCpBlwRwEPBjCy/ipEuNzMdTp
         i3gAJcFlsSDUZYq1TJ+BUra4k70Nkw4MKiZnhissy5+iXBYfgqytTFC3S9JKbwRKFQ4G
         TboGRW2YHLdgZqIXCNPZbKhS2CuLyo6y/JZLtNOiY23s/lmG8hrqq8fTFgp1CVJ8x9fs
         Tebw==
X-Forwarded-Encrypted: i=1; AL+hErFJotGVoDzutzx+z4+o70rhfbDQEMWeSCCnmIaw9XHH0Iv+sPX3zDu9i6rYRy9iwLvqed7vllnCdvGx8wE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE52XAdtQiuN7sntqsa355sAYYgkCFT5Nc374r+86JoSPwCHwc0
	oTDMAELfUYvvxW8+SlXEhMIKAjPLx76iAydDhfowFSh6EnSvi7uUuYz+
X-Gm-Gg: AZFdTZeedOGgzTC+Uq5RW/215v6efRn9xZzQaCRPKVCTsl2PfaZ+uvpJ3Ye4rcAjcnn
	rVWOn8oQIZpJEtAXoqAz2/WMu3AMrviURgu9Xud0tobKiJH/zyJ3EUCrCu1+2PJgoMIaSPE7uk+
	17HeXHNKZRLG2mmkD0tfzlO46+uOOgx6VBMJNAVa2/gg1rieMudlNriiAGkCaGXwRfXMI67UQCn
	ftwqtJFmDNQvfcIYxwOV2EuuSk4Ffrp87H0d6GDf8uA/1DPu6kVWOpqFBip2NGiPIXJshz6fiND
	rLZ9zfLCcCAH9n5ppN742XDQ5Dp2UmGnD5LvQEt+5NpI0bCx5ZEl9AAUZjU/rZOt6nNxI1LRKC9
	pDd7UmtAv92DHCh+bH9hiv7jboW8b96M8+HuJw6qjmuY8Fu/Z4aWm3AyU7B58DeN0Azm02rXB/t
	fCFtaGsE4rWgBc7mcO2/JQwWk3oexqucVHYosoBBVaUc7kxWlFXNmZq7JRMTqDJHmAgD03M4xFW
	cALdOLTB8XdPr0BEpU5/wP2ZU2ywUTQYjFMA8V3iRIjzNE9fLnpu0iUFPCzlefGDXwa656EN4MD
	J8v0J8KwAS+p7FDc7cwkRldLeH0GMHFbvYxSEYiz1E6PdZCdi+suDdbGew4BQlFnX+RJb12B4fo
	dg+4yYNP9bQmRPKr4dLWYnP9VQIpEQYH47ysR/sGfWjFn+fb+h65CZJI8w30OhQNgNU7hc5BX3j
	N5XUmNTyYO+Zr4zA0mCwn9XTzlvEcM7y1j27iJ3yVOJT+tRiX3/kkc8QUqIX2Sps5bE/4iU26y0
	Yf1
X-Received: by 2002:a05:6820:e032:b0:715:10ef:578b with SMTP id 006d021491bc7-72ee0fd6276mr1580863eaf.62.1797730027911;
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:21 -0700
Subject: [PATCH v6 12/16] dmaengine: sun6i: synchronize callbacks before
 releasing channel resources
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-12-46216713522a@gmail.com>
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

The driver has no device_synchronize callback. dmaengine_terminate_sync()
therefore returns after stopping the channel without waiting for the
virtual-channel tasklet. That tasklet may already have removed completed
descriptors from the shared list and be executing their callbacks. For
example, serial8250_release_dma() frees the RX buffer and unmaps the TX
buffer immediately after terminate_sync(), while those callbacks can
still access them.

Use vchan_dma_synchronize() for device_synchronize. Channel termination
excludes the interrupt handler and allocator before detaching the channel,
so they cannot schedule another completion for that transfer. Also stop
the channel and synchronize when freeing its resources.

Keep terminated cyclic descriptors on desc_terminated until synchronization
finishes. vchan_complete() may retain that descriptor outside vc.lock.
Ordinary active descriptors have not published a callback and can still be
freed by terminate_all(). This avoids accumulating descriptors on each
8250 partial-RX flush, which uses the atomic termination API.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 039b583c5c8e..818f2fb0f260 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1022,12 +1022,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
-		vchan_terminate_vdesc(vd);
+		/* A cyclic callback may still hold this descriptor outside vc.lock. */
+		if (vchan->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			list_add_tail(&vd->node, &head);
 	}
 
 	vchan->cyclic = false;
 	vchan->paused = false;
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
+	list_splice_tail_init(&vchan->vc.desc_allocated, &head);
+	list_splice_tail_init(&vchan->vc.desc_submitted, &head);
+	list_splice_tail_init(&vchan->vc.desc_issued, &head);
+	list_splice_tail_init(&vchan->vc.desc_completed, &head);
 
 	if (pchan) {
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
@@ -1124,14 +1132,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	unsigned long flags;
-
-	spin_lock_irqsave(&sdev->lock, flags);
-	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
 
+	sun6i_dma_terminate_all(chan);
+	vchan_dma_synchronize(chan);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -1507,6 +1511,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0

