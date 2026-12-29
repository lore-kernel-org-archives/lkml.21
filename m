Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556737;
	b=h3b4m+Ko2D15agn9MfaDKrqVvxzYpX1Q013D1jd+25VvhQiyUiv6MMFH5Xmt1xcI2lrA
	 q61B/OnV4rvhsKfZpSAnRqLu6Hpg38lJt1Bcdvn2QGPXmZuf+BkJlTTWZ7591Awq8tzRC
	 A1CPTpY4YiD/NQlxQ/CwH6r8zWQxfqy4Dqa4G72JrmAzebn2fRhnrNVV/dV4RikuNrFeY
	 aS1wA9zrD2Fxoy+WJIN5LrN1CVd0dhfn2p+w2/jDUz5Nkd7QFO5gjBnyaazZmaKQolWEU
	 IIHt6o5b6UvM18X5epZGDEqIIIdgGbTmYOGLkDSQs8EXy3gflNM4B+3QdQ+ktvNmdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
	b=Q5IguW2L6szQ3mG0b/pgZUWnfgN/KyOxnMN4jIXkSLHuP5Q+EYbjefj1oFXVtoQBUY8h
	 MbVB2b+1xbV9/gEBEDFkeqh/gXfICdaGQOCTJKEXdvJV6i9SsFlWzS02y8Hd6xJNikRIZ
	 ayj6AqpkY1Mlyl3VQJaOCDdHDe9lbRwupSMdcwj+pToZphBbCUVrq7N+k9Qp4hztCC2Is
	 fTq0zBQHnlLe0umOCAKAQqjI7rn0qWi55KJiGsrf1EzQQrFooIJfo+PACkHHmly4mXZ6G
	 rs9KT5H1b9LwC5gGxtAd4fITQ3nRd1OvYwKvAEwyYGu6i9jIdNx/FfHsbSByLXfJRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/70mb56";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37536606A697
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37536606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/70mb56
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3035932a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556735; x=1799161535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=G/70mb56HfHMU/Rp9D9FkuiCXIRN78iCYyhIzBvsv6dck74L4ZvCP4xNk8H20yVUN9
         x1Zf9wj/g+0nP5QYFHclHiWwAV2qkKwFp9NKLs9rI30SkuoFRMkjbTgGviAbfqs1QLgn
         6SC15TfW0RDbA0ASbIx501CBX2zdJxAacN9gAR7poyL49Mhb/b8Iyi6+c7f98AWTrKuk
         ket6kcELoCkT2TTCwRScWWnB9skeaw2yHJmHP4Xq8NhbgGBB7pz0mCQP/08y6aI9irUZ
         /HQ6GeNjqTomNSTHSKpuLGysbFNlGxsyrx8T9vq64JDUNmuBmcWzNbY8vaw2NuA9g3e8
         Id2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556735; x=1799161535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=TRlu6N2MUCe4xgkA+3/r6bH71/0bAkESFX0ZyUTK9p0NxgGYx+NKJhBgaRsRkEXBZi
         9rzJ77HaWf/F17JMVxw10VLZ0bnPXf2ZuXMpqfjjtWHRZBd3MIe9R9HP7ecgz/8WL4nH
         vAVUgIvy4AdJUk+xeLKgBCFrNXruhSuS4+XwLrfTdPUIF74c7mMdk9NHGZE+g7qrmM8m
         VCAnquh3GwUsaNeuJqpSTJ8BBml3NX601JrrkgxPx5zZJx3kcDoakkDCX7oA4YUYpHgD
         3wgCZ8ppeTKe4NlMLGcpT/mJovT9q6Qpz/YOESSeKYhnljuEfuHjUvsZNb1eb3lrpQ+0
         /Z5A==
X-Forwarded-Encrypted: i=1; AL+hErHdhtTPMJTycqAd71pizamL7kMyxdcmCA6d9zqUuP2XJgazugYTk8s1xjQGLiM5dijOFjP4mUmdeOUawB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnMF+qgEf0o309aM/VgEXbm8GxqvVfwgs5nqOT+sisFMDwpfJY
	f8FPHDeWK7+st1v+YPO+54ziRI9Y1Zg8SyJZBR+1CXGZJU+JCpM6ZwPC
X-Gm-Gg: AZFdTZcVaTEXIq+XIekTl8yb40XLj8vk3X0NIVbhOmRyK+YOroHuAwoPOu5wQIzteoA
	1WexNQUZoV0HsNl26KJw1vkC6W5GiGFC/UcsxMavlRjBzU/D0XLae+1zK4J3P+Usr62KLKx3Fbq
	YThB8zaaEg7ADCiFcwCcT2ve1uK5plHMqAFc6CX4Qsfpcq2MbMqAEanNsKPXw4XtOuXlnGZffJa
	jVeKFrkuzToVnOgJ8SyvfB1Pqzf4nNpr1PwZGhaCdHYZDbJ/hmrl9lURn8sVOCyuE3+8vB+l+iB
	2p9pJGR84kcrKSBDS2RjpYtnk1lfbfr92sgH7RO7UbJV8OuvRZhDkK5kt2V7E+AacenwHyHQlvQ
	xQkngqWBm7pVCVBM9qjTvfeRr0Db0TUY5WctGtZYkbC8ODRn1OIk/WaNbV9W0lrcVpbp+fZapU7
	jA9uOevt9MKvUUVzN4IisBxVjBGCKXXDD/wglzwgdxNYGKklnKctmUN0gf7py09gI/bLv7wmdoj
	bbQZj2YX4IOaCvWdbaQBiKO0WpLl8SazGvUdu8L8IgY3z33a/XDLLYy4+gOqe0TKVJCWJhNW+6j
	NB/+ION45ahieSrWe5I0/LYkUwxG3qTEQNgvbo+1o9ty85T8ZQo=
X-Received: by 2002:a17:90a:6090:b0:3bc:be52:4250 with SMTP id 98e67ed59e1d1-3bcbe52440emr601341a91.38.1798556735411;
        Tue, 29 Dec 2026 07:05:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:35 -0800 (PST)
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
Subject: [PATCH v6 07/29] dmaengine: fsldma: migrate tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:39 -0800
Message-ID: <adb23f2dd0129d91759b3684b61a6ed04574b1f6.1798555165.git.allen.lkml@gmail.com>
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

