Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743311;
	b=BhPaLc2eG7AyxttuNctbCrIgdAQomcxDsdjR/bdxsLTOZufTw9jxdHUwujzziDHwBJBt
	 WxhaKMFa5iA79wwOVCrM4kA/Gom3N8vDueUrpKlIl/DyFh55FeDk+YUWG26Ut308lFd6W
	 AFCxCX/5lAmeCvhf4WvLwHa28zAxMYxl1RVmgE+g7bCRR1dZFQHgbmFbv5d4tqWetmZrg
	 ZwW3C/aiaz9044I9oT6HZa2vtDK757+HvPY0c0EBwwteXagaHEWlF7hSXvrwL97DZPrVM
	 4GtybVeWhxP0pUgk+/NK064a6g9/w52bQodaB6OitJBwFMqNv54khtDDt1AShKcjsvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
	b=ixC0QKQI0O+Ccl0dYVKJvjc4O8HZ39hmszDLrvbZ5N+F7HQ5JTq7NvqQJ+2xe/Ye+CNB
	 eqGhfoCMh3CNbk+gZKrhzJMuO1x/QVLWml8kAGld8llmCnmqP3TQfeNb0IYYPxPJH++gh
	 FwLdlvgJxLJ+pKJXUudfGWNRfZhxGHtWeNqUOAJRD7WCe+raYfAd3ZVqZSmf66vyoctPd
	 DpALsqKMMXu+HIWKb9UHFKQfHbmquwFxeBG8AjG0F9WZUG7zHzFMelNdKTG3I79aYIyPN
	 L+qZgqQx9b77vGJTi3UZur3wjCp+AaGxNSC/4iHTUBvKShBc5JVzBiEHWvthqTqCmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNbcH8us;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45171606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45171606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNbcH8us
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2654421a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743310; x=1797348110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=LNbcH8usP+vzDG0b4gyh9Nw7giEMYo47ncy71UDOyBR8GM3D34yLHBqmTHRmOq65tX
         5ANM4q8Y8vmXV1a18Q+kDv1MaeOPFGJYn1pX4ldNsyvu5eTJuXGPPjCnyq03ohxbiepc
         TuRX6C8o8xOPtrJ6A7CNk1Ddk4iQIWkvvIdcM7Gp8aN32hcjHdBYvSNgSvVDSvQBOW/X
         vsGfx0Ww2AsndtNFdTRz5KjGOHn0ie/qfIeS6FO+gJPFaiYRxZFMw1k8+jC730DJcYuy
         Nig3JIiZkxyecmdYhNigaE+6C6Do/rzX6PqPn3MUFAkBS7pW0XXhbR7Sxv6/8dMAMum3
         pv1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743310; x=1797348110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=pZQn7LI+N3wjz7DuByd+mINiKSwqUdZHYnJuRho1jYB5vdnd4pKP1uiqXLIclal/aQ
         oV36pVtobrMci1syJmDciRoeqZDTMWxyRCvB/s/IUyh0yl+B9xeZAIybkZWZTAG5a/hS
         KdcWxTgNipTrOrDIhSuyp/SK8Frd9uokVzRQaZcdzjj1CQGTH1FQhuHdhCL8SDbr9/OQ
         ubx7D5lPhamBu+DV7YQUOAfH4mOByBpmF3xOCE2RjJv16lsqnUaLDgNLhgb+J6X+tcLi
         g6nx5lhaCWORA/VqWnY38F/tJ77a4M9Zzn6IP5ObrxEgO2iVCl12Zwhc24hcRxxgJBlS
         tzcA==
X-Forwarded-Encrypted: i=1; AL+hErEhYMO+9IjqO/zidzsb8B+DVxUsNr12j7JmaNPJNXxN/RuIgUcqgXVgWUhoGKjt1URVwigX1op8KATBhJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEypgI3UuHcOhiQc8KkIl223x86eQeO5W60j6d0+nhGBtHHEDmg
	LLpw66sxVsEUxlnGdzuU8Om/2M61VOcUp6GSwKB8GMZQmsB/JngOG+hp
