Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452254;
	b=a0PtC2gKh0jqSAcvRv7o+wcJ9F4iPcIs+zRZnVR1cZ0uZAn0fUqP6ptvnkFzoBc4LYIi
	 WBkyaEQ9Zopiijt/9BB9N9bOtrbh5MtEkaBBhWne4IiErfkKhkKrbWZNp5QeiyOmaMraK
	 NhUer5lys5AfvzA8xdz9wu5mBkUTE7FBSciHrD5jwyFGZkCpct9mzXuQ6RvGyrBKxh9U1
	 9t4DqKnG8Ieu300BeD1kWDWCyA2m/R2Lo1QvlCFxCnS+kFpfgg30FIHcghYTNx2VZoj7Y
	 kUC8nRN3O0Y0EB257HxBzNRL5nIogDW1vPcAYy4QOrOzf9L3ddk8lTAXLspY4fMTVbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TD+NjdtLY49jORq3zl2sTekfemi/D1uFiyv2OsJmvl8=;
	b=j2ax2KMuG7ASzjhR+E9z6Je55MhPnP3Ux6ElsNqoQlcMj3ughVnJO29lRILsqUbR4hQe
	 kGh3BdDy/4kMsj7Y4UQcx86RdweGGxny6JYdS3tq8pBVw0xpmr1mWmtJWgSD8uyzHMakW
	 iFGiixPMrU5KJ+yBrO6dpCBpcE0EvOWrWlSJayM+7evrvP1avZHsdPm6agVEzp/4zgTcF
	 GEY2eqbMnnNX6wRYJza1rUP0/9f4hOeOhDW7+hd33agWHtcWIzXRZdQpFHMMqW4yhQaJV
	 ThcRg5f+0toFLwKKi5i1mGreJDgWYWDYT5/dMrw6/JHQa+Agls37MA6I08ae5fOhPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odB35jBE;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA5260A2636
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA5260A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odB35jBE
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b335eeb340so25368477b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452244; x=1798057044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD+NjdtLY49jORq3zl2sTekfemi/D1uFiyv2OsJmvl8=;
        b=odB35jBEJ+eg6fTcKdNIn9/fMEhs/8fWnPhTQQkUnIj+gjz07LIhPeR/7JuLL6kl+e
         oUlOScitQmFmGbGObXG14XtROpHThk4cUYN5LwRHN/on5qBC2gNPbG+emPHyv40AEBwp
         uUZj0v27CQcWovb2RjTOfSO+LwyxFqX9n1U5kJ/0J1K+EBc/lD/c7I1EK3BiEAkdbMck
         /lvAZ6pUBYRVFvq54VKrv7fwUk4SJ0sxZaydM1HIafRaZGFPZVA2/NZr/+/z7NsVJCyV
         SOzmgbrqSCq7jMbBabSB9Zkv99kuRyuvTx0V9i/riOgKrnVXtX7LK89CVaBhHYqgHLGM
         EL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452244; x=1798057044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TD+NjdtLY49jORq3zl2sTekfemi/D1uFiyv2OsJmvl8=;
        b=D4z1e/LQorKGM9FVpEz5/yWVHTAqMctFFngR+MuLtu6KpqzMLyZhcJ0E1aBryQvhZy
         lsDrkcxSF/T+UiVdaqtyxOD9SGCOLoCw5Dtg+QsoBAmre9qCyC+K+K/qgGOG5kRrN0yA
         xw/7p1aQQMijVZzCA2rvG2MuaN//4C73uneIxE8SzEBj2V1bM1TU3K6O6vDwRzmJmXlj
         eHZ5beWrm6x1d6Aw0fK0EqQAnSXij9ZGbLh9wXv+BERx2f8MMkFod3HkGSdITj9HVZB5
         SnFAiCAVKzdoWdJy5mPhtoQMfF9XFr7DffttHEaSlzPgy3oaXSCsCfbln8zNfmpl3UaQ
         s5Tw==
X-Forwarded-Encrypted: i=1; AL+hErHUYxSi9BC9sjiS9BkkgSThnoOD3xhGRCnN6S4v4A5tzFY5Zydqif8gvTwN9aM5fb3VzDjT2dZI0LaXpCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx6ipUPYYlbpUPtpyFnnmMSk13QouNbBhNyHROSEM9gdKjUDVI
	zNG+VRpxILlmYSjHrLj1OjbTqM+YfVDuqAtnbbVw/mOlDMkj+vHolOLKeQmEvX2qCKkMew==
