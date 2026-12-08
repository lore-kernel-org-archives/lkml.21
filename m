Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743293;
	b=NLRlcktR3HW8JKbgjKjIC9vkAD4GhmNCIig/A0k66+1shXyG7uMSiASuKCMMf2xKGhQq
	 Rw6kXs1dY+SAbWRDLtPHplLavCNsG1uX5CxMJIQqZregTf3Vg5cfRUWKqBpjH9GFUJHYg
	 tSI6dhhbM7vZann0BEgt7cGg0KUgLJio/KeIAVgnruRU1DJIdgFpKvammW6d8TpTe65Af
	 7sllaTq6sUJuJaxPIkU9b0Q3YMIdD3vBKV//9/y4kHMqGOa2WKipNsRbpdIx53EfbB4Pn
	 HMdNySuiMHgFZNFRXSZOIynlDKgZdV+/oWQ0YEe50Gs4+Q04JGLELmNeeYLb3xDM8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ygEkbhQbfPlXEPo1abntPPu83LfdBHOMzES51FZdOJ0=;
	b=Sqawj4VvIxsno1thNxZ9E7fAYY52kw6UzOqf48EaxbAV02BWCTX4xu42koJVxRrL6Acu
	 UlQpbs4/tqp5wXLylIow5xX76Uvz0nTZaYRG9L0nX0SeUQy36ri47/pqVhUmLuELBlfHg
	 8YLfx9FWRairBcqseUw1KLH24aCKRXOGCXYeLVrHYVGzfmQ2RuQT48U4LUlc4SDma4czT
	 BH76Uatz3CKCSjYsBjahWfK7spnwQWdWVAEmA+A9HJJebVkpFhuCNvt3YAK/xNQbAFQPl
	 TYidmreAQUEcklyEuxwTBfoYkMVLtgCC8/IZTKqKbc4VEjt2O9iSwl+l1H8fjaMD2DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ejjg+GpB;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79FB606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ejjg+GpB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1d18fbb98so30459795ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743292; x=1797348092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygEkbhQbfPlXEPo1abntPPu83LfdBHOMzES51FZdOJ0=;
        b=Ejjg+GpB8XxJSNdCd5G0BxbPdrUaz134wz0qdJAcxaen4xn8z77f+MJYozjD9VYZ2m
         SaWNbnldin+TwTU2f7oZjR0GNs/82aYa5H54THfmslGRs4TwTb/BCgyI8XiadBtZ6H++
         KfeFPDOglgLYxK5YPo+P1HcTIlXTjdsTplU3dFA8FitFhy7I059BgewLZsFkFK5BiLHx
         jND2+3xFw72sdzmka2QuuJOb2Bncz/RZB7PyMk3SeLMfx9owEOaT/T3HoPvf/v7KjMyA
         +p1MjTpwU6ds4SUgOtf9j6EfflcXDgG/218oPO/271aS8z0PFnuCmVcBn+siO7jCg89i
         O0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743292; x=1797348092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygEkbhQbfPlXEPo1abntPPu83LfdBHOMzES51FZdOJ0=;
        b=2KBjBRowmnlrSFZUS0BYRAjK87WpUAxm7z/e2dgBSEPIJuLG99/Bzdqz/ld7xA/4xK
         uogiFOSRTf7gz/bj04vAVdKzt/7HV/Agm4pogmgbfc2/Y1dinAIS/NoszkJPhx4QIJmA
         qxNAwq5BZEbvOzA8O+bOdNuN5wV43D2gA9Yfn6FkQLUyxhDXaNtC3wYdjKOkhdTExxfE
         5giGwvRB7Lgl/E8Jzfzup6HK+eFvCqcC9qjiYsqTX4venc0n+1/29WbEFxyJ1jKVT1RT
         D3nPbe/yHxkwn7qaAXb/hSTjdQtB9WqqlUnHqpjuR9q7n3j+KfaHldDuEF19jhpJwlNC
         rcfQ==
