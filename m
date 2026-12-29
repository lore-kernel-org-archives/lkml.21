Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556790;
	b=1VNnofzZE8NFRxWdrt6g9H0IqTZjaCe1xKf5HBtTS574aXy7I8+yXhvisjHBb3LE0Gxk
	 /SwR9C8CYEgra57HwIuQo9tW92n0za3aa7vuMmpc5hWQUjyRBncYQDkSWqJZHMPe+0fXz
	 g/nL3Fhmv4jrccyrwamS5L8fRXgvdC2NTAG7zn8G0ECSrhvyW6pVXE4YQJ0EYILh5yB/U
	 SlA1NtmrJ/FsL+Owby8yGOpeIkCckTs/3rPArkuAxVnGq6rK/olanBQ+rq60BCk3HSRXJ
	 hHWyjksqLJnUa0hZc0Fb4uXHa0iwUDZv7TjR8b+J3dHs4Uk8LDp7hmaEu88nrr5m8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
	b=eseEmL9rGlJhmUzFR81qnU3Uj8Hrj2qPc/yKC+K1TUYV+UVuqu6YGV8Uy6Azf3txVlhY
	 Ho+QZe6dSbHbNdXZG6Gu+pOsmuFVszNme0jqhf0famQLYbE+FQB47sfpUHjd+eOlwhe04
	 Zwuk7YV/f3DXaadpXG+js1NbcHxxabgDy6YBDdDEP53tEHLAGMBuZFMLyVyoL4XQ7mryk
	 9joFBHJz8Fx2NB0WPVPzF7h0cMSeIgciTHxERe51di1vVTs35GwXUHLjynoCHsmaSrJnQ
	 oLQbuGaLeKhFefQpMm5ACliR4KgEwMhWuYZ3dyDYZ3NanQv1JeJ8ToOzjynBcgiDR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtZvvBOL;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D50606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D50606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtZvvBOL
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso765429a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556789; x=1799161589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
        b=CtZvvBOLw4OwlRC3c7X6CJd2/r9NZZ92aKy7O2qAFVOjXH7h7HGfO+gY2Q3Urzg0bu
         8IrImj3bRP3rqVayTb5Lo8yplf+CIXIWVxMJ9dbqf6qt83h9ahtBVnMuLkgwyOrROdn/
         YMta/5Ju4nKIQ0k8CVBfqrEXQVVtKPL81N8T9tRGl+rdV89pHPt6wmrQuhYDD42K6yUk
         DVYonQy3S0mGmjQYJhb4CKAYUkDW8hGoEdnArBrhFKKLtEXlIeJBbKGTjdCtw6VzHht4
         JAQihirDtAPk630g2HtjJRvwwQq8JQyvEWuXd6hW4Ns568y7DS/FanSqe2gNOGCS9p5Z
         eRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556789; x=1799161589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
        b=dJvtAiCY/RJ7PnAg25sJbjKJtea4RrsDYpcwz6ZTgXXn2dxiYnFNorQ3p+e6Cmf0ri
         GDVxmA1mhGKY4clmVgJUnY6LmaNoa8hFwkasj9FVWFZsFuo8+GrpvPzj+jAD+SgeFuHz
         xaN6+87Rn7GEaFQ3vhqtrjd1eJPz8Xss1NOfgwgAgkDpaYG+n2z26zrPSZSW4a/2X6OI
         bQYAzvpAI5AJq1bOExq2j0HgvDst5ZJZ7dtNKdNdZrXL7z2dMqG2dEBchkkHbyFVpCmW
         WLdgqchTDQiWWwjtczrIqMeWBAmdelyJY9UUZ1MbufDacFqxGh2joH86/ns9yrJRDrnm
         cvRA==
X-Forwarded-Encrypted: i=1; AL+hErHZr9GMc3MVXWMV7854kipdnfrJnD8sIMeQx8SnuI7q+wSgNfl2SyaDNyEgr9YmulHL/kj9/sX87W0ANzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3emcyal50wJAYXYQfgSRD1BDy3Srha2PfSWqWFuk6uPKzBmmX
	h7QVjPisk703fRjYwx/9FyV9Sgw5yAhT4e7lNv0120Ha5fUJV26o+5VE