X-Gm-Gg: AZFdTZe/PeAM9czQLxpjYMbJyDeh3jNyVL/WdYT3+i8jDWVMxcHnMmnRf/JVZ2QSBgs
	ORpCpwloA+Kj9PnrCcvs3xmfT4JaSTEBxyWY0XK9Ga1+u2CYjhH//QXaue8SeNzdAwbQbOyRZHj
	iUtTWhmHJ5NQDJrJGg6uuw52e0pBfnbhm5PktvDapJOxP/11h/ljK+JzD4VVVSHRX4a6H8R3YY9
	pQkaBMh+LjU+WbKw4eAG790ArHM5RKqgCGVPlD290oBrcr+4sEWoqLoYBux7inZXembOzblnjBR
	BWSk5mJkbjZjp9IPk3gcNquooZVvjvc7Hx3fZSq2k0aM0SarWB4hdQdklHyIAV4wj8hHfNdR+SU
	IjgaqCf4h5Sf84XvHDzeIEIJ6/sM//vgLlwp11ixOBiEQX928p21Zk0sVRbrbeCHUY+6Ml7h9p7
	dErx+R/m2nBMwhMiF3LAc8+TFkxbdBMeJjQZCwl1foPKgIms05bs1Q3YvT2uV2PFkVWJl5+28JQ
	3jQc5UB/aH9K4UtMVWfjonAk7z4HoJAtTJ+lRZZe3aumNJPlBixAN4zysE78Go3Nuxy+eRQhs3a
	HbujTqTD+p024drkvJpe77bQgh6oXbvAzlaI1L0tCTCYh76USmbQvOYBGYJ5iiVi9nRL6Hyx8yo
	9zejIWWT9rtiF4u1HkVWPO/H6QDa9C7ABTTe8xVL7YxA1/r1KIyGtbGOYuGLf5+Q=
X-Received: by 2002:a05:690c:e1c9:20b0:8b7:59d0:cbb3 with SMTP id 00721157ae682-8b7bf22b762mr9411427b3.61.1797452244009;
        Wed, 16 Dec 2026 12:17:24 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7c5bd9b1bsm10134107b3.43.2026.12.16.12.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:21 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:20 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:13 -0500
Subject: [PATCH v7 6/8] drm/amdgpu: don't wait for the devcoredump worker
 at teardown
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-6-e74b556769ce@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10277; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=7SJcznqJeXpglb7Dekxf22foUcRgCHCWMRwsyrsxW18=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh55n7Naf5LdwSd7svQ/ud9TsnLbvPUeU0P25q8b4
 qZq/ots75jIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATLVmKSPDhscWbVWRi+xvZoap7JnEbFJRVxR+RcDqscqnOp7Dy29/YmQ4f0pldbH
 J3v8VjNkLnXLUGCec/3ts5kWNO7wmly9s4S1gBAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The coredump worker reserves the VM root PD and the BOs of the IBs of the
hung job with drm_exec, which waits for the reservations to be released.
amdgpu_pci_remove() holds the device lock while it flushes the worker in
amdgpu_coredump_fini(). The worker can be waiting for the root PD, which
amdgpu_userq_vm_validate_and_restore_queue() holds while it waits for
the reset domain lock in amdgpu_userq_map_helper(). PCIe error recovery
holds that lock for write from amdgpu_pci_error_detected() until
amdgpu_pci_resume(), and the PCI core takes the device lock for each of
those callbacks, which closes the cycle.

Trylocking the reservations would leave the IBs out of most dumps, since
command submission and processes cleaning up after the reset contend for
them right when the worker runs. So don't wait for the worker at
teardown. amdgpu_coredump_queue() takes a reference on the drm_device
for the worker, which drops it when it is done, so adev stays around
until then even if the device is removed. Holding drm_dev_enter() across
the whole worker wouldn't help: drm_dev_unplug() waits for it in
synchronize_srcu(), which is the same wait.

The worker only touches the hardware to read VRAM, which drm_dev_enter()
already keeps it from doing once amdgpu_pci_remove() has unplugged the
device, before amdgpu_device_fini_hw() tears it down. A device whose
probe failed is never unplugged, so amdgpu_coredump_fini() also sets a
flag under coredump_vram_lock that stops the worker reading VRAM, as
amdgpu_coredump_suspend() does for system suspend.

