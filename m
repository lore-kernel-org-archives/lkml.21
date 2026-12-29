Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556723;
	b=e196r46k6fHF+BWfMdCskuQoz7k6SKISz/h0KGCla5PviFLAMeoJOaNDa0jZDeNV3LIS
	 Ubfxp43K+mj0+nwWgIJSY3jnPTKA6Cm3YmgINc3z0ahjrnNRpdEdRy+cXhAyDJ8ur4PdI
	 2fU4hK0tEh9CZatVgxg+dp770IIQ3ccfUCnp4P2yXC0DofnS3eqXRcBAdXjSSas6K6hGc
	 YFp0SiEY3Y01bruuhv+ehb41FD+ZShvBge5M0bsTd5ztKsQejoVsbmNxESQdFc6lj7JAM
	 dw5oIcjibiuJZ5m3pxijtIipiOKLvGmlhQm8DIZDm7rjwiBXpv/zDDJYPGKZILWLgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVAhqV1z/hX4FsNHvgbzK6HS14gqEVndKMsGf2ngE8A=;
	b=rJgY/fTBa1TN3GNLJZnom29SwxXT8vq/nCwtr/mzWFv2ZcMTxaYZrFs+JyMuqGPfkOEa
	 MruyLX0k1gxeK+l++PYtLELDO8RHS54waGoUXejYuow7XrIUPCE6Yq9ZWnREO6YDNL4RQ
	 gJN9zlJT1bYEJmQTHiICRKjruckG254ZlNnxux0IleSF7cFl0jlgHosnmdevJqzgCXq0c
	 KISNs2QwjdJVXFiOrFonA00JlZ/Hd498i5lWJIcEy1AxRNjTnMmiauMqM1lAOF6B47+m8
	 wprk+MO0kPPbYzp6rA87q6C4Ct7vI5UYMEoH7of1fX1av+s1haOJSN+BxG3Bq5mvOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yA0tOflE;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458D6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yA0tOflE
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso4216447b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556723; x=1799161523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVAhqV1z/hX4FsNHvgbzK6HS14gqEVndKMsGf2ngE8A=;
        b=yA0tOflEFZBCSf9sqnRkyPZakv6Ih4SzoXoOjTLL+JS16jLkTl2zL5T4HMmoTJs4mI
         sui3P5HggcqU368sqUhyLtg4QSUzOj4gaJM2CaDJ6XABjue2wVdBQ0alei6GU2zWRexI
         V3resp2Rdj3OKD1uW4RFBTiLGgpnnnnWq//747XzsA6BnO6D2716tNBj8xutjvk0CewS
         DOC8ED3IYlz+pElSXWZogjMB694K22+cLk4ac29mrOIFqYq4zEVwqellWei3t3b/8cvE
         x19CaBuDos39P2pYZcr3SOZeh2bKjIX55DuM0Um3kvw7/vCVx5xY0mwhy84UOoG7hM1p
         qwxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556723; x=1799161523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVAhqV1z/hX4FsNHvgbzK6HS14gqEVndKMsGf2ngE8A=;
        b=2IWZH162sQXkTroBOGS6fSe9spzfXSeZmc7/JlwIehCk2tY4et631j79pvlZSejwCz
         zu9WAlLrI7xpffKykyLPW5DS82lj0Xj6cH4IockgOX72E58iWaipLCAIVxAgk09BIr8V
         CBqldMvAYE6Ay9G4ELQDkP7AeoFppU5W8kRY4fWDnpgIFH+Xr0+/Oe/CFIJstS6usPAl
         eNcbkhZ60SyPc2UJDpgItbpXMPCW6V1IJZfOLfeXmY6E5yNcDhQeH+yr6aOfyYZklb/2
         f2M3RIyJV4b94weaehZK33MXZHZ8UcDHA4sY2Jz4kyJ+a5oIRtOyEl0u1P2oJL+rx2dU
         vGGA==
