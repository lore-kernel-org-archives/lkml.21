Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730026;
	b=T8lzd/LotxNyy47s1lUuX4mt3UNHaDWUf+ZDrZvDLSofz8sRwHfHLGIcn+5leWhQWJdW
	 HHupSkBGdpTbBLZB9Chs0ZKiWGyyaHHr38z2rw1/xR1cX/LmCQp8Z7LRZp4t4xo5iMy69
	 v55ZUuE0K4FLCtYlxNBPDkvpaY4XXkDbm1aKJCts+XHlqAZ0MzySp445V1HABMrG0fq2Q
	 m+QGC1jg1yWDFq9rvP8t9y3Z9/jdB20kpMS/mXoqQSWrk9ZOUJfQePu27DFfUKkhP5aRa
	 In4PvkG2GrBj3an4KAxHx09rL46LSNJ0Px4UX9LSSZwkP4iej7a/ifyA3mjl2F5QNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
	b=fKQRWlmYGCBWq/ruGJgd6v7o5Vr1ZVtkke+YMSC29GDSUfImq31RJygYel1WBUDNqMna
	 Iv3AnpD5TmQnHN5lTwkNvfcRi+I9nNor+VUThHIos7VwQp77d3oslOLcIsmNkOmdAbcAJ
	 nSdy0VsQspgHbc9nqYbevpEzoscjivfdWPuJ2cg4w72EubtIi4HBgv+V5QghVU7mSPd+s
	 o07jGuT0/VxrxWyqPKC62rgUWibc6nl+k5CVZO5HACwuooxJLrTNqukymSxvDQoASQ1X8
	 rUMJn1vp50cq3m2Tg74y/uRO7xtpCojKNTVWWyuIGKc1tw5aOAlXLgDTu/cgcMpmahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6iRTT7S;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0094606A6A2
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0094606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6iRTT7S
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71dfc4c7511so1619557eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730025; x=1798334825; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=d6iRTT7S23eMCKm/JLda2xJqdoEco0s0uVNrXnJr5jEyHP+I7pGpJ6fnu2njqKW6wP
         9HxAjT5pI7x+0HIB+6vuvSh/cICEet2p+WKq3PbcXYxk840RCxI0lb1z6max6S2e/F9w
         raeOV1s0d/ZReNeKlz8jWTU6FjS9Oll4CEEe2X9hk3+iOcjgmwKtxENZEWYrCdbbk4Q7
         gfr4fNFL9Dkaa57MErJF9V+odpdWb7nbSC6qHoWxs66skOlEM1D/u/2U98RG0xyeIwax
         7X0FO1/wGhMjZSIkNN+L3Hy+lz47XB2esA1kXw7ge+dZ3+j955S8OEkQnDaM8Ov1B+uE
         OK+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730025; x=1798334825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=lDcWsRRPWEP3XsORB9wCq89rfpyR6t1WEVd1pst/OrhGKZRJimvLVDYD4sshf1m19m
         O7GwYCbJ4XneCJI+g5AtaddTqkN39Zb1FY66DdpQmNHRaizVd9JS+P0ShYT/7vGbatV3
         WgfXqoe0TdufA9jERMgCvlaosXWuD6yh0mXrvFE77uuo3yGuYPIgossJAcKw6M3QITaK
         umhJtxMMGoL4zB/l3EqYTlAMrhWqb83WMwpw5cljIG61WvC8kB+Wg/bfmdgjrN6MOPyw
         +JgHTgvDE4ou6Elcoy9hOPVbXjPj34xH838rW5lVqolQW21NDhiDpm0BAPrt+XC37AoJ
         lo8w==
X-Forwarded-Encrypted: i=1; AL+hErG2jcyQb1uOnSMLXRhGY1Nrhcf6mqres35u6oP29/ndnihFZcyRKqTECKuSgVaS++Y5nJKNqWGUtJgm5iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgOxzEpoBz0PwX3uAIJDkXrMeCQm2Yqc+Yhs8sJ5rZ6tU14zOj
	II71/7PkR1JEHtTP5syc9fwX3zY7kE9/u51zO2CgZEm2KcrO2SPSOBpM
