Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658368;
	b=diJpo1mj29dh9s4nPZhSXpxZBYTmY4whX8VZXD51u7SaabuswpdFdg0zqeOF/SVsCmYP
	 n16NWo3eR4bk0+FHMDBkLogwoIq/FeymXRLQLFoFMiiRNa3kI9GwJDeW12bZ2zy0hAsf4
	 F1J4lyVesfXMerIVsNWKYEgYZPZKbyDdkHPtCF33wiKzpnwEtmpU9k987zHuZmvaj3wXg
	 2MFA9TYmr3xoCz6Hbno5O+L/ufl+80z9DYyu0RhTBwJfDcLpVDKapbS+nDGyIPLz+EYv4
	 Jzww9Psuqli0GBZs216fSMlvk+IjF9BbM33RAD9YDNH/MKvWryu4okxg/ofVmLIfskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
	b=EufSBZSWf3iJ9qTVlqrdvxECaSbK1ZutxTzyXxJ92sZe6xpQ6Y3vmlwazgrjuvTEyd1Z
	 CK4Yac1UA7Lx9gjrqdaEIOKpSropA7Toa6sOzqnnTmIw5dl7hY8kKaxa+64p9KfeaAx2E
	 yjaPfEhL2Y5srByKqVpoCsBh5ErTeUVV4WH9HDi+qUV+Q/V1b93h6+R4p/qZSm/RLnnkN
	 mXMeSTHsxx35kJG/TjDpvAiy0Vkee3WrnO8H1X3MYH+OeB62trefxSQu81hyywV3PAcVN
	 vUOdXl7yB+4518i1g8lcfBaAiS6zBhhhvseLLGq2ZTvINFfvM06uwaEhbVIRXGxpV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItTzvb1X;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78CB606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78CB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItTzvb1X
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4e177dcdbceso885764fac.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658366; x=1798263166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
        b=ItTzvb1X0S8tlerAWIzGVypE+fktqzdm8UrmQvPkjNmWyozQHaleZxIUFUsRPHDepD
         D2OkbrgApPFLYxJf4Kxp9r0cy2JnDw+JlTWE6m8KI4u0X/PuoA2y8XODXqvoWrY3LoGf
         4TP3kuDnPUmWxULioByjizqJUaPkQ34/tvkAaDFa4wcBf6oouIpqLsVNxFDgZltqarfD
         HyYSF5ssb3LsPxJukI7ke1d4YuCopbzd3dJCW6l9Mr+iwIkLsBmpKwWjh9vVukkSIaIt
         0GaBfMTTxEONAPFxz+DyQXLKto5ZsM4qWTIdHOS4UjL+2tcGy0uq97h1in7MVKJQoloF
         osUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658366; x=1798263166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
        b=utViXtt6wGHzp+87aX+CHVHpK9efatO5K+6LREly5XiMFN7vu4ixF1Yehr5pMWvWeW
         6UDEUZqYCOUyRSx/MCrUNosV1Iq/E66wJu4jvpFi2wWHIu2FmofWeoSIlzAjU1I2LnaG
         wLeKfxvUlt1/7jon86u/UXEyuMIFvkeLLpDe2dD7aDnRSh2xTs/p64GBZZYog1NoRqVJ
         tGP/a4RgYLaUzMdZB41qf4XYxIn518pQ2zne5mG7n4+oADZ40Y1iRqk8HnlNQarvrPb+
         c9GZQh07FhwRqjixWQABOSc6gG0vi+oDLpXhpySWVLV7JwlgMI99BG9+GHbn0P8MJL1s
         jQ/Q==
X-Forwarded-Encrypted: i=1; AL+hErGlvbp/NRC4yAjF8iSFaur+rWD8zX1m4qiG0lnkoU+rhjnuFg0n6jDEoGcKd1xZtpItJ0DZAoW8hfTsF+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/SeO8Fk6toy42W7aDI0QDeYbOLkJlSEV6CIuh3ngmamFwsN7s
	/3NMXLZtsxFY/BEdJazfzLHhlaCeHq8mTVgU+KvT7kjAEPzmUEWDJsBl
X-Gm-Gg: AZFdTZdrCeiV2GpilYRmX/zrDUtTVqQ/rCcDEBFHFR52jrsPFPz2+Fn4NDmTHBlyRl4
	UtWg6ofUNndNpR50k1CRdA5Fe753dC18M/6k41iKZNVt77rMKSjI/91rcBzVMJS9QCkMp+/goDv
	u5+VMbu28hkhBKwKfv3xSxS8pqzXHPzSlz/s15Fqgae4IdtbNiVnD4f2BAcv5sHbR5RNKFfilNe
	eEAsD8OWNF2In8XkjbKTb19WEEoXznGaPdb40+LtK/TrquAthpirzoWijJOroOzq91+1N4pWE+v
	rgmO2RIZViLmpZvXunNkKVMtoPhvs1oRH59K0sqsHW0Xgv0N8VEvD5ttpUEWhq9kpnwN+F0Vgct
	iEFRaDQQXV2Ymi1ET5rSAUmqGG1xD1gTjSYZVHKBi/Cx42+Wqr5Lw0lQYNdGI/mdq+hMbOV213l
	KTV1QCzdncPsXNfkBIdpzy2wbHxpsOBz5cYNimRAucgrjE6+Qd3beln5vxE1cRrcLcCnmocNLqk
	cwvzmaBKLkmwYB7bok2SWp2JMTPeoCdKi+6OYv2c69yM+43nVX/8uFfF3kHrfa+NaNCeUEDfy5V
	De0Rbnk6vXJy7cfU1m5uXERp9vispqYL3IhNHbYW4oy4VkEMigYgVF2mMSXw3MnbI2M=
