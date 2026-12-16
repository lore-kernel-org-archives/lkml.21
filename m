Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452244;
	b=Mkp3DJleNQmrsyZ2+tryYR+3K2ZZpYPO5xWu0hY2Prmw+xlUchLMjTrxBiwt3ftzyFNn
	 OQMkrE2G23QZz2rPzh199OUyURRKfnIjn+Yh1GmH70oDEBFR1G2UsIscu3wfrZDbckVac
	 ukfBTjClmz6MgSF1dAc40uN5jojL5+TC38aENbpRD0rdJ1mYlFdGtZbdDwymL/c8APCwY
	 jeQ8+ED9hoT5kKjfL0GFfPbvK7124raOAKk08+Q0V2/MER97ajgwA96zNnz04a7ZfY3wz
	 hyrfp6fJn8qXn3E0im4/y7j/lkKt06hocDF5vI9L9GJcLaasOWXRRGR+d9ccKISmdeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JohogolmpuQSh/Bna0ngle2iwUHiRId6jTjiGYY0Tlk=;
	b=ij8hUCPtFQEqmJ0pgm3DdOjiiNoslbcSeKfR1iO54qaMETfY9rKuqdovimQFL8dvs59m
	 R2TEfrler+aA8XWliIwWU4s91a7CF5M7qh0r4MTdHedfyx0NPZ+W+TQyZbsJVBA3Q7E+5
	 fGVs5Ap4jYn0JrRA9eaj35nK5ZgamlTAAH5/7aDYAxIVj5nZ0fFq5juldvE37EQLnAlXG
	 wqsQxhyAI4Rz5gQO5aqImxfcBwexVT3eMTYLDj74sR4/ovfUmahg9JP/pCGIShSX3GMzJ
	 Tu4Lk6u26ntk6ZsvFiAETAf6MQluL+LDOY5xaWiHZt9ejpUwd4SkHPoXPcRJquX3+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGtU5FvD;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16F7606A689
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16F7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGtU5FvD
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db763cec7so2130692d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452241; x=1798057041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JohogolmpuQSh/Bna0ngle2iwUHiRId6jTjiGYY0Tlk=;
        b=xGtU5FvDF+QeiGaXoKA6DOeRlQ2aX9OIcpsfeG995CV/lG25plKs0utmGtUxX+W2wS
         Diae2tS3nQlQI+6eKLA+K/8JEuQxtx8JbzXgw1zibKFAapZA2EUGEXo/Kp0R7hc2CToY
         ri+XiaLYCkDTTdLO+dQ1jHFe730F9t+hGk1DAF5MbCnVjKsKH3AS4oSLFFop8OGmkVeI
         O7gzDJ0qE1PcKjSCO0S3iXIAFP48zu3YBBqRVoTqAf0Ar31J5Wq8vYuu91+3/Wnv/mVn
         jEvgD2/U8Y6jRY2dombfITrHGesuRAyQ+Y0lewVCDBjqH3BO2EmYvVX+l2eBB7x3kpPf
         AMiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452241; x=1798057041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JohogolmpuQSh/Bna0ngle2iwUHiRId6jTjiGYY0Tlk=;
        b=qE7dXQ6B0/kGOHRJEfYvu/kPFUr6YpExPJdBG0aiUlnBrXepfQk8Lmy9CXNLiNrO6y
         fJsA0llsBAcsmJOsj43XGtvzyadjTOdPgfsoIlzeaEX9uFk/ze9zH6Iaq+hscylAsEpa
         tzXXggMWZ2/Oa8LoEDl164xwrjYwloQ/Y7lFE/S3pUPECoV+DXkpa8+qdLQycyU1PLjG
         NSsxTgySvqt/fK9Vx3l+S5TAwzLe3OG30R5slWOYWsarsK5WdHVE2Q51bHOBC5HjSv8F
         EYD6ufmIAYFTm6rEKaUibbVHkqrK0Xgee9CITQEbYgQ52c1b19DCdcGoZDOd10E3SJ1t
         vipg==
X-Forwarded-Encrypted: i=1; AL+hErEn2hDL1QjUaVhLam80BCjlaZwobpruxZtON/q28+HnvN+KiQCrMvOW2W3r/N/Z+m85ZvNKS4/rVnkkDKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbXhl4wVYGAyqWLNrD/yB47+BysCfqRMCAkLaUp/5bPj6RXNIf
	3iB3zISQ0sZIwmJpIekF/y0RHElx55/wjlvtU2hR4BjsmUOcSIcpl2cK
