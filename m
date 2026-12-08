Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743304;
	b=zBRzyUoiglvR19KIMomdSfvTo1v+SG2bnCgQTySzxwx0OklApBVS/+vJyO4s2GOgTbG1
	 Sl6947BV+JS4Qeb3u0wMXpeAHYNDRSayXGrHC/wiiMUdL20c4WGhsuL3e0/gMOQHcp6QD
	 iNXqgfr6TOPUVRKxBPQPYZ7/z7i8aNLF+JMK2jYrraWPAi0zZLhDBHFHofr6/1Yy/undN
	 cBWkN5qquGfbHeS8BEXWstBwNidPos/OlHYK9gpRwHp6ajFFhhNkM1j3s9HP8qyP++TjP
	 oXA6aj9CdwpS+TkyWhJrz3jwPLY+DBLSA/FPOcpZ1VF+FgzOO/vh+PCW+eHQPJavwyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
	b=p8e86VCurJLIodGYeHfLaquXt1nauQfYBD5t59BFVHv1+T9ooU0SWvDi8pjH84sDLN67
	 h+7HNm0drgSaqORpzwU0+HCbISFZSHboqD8a8ZZoFJ9f5UxDb2/nC+ia6g4rnbZ2Zdr5C
	 1FCarcpSc9B8TJBvwl9XcLLQBIQRuooA33AXN9mOzlDJMt310Pq6+IPvkFhWDylRw9Q59
	 6zY+jU7mUNKhHaHZsR3DzffSLMAcQTMNyqnqhVB6faDI2l1EVJUDPisp9EAFQ1RFxm7og
	 TLIvJL2Bq9x8h3u6EffF3agWv0DgFqaPMgM/I+5kkpEUIRzOvtf6dTYNN7srzDOv9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5cJKP0f;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C12606A693
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C12606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5cJKP0f
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdece95eca4so2059988a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743303; x=1797348103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=F5cJKP0f9+T3rhV4mAAGTmbsaND8jvA7fl5nd89E1YIhzwnMbuZZDgb3BEXrLRotaQ
         kb2H/8PiLrBI0iNlZPwAILPFlZLDbQfttoMIH2PKgVovaYEgsEq4JyxFg8SfV+YCFUHN
         sLOzV4hNWWlaZoqyPIcdMr/CMXCJimBwO/bm74eOsuBGBOvyOkNQmzM+r6WrCltIb7ja
         hkAit7VGkh7BNQYa1+Fo0k3bVGERN79v2xmNl169ZZL6wHGy2baWngNk/189GBBP6ZAX
         4poWjDpRVih7Bd9AoFUBvk8lUQuVNLsd/Fqs0HDKzXlQLuGEBc9lGkf4FJn4iZLVMk+W
         nhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743303; x=1797348103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=uGbMJYhIupAZuPVQPYHWZc/YI+tNsIy9OuK/o8FeCyJulvq/rfenI++LEc1895EagJ
         EhukzWejf6HhBRvlrwpCpFVs1tLo/7pX5dBQqKcyRUxz9BlDez2emGSWKMlb+dNa6teK
         n4nIfOZ9Kfxz6jhk53kD7sCzQWaDalK94bGClnPBV1vCexl/ZbbQze6zCF6aLMpNkAKb
         HFiRP7ernoogsuuB2gvrUbUdKEi7oy/FUiiCyxPbIF4PtKP2tCN47XdJFm6ruUWP5f4o
         r3a4ZXWHNBEWnIf434x/iOKonJbeS/n1EHjSYXbaKlHGiQbDCry2jnaljyJP6DKhCqB6
         +W1A==
X-Forwarded-Encrypted: i=1; AL+hErE5lmgsVYrxssnyculaLNdyMNldyKx7SEF77owbhKEdcSLZ0RKVUaDtpuUdX8rVC1vmjHqJaltOYsKfASU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9AKRvnRCLfGK8OojA4gCzVoWdVNY8Ys7ouMLZHHnGSc2WwiGE
	yRYZV+a/UxDpDhiSeNys4fdhEfU4S9MfE3xh+sHqf3pgWFaSi5o+rAj4