X-Forwarded-Encrypted: i=1; AL+hErFuR+FzMfDxDP4JWExA44yualD17B0tWdoW1Y/yZ6I376IjUXJ7Om6zALurisQtFWtFnvR6u2sfa7MqWCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJjob32ezf5Am3jRDyMqGzc4OyzM/6YSzrecpisq0ME7oUXL8w
	vsRWGx2EfoJWe01X0e2HIRvoN/obJanJElRnbAPL5haYGFUtgYsxvGEP
X-Gm-Gg: AZFdTZcVB4jV+iLdQoPv/BVXHVLrWroIXOiONC00I7v1Tk8r6pUVDQFQt6R2diJFqjy
	o0ZrOVMVPN1CKx8T13xUOwVdSvHY7iYpnLc+bHuWhR1j5twLFg1lFG4zlgRYTX2wDb9z7GhsTrY
	3cTw2Tt+7gsgf2IyZZQiessU/0lxfOdvU6LACxKvNCh7/XwK3TDzRKKL5BxmCj//OzrL2we2WkS
	VmsXvBgcg8S9oJFHnteQ7NE268bSoRwr/cKEDtBVVX3Oa16NP9wjYLjsYAOK8yOcq5lgOu1iJbn
	fWkDChpZ43Uzvzub3TkIHVcRlFt1SisoOJcs2VrYZ9I3m9LNcDOQ8RgDArAeCrK9bi9o1kJuBa4
	Lx3Dd1NFJW4XvCyHfp2tfeYZtj+ji6BG124kdH//orPcgCCKCb4i5yTT6cXoxPCp0jHSYZhUIkp
	5tRIIL7R9EbDhKUu9Ky1pOoeMkTzaZ8/21awLxOhgqZ0q4Uu061QVhp/cgm7yzqSGeabn0kcfIP
	BgxOG9x3o/xtCkJ8cxAQsmadq+5KhvJJoHOsCnpgEOfNMSpq05FdHKA0YGstvIDf7RZytWBQFM7
	zU3HWS8Q9covgKNLXfYXu/uF+I4LOYM=
X-Received: by 2002:a17:90b:4a46:b0:3ac:e6a:1b2b with SMTP id 98e67ed59e1d1-3b5e04855aamr14594303a91.0.1796743291936;
        Tue, 08 Dec 2026 07:21:31 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:31 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 03/30] dmaengine: add high-priority channel BH scheduling
Date: Tue,  8 Dec 2026 07:19:20 -0800
Message-ID: <9b72234741072e44d8966d7deba79a2556f0118d.1796741955.git.allen.lkml@gmail.com>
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

xilinx_dma schedules its MCDMA completion bottom half with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). The channel BH
helpers only queue on a normal priority WQ_BH workqueue, which runs from
TASKLET_SOFTIRQ, so converting that driver would lose the priority.

Add dmaengine_schedule_bh_hi(), which queues the channel BH on a
WQ_BH | WQ_HIGHPRI workqueue. Work on it runs from HI_SOFTIRQ, as
tasklet_hi_schedule() did. A channel can mix both calls, like a tasklet:
whichever queues the work first wins until it has run.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/dmaengine.c   | 48 ++++++++++++++++++++++++++++++++-------
 include/linux/dmaengine.h |  6 +++++
 2 files changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index 316112560a897..7d3113bf77302 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -64,6 +64,7 @@ static DEFINE_IDA(dma_ida);
 static LIST_HEAD(dma_device_list);
 static long dmaengine_ref_count;
 static struct workqueue_struct *dmaengine_bh_wq;
+static struct workqueue_struct *dmaengine_bh_hi_wq;
 
 /* --- debugfs implementation --- */
 #ifdef CONFIG_DEBUG_FS
