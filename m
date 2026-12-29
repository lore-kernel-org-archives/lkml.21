Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556726;
	b=hT5LZMnVhzaqyNPH1Hsu7TRS43WETowyBAu/RQJ2gEOsqCAxDhjMe8H7Lt/xRz1NfxcG
	 cFJ3WsiIh99IdiYx7NqSjtY/GGIn9igGo1vu4fvbnJLsBp6NL7fRlACZVBwuO4UZfbTBI
	 2BU7kl5ukPYTgU6/MtcuFgTOSFI5/hcqTNMViQkdWOHPI3eyFsGzLjWkU3R/lijG9GJ55
	 RSZJa+LSnbpgPGV4fZDAl7JhhMSttbBdc0QH0Vn0BMr9McdaW3NY93yUenzOY7Pp/07F8
	 YwAsTI48287a2NzJAA3NHOpiIrpKY17v8F7HQlgib5/GW7ZVfgA4KEbHkbm1SEzYBJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z9jgnFxCx3pXr4/9rW+OQqn4PZl9B8sp3kydGU1SOsA=;
	b=TQDxL8IBNTZNjUQIg2cfKTf7RfcCRrkWkEN4+gM0y+Bq4voQhfQmRjYwL9QIggagemrR
	 XR29Ebmw0qnku2PsdFykWbKoLGK5a472WG3Gm39eWLr1hvXexKkA3vppe+EAIVfk86HJG
	 tj8IalJLAozM3FsrRshFmLB/nIrIcC9VSzsjj+KVx7OxaUIVECvJLz2URxVlvrBcKDRSs
	 1RHTnwJOXiVRqH4FtuP4366VeMngtlugDSy0pDIAMROK4GgywDUxYYp2Iyp0hxnJIfPwW
	 T6ZdioMK5IhMPGlz5LLgO0KROGJ+sWWH8tqxa7ebgziAWEUMk85ZkznhVos9TjdCBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZSblZHf;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FB6606A696
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FB6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZSblZHf
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4130154a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556725; x=1799161525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9jgnFxCx3pXr4/9rW+OQqn4PZl9B8sp3kydGU1SOsA=;
        b=TZSblZHfyecsB0N3WYX2LqQJFe9EG8fsnQaRapmCIsAsaFODF2iUHs9Pfi+QHjV455
         kegHqFsvW1ootdqyNpNYC3o7CEVwaG/4DpNZnYxkUEQzdEDcBv81KrkP2ch7D4BcgVlF
         dS4DrT4bpGNqQhAFCWCm9PH1LUiCv3/Fzf/WzhiDKbtsXtJYgjTbMJWSYR/MnS8uaRG0
         4Z6XJ+tEiStIn/DppwCHSvvoi/bEA5PLqEpd7lz0mWsDs8Z12pMbOWQDrVBCKMmzLyF/
         M+akk6PYLpBKBLifjcysb5MMehyKFEodFBz7pIdqrNz/eehVmWGPY82E7oqrrA6O4xEE
         4hJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556725; x=1799161525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9jgnFxCx3pXr4/9rW+OQqn4PZl9B8sp3kydGU1SOsA=;
        b=SM+8gDqYmW7Ysqu7xEipQGLI3MtJ0cGlpOislSY610Q1GZSIpZZBdqrcS4isDN/Xh3
         T61Ell2laDQUI9PIhdW2ifspifYDGPTefmc4HzKTsRWlWhzozqUNg/gFcG0vm0mzWSux
         St93u6G/gdhbz5Lcr27z2i0lxxVHCkfRATQ11+ci4RXcEUm0Xh2elCrTxDiig7C7HwaZ
         c83iZa21MJIz9ad79ORU/z/8TsZuUyCirKano6KwgHoKC3+CT9pTL7zhr9h1qSXwJuHK
         Rhu49VEkpiLvdfVPBDPuEM5gC8+4gXFW/zu7sBh9uoOywVH7+ac2RuYXQxOPTMkuU2y2
         OPgg==
X-Forwarded-Encrypted: i=1; AL+hErFngIb2MZbX2qMpZCMUkHwAuJowisT9xtGZZo8rQGLBG7GAx4TEWKj2ZxjjBcbgkm0RGvC7tipRbSNnuuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt0JV0cIYG0YStPpmVAbLac+ojdU2L1zn6e644X82sQoQciMpd
	iGQTIGCutvds8NmvVujsdjdvQgrVjnM5jBmCd/47QcsaAg3qVEj16B0p
