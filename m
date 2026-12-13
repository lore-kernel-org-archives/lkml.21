Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165118;
	b=E69fU2t6lrQt3oYQ5rwO1mLADNCxUezVb7TCQ660Ne23xelEFW1IaPYPMx3YPNq0k2xY
	 M+bkAw7Tf7WCENk0rUtNpP5M+wgMEVjl4DJ7jFlfi+b0af0es1YTxF+BuQDIHVV78ngSf
	 cdjXJxHbeGs+9yrb0Wb2V4nabXN9DwOVSmScpu9rAR/NOl1+R527LwurY9wXSoUzMU3sR
	 RSkp6rZ7VDOJmVsCazvUS09vL0UeDIfzVHsL/eycTWTJ7C6fYCHOxuzmNhncj+jRrprcq
	 VeBIDnfDqO1IoYmjpM0uFvS1I4cMyiYF7HHTaooAZS/PrL2QzLbpFXJ0m2cmtdaP2pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rOM2bbR7VCf9AABgjmD9rT5M35LzMnVjneizg1OJJ/s=;
	b=olFhIq9qqMH/8qVDLJfjS5QgKQIgOBEtiIcnEII5R7l92lbhK4PiXdsyG7nlMjX2GrL+
	 wzM73mhEdkTBOfowOsyPTHcVsFVyjJ5o1gojNWFi/o6jEhlhv9pbqkaRHqVH8+krVdunt
	 j7y3bV3pOMW5xYHH6JYt7zylC5suE10dsnzJVCD1OYXvJhWvX8Vltk0pFdF312B+E4/U1
	 cFJ/n91P5B4c8bSU8CBLMsga72OV3y/6Hc5zD8TiiJvbNsjPXIZCH2wA3hbyp2ljc9E5D
	 4fBEJdwCMHHl7vUlc18JrLk02dvcJV0ur2XhzFyw63tu6u2Vm7IuXw8xR6+0DMSas5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKDmeWzq;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73042606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73042606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKDmeWzq
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b51284667cso230778a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165118; x=1797769918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOM2bbR7VCf9AABgjmD9rT5M35LzMnVjneizg1OJJ/s=;
        b=OKDmeWzq3v2LdIDuZ+09jmedx+NDH302fMTokVsQXkL1aY2gLE1krsFQA+rLL5Wd1K
         3xn9MC1LBIQesfSQI2IcbPolwei9LK68mLuN0/wlEETBkE19NIuaQ025B4PVJYS4kH1a
         IOB2fIOIqJI1uxH6rXwujS5UmOJuaNkQV9MmlHhHPkia7nDk8N8760ZycIlj97asbrtg
         erxWJNFkMz0i9N/h+CUNWGKKrZ9sktdP1eg0nAXaJUAldZ4pjDNKCXJGZbPxYKa5yyLc
         FReGf9EZlSNeJ8QeiH+4iSCmL9LJn5dYZT/qgK+yZCRquiZxREFi3/D/K+gghq4qHale
         FtkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165118; x=1797769918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOM2bbR7VCf9AABgjmD9rT5M35LzMnVjneizg1OJJ/s=;
        b=2pA1TqzDL0o7TqKAuRxc0U90tZn4JWd+8TIXbMb7+zxEKIqs84cMbzmwltBOU74Qpj
         9dBrstmzfHNJZi0Jv76yk1cKilUv7oAyBa9a5uT1D/jbNtmuDMyUX73Fpg7+dDfoXbRW
         GVSxEvaDXdGT43x+gTvl1siLPkV0D2/OcLPKF6zLzlnSYkp7iDDhL5YdPVu3b9DievUR
         iHQYYJ1cNutXSEkYRXeg/b14wlH1LRk8j5nMuoKE9k9PYDuhpGDdfPuvvLDhYpVB9wkJ
         XA1Y03T8/ULkWcEffA7JDhD+0VDwLtEgIZXUKH/mY+y4qNCg9jdtEbxBHXzPaJJJCBJ7
         QVQQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Y9RM2j6reywV18kmpVC9JDyJ+jvogq5AnbV/FxH/J4wluQCciioniMuWCNm4X7Nm34jy6DacrTQ94pc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaIU1qZ9SnXY9DZAcBC5eFWAxxARG9I9KkGSn5vUgnhTTu4CiM
	pMwnE1RI+60LvWAEL/1V/aKsBro4+uv2r1v8Pp1GjZRP6eeDFXo0PiDY
X-Gm-Gg: AZFdTZeJPcVVRyXBlMUmqlvBA6d5SVsus4oIqd5bI4QJoD0niAvUZukdq0QnfuayyL9
	1ceRSlh6fY9rEk1hyaSisaX78mznQMIh4nV+dtjIiawM+IuNCc1+/ZTlTOCT9joNZqqYCEV3XPk
	rUR/bsyL6MGq+ls8859rfC43OLugzZWJVW0tfzyb0W9wtcHYgMBE7sf3vFXdZDymykX9dKP7UmW
	W0bC6e8gozwyzTL5SELImJaUMyDySnnw0JKNVu/lUQxQ9wsGaVQ96KyVqwaSyRJbzl+CAlCgT9z
	G0fDG57fhgTRs9HqW35FSFR8R6RHIIzdrZ24niMxPfV1ObKibbuJgIeEvNSodShyQt0hdWT/BV7
	P4Qk/Fx07ZeysI+Bx9Sch8V+z5dZzVin6jmrnUOcsPsN42p+HwscNjs6nIsDrj1lPQqcipUdbwv
	4TomYmoRsbJpoXP//1RODNTSjhiZ3lJannTvyGixf6sLvA4WnDvuwY47PzJQOJCokwfWV5Xley8
	bLuZb7upvAwSq6za4ZOskd0o8NCbHV8yyF7GJG9KcsxMa4jGOZYiqxq0ERIag/DLjX9vJVw15Zo
	sZZO/QgZ92Xr2NEqLlN8m43G31YzlbZs0Ww0P+wsJdEqKBvBFS9KXLZMLMSpQokBIVD+stNnl7X
	QcAQ=