X-Forwarded-Encrypted: i=1; AL+hErHwZ5poM60UTya9jGi8Mi/5bfj77pYn8EDuZXgD23Oz2mRVT28NML1XPE20iakQyPl5q68LkLsf2IgxKNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uERYWEnqCvGbudQbtC4pW7qLHPHxgn5nz1JX/7UTzcgj1XKoxef
	qG+BQMdeSXZMant1OUElFz9Lh2A8XbAeTuADMFOxG/JqbP1NNldh7VNi
X-Gm-Gg: AZFdTZdKL85g1VcEYaSkdZT6HJ3XHnT3H0hxKdqZfpYPfT1vEkjI9gwK7Xfn+tPWHMv
	2HCg6tX+3Rw3Rr0p9WvFEKArmYBaqOx5HzIMEFsBAHwoO9mhfHHDOF7Kd14DB5RxLwUhzP0cTss
	+nbu3yO+BSrEz4f7B+5Fi3veeBxmL/rEc2TPQ1Xr+Rz0hRxZzBlknuSQzkR70UhEZVs+zMHrjpc
	C1Ktn73G+Qyb+YRiW3JXcAfjJGrqiYu3YoEBHeg+A+8HzSQ3tqjaEp17L9fyfVP10xkdE5D30k4
	jDPcQyuzFvttAD+DTqm17Tmj38g5q+/24xysA3wgH5hyIKPTdm3+kY8F2GleynJ3226Vyz1EXSk
	91/s+8lqepX0BDNwxtVt5rR3ufTZl/u9ZrLhors/F2inSQkIzJtA+qSkbzqwdt2v5beUK09aBZn
	ergLoqa7lVHT0wFUpeA5phNInEGGGvrRQCYx+mTSAhNWXoFKbxTBWy7uQdzFpTzPbJCMD7/actI
	TecP4i+RFJ/Pw0XJUDv0DDnLT4F/zLbmpiaZrEyFS5oHWKwqVvtwinObDrWcn0zuCeFTkT511mT
	nfcrKHq7RIDoVyiKVYSBghQRmnz7EeUs0GwtAe1D9UypkkLiOHA=
X-Received: by 2002:a17:90b:1c84:b0:3b9:edda:ebb7 with SMTP id 98e67ed59e1d1-3bbbaeb7b09mr19942140a91.7.1798556722597;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 02/29] dmaengine: back channel BH helpers with WQ_BH
Date: Tue, 29 Dec 2026 07:03:34 -0800
Message-ID: <280976c968afa5bd757aeef4b8fe97824085559c.1798555165.git.allen.lkml@gmail.com>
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

Replace the tasklet implementation of the channel BH helpers with a
dedicated WQ_BH | WQ_PERCPU workqueue. The public dmaengine_*_bh() API and
its softirq execution context remain unchanged.

Keep the workqueue operations internal to dmaengine.

dmaengine_kill_bh() keeps the semantics of tasklet_kill(): it waits for a
running callback, runs a callback that is still queued, and drops any
re-schedule made meanwhile. tasklet_kill() gets the last part for free,
because it holds TASKLET_STATE_SCHED while it waits. flush_work() does
not: the workqueue clears the pending bit before it runs the callback,
so a callback that re-schedules itself (ste_dma40 and mv_xor do) queues
the work behind the flush barrier, and the work can run again after
dmaengine_kill_bh() has returned and the channel has been freed.

Use disable_work_sync() instead, which cancels a queued instance, waits
for a running one and makes queue_work() a no-op until the work is
enabled again. If an instance was cancelled, run its callback from
dmaengine_kill_bh() with bottom halves disabled, so that completions
already signalled are still delivered, then enable the work again so the
channel can be reused. Being a cancel rather than a flush, this also
avoids the flush dependency warning when dmaengine_kill_bh() is called
from a WQ_MEM_RECLAIM workqueue, for instance through
dmaengine_terminate_sync() in sdhci's completion work.