A worker that outlives its device still runs module code, so queue it
on a workqueue of its own, which the module destroys when it is
unloaded, after the PCI driver is unregistered.

amdgpu_coredump_fini() still frees a coredump that was captured but
never queued, but leaves a queued one to the worker.

This reverts the flush added by commit bf89091035e3 ("drm/amdgpu: flush
coredump work before HW teardown"); drm_dev_enter() and coredump_hw_fini
now keep the worker off the torn down hardware.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Fixes: bf89091035e3 ("drm/amdgpu: flush coredump work before HW teardown")
Reported-by: Christian König <christian.koenig@amd.com>
Closes: https://lore.kernel.org/r/a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com
Suggested-by: Christian König <christian.koenig@amd.com>
Link: https://lore.kernel.org/r/8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 73 +++++++++++++++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c          |  8 +++
 4 files changed, 70 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 7ec1addffede..e64bf3336902 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -941,6 +941,8 @@ struct amdgpu_device {
 	struct work_struct		coredump_work;
 	/* Held by the coredump worker while it reads this device's VRAM. */
 	struct mutex			coredump_vram_lock;
+	/* Set under coredump_vram_lock once the hardware is torn down. */
+	bool				coredump_hw_fini;
 #endif
 
 	struct mutex			benchmark_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index caa327d04891..70d07b9e09ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -48,10 +48,20 @@ void amdgpu_coredump_fini(struct amdgpu_device *adev)
 void amdgpu_coredump_suspend(struct amdgpu_device *adev)
 {
 }
+int amdgpu_coredump_module_init(void)
+{
+	return 0;
+}
+void amdgpu_coredump_module_fini(void)
+{
+}
 #else
 
 #define AMDGPU_CORE_DUMP_SIZE_MAX (256 * 1024 * 1024)
 
+/* Unloading the module waits for the workers; device teardown doesn't. */
+static struct workqueue_struct *amdgpu_coredump_wq;
+
 const char *hw_ip_names[MAX_HWIP] = {
 	[GC_HWIP]		= "GC",
 	[HDP_HWIP]		= "HDP",
@@ -252,6 +262,13 @@ static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
 	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
 }
 
+/* @adev is being suspended, or its hardware has been torn down. */
+static bool amdgpu_devcoredump_vram_blocked(struct amdgpu_device *adev)
+{
+	lockdep_assert_held(&adev->coredump_vram_lock);
+	return READ_ONCE(adev->in_suspend) || adev->coredump_hw_fini;
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -400,7 +417,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				 */
 				u64 len = min_t(u64, cursor.size, SZ_4K);
 
-				if (READ_ONCE(bo_adev->in_suspend)) {
+				if (amdgpu_devcoredump_vram_blocked(bo_adev)) {
 					aborted = true;
 					break;
 				}
@@ -658,7 +675,7 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	 */
 	coredump = xchg(&adev->coredump, NULL);
 	if (!coredump)
-		return;
+		goto put;
 
 	/* Do a one-time preparation of the coredump output because
 	 * repeatingly calling drm_coredump_printer is very slow.
@@ -668,7 +685,7 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	coredump->formatted = kvzalloc(coredump->formatted_size, GFP_KERNEL);
 	if (!coredump->formatted) {
 		amdgpu_devcoredump_free(coredump);
-		return;
+		goto put;
 	}
 
 	amdgpu_devcoredump_format(coredump->formatted, coredump->formatted_size, coredump);
@@ -678,6 +695,10 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	 */
 	dev_coredumpm(coredump->adev->dev, THIS_MODULE, coredump, 0, GFP_NOWAIT,
 		      amdgpu_devcoredump_read, amdgpu_devcoredump_free);
+
+put:
+	/* This can free adev, and this work item with it. */
+	drm_dev_put(adev_to_drm(adev));
 }
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
@@ -803,14 +824,22 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
  */
 void amdgpu_coredump_queue(struct amdgpu_device *adev)
 {
+	struct drm_device *dev = adev_to_drm(adev);
 	int idx;
 
 	/* Once unplugged, amdgpu_coredump_fini() frees it instead. */
-	if (!drm_dev_enter(adev_to_drm(adev), &idx))
+	if (!drm_dev_enter(dev, &idx))
 		return;
 
-	if (READ_ONCE(adev->coredump))
-		queue_work(system_dfl_wq, &adev->coredump_work);
+	/*
+	 * Nothing waits for the worker at teardown, so keep adev alive until it
+	 * is done.
+	 */
+	if (READ_ONCE(adev->coredump)) {
+		drm_dev_get(dev);
+		if (!queue_work(amdgpu_coredump_wq, &adev->coredump_work))
+			drm_dev_put(dev);
+	}
 
 	drm_dev_exit(idx);
 }
@@ -826,17 +855,19 @@ void amdgpu_coredump_fini(struct amdgpu_device *adev)
 	struct amdgpu_coredump_info *coredump;
 
 	/*
-	 * Finish deferred coredump formatting before HW/IP teardown. On
-	 * removal the device is unplugged by now, so the worker can't be
-	 * queued again.
+	 * Don't flush the worker: it waits for reservations whose holders can
+	 * wait for a reset that needs the device lock held here. It holds a
+	 * device reference, and stops reading VRAM once coredump_hw_fini is
+	 * set.
 	 */
-	flush_work(&adev->coredump_work);
+	mutex_lock(&adev->coredump_vram_lock);
+	adev->coredump_hw_fini = true;
+	mutex_unlock(&adev->coredump_vram_lock);
+
+	/* A queued worker frees the coredump itself. */
+	if (work_pending(&adev->coredump_work))
+		return;
 
-	/*
-	 * A coredump captured during a reset that is still running is never
-	 * queued. Don't format it here, as the worker would read the GPU in
-	 * the middle of that reset.
-	 */
 	coredump = xchg(&adev->coredump, NULL);
 	if (coredump)
 		amdgpu_devcoredump_free(coredump);
@@ -856,4 +887,16 @@ void amdgpu_coredump_suspend(struct amdgpu_device *adev)
 	mutex_lock(&adev->coredump_vram_lock);
 	mutex_unlock(&adev->coredump_vram_lock);
 }
+
+int amdgpu_coredump_module_init(void)
+{
+	amdgpu_coredump_wq = alloc_workqueue("amdgpu-coredump", WQ_UNBOUND, 0);
+	return amdgpu_coredump_wq ? 0 : -ENOMEM;
+}
+
+/* Wait for the coredump workers before the module text goes away. */
+void amdgpu_coredump_module_fini(void)
+{
+	destroy_workqueue(amdgpu_coredump_wq);
+}
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 39c5ecdb170c..89d46fe72d3b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -74,4 +74,6 @@ void amdgpu_coredump_queue(struct amdgpu_device *adev);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
 void amdgpu_coredump_suspend(struct amdgpu_device *adev);
+int amdgpu_coredump_module_init(void);
+void amdgpu_coredump_module_fini(void);
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d8cf..6eb21e4614f2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -42,6 +42,7 @@
 
 #include "amdgpu.h"
 #include "amdgpu_amdkfd.h"
+#include "amdgpu_dev_coredump.h"
 #include "amdgpu_dma_buf.h"
 #include "amdgpu_drv.h"
 #include "amdgpu_fdinfo.h"
@@ -3297,6 +3298,10 @@ static int __init amdgpu_init(void)
 	if (r)
 		return r;
 
+	r = amdgpu_coredump_module_init();
+	if (r)
+		goto error_fini_sync;
+
 	amdgpu_register_atpx_handler();
 	amdgpu_acpi_detect();
 
@@ -3323,6 +3328,8 @@ static int __init amdgpu_init(void)
 error_release_acpi:
 	amdgpu_acpi_release();
 	amdgpu_unregister_atpx_handler();
+	amdgpu_coredump_module_fini();
+error_fini_sync:
 	amdgpu_sync_fini();
 	return r;
 }
@@ -3339,6 +3346,7 @@ static void __exit amdgpu_exit(void)
 	 */
 	amdgpu_amdkfd_fini();
 	pci_unregister_driver(&amdgpu_kms_pci_driver);
+	amdgpu_coredump_module_fini();
 	amdgpu_acpi_release();
 	amdgpu_unregister_atpx_handler();
 	amdgpu_sync_fini();

-- 
2.56.1