X-Received: by 2002:a17:90b:2e52:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b8dd48a59emr5251502a91.4.1797165117781;
        Sun, 13 Dec 2026 04:31:57 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:57 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 4/7] drm/msm: Create the VM_BIND fence fd after pushing the job
Date: Sun, 13 Dec 2026 21:31:27 +0900
Message-ID: <20261213123131.1149-5-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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

When userspace asks for a fence fd, msm_ioctl_vm_bind() creates the
sync_file after vm_bind_job_prepare() and drm_sched_job_arm(). If that
fails, the ioctl frees the job without pushing it, although an armed job
must be pushed, and without applying the pgtable updates that
vm_bind_job_prepare() has queued, although it has already changed the
VMAs of the VM. The VM stays usable, and the pages of the VMAs that the
job unmaps stay mapped, while the ops that hold references to their
objects are freed without dropping them. sync_file_create() fails not
only when memory runs out, but also once the system-wide file limit is
reached.

Create the sync_file only once the job is pushed, as etnaviv does, so
that the ioctl cannot fail anymore once vm_bind_job_prepare() has
succeeded. If it fails then, the ioctl still returns -ENOMEM, but the
job runs.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-265481@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v9, for the first issue in Sashiko's review of v8 patch 4.

The scheduler may free the job as soon as it is pushed, so for a pushed
job, the error path skips vm_bind_job_unpin_objects() and
vm_bind_job_free(), and nothing looks at the job anymore. When
sync_file_create() fails there, the out-syncobjs already have the job's
fence and the in-syncobjs have been reset, as for an ioctl that
succeeds, and only the fence fd is missing.

msm_ioctl_gem_submit() also creates its sync_file between
drm_sched_job_arm() and drm_sched_entity_push_job(). This leaves the
submit path alone, as a submit that fails there has not changed a VM.

This applies on top of a2c546e13376 ("drm/msm: Wait for VM_BIND jobs in
msm_gem_vm_close()") in msm-next, as it creates the sync_file after the
update of vm->last_fence that that commit added. Trees without it need
an adapted backport.

 drivers/gpu/drm/msm/msm_gem_vma.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index c1f8a112d479..fbf35a30313a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1573,6 +1573,7 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	struct sync_file *sync_file = NULL;
 	struct dma_fence *fence, *last_fence;
 	int out_fence_fd = -1;
+	bool pushed = false;
 	int ret, nr_bos = 0;
 	unsigned i;
 
@@ -1692,15 +1693,6 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 
 	job->fence = dma_fence_get(&job->base.s_fence->finished);
 
-	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
-		sync_file = sync_file_create(job->fence);
-		if (!sync_file)
-			ret = -ENOMEM;
-	}
-
-	if (ret)
-		goto out;
-
 	vm_bind_job_attach_fences(job);
 
 	/*
@@ -1710,6 +1702,7 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	fence = dma_fence_get(job->fence);
 
 	drm_sched_entity_push_job(&job->base);
+	pushed = true;
 
 	msm_syncobj_reset(syncobjs_to_reset, args->nr_in_syncobjs);
 	msm_syncobj_process_post_deps(post_deps, args->nr_out_syncobjs, fence);
@@ -1725,10 +1718,21 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		to_msm_vm(vm)->last_fence = last_fence;
 	}
 
+	/*
+	 * Only once the job is pushed, as an armed job must be pushed, and
+	 * vm_bind_job_prepare() has changed the VM already.  So if this fails,
+	 * the job runs nevertheless.
+	 */
+	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
+		sync_file = sync_file_create(fence);
+		if (!sync_file)
+			ret = -ENOMEM;
+	}
+
 	dma_fence_put(fence);
 
 out:
-	if (ret)
+	if (ret && !pushed)
 		vm_bind_job_unpin_objects(job);
 
 	drm_exec_fini(&exec);
@@ -1738,8 +1742,6 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	if (ret) {
 		if (out_fence_fd >= 0)
 			put_unused_fd(out_fence_fd);
-		if (sync_file)
-			fput(sync_file->file);
 	} else if (sync_file) {
 		fd_install(out_fence_fd, sync_file->file);
 		args->fence_fd = out_fence_fd;
@@ -1751,7 +1753,7 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		 * previous jobs of the queue may not have completed, so its
 		 * queued updates must not be applied here.
 		 */
-		if (ret)
+		if (ret && !pushed)
 			vm_bind_job_free(job);
 	} else {
 		/*
-- 
2.43.0

