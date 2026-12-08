Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743366;
	b=etvE98DtXSaxp6YoU26vHTaprWbti3pzlunLAPpbIWxvBDFn3cCl8Egckho184uTuP9x
	 19TAbR50cSSb2r1MVXB0JAi3ASnJKbeAaLkR2t7r5ZJcXUSugGlIv+J/QkePKPJpyd2Ep
	 WnR0VZMUedb+XXxI4/+xmt9z+u6NUUSh2iGDAC6ZH70FfFBELOgdNfZYemDues0y9LBmw
	 SgZ/yh8PjBO531Ry5igoBns02sOKcSStNV8E5+I7hI9VAui8xkOW3UKPNKaXAP9PRq4c+
	 7tmQHElKsZ4r9wfBrmPryt7KLUs1UFb86rAzhQwL516aHPFhqRksvboshDnQqPjzX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HoJOev8uThJlvuExCK9y5u/kekwRVrzpbUEEb7Kf9WA=;
	b=PU2zxYh9famF9i8VJqDvsNvJsVNn6+hF4rMM3YFUW1yr+qyWoo9d24b/KP7Q5jWQL7Ux
	 iUWPKGZ/YiqyzK0ixdhiviD+1bSUtxKr0AeiftGhiah2qLZnqFnZQRNogUjF6ki8EWhOU
	 YLir0VvcIooyzVg0RxLo6EDN4JZxP3Sp+v5vWl+Q1fD4QmaW5x1q95bX2Idm6+TGuazH6
	 3veI5Oc8LKZZbjOMvC1gB7Us7R1rAkyBDTn3SmxzWxlp5+HCtHoPsjVc0xG/qcQzSJnZS
	 7ze78Bz2voQrIDKWzIIfq4IztLS6t26YRmTMMq5NG7kko/DphJyeGojD0YNEzwBdq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfFGBFSI;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BD960A261A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BD960A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfFGBFSI
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1339cfa3dso463593a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743365; x=1797348165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoJOev8uThJlvuExCK9y5u/kekwRVrzpbUEEb7Kf9WA=;
        b=jfFGBFSIPondp/UAQqg10q8A94si1PuRQpfc6JvN8EaYEARgDosae6u4iBWmGf8NrY
         G1NfMkX5FC1nDUbZTN/b+CDq8tOEpPP5w1PmfgjFfDeg/8eMqSsoTP5JZa2ElFpToxvU
         MgnyL4UrhnQ/GQqIUmsvsR0BgH0HOYlLgYrsaEpdOotXNJ4G5IvOb+oNzh/BnqTADwDq
         kBXo5el+2xPXlttiUCCt8NteWxLDXaCGAQdykuGke+Vpe3A6Jv6IrUI8UE2AfP1/SWzj
         JTgEsfPJlpdgWMMgcYGOH/1o79LngQGcFj1cgg3X8rwlbyBvmDqzwL9oNguYmWHtlZ/V
         ZUPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743366; x=1797348166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HoJOev8uThJlvuExCK9y5u/kekwRVrzpbUEEb7Kf9WA=;
        b=227+4fqDVIy4ZDSia/z6g03L3YU78PhRjtXaB0+KICHk9RKNWtW+au1wyh9gcOj2dp
         d4KB6KmHZ0fNeUPA/cjLbyMqO+HI/9jN/4rsYDrJVkW7elX57bD1Um4b9rAEJmYOsBjh
         lhH84nucWLEvSmDIEWKbxNQyH+kJp3uRrqSBVlWudLfYh6JCrg/XPQJ+MXUjcKy4qjVN
         HSGHETirl222e8dmicFSLc+Nhia+0XX3GyjxZpmMhoXKz3L07DJSfMXhGnHx4goDbIJK
         ++m3jYVCrPODi+l0wvhVrFZvJ4i5sAe+xQMtfQB2GuKWG5yHYTThKN0QESGNnH2pMnCf
         1KPw==
X-Forwarded-Encrypted: i=1; AL+hErHA/vp79YmNkUKZIVeAboE/9HIR3ciooHfpyBS/Xp0mAChT7lPPC7UFV7TaaAijae/gRKeG22jbR3mW0bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmEzxKHr10vpImvext1C0IBUwmhdBMjnVKHO/Vvwzs8s9ESuZZ
	wQHWushg8uVhqK+xxkuVwKiLBb/GHFA3ZliKJthFab0mcxEX9U76guMI
