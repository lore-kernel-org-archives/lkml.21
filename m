Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556802;
	b=WKM4Z59QaSH7VDqOLpxwdnwFsp7ewItVw/HcDw8tL7NXqwKedDSGsoILpZieKutYt3YI
	 J+xqg1s+exJfT0rmru18KjucAsO/i2y2f+fLQ1bXDExsRCj8bHwIxl6jMf2lU3Wq2kndv
	 KRrDXInib5lH30ZydiLUKpcrXlGghqPA2D7LlXdNHASxPNoJSOInn7P1Tv95ofvL34bPD
	 LQbVqfkrQIarD8dtRG79ZjSbqFrcy2V/T+QcK02hD3GHLE7/TkFaRvavwrGKaNLe3qZA2
	 lB7tohHFGTrcr6Wyr++g96PfV2oIWhkfh+93SFnpHPG3YPbeln2JfwCMJzEOobpPl5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
	b=YAsq9tCm9MjXEQA4UZDjDnDkR7vf3M82pKPi6i2Ebq+5AAnKBSdVsr2BMLk8xEYtjHOP
	 zxne1BtjrqQk8yrKZfZWUC+07de999zLBw0CN9SYkDFTg74nwMaHsEbQgBswQPw6Uip1N
	 qQA80sllvSjWDSZ04OfFIzWd5Ad3ibv7Atr2T8UgRCYCVG/hw+Yt5g+FSxPwyCv/JSME0
	 4pzZIV6U0KSg82mxmrt15nEfDdm2M1jEm7VQTReO+9fx8wLwufqwzt46fLPlcRspXjDXx
	 Vtd1lkMcJYIFaXjOQO1RzhY5mDZXcCRLd98e4/j3Y4LJIgHxqp5gGYdN5zIGAtUxbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht3gqVW6;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A11606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A11606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht3gqVW6
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2618764a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556802; x=1799161602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=Ht3gqVW6G0Nf8Z+XBJ1Uo19NjpcU7K+QsYY/m+f6seYaIRhCWvI103eXd5Mh4xBong
         uOkyJIepHL9XPmChEI2fe3jI8VssxVN1A4nwQ5Pl7Nb11q9rglSTNDxXU27CK7XnSetr
         A03gsK19SW370LOxh6mjt3FCKsixfNtwNL2Et5/cDv2imtSGsGq0x0fBferUZD8dWwdD
         pM8KZD6gLYky2CfacTnxYMd8xF7clYPoJT3o3uXUqEccjmcINZ69t4MJ6pnCdEvwlKVm
         Xue5Oy9r3S4h+OcWpcai+8LeE13FWvqJC5D2FJj6dQV4h6zG0nwEp/ehJg+Pz36mLuZV
         v9tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556802; x=1799161602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=l62zfctJBv1u7scNgA78cye1GBQLlePZeBJLnWoBa2ILmkhcvy6tiO7FNuPvtT5W3Z
         LNvGq/sY9snOFvIybCCb0o22QlwFwIvMhSVW54LEeMB8SilREVKYPxXu27xfKXSuim7v
         EiBlN7DyQ9s7maff7nRIyZ+HHbOb9boeN0BgPUiAoxMEElOuQjFPvejqzhiKr47vB0Oe
         eXi8M5T4ChDbOGNyvfAZmgijYz0J379wiFX2DLZWMzkemE9iJRQCGLW2jFWBIQ4fqpTU
         2CacF51Z+ZRXpPMGYZZsxrLQCjIh22zdtFFdwh21HlwLytHjp0EoW+P66OLPy7oeOumw
         eqrw==
X-Forwarded-Encrypted: i=1; AL+hErGQQvss9ud5KnKAvW0bOyiuvvJ9vLg1FcpG4vrX8bx/ATdkZ0LGrWHTVV9onps0l8wcBictthwBQFYehHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtSBqH/tdmZb+fOUQ/RQfePcVQ/Yk9M/x60kaFuX0ss3USflnf
	Vuc1h9Mw0Ckomh0dicRCScqo85FTLNZlvkU7BPFcMMKRC3W6JnLNQe8g
