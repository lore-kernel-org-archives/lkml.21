Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556773;
	b=Ec6mbDpnLWgCARtXsKQqqaN2bbLW9+csWK6iBzk7rVPMMSYErTIjWq6NaFAsthPmeEiG
	 l0Jrlq8zrmKGvcjltZbHs0aNiHFhQdVQ0NigFD99kiJRS0t1GSBOU7Gkanu/C2u971eLh
	 CcHO6wuAyh//r7PcWTV4ypwrIKUFFS62qzIN49yT+ZPZYFa+FG5XVGNCah7p9THA4+Kyi
	 LKp0jQs27QyuVjlwIPy4lsbspKjjZ3Lg7YGRIFjeDFSHyUQUW7BSVMq7BBwVaNuP0rPGU
	 1xVcKB65xgq/mcvj22fIbJuUoIql4Hu5BZCLGXHf10aX2jSpliMzJUxX7s+DV0Nb2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=izts/UaFe4y4Q/naeuySY7cLwjo7DkLZK/BRaTDD2oA=;
	b=Ah2c1vh0CiqG2/wmzFhDf/86wap80Qdqfr+ESFRtp53EGjDDK5bweaj0QJLhgKyVKoHC
	 NLyr/5YG1HU8TynhYXqL2kylFIvz51VCn3AXZpZk9nScJDtuyGjxfVp5XxLMTv3gKHZ68
	 GIKvrEPyKWBpN9nSUjRJ188rG98GrCJGRtc8Ac6nJ1LkRFO7XjC0EWBQGXfjL1kcC2yiy
	 SfwwAERxFOwKqMPbIvggBIyxK63EhE7LNkgyh5xpPZXhAyZKXBNLF+54qQCz8iBKBqfL9
	 mnrw1tOav1y3idp3BGUPcdLjijf2WSoZcExW3jtw5yFT91OqJmoiPVZccpokWJw7IKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D4hs/5Bb";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0D0606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4hs/5Bb
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso3074502a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556772; x=1799161572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=izts/UaFe4y4Q/naeuySY7cLwjo7DkLZK/BRaTDD2oA=;
        b=D4hs/5BbOcL9jgrU2nNkhLrAQ+kBzUEqoqBbKzo9G9nKBPBl0BHATJfTVGUWNBlfKV
         sG5/XZlLWa9XKygD0xrqxlFmuTd4TNI9U53G3/Cqmq2ESThNgPGnjT4yCkc9+NpheOdS
         foT6TGqFDYQgawumGrCpE1cxoStCNq/Dm7SZgP7kWU9sZPwPqwXvD1R2wEEmZmIhxq2z
         5Spguhf1XaKIQpBj5qdUmkwnaISmCYg24hCCnrX8jSZ46nuebzhd4460KYHGbFiXwPdh
         H5yKZWHUTcVCP+IScrXBvKaOlkVFi9mwdHjGWVNzqS9rfz2NmGPfbK4V9OsjGssEoHjD
         eQMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556772; x=1799161572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=izts/UaFe4y4Q/naeuySY7cLwjo7DkLZK/BRaTDD2oA=;
        b=EeHerBFV7jr0HHgt+aht2nKdgxiPfXmgnXd7bGYcMW6UpLdg2VqQ6JGFKIL8o4/db/
         oZvXFrdSDuUx8wDnD+ZbHPHC7CcMnI345yIo2rteLpl+fnTlmD7jUuwtsxiSTuosiS2c
         IMZsEYBveInj48FZIdcb9Tog4JJn7GI+5sn6cyEJmpOstuTTbDzhNZU+pFAhlvKGg/Zt
         HmbF7Jgu3dUfoF9KGJ4YOkpfmbJC1hJZi8NtIwFqZ5LgFg/gW+AHB5VUK0k8EGpURMS9
         DwQMB4vfhqxcVwzLGN7itosTu9UJkqWherHwPAHI6olbE28GQ3b2Uz81M+fDonu1/Rr5
         AcDA==
X-Forwarded-Encrypted: i=1; AL+hErGHhJcpLh8LRR+dmXhXlvYZThrA+ZwqF4zFJc+8CXtuHK2A+sWIuSiihKW5eQZzFmR2gFpJWw6O6DLChQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr5QX9vyJeiMElzzKGf9q39Q7cJPEW8exrOVdh4ZyvvC9nHb7v
	A7cnvyCEUExbFLlzDHh8lTL+gph6ACjiDKXA5J1qdjPOleGzYvr4gJSj
