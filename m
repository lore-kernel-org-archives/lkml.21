Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282594;
	b=fAhoXj9dvEKP6BESbsBbj88/LIqQHHnihuDaEii0iQ1X8v1qcOV3eiPvQYN8cLF5EjUQ
	 2H/V0WoQ1zCNdNKopf8Q6WCPBYhjh5i55o3KPYL5S1kA/rF5wajfTNR8xNB7HA8At1XrE
	 1srmh3rs01vkb9jE5aAfpaenW4IZ6Bqk4lOKrxLQzyna5y+ww6cNEXAWmKp5fXRY8Pq2m
	 joMrL4vZC5vbY7sQuDv5rI6idWScBjTDHfyI66oUnnLrxwQnLdG3RJGNWe/RGxd9Z3HXx
	 TZbdfD8LcYLKb6Wbe9u+G5t+lqQ6jvuB0DEEhdf6yW9TvoduRYeQyWHZJGNsAvuhBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a/y52K547/Dln9U6tOfMU4H/XAURTh+RdIKUAUQE0W4=;
	b=WjzSq/BGuSjoMaxxosvv/xCEz1pJX/O9M6ynPm73wI5n/vYirz4wSJh1MSr+KFPL8tpi
	 NaD/bjLtgR9ePHUcASsFeACQvmkOTnXqa0+npD4TtWHid4xld9JmVDXm9ttiDTlULMiGD
	 B6N9apeaBD2+ACADGGvtQCKD6uYFRIIRc14U84mMItMqHAvlhfDcEn3B3EPBuf2hVQXui
	 pzu5VBorHysIuaoLKln7sjZJQSHojGFLPdU/1uBtfPAz80LBki04VsiqBn1F+fZ60qmH8
	 M8eQWNIioEcOvHHNosirJRrf4HdL6gJ5y6ndB7t7vYqslJ5NOIfLCJ8xiACwbro73Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0a7/7vJ7";
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AF8606A332
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AF8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0a7/7vJ7
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b595601695so377477b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282593; x=1797887393; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a/y52K547/Dln9U6tOfMU4H/XAURTh+RdIKUAUQE0W4=;
        b=0a7/7vJ74oENK7MQXxHsl2odukIBsqrq3ziWX+egrego1JAlT5s9C9/Wxu+F7N8D2c
         TMgYz9qZVW20G0nSFE59r9ykkGV+Cdv9E+uMD1WbKqkWbWbmOO+zph8t3HFBZNp7JSPC
         qoCp5ZWIM39lJjkpRjXgQiUmf5RQLe+ovayU4m6XmuGPXhMmR1lrw2QH0ATKqwh17pCB
         NbPkIdJScjMwLCXYnIssjwARzukfoEoZmmJU2OhW9oYi4QvXL9OTDhH8JXKAl+8UyL7/
         04h5/iOKq2ln9HXU4SNYbmsFWbUD8yuqT8aCv7EABCNYpx/piaNL4q5NXnTQRsKR3c/p
         xP2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282593; x=1797887393;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/y52K547/Dln9U6tOfMU4H/XAURTh+RdIKUAUQE0W4=;
        b=2w0yNf1JLMgRAMnoHMHMtc16VJeDRUooEWFIYxq4T6C0u64OBK4FEupR4WIA8JtnHJ
         SF+WvAgQSpJ4KQKouZJ30I3czgEEW3XcdTU8xnvz/Dgw9n1/Ir98Tj+oRd21tVBMUiEb
         4pjdKNl0vaNysgqu1brmDmcp4+WTk+poXPBsUOkboCqEoqDUG3e/ZrId+NwoweB3ZjK8
         sw1wVYC5xFZk/UHLafLVs+7s9G9ipyDtW5zxKHAOwfQlP13vO3cMhOhM3u6O05trDSib
         Qw/3mLGjQiE8oh6ClQz3ue17NBBclH7BXeyjzRvhxKAKZa+iwt133cL8L/vcYPEvFcrY
         l2aQ==
X-Forwarded-Encrypted: i=1; AL+hErEX6igv8DH394d699PKIvZsl/q0ucv5eD5y8hR58GiPPEfRVCcU8F+1+WhhTfyFx8q4cpiEV8/qjoN9iKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMH840XcbCPfr+vqAo/eounXJEi+AGClYArj2u9bC29uRrg1J/
	Qn1uf+bk5fkbKx9pL5hFmPm4o+VO1N9UMJMe6yzTlQGoz1lMG2q8yhRU
X-Gm-Gg: AZFdTZfX6Nb/eG2/nxkezi2AF9ARbdngE5+KR7xKSamLNxmnZJ2fCSIqC+EXHmteLFA
	/cGMWYifHEcflEKVfMmxoN8/YKz+15rHGpbErNtPS6cQzmsvZFXQyhB4nPttJsOrCJsAB/LPhL2
	brnEPb6ZElE9weU1a8J1TN1FCJL7VsEkKn0FOeqgI0KisMG2S+L2vQYmlIguThIUj7AJdoxzBG4
	FeIruvB4QpEL1rZofGDM85tdTTr8f9CY6MSlcpk+lKaaq3thyaXGihOufa/VJuq0cCCJH65dMaa
	wpp63Gg2/SFV9HqcO+qP1oxcDjlHJulf9vUBhL8IMVZAIj0roBu0uiYk7XKiMcLG3PACiW2sqcG
	typftXtbP0QafjMU5lBToE8Rd+WN/h41o4dva3J87BQtF1TmwmsRLs11bbExVAkDmuTlwoJqcwJ
	y411suXgHvGpXs+3d3SZE50fWOcG+09Ys0/JdJMZ7MnLQpNy/cbLgr0uW6yebN7h9NL0mUYqkXf
	+yErrEOhBCGc/BSrewGY8Q9vQ9SVMS0grEFsKXb4jHd9QdxIIUqEj1nDLHAKHz6mGRSKrVWFyjQ
	a4CgczaOMwGg2etixuW+2zLYYzgkTh6fxKlAz0QJOYgEbNbvuWUI8JAZXAxVBMMhvL/7b5vV3E8
	ZQqvOz8+pHtRueR6YY7sc2yel2npoUnTCHLwLeOCMHQ==