X-Gm-Gg: AZFdTZdpRRivvgWXLV0JN/F/p60xPVwM46bFzSr8ZLFsEHoYLCVgQlwtyVxQ+tva9pQ
	gjEbFT1Cex0cvwfa6BZELO+uXvQLgcj9ZrzWTQlPh84ojf809i2PloomZaOv1Thr0IA6ByROI/s
	enr97nWkxX6dzKkSS2ZypZMOKdOZiBPe+mlWGIXtbB1B70OCduwoOWFCgbQC5sP+sAyebrCuD+0
	8IucusrdocGb3V11sCpuaiZrYkE9Fr/aA1DqU/xnVDPlz+RRUje60oQBqIhBaah/OGfcz+Eukzx
	RPWdkDKzBGuCrEfiUMvZsXdktT0opl7ghxolsQNonszRtXjxpsgPEI5IEVQ6KBewx9G/ZK8bTao
	kGMtHAY2MPX71tMD7j7quvD+pMwkfEl4UjIkALKTA0NFJ56K9mosYeAVbfuD7lVC/4wS1lz5y/e
	hMizDfCBSk8aD9m8QpzzwcKVkJameWq3xSTdA9zsczTCwoEISA4IkHlzhF2doD9j+qEZPMZQvGL
	ZSR3IyM9Bv8zYA6lZNzqkezxiSEwBoY21qVxL9r6AsRFhcmmLjjSuohXSb8eWY3csBLqCBj74QS
	3twVm3CYI7J8j1BpeTgTWc6RRFjDK0z2hlMc4qL0YGm80kVnOj+P8P6pytSdWFcUapZyLhydW+n
	dbAaKbAhS048nOkdi5IEOK7N1my2JqHgkyzT2H2U1Ueu6TmuMNfI7eBj3/rYQ+R2j
X-Received: by 2002:a05:690e:4808:b0:67d:b5cd:d97b with SMTP id 956f58d0204a3-680a43c4852mr822223d50.45.1797452240463;
        Wed, 16 Dec 2026 12:17:20 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm989085d50.14.2026.12.16.12.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:19 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:19 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:12 -0500
Subject: [PATCH v7 5/8] drm/amdgpu: queue the devcoredump worker once the
 recovery is done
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-5-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=13623; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=1ogD77Bea+WZjzuoPyNgJeMoNf0SJL2DnMSB0yusSxg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh4x+SM9L27hdlNT+a9Lzphd+yPe1sj0X+2fbjrLI
 6+bMWeXdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnrpGkaGJYmpVy8+SE37Zqe1hXPRDXmfiS76p5VXe6vMPKvtfkzXgOGfzpTazot
 8a1YI8eZPcarYX3H6jG/xn6R59QdlBXb/d9vPDQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_coredump() is called from the job timeout handler before soft
recovery, queue reset and full reset are tried, and it queues the worker
that formats the coredump right away. Since commit 7b15fc2d1f1a
("drm/amdgpu: dump job ibs in the devcoredump") that worker reads the
IBs of the hung job from the GPU, so it reads them while the GPU is
being recovered.

Only capture the state in amdgpu_coredump(), and queue the worker once
the recovery is done: at the end of the timeout handler for the
coredumps taken there, and at the end of amdgpu_device_gpu_recover() for
those taken during the reset. A captured coredump now waits for that, so
don't capture another one while adev->coredump is set. The worker takes
the coredump with xchg() when it starts, so queueing it twice, as a job
timeout that ends in a full reset does, is harmless.

The recovery can also fail, leaving the GPU in an unknown state or off
the bus, and amdgpu_device_gpu_recover() returns without a reset if a
RAS error is pending, leaving the reset to RAS recovery. Record the
result of the reset while still holding the reset domain lock, rather
than after dropping it, so that a worker taking that lock to read the
GPU sees it, and don't read VRAM if the last reset failed or a RAS
error is pending. PCIe error recovery takes the same lock but never
recorded its result: record the failure of amdgpu_pci_slot_reset(), and
clear the result once amdgpu_pci_resume() has brought the GPU back.

At teardown, don't format a coredump that was never queued, since it
was captured by a reset that may still be running. Free it instead,
after flushing the worker. drm_dev_unplug() runs before
amdgpu_coredump_fini(), so don't capture or queue a coredump once the
device is unplugged.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 92 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       | 20 +++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          | 20 ++++--
 4 files changed, 111 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 5dbc20985a00..caa327d04891 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -36,6 +36,9 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
 }
+void amdgpu_coredump_queue(struct amdgpu_device *adev)
+{
+}
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 }
@@ -242,6 +245,13 @@ static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
 		le32_to_cpus(&buf[i]);
 }
 