X-Gm-Gg: AZFdTZem/AYhch1FnPOmDRYAWbn8rI0O/Vx07G0YagkeBcOfQqo+IVcyCOeSarkpoxP
	b2521xIRRJdQSqKdKNdgUsJ9wsxlQhAvFxsoRLUvF0T+y8PikSf6C8MK9J0ylv5WkQlVbSXgg7B
	yLTlyWg4fnNufm3gfsUnOQUm22RVgl8LeSU9B2F7nvnvbUTuIR4xhNYEOIbaOGOY4nsM8F3dSeD
	BXLjFFM+yuwDu+n+tWUfAGg/Alr6c5SDb5JcOEXTZNQCubooTFF8HSd7rND3Aqy/lgBxrIyeFge
	9q5Zm50OTtYaTFfHs7x3d7hWzbc6V0Fvv0DOVe2anmB5mma3eKVP/h5TohVyWz3fffTaKo9ALFg
	5ixftym3H9iRAfT/bA/7x8/3H5eQcWxLMOX+GQ2kfmvfBs/UNHW+lp03EYVuKO2qnSRIoiuEQeo
	RHyJcg3C8/O9EdZI1s+Bbsy/a5wrPhZxZ1iPhE+SzSSA78kITDE2XkizH0pAFm6Mw0kD93yMuFz
	1mHZ8won39amhUILAR1VF7gLvH+vgukFM40+gV+9tfKxnGoJsVq8jgRZcFbmKBHPfvLHFQ3Ma6i
	pddLyawikFf01InOhUqjrqbrNx+uDq32i58DzynggbFpR248rgM=
X-Received: by 2002:a17:90b:3f8d:b0:3bb:fd77:b9ed with SMTP id 98e67ed59e1d1-3bbfd77bd97mr14312834a91.0.1798556801730;
        Tue, 29 Dec 2026 07:06:41 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:41 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Stefan Roese <sr@denx.de>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 28/29] dmaengine: altera-msgdma: use channel BH helpers
Date: Tue, 29 Dec 2026 07:04:00 -0800
Message-ID: <77a95563d3d85d8fa8e23f9a182185a74eb5c6b6.1798555165.git.allen.lkml@gmail.com>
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

Replace the device tasklet with the per-channel BH helper so completion
handling runs via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
---
 drivers/dma/altera-msgdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/altera-msgdma.c b/drivers/dma/altera-msgdma.c
index 412f4bce1d4aa..c3194291942bc 100644
--- a/drivers/dma/altera-msgdma.c
+++ b/drivers/dma/altera-msgdma.c
@@ -170,7 +170,6 @@ struct msgdma_sw_desc {
 struct msgdma_device {
 	spinlock_t lock;
 	struct device *dev;
-	struct tasklet_struct irq_tasklet;
 	struct list_head pending_list;
 	struct list_head free_list;
 	struct list_head active_list;
@@ -684,11 +683,12 @@ static int msgdma_alloc_chan_resources(struct dma_chan *dchan)
 
 /**
  * msgdma_tasklet - Schedule completion tasklet
- * @t: Pointer to the Altera sSGDMA channel structure
+ * @chan: Pointer to the Altera sSGDMA channel structure
  */
-static void msgdma_tasklet(struct tasklet_struct *t)
+static void msgdma_tasklet(struct dma_chan *chan)
 {
-	struct msgdma_device *mdev = from_tasklet(mdev, t, irq_tasklet);
+	struct msgdma_device *mdev = container_of(chan, struct msgdma_device,
+						  dmachan);
 	u32 count;
 	u32 __maybe_unused size;
 	u32 __maybe_unused status;
@@ -748,7 +748,7 @@ static irqreturn_t msgdma_irq_handler(int irq, void *data)
 		spin_unlock(&mdev->lock);
 	}
 
-	tasklet_schedule(&mdev->irq_tasklet);
+	dmaengine_schedule_bh(&mdev->dmachan);
 
 	/* Clear interrupt in mSGDMA controller */
 	iowrite32(MSGDMA_CSR_STAT_IRQ, mdev->csr + MSGDMA_CSR_STATUS);
@@ -766,7 +766,7 @@ static void msgdma_dev_remove(struct msgdma_device *mdev)
 		return;
 
 	devm_free_irq(mdev->dev, mdev->irq, mdev);
-	tasklet_kill(&mdev->irq_tasklet);
+	dmaengine_kill_bh(&mdev->dmachan);
 	list_del(&mdev->dmachan.device_node);
 }
 
@@ -847,7 +847,7 @@ static int msgdma_probe(struct platform_device *pdev)
 	if (mdev->irq < 0)
 		return -ENXIO;
 
-	tasklet_setup(&mdev->irq_tasklet, msgdma_tasklet);
+	dmaengine_init_bh(&mdev->dmachan, msgdma_tasklet);
 
 	dma_cookie_init(&mdev->dmachan);
 
-- 
2.43.0

