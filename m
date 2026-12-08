Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743357;
	b=Agx7D4WWHcIHeyjF8NlVUiNoqP9NYsnB4g/qVTerTrmqzmhRaScb2DExBZ6iw8zeYkUT
	 Ab6jhiUrfB+QwE+k4U1jXCRgzXEfrWl3C0D0C8syHCMrqMZa6ydyoYK5/ejw8DAtxgI/7
	 CZMXIvGoRCUb+LPGvIEtXgRUm/m4V7Poxy1kVRtkK0gMeQPhBqvi8mUBeSwVeJvamEml9
	 PmOPXzJHyP+49rHWNV9Lc2jdF4cpZhktHnrfVlRGlnQM2sw5er4xKEwh6j/TTSQFFUntK
	 Viv7veyPmQWnFB/E1IkbHz053zLBsJ7Do0wv9arlQA30YVMDmOY106I0SqLqtMRP/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
	b=KkrUKerqeZ7j+dmOdKwjf/SRzt2zSjKqP73Sqytgjn+YugtBtS8CAwJHXAJJbG74Ytpm
	 2lqi1k7z53LUel8jddybdr96yczrvtqzPYwo/cgKyRKUOIbaclGas7EqWwA8RpVc3qRNF
	 TlE169cNK27gCmazalQ9Dr2By5diX9OrhwS4az/aT9rxB5Xg6J5+6kuEmUWDOHJ5puXCs
	 39oPwnBEv+xZ4jebARB65QB2VCwyFseIoBjfnXlF7E7fwjGeFRq/jaMqBArE4+u+k2zv4
	 Meo+u4Ab+V0oBUHg5D2Mv5TUZow6tDI58K/S6eyDOY80iMCUzZopw2J24YccA5RHPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCkUpb9X;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B68606A688
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B68606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCkUpb9X
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2989068b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743356; x=1797348156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=DCkUpb9XBOv/mShcBIcgyG7YtBce4AsUj4+7VKUJFTznbDw2HrfTYpLsdlRD5uYDcs
         Bc1tiagw6vHMsZs7BiwS3ByaBm65i+FB7PFH/YsUspp1rwg0RYYzp0236Q5jeATSv9lv
         Dt+YenYYLaYQUqt9aOfR8Jd39uThfPG6Hb6bXrDr3QuS1Q4+xtdyDUHUamYrCIaZ80ta
         oCo6uiIsL4r7/YR1TGmafFJgADCFUt7ug3LLFI/Yg96AmMR99MRhR692xe2KzEyRlZlR
         z+hNW/mw9Hyzvj+cWFtUS1/j+x0IBInEMVTh2DtcE9VPvtZPqWl9X8TqQCvrp8qDnZ9K
         YMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743356; x=1797348156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSQm9rvFhT1OluLTySHdrVgAL+gUQ+fK4Yv8RHnI3A=;
        b=cMtWzsxLaggaA/oWtVG7HPkz9OzG+csUl4bu7V4G0rbC/Ks0/YqcWWN6b5PPJ447NS
         z1fBBDPkv+cVSPVlhuJvcQgB+Uvatb1T26jjfaW5Kyxn7ZbnDhv+IVyXpHau0oQCmQMe
         UNJGtEqIshvVADpnUAt6xOR1r3FzXA1Dj1VKfoxVO1ASB/FC3tYFpXeJNdzFBqr1obUk
         Uq8c1GgAdNPkp8cMRTzbZlDasjn/K3D3QllEk3cKMcT+kXuoFgmpIJARVSuHODd2jofd
         CSiM2uKCZj1r7wCsjP7ZxlGZqGysjk+CpC+RTAkLZ5mZ716NDDZ+dFh0w6GDRHSSNZz7
         HmZQ==
X-Forwarded-Encrypted: i=1; AL+hErEgELVNHu22s/vs9zA4Rr7XtVE68XkTYpnacUm7KngflVZ2hxmAPNYEeVdjtgkiuflZK2iez7PiI8feeLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF85oPmdSo6tx3wdAE0tXHdoSB/eEbNx0zC3eUCuf+I3kWonz+U
	EJAjROxtQiA3KmiRVxl5lnMeLisvkTTHukNrxC+9qw5BpPHYJwtIPBlP
X-Gm-Gg: AZFdTZcV0vMHQDFXA6G28dorGwO3goUJDTq83fGV4d42+gv7eIWf9O1ABULhXQpqwkc
	KdVm0lla1UTVlL0EaKDOUVWT5Cr7baj3giP3bt6SX0XSDXwTXMhq8LfR6PnuzgwFlGb5beFyoOu
	SPAAffbMH0yRQpEiFg97dKz0tPuw9km2+UmpmVItw9//hcqRnNqAHVoF8qvGVaokUs6XFMlbQxt
	pyhCwgrLPIUg9fNtY6XZa1MBPxs9P2W5awKp0qNtRdvGs2KRVvHgtQWHWHn/JCVzKAMY5Om3uGA
	GqauoOTP3pOOEZFZFmZ2aEcdJgxqjHePrDIXrAMmAooyVKBUXMlVA9CsXiuakQ2M2mSzZXiRJjt
	hAAmmCcF+xKv1TFoBT7ynqB7otCJk30jEbI8V78YGii/8WKAVwqeClu/ANIwRRP1Mzjs5s9+9fg
	fSQBJCE1YhQ6q0DROkO0p2v4OLNFKHlxLi4LagAYMbAdlltmyhegjk4e3nwmkXGLTVHnPKlTYbq
	xbsObEVZrEiUSuYJmC1xEijfvg1mJjHgoRW9zUDbQo7FUhKF/PqZvq549H3yKRnwmNXOnw2S4bS
	qZ5gHLrEXVVf5pae4lYlsL6Ufz5X7dA=
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr13029281a91.39.1796743355874;
        Tue, 08 Dec 2026 07:22:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:35 -0800 (PST)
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
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 22/30] dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:39 -0800
Message-ID: <e4139d4807af2c7d81ed73794134080f6602650e.1796741956.git.allen.lkml@gmail.com>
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