X-Received: by 2002:a05:6871:4410:b0:475:e066:7714 with SMTP id 586e51a60fabf-5121f6e6615mr566762fac.27.1797658366512;
        Fri, 18 Dec 2026 21:32:46 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:38 -0600
Subject: [PATCH v2 2/4] drm/imagination: Serialise the job timeout handler
 with hard resets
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
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-2-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=4038;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=GB2Yg9gRBVUG9vgTijQjn8fo7rUMAGrSeYm1pTZs1vo=;
 b=W6df+Zg3duYJapfx0+pDvPGXNKQmJixTbedR7H8dG/ql+bOLtnNmQD5yPRV4D7xtVmnzhpiej
 prtuMoHhtV4CllIbcMZKhfvgB5uMNS8uPdB2q9jb7i4wb40eOO2uOzR
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

The job timeout handler and a hard reset can stop and restart the same
queue at once, and both walk the scheduler's pending_list without a lock.
Take reset_sem for reading in the handler. If a reset ran before it got
the semaphore, the job is lost, so just fail it.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_job.h    |  3 +++
 drivers/gpu/drm/imagination/pvr_queue.c  | 22 ++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index d51c57cf9332..86de00658cda 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -325,6 +325,9 @@ struct pvr_device {
 	 */
 	struct rw_semaphore reset_sem;
 
+	/** @reset_count: Number of hard resets. Only changes with all queues stopped. */
+	unsigned int reset_count;
+
 	/** @sched_wq: Workqueue for schedulers. */
 	struct workqueue_struct *sched_wq;
 
diff --git a/drivers/gpu/drm/imagination/pvr_job.h b/drivers/gpu/drm/imagination/pvr_job.h
index 3f237d4f47d9..9d7e00eddf84 100644
--- a/drivers/gpu/drm/imagination/pvr_job.h
+++ b/drivers/gpu/drm/imagination/pvr_job.h
@@ -35,6 +35,9 @@ struct pvr_job {
 	/** @ref_count: Refcount for job. */
 	struct kref ref_count;
 
+	/** @reset_count: Value of &pvr_device.reset_count when the FW got the job. */
+	unsigned int reset_count;
+
 	/** @release_work: Work item releasing the job. */
 	struct work_struct release_work;
 
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 15eb42326fd5..6cf8081e2a1b 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -674,6 +674,7 @@ static void pvr_queue_submit_job_to_cccb(struct pvr_job *job)
 	 */
 	atomic_inc(&queue->in_flight_job_count);
 	pvr_queue_update_active_state(queue);
+	job->reset_count = job->pvr_dev->reset_count;
 
 	xa_for_each(&job->base.dependencies, index, fence) {
 		jfence = to_pvr_queue_job_fence(fence);
@@ -866,6 +867,7 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 {
 	struct drm_gpu_scheduler *sched = s_job->sched;
 	struct pvr_queue *queue = container_of(sched, struct pvr_queue, scheduler);
+	struct pvr_job *bad_job = container_of(s_job, struct pvr_job, base);
 	struct pvr_device *pvr_dev = queue->ctx->pvr_dev;
 	struct pvr_job *job;
 	u32 job_count = 0;
@@ -875,6 +877,22 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 
 	dev_err(sched->dev, "Job timeout\n");
 
+	/* Keep a hard reset from stopping or starting the queue meanwhile. */
+	down_read(&pvr_dev->reset_sem);
+
+	if (bad_job->reset_count != pvr_dev->reset_count) {
+		/*
+		 * The job is lost, but the reset didn't see it: the scheduler
+		 * had already taken it off pending_list.
+		 */
+		atomic_set(&queue->ctx->faulty, 1);
+		dma_fence_set_error(bad_job->done_fence, -ECANCELED);
+		dma_fence_signal(bad_job->done_fence);
+		up_read(&pvr_dev->reset_sem);
+
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	/* Before we stop the scheduler, make sure the queue is out of any list, so
 	 * any call to pvr_queue_update_active_state_locked() that might happen
 	 * until the scheduler is really stopped doesn't end up re-inserting the
@@ -913,6 +931,8 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 
 	drm_sched_start(sched, 0);
 
+	up_read(&pvr_dev->reset_sem);
+
 	return DRM_GPU_SCHED_STAT_RESET;
 }
 
@@ -1410,6 +1430,8 @@ void pvr_queue_device_pre_reset(struct pvr_device *pvr_dev)
 	list_for_each_entry(queue, &pvr_dev->queues.active, node)
 		pvr_queue_stop(queue, NULL);
 	mutex_unlock(&pvr_dev->queues.lock);
+
+	pvr_dev->reset_count++;
 }
 
 void pvr_queue_device_post_reset(struct pvr_device *pvr_dev)

-- 
2.56.1

