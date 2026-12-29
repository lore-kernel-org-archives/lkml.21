Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556738;
	b=o9ROxn4Lj25I8IFPe9ALSv11mKutKvp2S9G+s8JNbGf/+HJkr+1RCOv0oHNuolmKznwd
	 qe9l7nB/jO1xRQyhtYVbe4FM5yvyiYIJE7y5z3ly46BbKPmpHeNKwnrZ+yMuKDAH/Xj6I
	 J70XXJ63w4fF7LubbmuxcEWRIhoGJjL+95gJt97kdMe1e/2t4T59PJt02scWuUAvZ8Kxm
	 BbvDTlwL1w4GENQ1odK5Kz7rBeiq8dwMUEx0j4K/YTaFbcYw6QnhD+amFZ8waq0YAj659
	 IIzOk4yhZB1i3VNlYx/hwaW/oiY855M39XWazm6Vyya9AOSfTqk9kM/xXEB7y2PVHkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VViwHhQ63QPxUVcFQQYMQaiP3yEwMUWpVC/iOQwYUDs=;
	b=Ohv768Tm0EwJJhmJUHvoBYhgpUiiHrTPCpvOY+/o7miq810oWeiJ2ZFBhCcVna47nPHV
	 LO5mYbrRxo9ttYd8vp15J+Tb+SF8/yiNkeZuKtTyYYoPYonbKzzLHW/ffu6eVt3jFmkt6
	 67kTaqNSa65b9pveyQT12JfINXx9+ZjxdhBHmtrIBsZmegKYATgEy0nNpDfniBDv9rQdf
	 A/tXHWx1y5kWKztnY1m53f6fzml/XyITREFqQIMYzKHhFKByd+WVRcPH8vKSL6UlgYEL4
	 Rqbfp3AwjA0qPGECd7upwn74XGYemk37H/1bsV3e451G2GMCcL5f4Bntb89V2pzWvDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDL7b4gx;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFE4606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFE4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDL7b4gx
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so766307a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556738; x=1799161538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VViwHhQ63QPxUVcFQQYMQaiP3yEwMUWpVC/iOQwYUDs=;
        b=eDL7b4gxu1TUG2aE0z5jrSgwZwmadKzMj83TPvDjMTqLSE5Up2ALz8YRMvnpo3wYDY
         IqRxX6mziSsoAt0EvzNjXs2R3fj6XFR+cIjvhjQOCwsjg2gIQPM+VIJTmgtEGmYCTgDz
         InTtl1FsHgfA1AraxE2I8uii70V2vEnaKPPk/WZBqLv9sr7ZYVFufk8Erbq0e57t3e86
         d4k3AWQSA34XMu7Y80DL72o/4CwWWP8R0ue69E/RQw7XobgHM718c3NAetW4aN6k54Qa
         xOj4RuqpPrvIrLr80ADopouzyue5U3qDFO6T+ogYi5uOXhIhw5YStE3gyXChhoU+Dxio
         /4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556738; x=1799161538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VViwHhQ63QPxUVcFQQYMQaiP3yEwMUWpVC/iOQwYUDs=;
        b=YphVGjYQtz2XFk+fqy+ZEYUx4/mtOZ6us/G2thdtHu2Z+wu4aWnJMzzBYNW3Z6jJBA
         ajFziBEETyQ0VxuY4wLljSU2ER3CuOxft0bjQwiyPp03RXpIJj/317JVH4xJj1UmSik0
         18nx99C+9SXabMiqVmM2WQVoc8Bzh11uY6hC6GCBGV9fa4lEljfhBM9uDYGekZ7fx6H4
         yeI4mKaXkeuozdM265aNl21txhP+M6TA66KF2T5dPMGdparU9My1cGrdW8M7UxOAi3o3
         Z9eK5yWFhKe95gaVAP82J2vrTEY8oNzFQjr1sjdRS/hM17RB/kk3QJjZlhSHx0W2vmXm
         fKGg==
X-Forwarded-Encrypted: i=1; AL+hErFbuXrGulHt8LXNWCIzPXZEQe08Zb6sDx0YJc66kEg2N4RfIr/YrKwsKz+iwxkz5iJR2I6Syuifjdj6K1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+R964Q6SccbXwm85IYtAAq0sSErL6rvm+KHGJCvLxFHmdpVAI
	hRB0hGqfMwwwd8P8mBMAFj+B5h6iFVILeeYQcVXf5RmBlEr+UM50OyVY
