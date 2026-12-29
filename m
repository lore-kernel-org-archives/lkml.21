Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556751;
	b=u9Co1OMiFaCQsuoFVD6xO7mqeEub1oHxURD3yXMI5kynB+ZbOT/H+TCgeTuRyzzAhyhA
	 E2aXjYb+4dcJi4J/5dyN4Z6HfyO0hccLDrnXdS2DrAl4ZAr9OwJp1Sz36AYtsFV8CMlZ/
	 /Hx4qgiivAnwp+PDFQUZJOk0YzN/HcFiAYKKRw2u7CUBojO/vgRS7OjuY9Na+D4olLIKK
	 lT85fyQ5EJ0gCiGrfzC8E+gtb2wB7qHA3lubPovbHbBvuo2/JnQykXM6f+juXcqRm1MaE
	 lCyDcut0Q5P7L4c/5pTSDAyRY8BbFXtWJJ5jgV41lCq6jO9lgGbR2+auAytlVY7w+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
	b=B59eiEgxoYFjnrdqPWQC4wDRaj0zJuV9MNOEtT2QFVR7e47I5RvwAX3KcNZ6P4MQJKuM
	 O1q3gqD6AVEk1XeNWeOgGcevLKhX1HjsOEofZNlbpCQBMUqoeVnQBzRuTCzWfMB3SmEBF
	 oSVVFmHIAWn/y21J3XBhFYFqS6raDYGgMVVTBb/5T/BU1DA5zczOKIXi8Ir0Hr+uqruMa
	 qAZc76Jt4uSR5obkOe8DG4CQZgbvdD3Gxx0U1x82dL927IjCGtCbWEEAkPEBG65CztxOU
	 04SGnPnpmo8zU7nqMIktNl7tKSC/Uwxo5htkCIBu+vVBBtvbz/PHaXh/g44xpo4gksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFGOJh8p;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBA5606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBA5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFGOJh8p
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so3050943b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556750; x=1799161550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
        b=VFGOJh8pNYGiQlfg7yBz/RsUh/xVIphCSfCiLk2SWveRT4f1gWkO2osJ2oyX6Bw97W
         loT0VkqEZ2JLXV/apK5pjzRcIJcJHC8TgBjScJJM7fn0D1+8Y16o5seQYGZ0bT+eROnv
         WJt0kuZhtmtfDyyU7ERG0Spxy9J3/e7iOJQIqxXTvbLWeX5hzVYQpnWadoUoK55QMGXy
         ay78kN8hlVVF2ZkJzdH1Uojmn9kJZhzmyUe9r3t21KC1YrBhTIrNxdOh7WWJMWi0e8kn
         IJPdEUY4WWRrY2KWpIIxKSUzuaneBtJHjHcZZ2oCSHh3CCi+BBkeTM+oY0mz1mMT9vE2
         7KBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556750; x=1799161550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
        b=oQfeKBwZHsm1pmrE4wm/aHtKt3U7VA/AcOlOTKSJ2Ef95OlF6HA/g4v+NZFixchKYW
         +i377rHolBPP404NMftlOSOL5YPE9F2+JCiBe9KIsWyFnwzXzzTZ4WmfT40FenrBpKaC
         rce8f3B7ZWzZWxL8gAqO7++V4cZTJg/JQYG/xuyowUKnO+SshcsRAKe2RjlacBXWWC2u
         Ci4txTQDNmIBnEqYYOLe4tk98+N1Gl9lRvHL2MXIfG/DzCTTv3m51PjlWgJ+C6Kp24ro
         YO/DF8dROm4SpE1JMYHMB48aV6KIiv4PZGkzYELlD/GiPvBHF9vk2wLLZWr5aJvPOpmL
         ZaQw==
X-Forwarded-Encrypted: i=1; AL+hErGJHMGpSW0THJO9b/LiUI2r00w/5d6SqIgyRdaWgGlaBAEz5ZVYrTW2eqXoQ5J99fL23xkazXzNNuizr6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBbCq2BXUN3XxGlyhXDCwfnyC/wgMsI4J0ZBoWcyPrun6x/zZS
	QZ3ImmVX+tt821j/RjjqzUP1I7pUTsIh91P8YRDPndzzXVqz2pxoFMp+
X-Gm-Gg: AZFdTZf6KHWbzrhN/j7+RdupzIJYb7n8PhQ7pn+shPObtXTel5blUxG0XSaGR4zZ60D
	84OByPhAoR3NmnbxDR/1n20KdDsKd6re4avVuvPMRcHwynx4ppLr/QXpnDZwYfc6K+6g6A46+YX
	H94FIJTABo7sJ5a+ZDziYYUq9dOcJ2/06eaqRu+6eKyZypqqcRrJYwfYyo2fQtSfP9yekF3wSrr
	gUSXObnQ3n7gUXo7g+C7JCorNCye8/pmb4vH6U3AT13q/6u/Mi9Ri8I0Uq+qldwbqITSQpCjhmI
	+AT8Q0awfws7f88F4yr/rsfElrvQGSLCqt7hjXzG0Rr40HscUDwnV1uiYR977Mn0GRnMKwd5qPU
	4CzABBWT4nRAFHW8LyjMhS1rjCGhJRD7FSJ64Hi20h5zenjej/60cePdmjzFlMXwJjumpctt5Os
	rOy1mPWiZdXOdu0xdVpD0KOdIo/tZcO5qKpy2QK3erbHwFNDqvwBMTpZPP9TaW/isc2JOMSNIBI
	kRsBJp48cBgWXDpNRGGRO6kCVBRIZTeiYp+nGsXtMo4ASYZtHykuDbnTXf1A/TF7HE5/CTqT2bm
	v1XKNibBLorkYGK8VHv0WXTsN4iWyGusaru76VGehQEK19Bwyxg=