X-Gm-Gg: AZFdTZciWTHzB/imG8W5+jZjBbGDxBHARhMuNh3F4+uAWSN9tpWAqOaAd4cZw+bBcmf
	DhJLJu2GpITJ7VOBf2H27lS0YwMM0oX8PMaD0p4i7raLWAlveW2iMpZmnS+7W5uJVM1RzCTmcYI
	rfJp3zNZa8tcCtXnKNnXxTkHXSgZYGSaB3/D6ltE4OEB9mWO8g+ZOPunT7qg9Y+6TmdKX2heWBq
	c6SbvxSDT2CPR120cOeyhXAZQyWekoZaBFmc54oHlKon8AaV/M7gimRgkPu6r6jrljIftW1Kg3Z
	ykHUqapXMjfpsEGTKhWLVJjIk+ZIBq2GpGZs6yOiPhxHU5yRcA6Xb5BuVT/L3QGI8JRItjX5cd0
	E0Q4tMm7CP6c9HYDWhvdR1ZP1qBf5zsPpPJqqGrgY/TkmPEjEL3DdlV26B5cBWIF63MDTTebigv
	Ds85kEp8Ec5kIuZGns7ebMtV5c3GtEYUy4hQr0QxRP8NcmluMYAlhOrhbXClbvxMGzyoiFus/No
	4URLmcBjfhkvVBEk6YLTwh0ozdQ22XvZXtcALGbI61NwMCljFTQjLlawTFAnxZIhXmtHa0YrTSS
	h/Cc9fCFuECrP6bdycnp6QY1v1N0NqMTp2MtLNIrTySe3xV9lxA=
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr17081014a91.49.1798556772028;
        Tue, 29 Dec 2026 07:06:12 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:11 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Peng Fan <peng.fan@nxp.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH v6 17/29] dmaengine: ppc4xx: replace irq tasklet with dmaengine BH
Date: Tue, 29 Dec 2026 07:03:49 -0800
Message-ID: <25f70b700cad483599bc24ad27484e26dfb67c1f.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/ppc4xx/adma.c | 14 +++++++-------
 drivers/dma/ppc4xx/adma.h |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
index 08eb95003a22c..262c55cf38bd9 100644
--- a/drivers/dma/ppc4xx/adma.c
+++ b/drivers/dma/ppc4xx/adma.c
@@ -1652,9 +1652,9 @@ static void __ppc440spe_adma_slot_cleanup(struct ppc440spe_adma_chan *chan)
 /**
  * ppc440spe_adma_tasklet - clean up watch-dog initiator
  */
-static void ppc440spe_adma_tasklet(struct tasklet_struct *t)
+static void ppc440spe_adma_tasklet(struct dma_chan *c)
 {
-	struct ppc440spe_adma_chan *chan = from_tasklet(chan, t, irq_tasklet);
+	struct ppc440spe_adma_chan *chan = to_ppc440spe_adma_chan(c);
 
 	spin_lock_nested(&chan->lock, SINGLE_DEPTH_NESTING);
 	__ppc440spe_adma_slot_cleanup(chan);
@@ -1748,7 +1748,7 @@ static struct ppc440spe_adma_desc_slot *ppc440spe_adma_alloc_slots(
 		goto retry;
 
 	/* try to free some slots if the allocation fails */
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return NULL;
 }
 
@@ -3583,7 +3583,7 @@ static irqreturn_t ppc440spe_adma_eot_handler(int irq, void *data)
 	dev_dbg(chan->device->common.dev,
 		"ppc440spe adma%d: %s\n", chan->device->id, __func__);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	ppc440spe_adma_device_clear_eot_status(chan);
 
 	return IRQ_HANDLED;
@@ -3600,7 +3600,7 @@ static irqreturn_t ppc440spe_adma_err_handler(int irq, void *data)
 	dev_dbg(chan->device->common.dev,
 		"ppc440spe adma%d: %s\n", chan->device->id, __func__);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	ppc440spe_adma_device_clear_eot_status(chan);
 
 	return IRQ_HANDLED;
@@ -4125,7 +4125,7 @@ static int ppc440spe_adma_probe(struct platform_device *ofdev)
 	chan->common.device = &adev->common;
 	dma_cookie_init(&chan->common);
 	list_add_tail(&chan->common.device_node, &adev->common.channels);
-	tasklet_setup(&chan->irq_tasklet, ppc440spe_adma_tasklet);
+	dmaengine_init_bh(&chan->common, ppc440spe_adma_tasklet);
 
 	/* allocate and map helper pages for async validation or
 	 * async_mult/async_sum_product operations on DMA0/1.
@@ -4235,7 +4235,7 @@ static void ppc440spe_adma_remove(struct platform_device *ofdev)
 				 device_node) {
 		ppc440spe_chan = to_ppc440spe_adma_chan(chan);
 		ppc440spe_adma_release_irqs(adev, ppc440spe_chan);
-		tasklet_kill(&ppc440spe_chan->irq_tasklet);
+		dmaengine_kill_bh(&ppc440spe_chan->common);
 		if (adev->id != PPC440SPE_XOR_ID) {
 			dma_unmap_page(&ofdev->dev, ppc440spe_chan->pdest,
 					PAGE_SIZE, DMA_BIDIRECTIONAL);
diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
index 2730f25ce0703..d1fc160f7b86a 100644
--- a/drivers/dma/ppc4xx/adma.h
+++ b/drivers/dma/ppc4xx/adma.h
@@ -81,7 +81,6 @@ struct ppc440spe_adma_device {
  * @pending: allows batching of hardware operations
  * @slots_allocated: records the actual size of the descriptor slot pool
  * @hw_chain_inited: h/w descriptor chain initialization flag
- * @irq_tasklet: bottom half where ppc440spe_adma_slot_cleanup runs
  * @needs_unmap: if buffers should not be unmapped upon final processing
  * @pdest_page: P destination page for async validate operation
  * @qdest_page: Q destination page for async validate operation
@@ -98,7 +97,6 @@ struct ppc440spe_adma_chan {
 	int pending;
 	int slots_allocated;
 	int hw_chain_inited;
-	struct tasklet_struct irq_tasklet;
 	u8 needs_unmap;
 	struct page *pdest_page;
 	struct page *qdest_page;
-- 
2.43.0

