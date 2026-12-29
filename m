Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556797;
	b=f6CuJN2g/U2I3TLfWXVh2wtwJ8dtoqkAfHt08VyvRSUVNSt/9VO8ZdBjhb0+Eg6o1mWO
	 kXhXtxDxuR7K6F4m1/NhBeIt6y9xzEfCRQ3Oojk6i5ebiHG0Te9dOtLYRandnfml5842h
	 TtUkk2kjTabQTf38pS8Krq8AjtmIUj9VCBCitGh8Q10/FJSRb6mFen+QSOoY2GTHjYF+U
	 FuDQDh+/BtwxRmVlFNbGUDexJBAsa3F+f+f6GfQjrPw4i461qa2dV4jqDNhuPz4uNO4T+
	 Kqeputn+bnj+0y5+MnxrpZi8UfmXHEHyt02FDHz3DRd+5chKDwS3kPfRo8edfY+Qffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lNX1et0YEokZ60YNsTzXIbf68YEM/Ca6bDbsL/8tkRs=;
	b=H02ZrYvw4q6+ZWG5Ju212NKczYdpaRXbQN5HO+wgv86/HveZbjG1myDrVwrjyvXQKvxs
	 1DnQOdU7lYT5bwl+mmvRQqg3hUZXO1oujX4xu27Kqft2K+Y9APitnBkzHM4a88wQyHAQ/
	 BveBkFyEOQ7aVmp2BzNNp2xazkFn09JM/C2vM8YJ1tv5ULOpJ238tVVd4YR5J5D+3Kiv7
	 1hvVINlY61t8Q6oB/zjoGDmtJgniYJqJvQo9LSiugOmfVkqaD9rCBN1PeCynoLyL8TAJ+
	 h7+LkSSrsQS9TYHCKL91RfBv3b1wSJf8gHuUEUj4EAajN6cjyhvqQgFvWtd3QdROVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XalUg2hu;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1387A606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1387A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XalUg2hu
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so2893499a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556796; x=1799161596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNX1et0YEokZ60YNsTzXIbf68YEM/Ca6bDbsL/8tkRs=;
        b=XalUg2huaz8K0zcGymmm7EY1qOp5DLeRlSaSf4+BAwDloljHgCFA2pR7RX2ymaMvcg
         /+iV8/MMOkoxHL0WiifMsOYRIou16t4RO7RHEYIeM/kZ/qmiOWHB3nM3SqC17zlRGWvI
         84f1uz2ohFBdF22+4EqSyEBYIDhmf+GpOAn3Ngn970JumgC/PsQmu8aTErCBVI3Iro2X
         ilFAqHElNP1z7fxQvc09UvbsNpSbZuRLcPiLJQ1jimYlzup3Rr3+f//zOyX5hnn56wne
         FEk++ZcsKaZ13oqWyKZVw1Ek0Ixffyq/fnDiTylA8wu+68zvEFpWIv7/bOecZXMqdFSe
         uGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556796; x=1799161596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNX1et0YEokZ60YNsTzXIbf68YEM/Ca6bDbsL/8tkRs=;
        b=W1easN1iWEKzGqW/OPWjK3bjB4q29xuxCEK+I7flVnktvR45mXQ9ZVTWmjxzucefc0
         nwdZXIwv/41/gGogSt549ULThQixWP6gfRkhI4W3viC2fXp1adX1FuefEMzHHk8OiMDJ
         2AroHW74udCyXfnJnJKiWUPvrhfrnJMBXzcLK5xcppeIbRGLrOeH9s5n8Eu6dmNtsDTf
         7hmiED5BEGsTET41w/pnBQSPSKdh+p3HDOZ5yj1khBpWfg/HswoEwNoxMsn6PkAIibyn
         WxFdP403fQd0h9U/dxvx8uUoMC/YQQQpzANBKsX6sfxWn1nJbFKk4sUaeyN9Z8hGdRl+
         F4Uw==
X-Forwarded-Encrypted: i=1; AL+hErErR6UmOuzt/1f/S5r0ZwpE4f7hGA1uafNw6wWUjDZXUn+l+7767FvW30FVvZk9HYtLUCEDXcTwP3Z7wRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjkNFhPgKY6wKRIH2u3z0I47AIl+p7OXJhnfcHz6zFupTfqvGz
	v4Po75zFlz1wPyFtaISt+QSoz19N9e+2cHu9t3MEDysHkRZ8uMryGVOT