X-Received: by 2002:a17:90b:57c5:b0:3bc:4d11:5def with SMTP id 98e67ed59e1d1-3bc4d116f89mr7404801a91.40.1798556750386;
        Tue, 29 Dec 2026 07:05:50 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:50 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Logan Gunthorpe <logang@deltatee.com>
Subject: [PATCH v6 10/29] dmaengine: ioat: convert cleanup tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:42 -0800
Message-ID: <66d46ffecf601b3c00f5eb0eed5e46c79069cb19.1798555165.git.allen.lkml@gmail.com>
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
Acked-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ioat/dma.c  | 14 +++++++-------
 drivers/dma/ioat/dma.h  |  3 +--
 drivers/dma/ioat/init.c |  2 +-
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/ioat/dma.c b/drivers/dma/ioat/dma.c
index ee93b029f9e3d..c7a63dbac6e21 100644
--- a/drivers/dma/ioat/dma.c
+++ b/drivers/dma/ioat/dma.c
@@ -110,7 +110,7 @@ irqreturn_t ioat_dma_do_interrupt(int irq, void *data)
 	for_each_set_bit(bit, &attnstatus, BITS_PER_LONG) {
 		ioat_chan = ioat_chan_by_index(instance, bit);
 		if (test_bit(IOAT_RUN, &ioat_chan->state))
-			tasklet_schedule(&ioat_chan->cleanup_task);
+			dmaengine_schedule_bh(&ioat_chan->dma_chan);
 	}
 
 	writeb(intrctrl, instance->reg_base + IOAT_INTRCTRL_OFFSET);
@@ -127,7 +127,7 @@ irqreturn_t ioat_dma_do_interrupt_msix(int irq, void *data)
 	struct ioatdma_chan *ioat_chan = data;
 
 	if (test_bit(IOAT_RUN, &ioat_chan->state))
-		tasklet_schedule(&ioat_chan->cleanup_task);
+		dmaengine_schedule_bh(&ioat_chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -161,11 +161,11 @@ void ioat_stop(struct ioatdma_chan *ioat_chan)
 	/* flush inflight timers */
 	timer_delete_sync(&ioat_chan->timer);
 
-	/* flush inflight tasklet runs */
-	tasklet_kill(&ioat_chan->cleanup_task);
+	/* flush inflight BH runs */
+	dmaengine_kill_bh(&ioat_chan->dma_chan);
 
 	/* final cleanup now that everything is quiesced and can't re-arm */
-	ioat_cleanup_event(&ioat_chan->cleanup_task);
+	ioat_cleanup_event(&ioat_chan->dma_chan);
 }
 
 static void __ioat_issue_pending(struct ioatdma_chan *ioat_chan)
@@ -690,9 +690,9 @@ static void ioat_cleanup(struct ioatdma_chan *ioat_chan)
 	spin_unlock_bh(&ioat_chan->cleanup_lock);
 }
 
-void ioat_cleanup_event(struct tasklet_struct *t)
+void ioat_cleanup_event(struct dma_chan *c)
 {
-	struct ioatdma_chan *ioat_chan = from_tasklet(ioat_chan, t, cleanup_task);
+	struct ioatdma_chan *ioat_chan = to_ioat_chan(c);
 
 	ioat_cleanup(ioat_chan);
 	if (!test_bit(IOAT_RUN, &ioat_chan->state))
diff --git a/drivers/dma/ioat/dma.h b/drivers/dma/ioat/dma.h
index e8a880f338c65..4bdb1ae937e44 100644
--- a/drivers/dma/ioat/dma.h
+++ b/drivers/dma/ioat/dma.h
@@ -111,7 +111,6 @@ struct ioatdma_chan {
 	struct ioatdma_device *ioat_dma;
 	dma_addr_t completion_dma;
 	u64 *completion;
-	struct tasklet_struct cleanup_task;
 	struct kobject kobj;
 
 /* ioat v2 / v3 channel attributes
@@ -385,7 +384,7 @@ int ioat_reset_hw(struct ioatdma_chan *ioat_chan);
 enum dma_status
 ioat_tx_status(struct dma_chan *c, dma_cookie_t cookie,
 		struct dma_tx_state *txstate);
-void ioat_cleanup_event(struct tasklet_struct *t);
+void ioat_cleanup_event(struct dma_chan *c);
 void ioat_timer_event(struct timer_list *t);
 int ioat_check_space_lock(struct ioatdma_chan *ioat_chan, int num_descs);
 void ioat_issue_pending(struct dma_chan *chan);
diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
index a57024c4b066e..ab5068d601104 100644
--- a/drivers/dma/ioat/init.c
+++ b/drivers/dma/ioat/init.c
@@ -765,7 +765,7 @@ ioat_init_channel(struct ioatdma_device *ioat_dma,
 	list_add_tail(&ioat_chan->dma_chan.device_node, &dma->channels);
 	ioat_dma->idx[idx] = ioat_chan;
 	timer_setup(&ioat_chan->timer, ioat_timer_event, 0);
-	tasklet_setup(&ioat_chan->cleanup_task, ioat_cleanup_event);
+	dmaengine_init_bh(&ioat_chan->dma_chan, ioat_cleanup_event);
 }
 
 #define IOAT_NUM_SRC_TEST 6 /* must be <= 8 */
-- 
2.43.0