The cancelled instance runs in the caller, not in a workqueue worker, so
disable_work_sync() in a second, concurrent caller does not wait for it
and could return while the callback is still running, for instance when
two threads call dmaengine_terminate_sync() on the same channel.
tasklet_kill() serialized such callers on TASKLET_STATE_SCHED. Serialize
them with a per-channel mutex held across the disable, the inline run
and the enable; dmaengine_kill_bh() may sleep already.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/dmaengine.c   | 83 +++++++++++++++++++++++++++++++++------
 include/linux/dmaengine.h | 13 +++---
 2 files changed, 80 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index 1276530fe4e19..6faf733507529 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -55,6 +55,7 @@
 #include <linux/rcupdate.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/workqueue.h>
 
 #include "dmaengine.h"
 
@@ -62,6 +63,7 @@ static DEFINE_MUTEX(dma_list_mutex);
 static DEFINE_IDA(dma_ida);
 static LIST_HEAD(dma_device_list);
 static long dmaengine_ref_count;
+static struct workqueue_struct *dmaengine_bh_wq;
 
 /* --- debugfs implementation --- */
 #ifdef CONFIG_DEBUG_FS
@@ -1468,15 +1470,36 @@ static void dmaengine_destroy_unmap_pool(void)
 	}
 }
 
-static void dma_chan_bh_entry(struct tasklet_struct *tasklet)
+static void dmaengine_destroy_bh_wq(void)
+{
+	if (!dmaengine_bh_wq)
+		return;
+
+	destroy_workqueue(dmaengine_bh_wq);
+	dmaengine_bh_wq = NULL;
+}
+
+static bool dmaengine_queue_bh_work(struct work_struct *work)
+{
+	if (WARN_ON(!dmaengine_bh_wq))
+		return false;
+
+	return queue_work(dmaengine_bh_wq, work);
+}
+
+static void dma_chan_bh_run(struct dma_chan *chan)
 {
-	struct dma_chan *chan = from_tasklet(chan, tasklet, bh_tasklet);
 	dmaengine_bh_work_fn fn = READ_ONCE(chan->bh_work_fn);
 
 	if (fn)
 		fn(chan);
 }
 
+static void dma_chan_bh_entry(struct work_struct *work)
+{
+	dma_chan_bh_run(container_of(work, struct dma_chan, bh_work));
+}
+
 /**
  * dmaengine_init_bh - set up the bottom half of a channel
  * @chan: channel to set up, zero-initialized
@@ -1495,7 +1518,8 @@ void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
 		return;
 
 	chan->bh_work_fn = fn;
-	tasklet_setup(&chan->bh_tasklet, dma_chan_bh_entry);
+	mutex_init(&chan->bh_kill_lock);
+	INIT_WORK(&chan->bh_work, dma_chan_bh_entry);
 	chan->bh_work_initialized = true;
 }
 EXPORT_SYMBOL_GPL(dmaengine_init_bh);
@@ -1508,15 +1532,15 @@ EXPORT_SYMBOL_GPL(dmaengine_init_bh);
  * with spinlocks held. As with tasklet_schedule(), scheduling a BH that
  * is already pending does not make it run twice.
  *
- * Return: %false if the BH was not set up, %true otherwise.
+ * Return: %true if this call queued the BH, %false if it was not set up
+ * or was already pending.
  */
 bool dmaengine_schedule_bh(struct dma_chan *chan)
 {
 	if (WARN_ON(!chan->bh_work_initialized))
 		return false;
 
-	tasklet_schedule(&chan->bh_tasklet);
-	return true;
+	return dmaengine_queue_bh_work(&chan->bh_work);
 }
 EXPORT_SYMBOL_GPL(dmaengine_schedule_bh);
 
@@ -1536,7 +1560,31 @@ void dmaengine_kill_bh(struct dma_chan *chan)
 	if (!chan->bh_work_initialized)
 		return;
 