X-Gm-Gg: AZFdTZfubumNzbVm+UQUlXfzvsCOgDOCWcKOj7iw8ab87Z3QGtukrr9zEAhgux0Erfm
	r2OnmsNQXmVBMWxFvsypKqgDfYdFzyQMT2pMfCy5oarjJo6iyedOQvHsKwWSuuu44uWfJhe4s82
	NTkxZq7cg0t0o670XTU9l5u5mqmW340/xSyFANcT3vF02jVkehtfLVACBTb0GeCgYSLQSVyILC4
	4o1zTsA3HVWmULuEeNJ7Gt/94uq/BfXaQjPO1JKvsS4s6A31H1TZtuCd1SyDNE1+UXvjfTsolg/
	WmYVvnAK8xiidyFZ/LQZcPFdz6hGq7KLa797JsYTWN9h20Gr0O/cjCk38namkHaaQJmScXIdWxy
	2zI8kTce4NlklQSDsZt2QOeamDk/cVBMdoqKtjl7gHjjL+o1Sg646oXTQk+a4H+L6W/BpbrEwUq
	sAZ/FW7bBksyPAkaXbLcNUYamr4GbRrrt83V5kl+GmDUJ/4CVBlyl74PVKoMzogbUz/vYsvii1I
	Bwo2AajwEhFL+Asj9B/VmF+dQN9f9hxd+ePPPg6EOM9fB9iVj3g6ZoacRv/r8awmTRLiRmL05kr
	f+oDle0rBDQX/voN5x3EGDmELoLzwuc=
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12572274a91.60.1796743365192;
        Tue, 08 Dec 2026 07:22:45 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:44 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 26/30] dmaengine: plx_dma: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:43 -0800
Message-ID: <d1e4dbf9f82b3455522d8bba07c89ad23184d18c.1796741956.git.allen.lkml@gmail.com>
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

Replace the device tasklet with the per-channel BH helper so completion
callbacks run via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/plx_dma.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/plx_dma.c b/drivers/dma/plx_dma.c
index 409898e92c320..00187327e86af 100644
--- a/drivers/dma/plx_dma.c
+++ b/drivers/dma/plx_dma.c
@@ -105,7 +105,6 @@ struct plx_dma_dev {
 	struct dma_chan dma_chan;
 	struct pci_dev __rcu *pdev;
 	void __iomem *bar;
-	struct tasklet_struct desc_task;
 
 	spinlock_t ring_lock;
 	bool ring_active;
@@ -241,9 +240,10 @@ static void plx_dma_stop(struct plx_dma_dev *plxdev)
 	rcu_read_unlock();
 }
 
-static void plx_dma_desc_task(struct tasklet_struct *t)
+static void plx_dma_desc_task(struct dma_chan *chan)
 {
-	struct plx_dma_dev *plxdev = from_tasklet(plxdev, t, desc_task);
+	struct plx_dma_dev *plxdev = container_of(chan, struct plx_dma_dev,
+						  dma_chan);
 
 	plx_dma_process_desc(plxdev);
 }
@@ -366,7 +366,7 @@ static irqreturn_t plx_dma_isr(int irq, void *devid)
 		return IRQ_NONE;
 
 	if (status & PLX_REG_INTR_STATUS_DESC_DONE && plxdev->ring_active)
-		tasklet_schedule(&plxdev->desc_task);
+		dmaengine_schedule_bh(&plxdev->dma_chan);
 
 	writew(status, plxdev->bar + PLX_REG_INTR_STATUS);
 
@@ -471,7 +471,7 @@ static void plx_dma_free_chan_resources(struct dma_chan *chan)
 	if (irq > 0)
 		synchronize_irq(irq);
 
-	tasklet_kill(&plxdev->desc_task);
+	dmaengine_kill_bh(&plxdev->dma_chan);
 
 	plx_dma_abort_desc(plxdev);
 
@@ -505,7 +505,7 @@ static int plx_dma_create(struct pci_dev *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&plxdev->ring_lock);
-	tasklet_setup(&plxdev->desc_task, plx_dma_desc_task);
+	dmaengine_init_bh(&plxdev->dma_chan, plx_dma_desc_task);
 
 	RCU_INIT_POINTER(plxdev->pdev, pdev);
 	plxdev->bar = pcim_iomap_table(pdev)[0];
-- 
2.43.0