X-Gm-Gg: AZFdTZe9wCyQTb096O6IpUhlS7Wb37Cx5xTDUt1jIILyJCiLjcUTXthrjlcqeZ9yiKs
	iw6Syo2nKZjTQ5kzJgA/4wFV9nMtiMmBhxK1LIjvDDYfjVcvo6VeXK+BXntrjEqAbYnHwqTchvb
	KVxOgOgm5Ql/e9/xGVcz4bSOoHmUFhWn3QEzBIsemmsXruqZ3jIlmF6KEnqwLh7z2EO3Fiq0iHl
	6lS3j10WgdbSV4+63IjyWez7PdK/VTzqxB+hDWGg1W+N1uMfxfIf5aQ9anixBDi+6qecFUtht5G
	TvxjtR00NIwx5G8/DbUW7ZOx8sSSHiTcegGAbC3O0Sd90Bi13n7nKasA6ZlnHao10hr48+ULgdx
	6ZjzoZRglXjdV3l1ibku3aSYPj9Jp05bMdLxHfSfD1lZTsX8rfqkhUcH3M/jWP6YFoN6kn98Mys
	S4/uvMOq5rzIvob9Ectl/6cdAQCNXM3Tcs1JhGyts+CAB/fG3nyQ5lPdQFY580Ah309TB5mQKAj
	Sc78prL1kOkx9AiI5UAhLOCbSdC05ueE0RAKLnNbmHsBrVIkM5VThCVN9uDNuxrMowtptnNomPq
	IdtxM/4r7x/gyDxM/BDvgsLM2Dk4BRs=
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr12233890a91.60.1796743303074;
        Tue, 08 Dec 2026 07:21:43 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:42 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhang Wei <zw@zh-kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v5 07/30] dmaengine: fsldma: migrate tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:24 -0800
Message-ID: <424962aa6379ebef8147255916fefdc47e36497f.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/fsldma.c | 12 ++++++------
 drivers/dma/fsldma.h |  1 -
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed14445..f069d1bbff17c 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -970,18 +970,18 @@ static irqreturn_t fsldma_chan_irq(int irq, void *data)
 		chan_err(chan, "irq: unhandled sr 0x%08x\n", stat);
 
 	/*
-	 * Schedule the tasklet to handle all cleanup of the current
+	 * Queue the BH worker to handle all cleanup of the current
 	 * transaction. It will start a new transaction if there is
 	 * one pending.
 	 */
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	chan_dbg(chan, "irq: Exit\n");
 	return IRQ_HANDLED;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct fsldma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct fsldma_chan *chan = to_fsl_chan(c);
 
 	chan_dbg(chan, "tasklet entry\n");
 
@@ -1154,7 +1154,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 	}
 
 	fdev->chan[chan->id] = chan;
-	tasklet_setup(&chan->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, dma_do_tasklet);
 	snprintf(chan->name, sizeof(chan->name), "chan%d", chan->id);
 
 	/* Initialize the channel */
@@ -1207,7 +1207,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 
 static void fsl_dma_chan_remove(struct fsldma_chan *chan)
 {
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	irq_dispose_mapping(chan->irq);
 	list_del(&chan->common.device_node);
 	iounmap(chan->regs);
diff --git a/drivers/dma/fsldma.h b/drivers/dma/fsldma.h
index d7b7a3138b85c..cab33d010d516 100644
--- a/drivers/dma/fsldma.h
+++ b/drivers/dma/fsldma.h
@@ -173,7 +173,6 @@ struct fsldma_chan {
 	struct device *dev;		/* Channel device */
 	int irq;			/* Channel IRQ */
 	int id;				/* Raw id of this channel */
-	struct tasklet_struct tasklet;
 	u32 feature;
 	bool idle;			/* DMA controller is idle */
 #ifdef CONFIG_PM
-- 
2.43.0

