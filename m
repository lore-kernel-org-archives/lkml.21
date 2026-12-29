Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556788;
	b=hct/8KIYa4XPpGPgdyTRZ0EbFVDRVh4mvs1sBwRx1izUiORE5WVEdral36AkVxuLuMZz
	 cgN7KDE6WcSXxf+WL8oWxkec111xGzbt5U/15Zfdnsq7CfslUIJ6fCUc4qwwQKYt/tcFr
	 w+elSh9zylQBi3OxpdmfyzBFTItLMKK5qmwIaku661ZquCQ70GkJjub6DBmXd/qJoXB6G
	 lENfjltQ1hxuhMtTm/f4ra01E0lwMAULmkdIQImn7zqdvJxAC3FzLfA8E7WL4mem9jqYm
	 kQQTxvrxx/tjAtPBfcEZWeknPD7GcU2JIpAzV/gSIS6xqYor3LDAf9r7eKxBDy6WlIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
	b=S7WGG7khecqDqJ6FExUKY2L+5w2wE4+NKfcNSQkD9JV8YyqFS+6pcGe+vEvkCKd992C2
	 yyLLSF5bXmaixnT/dCpTaj3olkxzkbCEl50ev1CxidodKt221B5ZO6pDVRi5hlR42ZBrn
	 C/Du5z6kAjX8srAPgyjSc9o4DKPxBEheRtyGm7KfzteRshYDV+AiXPMlPrATLpcDgVolR
	 f9ZHTzzLL1IrTKwz4gUEBCnxIMmQaFwVfYyhQAXiQOQSOrfJQsJhNHG03FphvaU2v+/+e
	 car2BlYBWucjPLZfGTKrjjdengB7wSVc0XyW9PuDTWrmLOgnpiz2vsS5Ad/ejAHGh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIBfiIum;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFD2606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFD2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIBfiIum
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f717c964faso50416875ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556787; x=1799161587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=sIBfiIummM2ffpffZ3F8uxL7+JyBVIFDtUc0EFYpU1aVLFtliJyYMl1PolGKFpNaK8
         bmqUs9w6RjWN3ifjkCOXueqWRd6twPO7Uvix7xiPaPFlLxH7hZGBfb/yEq8pn6pgAHLK
         t/AawdSJKayg87PYSIIyWL9aNMZ+2HG1uXVmLKmN+/MxrIp5ecBDOaqL1w+iYt/Ts/6C
         GxeIMMHXZIVf5ECn4YM0/MMJl7FW/AY9LTZyNa7fEaAI4OADKKflUJyTD9wB75Kub31W
         HOcag//ztW6c2WjeFAToT3KU551oX8MNDnmio8TARN/Ybdc4aPHvEsrSaqUh+XvPDGpH
         5uwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556787; x=1799161587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=KixiXY0Qct4Bo9y/3wYZIpiHxYEMZIPvoNQCHuGIUBWMJT3tLIQQZcCpmil7aeGkzO
         buFnfwJLs+kEaCpx0bdWkqn/9nrZVq9Ff/Toe01wViwET297LtrkRJmdCls4a8kHpWmo
         JVlInptaQ/ilcZkni6eRZYRkiJaNELnpXOoAHfJukdpWK6nLg/De4p548RHzqUAVlTyM
         2M+il18bhIjT42Qyw9+d+AKo2ykj8C4Hb9NRlOfFO+ZIFxhMosRwHVNnYhVdRRzPSw1J
         SnS/Dqsq0ozZY4WJG3tzChc9Ov93cwDjp5gLci3UGrsfMnAfjpBZzKuKSmVRsXukjFRJ
         rK5g==
X-Forwarded-Encrypted: i=1; AL+hErFoQ3sNRYTgijgDUFdVFclp5OWT3exFeAmwSTLNSHgJXORtMIiGk+rVf/bGNol3e5OqNEQhuz8txqj5Ez8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN6nCWNW+HcPx/mz5MXY8nj4evi7E0jHkkCfku+hBWR29gNwr2
	9RRx+TcfPDlxMDiO5MPAY27aKry3FdyHb/0fF17ExFfPu95VmqpOnhy0