X-Gm-Gg: AZFdTZe26vhFyk/itBNkR8REJ03YnGy5ObDMhZ/hKldmmqdPSd/sYnFlxaOvoyHmO26
	LqmuY5NMG8zuaStt8SuJEwQkMf/M2JDiHwT8O+Qu3cwSdqibFffYio/J76kyBVCSWIz6adbsR6C
	RXOSJWW/rrAcxZSmydtBp8lHYR9L4FQLHB+zXaF23tnlrjuCaBonNJ7IXsTIpTpqqWWnbas3cEA
	QzPIP492NTLV65kpVkwy9TMrQzX8ah0+FZv25S69Gi74BojwTZOBnfuj9jWUFQKsibGKv6eo0e7
	73Sao70tQdFuBVSfnx8+roTAKTSZMY/R8fwJoYOuc7ui/dt2i/D+Tcw5Rhc0xO7+C5CvSHPHH9d
	m6fLrJ3AdrFNiO/mC6bu1OSk3Ohl91fWeDmfZZsRFdOg8Iag4XjqiuAcc1+/UNl0wtQDe3lLsmZ
	7hh0GzZypRYDtEL6kF7HhiOhPdYKgGTEXsHdYY61Wo8Xb4zSWpJMeoRJG2pCQAeNKUPatwNaw/6
	b9jBFnqjfjm+5srALs6EFB40VC4dJonu6lI80EUfQGsPvi1kSVl6tBBq6ry9qoVxYuRy1JIokAi
	6ZVnDMSU94eDdkLILNRmY636pvuc4MOoBBRK7/CKnItvp3swPfQ=
X-Received: by 2002:a17:90b:1a8b:b0:3bb:b48d:8f94 with SMTP id 98e67ed59e1d1-3bbbaf8e1d6mr18171500a91.4.1798556725380;
        Tue, 29 Dec 2026 07:05:25 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:25 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 03/29] dmaengine: add high-priority channel BH scheduling
Date: Tue, 29 Dec 2026 07:03:35 -0800
Message-ID: <7b5394f5a064812b945211415c8bb4636d77f091.1798555165.git.allen.lkml@gmail.com>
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

xilinx_dma schedules its MCDMA completion bottom half with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). The channel BH
helpers only queue on a normal priority WQ_BH workqueue, which runs from
TASKLET_SOFTIRQ, so converting that driver would lose the priority.

Add a WQ_BH | WQ_HIGHPRI workqueue, whose work runs from HI_SOFTIRQ as
tasklet_hi_schedule() did, and dmaengine_init_bh_hi(), which sets up a
channel BH that dmaengine_schedule_bh() queues there.

The priority is chosen when the BH is set up rather than per schedule
call. Unlike a tasklet, a work item is only kept from running
concurrently with itself while it is queued on one workqueue: queued on
the other one while it runs, it could run on two CPUs at once, and
dmaengine_kill_bh() would no longer wait for both instances.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/dmaengine.c   | 79 ++++++++++++++++++++++++++++++---------
 include/linux/dmaengine.h |  8 ++++
 2 files changed, 69 insertions(+), 18 deletions(-)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index 6faf733507529..c132faeba1f33 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -64,6 +64,7 @@ static DEFINE_IDA(dma_ida);
 static LIST_HEAD(dma_device_list);
 static long dmaengine_ref_count;
 static struct workqueue_struct *dmaengine_bh_wq;
+static struct workqueue_struct *dmaengine_bh_hi_wq;
 
 /* --- debugfs implementation --- */
 #ifdef CONFIG_DEBUG_FS
@@ -1472,19 +1473,24 @@ static void dmaengine_destroy_unmap_pool(void)
 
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
@@ -1500,16 +1506,8 @@ static void dma_chan_bh_entry(struct work_struct *work)
 	dma_chan_bh_run(container_of(work, struct dma_chan, bh_work));
 }
 
-/**
- * dmaengine_init_bh - set up the bottom half of a channel
- * @chan: channel to set up, zero-initialized
- * @fn: callback to run from the bottom half
- *
- * @fn runs in softirq context and must not sleep. Call this once per
- * channel, before the first dmaengine_schedule_bh(), and call
- * dmaengine_kill_bh() before the channel is freed.
- */
-void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
+static void __dmaengine_init_bh(struct dma_chan *chan,
+				dmaengine_bh_work_fn fn, bool hi)
 {
 	if (WARN_ON(!fn))
 		return;
@@ -1518,12 +1516,47 @@ void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
 		return;
 
 	chan->bh_work_fn = fn;
+	chan->bh_work_hi = hi;
 	mutex_init(&chan->bh_kill_lock);
 	INIT_WORK(&chan->bh_work, dma_chan_bh_entry);
 	chan->bh_work_initialized = true;
 }