-	tasklet_kill(&chan->bh_tasklet);
+	/*
+	 * Keep the tasklet_kill() semantics: wait for a running instance,
+	 * run an instance that is still queued, and drop any re-schedule
+	 * made meanwhile, including one from the callback itself.
+	 *
+	 * flush_work() is not enough here: a callback that re-schedules
+	 * itself queues the work behind the flush barrier, so the work can
+	 * still run after this function returns. Disabling the work makes
+	 * dmaengine_schedule_bh() a no-op until it is enabled again, and
+	 * also keeps flush dependency checks quiet for callers running on
+	 * WQ_MEM_RECLAIM workqueues.
+	 *
+	 * The instance cancelled here runs in this context, not in a
+	 * workqueue worker, so a concurrent caller's disable_work_sync()
+	 * would not wait for it. Serialize callers so that none returns
+	 * while another is still running the callback.
+	 */
+	mutex_lock(&chan->bh_kill_lock);
+	if (disable_work_sync(&chan->bh_work)) {
+		local_bh_disable();
+		dma_chan_bh_run(chan);
+		local_bh_enable();
+	}
+	enable_work(&chan->bh_work);
+	mutex_unlock(&chan->bh_kill_lock);
 }
 EXPORT_SYMBOL_GPL(dmaengine_kill_bh);
 
@@ -1736,15 +1784,28 @@ EXPORT_SYMBOL_GPL(dma_run_dependencies);
 
 static int __init dma_bus_init(void)
 {
-	int err = dmaengine_init_unmap_pool();
+	int err;
 
+	dmaengine_bh_wq = alloc_workqueue("dmaengine_bh",
+					  WQ_BH | WQ_PERCPU, 0);
+	if (!dmaengine_bh_wq)
+		return -ENOMEM;
+
+	err = dmaengine_init_unmap_pool();
 	if (err)
-		return err;
+		goto err_destroy_wq;
 
 	err = class_register(&dma_devclass);
-	if (!err)
-		dmaengine_debugfs_init();
+	if (err)
+		goto err_destroy_pool;
 
+	dmaengine_debugfs_init();
+	return 0;
+
+err_destroy_pool:
+	dmaengine_destroy_unmap_pool();
+err_destroy_wq:
+	dmaengine_destroy_bh_wq();
 	return err;
 }
 arch_initcall(dma_bus_init);
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 71125322110d5..a172a9a66a3a8 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -12,7 +12,8 @@
 #include <linux/scatterlist.h>
 #include <linux/bitmap.h>
 #include <linux/types.h>
-#include <linux/interrupt.h>
+#include <linux/mutex.h>
+#include <linux/workqueue.h>
 #include <asm/page.h>
 
 /**
@@ -342,9 +343,10 @@ struct dma_router {
  * @router: pointer to the DMA router structure
  * @route_data: channel specific data for the router
  * @private: private data for certain client-channel associations
- * @bh_tasklet: bottom-half tasklet stored per-channel
- * @bh_work_fn: callback executed when @bh_tasklet runs
- * @bh_work_initialized: indicates whether @bh_tasklet has been initialized
+ * @bh_work: bottom-half work item stored per-channel
+ * @bh_work_fn: callback executed when @bh_work runs
+ * @bh_work_initialized: indicates whether @bh_work has been initialized
+ * @bh_kill_lock: serializes dmaengine_kill_bh() callers
  */
 struct dma_chan {
 	struct dma_device *device;
@@ -383,9 +385,10 @@ struct dma_chan {
 	void *route_data;
 
 	void *private;
-	struct tasklet_struct bh_tasklet;
+	struct work_struct bh_work;
 	dmaengine_bh_work_fn bh_work_fn;
 	bool bh_work_initialized;
+	struct mutex bh_kill_lock;	/* serializes dmaengine_kill_bh() */
 };
 
 #define DMA_CHAN_ID_STATIC	BIT(30)
-- 
2.43.0