X-Gm-Gg: AZFdTZfac5pP6RHsux/7T+OFaw4/CXabBIMJjl6La5CmLAZzoNUQCaI/q6Cx6/o0oJD
	7HAOSZ6hfRnoLzrTdy2AwzMxPgzYPOIDDml50V5n9UuYFHdmR+xJXZ6+X3PptNqE+BVdiwK/8I5
	WEuE2UKqHPejjHPiypE0KHXvdnln6p4Sx1YXHjaMLmW7WwmvMLdlnmkFXlvvv+j/Cum/ttBtNP/
	CKZpUGs4tGQovKhnr05UAMoym5jJ7JjB/AxLRm1frmX5LaMflVrX+ybSsflvVoZGQOz4V3fRVcQ
	3FdSXWW/wVKIqqPZSipmWbysCqHAKyi/mV3iOI1QouSizLJg8TlcN2jDgp/rJUZy859L8Yux6ZR
	oRQWXZPxbaGGjPKxqKDIchtI29jZGm+bWaQTzId8lqJoJQA9yjMLgReL2xM754uEZ9QCyyn27E2
	MvcROOO51E7nUKpzqgK1GFIU85n1rsF8NN89f6kYqHdS8S1FH8GUClDrNs37BIZk30xVWlh0fAL
	WoPdNwaVrkdzdzZ26GVsZupEjjZZQwKnKwgdFxVPdsXY+9o/olzOAf1Kah1IVWNdM4PVqrrcZCd
	WV+pqhrKf+UBpEk37No/Bnd6dnysnFuEGMid0A4cGOb1GaUnomo=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr17252826a91.10.1798556789043;
        Tue, 29 Dec 2026 07:06:29 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:28 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Jon Hunter <jonathanh@nvidia.com>,
	Frank Li <Frank.Li@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-tegra@vger.kernel.org
Subject: [PATCH v6 23/29] dmaengine: tegra20-apb: use channel BH helpers
Date: Tue, 29 Dec 2026 07:03:55 -0800
Message-ID: <bad1593d25bd6c829e3aed797a940ad6350ff9c1.1798555165.git.allen.lkml@gmail.com>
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

Switch the per-channel tasklet to dmaengine_*_bh so completion handling
runs through the shared per-channel deferral mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/tegra20-apb-dma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
index 7ff8c0241f61f..4c8644690bd74 100644
--- a/drivers/dma/tegra20-apb-dma.c
+++ b/drivers/dma/tegra20-apb-dma.c
@@ -194,9 +194,8 @@ struct tegra_dma_channel {
 	struct list_head	free_dma_desc;
 	struct list_head	cb_desc;
 
-	/* ISR handler and tasklet for bottom half of isr handling */
+	/* ISR handler for bottom-half processing */
 	dma_isr_handler		isr_handler;
-	struct tasklet_struct	tasklet;
 
 	/* Channel-slave specific configuration */
 	unsigned int slave_id;
@@ -632,9 +631,9 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
 	}
 }
 
-static void tegra_dma_tasklet(struct tasklet_struct *t)
+static void tegra_dma_tasklet(struct dma_chan *chan)
 {
-	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
+	struct tegra_dma_channel *tdc = to_tegra_dma_chan(chan);
 	struct dmaengine_desc_callback cb;
 	struct tegra_dma_desc *dma_desc;
 	unsigned int cb_count;
@@ -670,7 +669,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
 	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
 		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
 		tdc->isr_handler(tdc, false);
-		tasklet_schedule(&tdc->tasklet);
+		dmaengine_schedule_bh(&tdc->dma_chan);
 		wake_up_all(&tdc->wq);
 		spin_unlock(&tdc->lock);
 		return IRQ_HANDLED;
@@ -819,7 +818,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
 	 */
 	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
 
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	pm_runtime_put(tdc->tdma->dev);
 }
@@ -1317,7 +1316,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
 	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
 
 	tegra_dma_terminate_all(dc);
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
 	list_splice_init(&tdc->free_sg_req, &sg_req_list);
@@ -1511,7 +1510,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
 		tdc->id = i;
 		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
 
-		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
+		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
 		spin_lock_init(&tdc->lock);
 		init_waitqueue_head(&tdc->wq);
 
@@ -1617,7 +1616,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
 	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
 		struct tegra_dma_channel *tdc = &tdma->channels[i];
 
-		tasklet_kill(&tdc->tasklet);
+		dmaengine_kill_bh(&tdc->dma_chan);
 
 		spin_lock_irqsave(&tdc->lock, flags);
 		busy = tdc->busy;
-- 
2.43.0