X-Gm-Gg: AZFdTZc7uOYTPEx4bdXiU/qyN5/J6s6vmRuVeCDnzaLYWUpy61FFMKEJ/HqWrYUGk8R
	8hIMhh2JdqC/f0hLola33L4+npjCZzGEXCOnMRKMsliIpjFSio6OSxeLB0iwJimRqbrJStu62Hs
	6wtfQY7zYokumFIfb1lBedzn3nbjvp1PbXjRUlkrxqPpRcZ/xnkeJEwwp7MZBkTviFXyiMYbdW5
	rzZkdNYXkP+tvQJrEUBgpGHtcCiK9vwgAdEBMmP0gj/crLvW92ICfEiKbuNHR2ZmIt+Gdvp32R/
	uc6201N/Blg5dmxWHdY4F+6Oz6bxb3GIml9CJXHKCu6CIfRF40sXEhKA4akOgn3qetcFycXcbfx
	3ukpsZ5b0lqCeDJf338H1YgM6jktNkPyfaT174WwVoE9p6fqi3dYIrVVag1f3jRIaWgRG34XWMr
	EeAVzVwiKmSljiC82jbMXNYhIqJxvYyfi/2KuYCNMkFaSDl79eufKTYxZQaWubWrdYQpC6FHv7q
	NqSbzGM/RUTPAf04X4UWo2NE9cUVcvgLJFGC3Vg3Ud6Xrdt0Lho4B5jLzv69eQ87yK5UCAZg5Gs
	iMFVyiSidokKQ0aNxWI91kXrdglfriqUi0ZtIxgaOb33Ji+QLkM=
X-Received: by 2002:a17:90b:3c0f:b0:3b5:81bd:3050 with SMTP id 98e67ed59e1d1-3bbbb8db112mr15843486a91.47.1798556796443;
        Tue, 29 Dec 2026 07:06:36 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:36 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 26/29] dmaengine: plx_dma: use channel BH helpers
Date: Tue, 29 Dec 2026 07:03:58 -0800
Message-ID: <46c3d3b646a4cc3e36d9614287d1842ccdb4ddb1.1798555165.git.allen.lkml@gmail.com>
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
callbacks run via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/plx_dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/plx_dma.c b/drivers/dma/plx_dma.c
index 09dc44dc8f61a..138e6ec2aaed4 100644
--- a/drivers/dma/plx_dma.c
+++ b/drivers/dma/plx_dma.c
@@ -106,7 +106,6 @@ struct plx_dma_dev {
 	struct pci_dev __rcu *pdev;
 	int irq;
 	void __iomem *bar;
-	struct tasklet_struct desc_task;
 
 	/* serializes descriptor completion and callback invocation */
 	spinlock_t complete_lock;
@@ -271,9 +270,9 @@ static void plx_dma_stop(struct plx_dma_dev *plxdev)
 	rcu_read_unlock();
 }
 
-static void plx_dma_desc_task(struct tasklet_struct *t)
+static void plx_dma_desc_task(struct dma_chan *chan)
 {
-	struct plx_dma_dev *plxdev = from_tasklet(plxdev, t, desc_task);
+	struct plx_dma_dev *plxdev = chan_to_plx_dma_dev(chan);
 
 	plx_dma_process_desc(plxdev);
 }
@@ -404,7 +403,7 @@ static irqreturn_t plx_dma_isr(int irq, void *devid)
 		return IRQ_NONE;
 
 	if (status & PLX_REG_INTR_STATUS_DESC_DONE && plxdev->ring_active)
-		tasklet_schedule(&plxdev->desc_task);
+		dmaengine_schedule_bh(&plxdev->dma_chan);
 
 	writew(status, plxdev->bar + PLX_REG_INTR_STATUS);
 
@@ -516,7 +515,7 @@ static void plx_dma_free_chan_resources(struct dma_chan *chan)
 	if (irq > 0)
 		synchronize_irq(irq);
 
-	tasklet_kill(&plxdev->desc_task);
+	dmaengine_kill_bh(&plxdev->dma_chan);
 
 	plx_dma_abort_desc(plxdev);
 
@@ -548,7 +547,7 @@ static int plx_dma_create(struct pci_dev *pdev)
 
 	spin_lock_init(&plxdev->complete_lock);
 	spin_lock_init(&plxdev->ring_lock);
-	tasklet_setup(&plxdev->desc_task, plx_dma_desc_task);
+	dmaengine_init_bh(&plxdev->dma_chan, plx_dma_desc_task);
 
 	RCU_INIT_POINTER(plxdev->pdev, pdev);
 	plxdev->bar = pcim_iomap_table(pdev)[0];
-- 
2.43.0