+/* Not if the last reset failed, or RAS recovery has yet to reset the GPU. */
+static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
+{
+	return !atomic_read(&adev->reset_domain->reset_res) &&
+	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -345,6 +355,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			bool aborted = false;
 			int idx, pm;
 
+			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
+				break;
+
 			/* The aperture path doesn't check for unplug itself. */
 			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
 				break;
@@ -636,10 +649,16 @@ static void amdgpu_devcoredump_free(void *data)
 static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 {
 	struct amdgpu_device *adev = container_of(work, typeof(*adev), coredump_work);
-	struct amdgpu_coredump_info *coredump = adev->coredump;
+	struct amdgpu_coredump_info *coredump;
 
+	/*
+	 * Take the coredump, so that queueing the worker again while it runs
+	 * finds nothing to do. Until the worker returns, work_busy() keeps
+	 * amdgpu_coredump() from capturing another one.
+	 */
+	coredump = xchg(&adev->coredump, NULL);
 	if (!coredump)
-		goto end;
+		return;
 
 	/* Do a one-time preparation of the coredump output because
 	 * repeatingly calling drm_coredump_printer is very slow.
@@ -649,7 +668,7 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	coredump->formatted = kvzalloc(coredump->formatted_size, GFP_KERNEL);
 	if (!coredump->formatted) {
 		amdgpu_devcoredump_free(coredump);
-		goto end;
+		return;
 	}
 
 	amdgpu_devcoredump_format(coredump->formatted, coredump->formatted_size, coredump);
@@ -659,9 +678,6 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	 */
 	dev_coredumpm(coredump->adev->dev, THIS_MODULE, coredump, 0, GFP_NOWAIT,
 		      amdgpu_devcoredump_read, amdgpu_devcoredump_free);
-
-end:
-	adev->coredump = NULL;
 }
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
@@ -673,18 +689,29 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	struct drm_sched_job *s_job;
 	u64 ring_count;
 	struct amdgpu_ring *ring;
-	int i, idx;
+	int i, idx, dev_idx;
 
-	/* No need to generate a new coredump if there's one in progress already. */
-	if (work_busy(&adev->coredump_work))
+	/*
+	 * amdgpu_coredump_fini() frees a coredump that is never queued once
+	 * the device is unplugged, so don't capture one after that.
+	 */
+	if (!drm_dev_enter(dev, &dev_idx))
 		return;
 
+	/*
+	 * No need to generate a new coredump if there's one in progress
+	 * already, either waiting for the recovery to finish or being
+	 * formatted.
+	 */
+	if (READ_ONCE(adev->coredump) || work_busy(&adev->coredump_work))
+		goto exit;
+
 	if (job && job->pasid)
 		size += sizeof(struct amdgpu_coredump_ib_info) * job->num_ibs;
 
 	coredump = kvzalloc(size, GFP_NOWAIT);
 	if (!coredump)
-		return;
+		goto exit;
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
@@ -757,13 +784,35 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	/* Update the current coredump pointer (no lock needed, this function can only be called
 	 * from a single thread)
 	 */
-	adev->coredump = coredump;
-	/* Kick off coredump formatting to a worker thread. */
-	queue_work(system_dfl_wq, &adev->coredump_work);
+	WRITE_ONCE(adev->coredump, coredump);
 
 	drm_info(dev, "AMDGPU device coredump file has been created\n");
 	drm_info(dev, "Check your /sys/class/drm/card%d/device/devcoredump/data\n",
 		 dev->primary->index);
+exit:
+	drm_dev_exit(dev_idx);
+}
+
+/**
+ * amdgpu_coredump_queue - format a captured coredump
+ * @adev: amdgpu_device pointer
+ *
+ * The worker that formats the coredump reads the GPU, so it is only queued
+ * once the recovery from the hang has finished. Called after that recovery,
+ * whether or not a coredump was captured.
+ */
+void amdgpu_coredump_queue(struct amdgpu_device *adev)
+{
+	int idx;
+
+	/* Once unplugged, amdgpu_coredump_fini() frees it instead. */
+	if (!drm_dev_enter(adev_to_drm(adev), &idx))
+		return;
+
+	if (READ_ONCE(adev->coredump))
+		queue_work(system_dfl_wq, &adev->coredump_work);
+
+	drm_dev_exit(idx);
 }
 
 void amdgpu_coredump_init(struct amdgpu_device *adev)