X-Gm-Gg: AZFdTZe+M3cOkIfRFBmX244+JPbhfoA9zuKgMpjdhog8kL23C2DpblQbzY1Y7n4g4yt
	sAW0VqrNc8XhRGmapNL28SBePk19UdQeS1YOWSscFwxA1HNc+0rJyx4UonJlCNl7Hh2R7NTZ4WK
	Lrp0KlCHPHrlGzpEQ83oHQE8NBt60II7EhS3BKoimkPxM8qcr18M2mcluVpwZo7bFRqbLHfLSZT
	ZbiKghKlR592mI0uZ6/OpLIau3APXKzXdondphGN4k7b7j6t0tCNvbbcfKqwer0/cqf2CGLvO8Q
	bosJHuQsgQ4y7RHbjHi2z4C3s6mVo9kStLwhkhDOwEkpmvit+QS79JqCOg5BGtjfxBylTl0h+rZ
	ipc6zz1Zl5RXkHMrfMvKhxI63dNxHltDv4zMLIKJZKoUmNIrtgbXcDHULfHBo49cOFYr5/1Bn4G
	WyPDHfF2AZbGYGpKQLcf11N/c4cG2w9kv4tDohIdxatF8b8cF5hvuVydXIyMkFH9COka/MdQmpH
	MHn3V6I7/H2tphX2q9EdmJXVZNyeAS9Mr4jBa+jULCF2TBe1+ifZYpwlxQWZygmbtQPdjB8PtvO
	bIkLAblfbnePQuV93bYVwAFAcgmruqTmhi6T8H7vkEQgPHMlXo38
X-Received: by 2002:a17:90b:55c8:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3bbbbbc902amr17536408a91.62.1798556737837;
        Tue, 29 Dec 2026 07:05:37 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:37 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 08/29] dmaengine: fsl_raid: run completions via dmaengine BH
Date: Tue, 29 Dec 2026 07:03:40 -0800
Message-ID: <525522782237e51d5fffbe1f844d2c8b2d73d661.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/fsl_raid.c | 11 ++++++-----
 drivers/dma/fsl_raid.h |  1 -
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/fsl_raid.c b/drivers/dma/fsl_raid.c
index 9cc289f7129ed..e843f029ad054 100644
--- a/drivers/dma/fsl_raid.c
+++ b/drivers/dma/fsl_raid.c
@@ -155,9 +155,10 @@ static void fsl_re_cleanup_descs(struct fsl_re_chan *re_chan)
 	fsl_re_issue_pending(&re_chan->chan);
 }
 
-static void fsl_re_dequeue(struct tasklet_struct *t)
+static void fsl_re_dequeue(struct dma_chan *chan)
 {
-	struct fsl_re_chan *re_chan = from_tasklet(re_chan, t, irqtask);
+	struct fsl_re_chan *re_chan = container_of(chan, struct fsl_re_chan,
+						   chan);
 	struct fsl_re_desc *desc, *_desc;
 	struct fsl_re_hw_desc *hwdesc;
 	unsigned long flags;
@@ -235,7 +236,7 @@ static irqreturn_t fsl_re_isr(int irq, void *data)
 	/* Clear interrupt */
 	out_be32(&re_chan->jrregs->jr_interrupt_status, FSL_RE_CLR_INTR);
 
-	tasklet_schedule(&re_chan->irqtask);
+	dmaengine_schedule_bh(&re_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -678,7 +679,7 @@ static int fsl_re_chan_probe(struct platform_device *ofdev,
 	snprintf(chan->name, sizeof(chan->name), "re_jr%02d", q);
 
 	chandev = &chan_ofdev->dev;
-	tasklet_setup(&chan->irqtask, fsl_re_dequeue);
+	dmaengine_init_bh(&chan->chan, fsl_re_dequeue);
 
 	ret = request_irq(chan->irq, fsl_re_isr, 0, chan->name, chandev);
 	if (ret) {
@@ -852,7 +853,7 @@ static int fsl_re_probe(struct platform_device *ofdev)
 
 static void fsl_re_remove_chan(struct fsl_re_chan *chan)
 {
-	tasklet_kill(&chan->irqtask);
+	dmaengine_kill_bh(&chan->chan);
 
 	dma_pool_free(chan->re_dev->hw_desc_pool, chan->inb_ring_virt_addr,
 		      chan->inb_phys_addr);
diff --git a/drivers/dma/fsl_raid.h b/drivers/dma/fsl_raid.h
index adbfede330a77..3bc11b12fa37a 100644
--- a/drivers/dma/fsl_raid.h
+++ b/drivers/dma/fsl_raid.h
@@ -275,7 +275,6 @@ struct fsl_re_chan {
 	struct dma_chan chan;
 	struct fsl_re_chan_cfg __iomem *jrregs;
 	int irq;
-	struct tasklet_struct irqtask;
 	u32 alloc_count;
 
 	/* hw descriptor ring for inbound queue*/
-- 
2.43.0