X-Received: by 2002:a05:690c:660d:b0:8b1:8aba:b011 with SMTP id 00721157ae682-8b777637dbdmr32730797b3.48.1797282593159;
        Mon, 14 Dec 2026 13:09:53 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b813533sm30896967b3.18.2026.12.14.13.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:52 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:49 -0500
Subject: [PATCH v5 2/4] drm/amdgpu: queue the devcoredump worker once the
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-2-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7368; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=uJVFb+T2ymGUrjoM5x9vwUHt4koYj9B1BmhatujpNlE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomW+LQrpm8W15nlGz+SuL3t0O3a0Traxtub4M09cu
 un0hSL+jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnGS5DhD8cSQbWymv
 2ei42emSxfMH+e+AuZS47fIir7n/gL9i9lKWJkuOTzlPHNqog4t40xn7eYq+5nPnpBMm/Hhn/hj
 /yeTLpnywUA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_coredump() is called from the job timeout handler before soft
recovery, queue reset and full reset are tried, and it queues the worker
that formats the coredump right away. Since "drm/amdgpu: dump job ibs in
the devcoredump" that worker reads the IBs of the hung job from the GPU,
so it reads them while the GPU is being recovered.

Only capture the state in amdgpu_coredump(), and queue the worker once
the recovery is done: at the end of the timeout handler for the
coredumps taken there, and at the end of amdgpu_device_gpu_recover() for
those taken during the reset. A captured coredump now waits for that, so
don't capture another one while adev->coredump is set, and queue a
pending one before the worker is flushed at teardown.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 28 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  5 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          | 24 +++++++++++++++-----
 4 files changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index f093f924986b..46f21db293cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -35,6 +35,9 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
 }
+void amdgpu_coredump_queue(struct amdgpu_device *adev)
+{
+}
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 }
@@ -634,8 +637,12 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	struct amdgpu_ring *ring;
 	int i, idx;
 
-	/* No need to generate a new coredump if there's one in progress already. */
-	if (work_busy(&adev->coredump_work))
+	/*
+	 * No need to generate a new coredump if there's one in progress
+	 * already, either waiting for the recovery to finish or being
+	 * formatted.
+	 */
+	if (adev->coredump || work_busy(&adev->coredump_work))
 		return;
 
 	if (job && job->pasid)
@@ -717,14 +724,26 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	 * from a single thread)
 	 */
 	adev->coredump = coredump;
-	/* Kick off coredump formatting to a worker thread. */
-	queue_work(system_dfl_wq, &adev->coredump_work);
 
 	drm_info(dev, "AMDGPU device coredump file has been created\n");
 	drm_info(dev, "Check your /sys/class/drm/card%d/device/devcoredump/data\n",
 		 dev->primary->index);
 }
 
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
+	if (adev->coredump)
+		queue_work(system_dfl_wq, &adev->coredump_work);
+}
+
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 	INIT_WORK(&adev->coredump_work, amdgpu_devcoredump_deferred_work);
@@ -733,6 +752,7 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
 {
 	/* Finish deferred coredump formatting before HW/IP teardown. */
+	amdgpu_coredump_queue(adev);
 	flush_work(&adev->coredump_work);
 }
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..500bc0782488 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -70,6 +70,7 @@ struct amdgpu_coredump_info {
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
+void amdgpu_coredump_queue(struct amdgpu_device *adev);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index d0ed92761ef9..babdc2aed9ad 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5825,6 +5825,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
+	struct amdgpu_device *tmp_adev;
 	int r = 0;
 	bool need_emergency_restart = false;
 	/* save the pasid here as the job may be freed before the end of the reset */
@@ -5923,6 +5924,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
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
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..0efb3a4c57c8 100644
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
@@ -75,9 +75,16 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 		device_list_handle = &device_list;
 	}
 
-	/* Do the coredump for each device */
-	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
-		amdgpu_job_do_core_dump(tmp_adev, job);
+	/*
+	 * Take the coredump of each device, or queue the worker for the
+	 * coredumps taken.
+	 */
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
+		if (queue)
+			amdgpu_coredump_queue(tmp_adev);
+		else
+			amdgpu_job_do_core_dump(tmp_adev, job);
+	}
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
@@ -109,7 +116,7 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	 * before job timeout
 	 */
 	if (!amdgpu_sriov_vf(adev))
-		amdgpu_job_core_dump(adev, job);
+		amdgpu_job_core_dump(adev, job, false);
 
 	if (amdgpu_gpu_recovery &&
 	    amdgpu_ring_is_reset_type_supported(ring, AMDGPU_RESET_TYPE_SOFT_RECOVERY) &&
@@ -190,6 +197,13 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	}
 
 exit:
+	/*
+	 * The recovery is done, so the coredumps can be formatted, which reads
+	 * the GPU. Don't pass the job, which the recovery may have freed.
+	 */
+	if (!amdgpu_sriov_vf(adev))
+		amdgpu_job_core_dump(adev, NULL, true);
+
 	amdgpu_vm_put_task_info(ti);
 	drm_dev_exit(idx);
 	/* This is needed to add the job back to the pending list */

-- 
2.56.1