X-Gm-Gg: AZFdTZcXs4iR1Wx4/9hs+ioJd17Glv+QkM8uwAo/pvrjOX8jd2B6LFTHCgCF1KrIlPC
	Dv4lDFWEFcd63N0cYJhWnZhGWPEpTvUvL849alvIG0ozXY5hWx4jK8JjYoBjwBpi1j9/WjIKzEE
	dkrlZboUjvbzFdbActd47g+RpS0251hGSZnvGrP7cDVC92pJaj2Vf/Hg9wpAvl3LQSqI/N0BoRw
	xy7lYIC5LWflTV0pNAyU6osRFhlOAWb/lf90bqyStIG3abelwOVAxmygRl1Cf/DD4W3qM81pXGx
	12DVdqoFmX1fspl4OEFy+s0LRJ0GXcVH0tKzKXzy/PDm691M9Yjd/JNM1R507fXmbGT3vXKKGnw
	+w3nBXrJdT5ImbIfCRbVMcHQ6gducYrn+yscJR2toCX8dNzvmO6QYPDXQHqIZcFXSQJsXF41XrE
	+GE3L6UBmJW2OZIAyt3b+hvMI6TpNskFW9mJ21rF3fXKhL+Aut82eqtgbsYNhFBZJMM1MAg0mDk
	4h5fPVFQDz3AXd8M4Zfd5RgBrJ9UKh29eDK7rQA7g74kdceKqvHixJDfCWyPaGweYByNTnoXOql
	Zw+IBHQTZ9c+UqOaMFBMfN/UjXz/3/5SGQP/BfNVIj88p/VIWWcomA==
X-Received: by 2002:a17:90b:28cb:b0:3b5:f366:ad72 with SMTP id 98e67ed59e1d1-3b5f366c518mr10832825a91.6.1796743309548;
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 09/30] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:26 -0800
Message-ID: <763838c7a347989abac3c47358b5ec3050d470c5.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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
 drivers/dma/imx-dma.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..308fe407fe161 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -145,7 +145,6 @@ struct imxdma_channel {
 	struct imxdma_engine		*imxdma;
 	unsigned int			channel;
 
-	struct tasklet_struct		dma_tasklet;
 	struct list_head		ld_free;
 	struct list_head		ld_queue;
 	struct list_head		ld_active;
@@ -344,8 +343,8 @@ static void imxdma_watchdog(struct timer_list *t)
 
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(channel));
 
-	/* Tasklet watchdog error handler */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* BH watchdog error handler */
+	dmaengine_schedule_bh(&imxdmac->chan);
 	dev_dbg(imxdma->dev, "channel %d: watchdog timeout!\n",
 		imxdmac->channel);
 }
@@ -390,8 +389,8 @@ static irqreturn_t imxdma_err_handler(int irq, void *dev_id)
 			imx_dmav1_writel(imxdma, 1 << i, DMA_DBOSR);
 			errcode |= IMX_DMA_ERR_BUFFER;
 		}
-		/* Tasklet error handler */
-		tasklet_schedule(&imxdma->channel[i].dma_tasklet);
+		/* BH error handler */
+		dmaengine_schedule_bh(&imxdma->channel[i].chan);
 
 		dev_warn(imxdma->dev,
 			 "DMA timeout on channel %d -%s%s%s%s\n", i,
@@ -448,8 +447,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 			imx_dmav1_writel(imxdma, tmp, DMA_CCR(chno));
 
 			if (imxdma_chan_is_doing_cyclic(imxdmac))
-				/* Tasklet progression */
-				tasklet_schedule(&imxdmac->dma_tasklet);
+				/* BH progression */
+				dmaengine_schedule_bh(&imxdmac->chan);
 
 			return;
 		}
@@ -462,8 +461,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 
 out:
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(chno));
-	/* Tasklet irq */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* Schedule the IRQ BH */
+	dmaengine_schedule_bh(&imxdmac->chan);
 }
 
 static irqreturn_t dma_irq_handler(int irq, void *dev_id)
@@ -592,9 +591,10 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = container_of(chan, struct imxdma_channel,
+						      chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1142,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1211,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0