+
+/**
+ * dmaengine_init_bh - set up the bottom half of a channel
+ * @chan: channel to set up, zero-initialized
+ * @fn: callback to run from the bottom half
+ *
+ * @fn runs in softirq context and must not sleep. Call this once per
+ * channel, before the first dmaengine_schedule_bh(), and call
+ * dmaengine_kill_bh() before the channel is freed.
+ */
+void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
+{
+	__dmaengine_init_bh(chan, fn, false);
+}
 EXPORT_SYMBOL_GPL(dmaengine_init_bh);
 
+/**
+ * dmaengine_init_bh_hi - set up a high-priority bottom half of a channel
+ * @chan: channel to set up, zero-initialized
+ * @fn: callback to run from the bottom half
+ *
+ * Like dmaengine_init_bh(), but dmaengine_schedule_bh() makes @fn run
+ * from HI_SOFTIRQ, ahead of other softirq work. This is the counterpart
+ * of tasklet_hi_schedule() for timing critical completion paths.
+ *
+ * The priority is chosen here, for the life of the channel BH, so that
+ * the work item is always queued on the same workqueue: the workqueue
+ * only keeps a work item from running concurrently with itself while it
+ * stays on one workqueue.
+ */
+void dmaengine_init_bh_hi(struct dma_chan *chan, dmaengine_bh_work_fn fn)
+{
+	__dmaengine_init_bh(chan, fn, true);
+}
+EXPORT_SYMBOL_GPL(dmaengine_init_bh_hi);
+
 /**
  * dmaengine_schedule_bh - schedule the bottom half of a channel
  * @chan: channel whose BH was set up with dmaengine_init_bh()
@@ -1537,10 +1570,13 @@ EXPORT_SYMBOL_GPL(dmaengine_init_bh);
  */
 bool dmaengine_schedule_bh(struct dma_chan *chan)
 {
+	struct workqueue_struct *wq;
+
 	if (WARN_ON(!chan->bh_work_initialized))
 		return false;
 
-	return dmaengine_queue_bh_work(&chan->bh_work);
+	wq = chan->bh_work_hi ? dmaengine_bh_hi_wq : dmaengine_bh_wq;
+	return dmaengine_queue_bh_work(wq, &chan->bh_work);
 }
 EXPORT_SYMBOL_GPL(dmaengine_schedule_bh);
 
@@ -1791,6 +1827,13 @@ static int __init dma_bus_init(void)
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
index a172a9a66a3a8..ae57961877159 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -346,6 +346,7 @@ struct dma_router {
  * @bh_work: bottom-half work item stored per-channel
  * @bh_work_fn: callback executed when @bh_work runs
  * @bh_work_initialized: indicates whether @bh_work has been initialized
+ * @bh_work_hi: @bh_work runs from HI_SOFTIRQ, set by dmaengine_init_bh_hi()
  * @bh_kill_lock: serializes dmaengine_kill_bh() callers
  */
 struct dma_chan {
@@ -388,6 +389,7 @@ struct dma_chan {
 	struct work_struct bh_work;
 	dmaengine_bh_work_fn bh_work_fn;
 	bool bh_work_initialized;
+	bool bh_work_hi;
 	struct mutex bh_kill_lock;	/* serializes dmaengine_kill_bh() */
 };
 
@@ -1987,6 +1989,7 @@ struct dma_chan *devm_dma_request_chan(struct device *dev, const char *name);
 void dma_release_channel(struct dma_chan *chan);
 int dma_get_slave_caps(struct dma_chan *chan, struct dma_slave_caps *caps);
 void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn);
+void dmaengine_init_bh_hi(struct dma_chan *chan, dmaengine_bh_work_fn fn);
 bool dmaengine_schedule_bh(struct dma_chan *chan);
 void dmaengine_kill_bh(struct dma_chan *chan);
 #else
@@ -2042,6 +2045,11 @@ static inline void dmaengine_init_bh(struct dma_chan *chan,
 {
 }
 
+static inline void dmaengine_init_bh_hi(struct dma_chan *chan,
+					dmaengine_bh_work_fn fn)
+{
+}
+
 static inline bool dmaengine_schedule_bh(struct dma_chan *chan)
 {
 	return false;
-- 
2.43.0