X-Gm-Gg: AZFdTZfiBc6HmJJAx4lkWjLzkHv3MtjABAxZOO0BzntXwc5LxDCSvR4VqG1RK5sRdNE
	0m5ghGzyOmUoMdoUAnWyUaOacYc3qqIV0mlzwBRQmnD7ILK2Zxyd+M15NA9QkhVuRpTNpGh1QLd
	p13ZclmPUJV4RwFDdwzCseHl79/CUpLTbAa9JOIn3HWByrXaQ/tmpM7Zh6wctG02UMNJKROCPgv
	g01OQsGO5rkACwpnOCYZ7yCb2iQB4DpDGZJNFEMPjY5Kwwn5YWiQi57FbmU4xCJGAwQZ2/RFrvs
	XYYepGaF6esAicI+6Z3J9vz72BXy/4TAyhDN7dIqx5zEYOP93XN+SjmFS4NbGuaNrBTGajvD6oh
	7HT+YQBJ71+vgruvjf49GqGiVxiTnsnUNPRxz5gQNZRnh+zLL4dQU+mcLLHttFWHS1Pz3iPQqpO
	0q4ifcAalnkgdXbld+b5gxZ99oNwqMaJl+u0sMFz2hMuA9Ms7zH+7c2BqAg0MA/eoyDGeFX/llz
	pCyP2K2raq0hdKRXiBvwP9lM4k6whQFpbOthv9EshoZxLWULu8om/QQGaxgLc30OD+BCxVB4NBU
	m19ce0AhjXRaIW7F+XkJQQXZ11DDd/0PrN57vvLRjEDf5rXLbYbTsVNIN9+MNDequmcMlYICZue
	EX5YLOznrCV8m3IBYSv7sdAJbl1TBgL1cys2rZ3f4LxoYXNqK5iMiTzMa95zpzbQ7N+JjQju+Q3
	TpW1PXHafsSZE6EYLr54zNx0sJ99j/igwj19zEPUZbz1h+zvuly4syNMY0uz1pj7nDDAII+E6GS
	QcJkJ/xO0us2yqHn5w2CPKLsQ==
X-Received: by 2002:a05:6820:4de1:b0:71a:fec1:da65 with SMTP id 006d021491bc7-72ecb1f32c0mr1532752eaf.46.1797730024721;
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:18 -0700
Subject: [PATCH v6 09/16] dmaengine: sun6i: track paused virtual channels
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-9-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If a transfer completes while its virtual channel is paused, the
allocator can start the next descriptor before the client resumes
the channel. A new issue_pending() can also put a paused channel
back on the pending list. Conversely, resuming an unassigned channel
can leave it waiting indefinitely if no other transfer completes.

Track the pause state under the channel-assignment lock. Keep paused
channels off the pending list and retain their queued descriptors
until resume. If the active descriptor completes, clear the hardware
pause request and release the physical channel for another user.

Read back the pause register before returning so the posted write
has reached the controller when the client inspects the transfer.
This does not confirm that outstanding data transfers have finished.

On resume, requeue an unassigned channel with issued work only once
and schedule the allocator. Clear the pause state on termination.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index a03ceeaa6f9a..dea496bed807 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -558,13 +559,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 		pchan = vchan->phy;
 
 		if (pchan && !pchan->desc) {
-			if (sun6i_dma_start_desc(vchan)) {
+			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
 				 */
 				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
 					pchan->idx);
 
+				/* The next owner must not inherit a pause request. */
+				if (vchan->paused)
+					writel(DMA_CHAN_PAUSE_RESUME,
+					       pchan->base + DMA_CHAN_PAUSE);
+
 				/* Mark this channel free */
 				vchan->phy = NULL;
 				pchan->vchan = NULL;
@@ -956,10 +962,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
+		/* Flush the request before clients inspect the transfer. */
+		readl(pchan->base + DMA_CHAN_PAUSE);
 	} else {
 		list_del_init(&vchan->node);
 	}
@@ -981,11 +990,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 	pchan = vchan->phy;
 
+	vchan->paused = false;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
-	} else if (!list_empty(&vchan->vc.desc_issued)) {
+	} else if (!list_empty(&vchan->vc.desc_issued) && list_empty(&vchan->node)) {
 		list_add_tail(&vchan->node, &sdev->pending);
+		sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);
@@ -1015,6 +1026,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1095,7 +1107,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0

