Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556741;
	b=WsXJQeam+LntbMM8ev656VhhzEyOSjSC0M2DH7sOSE6pgAu19uFEcwhvLK4gRByU8CQu
	 EBGKBesNn10djqAafxNCyi09mdjL8ADka/5tXQ4LFJF1tW1bjCUAs9anjbhgE708E1Tmz
	 SZOZR33+cvu0V/mBJOLsvrLwVf7jLDVarpm2RqSJyT69HHI39UCj2Dpc4rbDU9iOlBvbc
	 UdzSx+/zDc2INLv4iTYGKQP7M7u2wtv0Z/+xoCmI1nSaUoFx/ldQodoK3TAcVl5zGjz0o
	 rYITS7XMwNdUjMw5FPOBaxycL1RchACfvr6H84yFTx9a5m/JGafpyQuqqp3ycfopx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
	b=rj2CRj/cs5K2DZN7kuzm809iA0K2a8KzA3PPlivrPzP5bS4KxVsfEQ0uOit9p0gHKDol
	 QnaRnFovISAPZ/yMuUfYt0F9HPeXn1YfCjJ6+PgCaXUKbUw3PGsnjZ1HxupnowFvm9W/x
	 8qwjrlLpJ2BKDWMgWeCVVPz9WPHp5z5qpGKmC5Cfj/YV5F0LYA+hpdZnEFh18GDzQIQAr
	 RsCuffYBUjchqReA8ygE8PQxa8qa49d/MToHswIxr4ZyHIKebdAnrV3iU0RldzkXjp3Mb
	 tnqN64us2TIDapTMTD3vGT6x78byEBo3cRug2IKT/yUWuMPJSSnvZwSsmXHkOBi38FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qatWPM6T;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53311606A689
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53311606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qatWPM6T
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e647b688a3so3429474b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556741; x=1799161541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=qatWPM6TDtpnGWbLrYKg7IB5FyN20J1BSS+l/OqKFo0QZevp2v7Gf/mi6w/f7T32Ak
         h61O/AKEGNJbVRWWzuTzvFs7HYuDxujuBjDtOJSret0QJ2nvZvMuXmL8N8W7yJB1e7ku
         xLRDaL9ltqGm1nIbSt8YqHz6Dzj1h4VxCYMPBfc/sfOKpGoPXbNrrDpIPGmrRdeOa1Va
         7/EqeCW2mplUZOcuYIs5pek1maI/D32K/v873J1zBr22bSYQxcz4KjlXAxRQdqG6cR/j
         nOaMRhC773DRE2hsMs7kFTyv0UnnJO2nVyj+MvIEIdJL/cPrUQtOoJv9Kwtq8rJ5hjm2
         x3/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556741; x=1799161541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=boNMdE8ORvnd/Enj261vmuOSfC3hm72QXgkkWDxZUnr5s4+WC/Wm/GHkb4jCdWtH7J
         EOj0AtWHfPZuQ+snu9LO/Z61Sdqgbz07CLdU5YoW7xvjuEUc9fFucRxPxN6ldUd8eok4
         KCCKbWEq4nO/u7uK5bdzipqTzt4Mo/xVERS0EuRwXLY+VQdF0qm78QwjVDT1YUya+2k0
         f7jF54nW36oOdNhNpQ+Orwf79Fd2aiqC/FGVWULWW6dUFUjj4AR98I0VTktITGJgT0XL
         BawPKO72Bs6ZMkhi5qWqu6Nkd2IM4vwz84ZtSuLnhvs2UxytXgK1G3AIO6NDLn14+uRJ
         pmfg==
X-Forwarded-Encrypted: i=1; AL+hErG8s/U32znMZI/EeO2iWTZfsM7VmIFQ1aFDqaGPH1a9sioW2G4jLgf1iJt9hDEyONWdG51+lXUaHDOSeb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlIB/l9QPWBEP5C/Qfu10KlHFgOOLumslcTJzm2vNbQZUcve3c
	nuGWcucfPRu/HE6+IGp3mI4YJpLn/jUaU80s01mBXxiL/z8DuhMvW2FU
X-Gm-Gg: AZFdTZc+YKWR2pfmBeaagjSX4pTajWj0yU1hKblXyeW4WqIhvOKQ0W9Ad8QKt9YECpw
	ErRoP60x4iPlzy19m0+rhgJZMjQXUf/lgWPLhAsL/FsHPhGvnX07ay6lLbE5gOyK9keqCD/xVn+
	l26NdLHiSDBbEx86QZ72OLelN766eBAJ3xSX9Fc4Im40RnGV9DdLVZORFU6OQiy5Ocs5Za0/rQl
	qveW9/X/L2r32PRMP0lxjtdnayiV/TXSGQb9vi9Gfne3n9Ucp07l4hyOgBtkzuE+11KNJMZWtcQ
	T+iPvf5JxdIvnDxHuiWDruyXfWEv6MtTC70JGUvScaGpeBsKrRant2CngM9+WGD5Y+wytIPwRRQ
	//tfu6GGOSzorjHB8lamEPyMljJPHwrynMcRf9D6fL+y0oKbvzB+7ubXYTAQilUGy9fNZZDMj13
	S1T8Weq7MtjdnCnP6Ww9b0utALhBL7iH+Z/SGMizpD+Z0xZ8TF0cpB7M1t276HPJsKEgqtxcZZV
	uP+N0wB7OQihc/1ezR8MefGxqlsaq4W/W+Lqq9W7KUf6RAI4kxqx+s6KcMbQv00EIyijtu4reFP
	Lms0PrFh+2GpFG/aIs3bi8iyjIUNWiN5mr62X+6XsE4PGg15Sf8=
X-Received: by 2002:a17:90b:4d8c:b0:3bc:d548:6ba7 with SMTP id 98e67ed59e1d1-3bcd5488633mr572935a91.27.1798556740602;
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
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
Subject: [PATCH v6 09/29] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:41 -0800
Message-ID: <5269d4f5a46092019c861182f38b3a101f6a5e5b.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/imx-dma.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..6b40a88299548 100644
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
@@ -592,9 +591,9 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = to_imxdma_chan(chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1141,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1210,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0