@@ -1470,19 +1471,24 @@ static void dmaengine_destroy_unmap_pool(void)
 
 static void dmaengine_destroy_bh_wq(void)
 {
-	if (!dmaengine_bh_wq)
-		return;
+	if (dmaengine_bh_hi_wq) {
+		destroy_workqueue(dmaengine_bh_hi_wq);
+		dmaengine_bh_hi_wq = NULL;
+	}
 
-	destroy_workqueue(dmaengine_bh_wq);
-	dmaengine_bh_wq = NULL;
+	if (dmaengine_bh_wq) {
+		destroy_workqueue(dmaengine_bh_wq);
+		dmaengine_bh_wq = NULL;
+	}
 }
 
-static bool dmaengine_queue_bh_work(struct work_struct *work)
+static bool dmaengine_queue_bh_work(struct workqueue_struct *wq,
+				    struct work_struct *work)
 {
-	if (WARN_ON(!dmaengine_bh_wq))
+	if (WARN_ON(!wq))
 		return false;
 
-	return queue_work(dmaengine_bh_wq, work);
+	return queue_work(wq, work);
 }
 
 static void dma_chan_bh_run(struct dma_chan *chan)
@@ -1517,10 +1523,29 @@ bool dmaengine_schedule_bh(struct dma_chan *chan)
 	if (WARN_ON(!chan->bh_work_initialized))
 		return false;
 
-	return dmaengine_queue_bh_work(&chan->bh_work);
+	return dmaengine_queue_bh_work(dmaengine_bh_wq, &chan->bh_work);
 }
 EXPORT_SYMBOL_GPL(dmaengine_schedule_bh);
 
+/**
+ * dmaengine_schedule_bh_hi - schedule the channel BH at high priority
+ * @chan: channel whose BH was set up with dmaengine_init_bh()
+ *
+ * Like dmaengine_schedule_bh(), but the callback runs from HI_SOFTIRQ,
+ * ahead of other softirq work. This is the counterpart of
+ * tasklet_hi_schedule() for timing critical completion paths.
+ *
+ * Return: %true if the BH was queued, %false if it was already pending.
+ */
+bool dmaengine_schedule_bh_hi(struct dma_chan *chan)
+{
+	if (WARN_ON(!chan->bh_work_initialized))
+		return false;
+
+	return dmaengine_queue_bh_work(dmaengine_bh_hi_wq, &chan->bh_work);
+}
+EXPORT_SYMBOL_GPL(dmaengine_schedule_bh_hi);
+
 void dmaengine_kill_bh(struct dma_chan *chan)
 {
 	if (!chan->bh_work_initialized)
@@ -1750,6 +1775,13 @@ static int __init dma_bus_init(void)
 	if (!dmaengine_bh_wq)
 		return -ENOMEM;
 
+	dmaengine_bh_hi_wq = alloc_workqueue("dmaengine_bh_hi",
+					     WQ_BH | WQ_HIGHPRI | WQ_PERCPU, 0);
+	if (!dmaengine_bh_hi_wq) {
+		err = -ENOMEM;
+		goto err_destroy_wq;
+	}
+
 	err = dmaengine_init_unmap_pool();
 	if (err)
 		goto err_destroy_wq;
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index a3f3dad8b91c4..6d13c745418df 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -1983,6 +1983,7 @@ void dma_release_channel(struct dma_chan *chan);
 int dma_get_slave_caps(struct dma_chan *chan, struct dma_slave_caps *caps);
 void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn);
 bool dmaengine_schedule_bh(struct dma_chan *chan);
+bool dmaengine_schedule_bh_hi(struct dma_chan *chan);
 void dmaengine_kill_bh(struct dma_chan *chan);
 #else
 static inline struct dma_chan *dma_find_channel(enum dma_transaction_type tx_type)
@@ -2042,6 +2043,11 @@ static inline bool dmaengine_schedule_bh(struct dma_chan *chan)
 	return false;
 }
 
+static inline bool dmaengine_schedule_bh_hi(struct dma_chan *chan)
+{
+	return false;
+}
+
 static inline void dmaengine_kill_bh(struct dma_chan *chan)
 {
 }
-- 
2.43.0