@@ -774,8 +823,23 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
 {
-	/* Finish deferred coredump formatting before HW/IP teardown. */
+	struct amdgpu_coredump_info *coredump;
+
+	/*
+	 * Finish deferred coredump formatting before HW/IP teardown. On
+	 * removal the device is unplugged by now, so the worker can't be
+	 * queued again.
+	 */
 	flush_work(&adev->coredump_work);
+
+	/*
+	 * A coredump captured during a reset that is still running is never
+	 * queued. Don't format it here, as the worker would read the GPU in
+	 * the middle of that reset.
+	 */
+	coredump = xchg(&adev->coredump, NULL);
+	if (coredump)
+		amdgpu_devcoredump_free(coredump);
 }
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 7e941423a456..39c5ecdb170c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -70,6 +70,7 @@ struct amdgpu_coredump_info {
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
+void amdgpu_coredump_queue(struct amdgpu_device *adev);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
 void amdgpu_coredump_suspend(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 1a004d50cede..9894a5405825 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5869,6 +5869,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
+	struct amdgpu_device *tmp_adev;
 	int r = 0;
 	bool need_emergency_restart = false;
 	/* save the pasid here as the job may be freed before the end of the reset */
@@ -5921,8 +5922,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 
 	if (!amdgpu_sriov_vf(adev)) {
 		r = amdgpu_device_health_check(&device_list);
-		if (r)
+		if (r) {
+			atomic_set(&adev->reset_domain->reset_res, r);
 			goto end_reset;
+		}
 	}
 
 	/* Cannot be called after locking reset domain */
@@ -5964,9 +5967,18 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	/*
+	 * The coredump worker doesn't read the GPU if the reset failed. Record
+	 * the result before dropping the lock, which the worker takes to read.
+	 */
+	atomic_set(&adev->reset_domain->reset_res, r);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
+	/* Format the coredumps taken during the reset now that it is done. */
+	list_for_each_entry(tmp_adev, &device_list, reset_list)
+		amdgpu_coredump_queue(tmp_adev);
+
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
 		amdgpu_put_xgmi_hive(hive);
@@ -5975,8 +5987,6 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		dev_info(adev->dev, "GPU reset end with ret = %d\n", r);
 
-	atomic_set(&adev->reset_domain->reset_res, r);
-
 	if (!r) {
 		struct amdgpu_task_info *ti = NULL;
 
@@ -6522,6 +6532,8 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 			list_for_each_entry(tmp_adev, &device_list, reset_list)
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
+		/* Keep the coredump worker from reading the GPU. */
+		atomic_set(&adev->reset_domain->reset_res, r);
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 		adev->pcie_reset_ctx.reset_prepared = false;
 	}
@@ -6574,6 +6586,8 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
 	}
 	amdgpu_device_sched_resume(&device_list, NULL, NULL);
 	amdgpu_device_gpu_resume(adev, &device_list, false);
+	/* Clear a failure an earlier reset recorded. */
+	atomic_set(&adev->reset_domain->reset_res, 0);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	adev->pcie_reset_ctx.reset_prepared = false;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..2991bff6a6da 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -49,7 +49,7 @@ static void amdgpu_job_do_core_dump(struct amdgpu_device *adev,
 }
 
 static void amdgpu_job_core_dump(struct amdgpu_device *adev,
-				 struct amdgpu_job *job)
+				 struct amdgpu_job *job, bool queue)
 {
 	struct list_head device_list, *device_list_handle =  NULL;
 	struct amdgpu_device *tmp_adev = NULL;
@@ -75,9 +75,12 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 		device_list_handle = &device_list;
 	}
 
-	/* Do the coredump for each device */
-	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
-		amdgpu_job_do_core_dump(tmp_adev, job);
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
+		if (queue)
+			amdgpu_coredump_queue(tmp_adev);
+		else
+			amdgpu_job_do_core_dump(tmp_adev, job);
+	}
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
@@ -109,7 +112,7 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	 * before job timeout
 	 */
 	if (!amdgpu_sriov_vf(adev))
-		amdgpu_job_core_dump(adev, job);
+		amdgpu_job_core_dump(adev, job, false);
 
 	if (amdgpu_gpu_recovery &&
 	    amdgpu_ring_is_reset_type_supported(ring, AMDGPU_RESET_TYPE_SOFT_RECOVERY) &&
@@ -190,6 +193,13 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	}
 
 exit:
+	/*
+	 * The recovery is done, or left to RAS recovery, so the coredumps can
+	 * be formatted. Don't pass the job, which the recovery may have freed.
+	 */
+	if (!amdgpu_sriov_vf(adev))
+		amdgpu_job_core_dump(adev, NULL, true);
+
 	amdgpu_vm_put_task_info(ti);
 	drm_dev_exit(idx);
 	/* This is needed to add the job back to the pending list */

-- 
2.56.1