X-Gm-Gg: AZFdTZdbElTnALAFLkaFzraF/TW8MpVrU1r0Pfv/Dx3/tx71EcmF4r9Ovw7xPvip/2v
	i00Ze+Hd4DX2Zi7tfoJ+vTTmKFiI0C4/rUrEA+vxgCHQjpNlXgAK/lrpbqPZ8JqD60AtR1TKe15
	EOf4K8jSX/4q590T6v9I1oLwcKx0C1ZPoSWl1Oid/kCddwO13Nk1ImYyAfbuAOjADtJWxYnHdNA
	u/ceHfUXkB0zn0xgt4aPU36B7yAXkkdgjiHq7V4aL9idxgq3XLUojCC1tajJZDQP7Le3B+PBZ28
	psSmEOpxVooFjqq9x7IQ3KXy+X7QvLX5/4EQQiuLlDK5oM5a+BQG7clFzguqDHX5YimldLtAy0z
	7qVxpmrZyfJngSH+4A7lJUt8WFuPrBP8z/21gw180bnlLBFPNlizGXc0sJZCQiWG5zv88IrZXPK
	5inPutojdugzBbD8uRpyF4RJ6RuPAlSOt/iiZGqmfCGdu8aq5q4YbGXpYEpTrKSoepoy2lhwCqR
	bCFQQiWcyVJGNKcoKEv69iJx6/TBbw+6bKHkBm2ZDVRmpSzdEiaVSipkP3gFDjROSOD9WoPgYY2
	dRTK5QkzlTh4C2JkkejbdrI2u+XztQIzcBsSaM1cdb2bTaoGQHE=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr13496826a91.59.1798556786784;
        Tue, 29 Dec 2026 07:06:26 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:26 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Golla Nagendra <nagendra.golla@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 22/29] dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:54 -0800
Message-ID: <855ec52ed8add146264594a849a34dff74b2b7d7.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/xilinx/zynqmp_dma.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f9725..64ccab1cc0ee6 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -205,7 +205,6 @@ struct zynqmp_dma_desc_sw {
  * @dev: The dma device
  * @irq: Linux IRQ number, or -1 when not registered
  * @is_dmacoherent: Tells whether dma operations are coherent or not
- * @tasklet: Cleanup work after irq
  * @idle: Channel status
  * @desc_size: Size of the low level descriptor
  * @err: Channel has errors
@@ -230,7 +229,6 @@ struct zynqmp_dma_chan {
 	struct device *dev;
 	int irq;
 	bool is_dmacoherent;
-	struct tasklet_struct tasklet;
 	bool idle;
 	size_t desc_size;
 	bool err;
@@ -743,7 +741,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 	writel(isr, chan->regs + ZYNQMP_DMA_ISR);
 	if (status & ZYNQMP_DMA_INT_DONE) {
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->common);
 		ret = IRQ_HANDLED;
 	}
 
@@ -752,7 +750,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 	if (status & ZYNQMP_DMA_INT_ERR) {
 		chan->err = true;
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->common);
 		dev_err(chan->dev, "Channel %p has errors\n", chan);
 		ret = IRQ_HANDLED;
 	}
@@ -768,11 +766,12 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, void *data)
 
 /**
  * zynqmp_dma_do_tasklet - Schedule completion tasklet
- * @t: Pointer to the ZynqMP DMA channel structure
+ * @c: Pointer to the ZynqMP DMA channel structure
  */
-static void zynqmp_dma_do_tasklet(struct tasklet_struct *t)
+static void zynqmp_dma_do_tasklet(struct dma_chan *c)
 {
-	struct zynqmp_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct zynqmp_dma_chan *chan = container_of(c,
+			struct zynqmp_dma_chan, common);
 	u32 count;
 	unsigned long irqflags;
 
@@ -823,7 +822,7 @@ static void zynqmp_dma_synchronize(struct dma_chan *dchan)
 {
 	struct zynqmp_dma_chan *chan = to_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -899,7 +898,7 @@ static void zynqmp_dma_chan_remove(struct zynqmp_dma_chan *chan)
 
 	if (chan->irq >= 0)
 		devm_free_irq(chan->zdev->dev, chan->irq, chan);
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	if (!list_empty(&chan->common.device_node))
 		list_del(&chan->common.device_node);
 }
@@ -951,7 +950,7 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 
 	chan->is_dmacoherent = of_dma_is_coherent(node);
 	zdev->chan = chan;
-	tasklet_setup(&chan->tasklet, zynqmp_dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, zynqmp_dma_do_tasklet);
 	spin_lock_init(&chan->lock);
 	INIT_LIST_HEAD(&chan->active_list);
 	INIT_LIST_HEAD(&chan->pending_list);
-- 
2.43.0

