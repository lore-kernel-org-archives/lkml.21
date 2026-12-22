Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947080;
	b=hiO5RRJDyNx82trs860FGsl+SsGMHDsrXhb3Zys4SmAFULKGhakKBDkcs1inV2lFQZdq
	 xZChUUUGS+d5r1LmksNmemrzUYWF+Pw9hZ2DHiuv/EPh+ajOLaU7nBw7GtJKId2FxWBd/
	 EprL/r0fBQxFm8/D14sDUxfEYuP41iU3OsX1ycPvaZS0Z+dhHqG43f5PY8OeNR13cBGPX
	 NNlrlTlL9Zi1hmDxQqiRJgFsBQwN8Gz9enkEXbtZgJQCrk4ruW8/YZTLBKvH34tckeHM6
	 wlTHdZAp1LlfO4Z2/4JABcONLUqhVxhmXoB4EbNBVQ8L3ZXouxfi2QK5aRwwNlLhRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z6qsfX93I46RF+CyDz9mEhRyDq0jFFDsHI2XV/tfhpM=;
	b=C5Sj3u4qYMlw4VYOK53wD6vt8ffx3q5kbRMBadgDD5t656kshFRsVqs1QloXYkERACDN
	 wfN8n8oAm4+eb/iHuODYVkqKm6ySs6wTf0/u9gBngwxsXt5ttsQ9lCWdLJ45Zuj+P6Obh
	 ABT71yYzLn0RRHBNFqj2O2keP86Uvd4QAJh7oPti6tjKCTUBFbY386ubVe9Q3u2pLW9hx
	 3HqzdLoX2RhAmYB8ruEyRakVP10oTb8sOh1vd7l15p19keI6jSGsmBRd7pLb9yGmGeEuc
	 0kn1UAxoMtTO72LcAqkC8jK6JRXnhQjY09GfEtMR7gRYxwohAMygCYpN6zQRXj0OWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G81QPG1Z;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFEF606A6AD
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFEF606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G81QPG1Z
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso7799365e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947078; x=1798551878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6qsfX93I46RF+CyDz9mEhRyDq0jFFDsHI2XV/tfhpM=;
        b=G81QPG1ZATfYugYPaFlqyVlzCGzHBbgWYtOi+VDgFLDihBNO9i1hZ5Mby7rfleSkiR
         mraM6PG0Uo1+Z4Nopp5T+nAXx9NP+RF0t8IH9f0hCBmuZ2N7JHGmaPC2fa+VT51SxP8x
         E1cu3EZMH1yMukKPNHy9jF3fJP+Jkwt0TSNIkDop4q9JxODayUjdWwL2672cq13gVjDa
         0lxDD1y2AsJi1wN0bwFe/hR+4lhOjkdByqZjyhEn/gqp6hY2YcMO2J1agtOlV08Ja7nG
         wGzY/bHYX68yDJ8hJarwTvX35Ko5m9FKQo4Tu3MrikUgCCOhiZWNAyAN7e0m4L6Gb28C
         MAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947078; x=1798551878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6qsfX93I46RF+CyDz9mEhRyDq0jFFDsHI2XV/tfhpM=;
        b=dIrgqO+QXiG6oSLd/j1vDAZBvr+90YYPOn+9RE/7bQZdlCEO3jPB5Sia3nTMJnRuok
         L/F/f/iLxW2m+IaLdfBbGOS/9KkNEaW+DUDVBjnPzuoN7zxp2L1PDOSetmtKd1GI2svo
         pxxdND/zSUqlhPdoojA9b11r2rUL2OaLFwMv6Q1s9cAYuIbmCSf8UERvoM0mn/D9lv9T
         g+UE8is9XSr9ASZgv2w+DwFaFqgEiMn5R+KjdKwHf4l9E8lEWsvK273ZIHr9URwgQpDX
         zPbIiu4wBn+Zk0UkZSP9rT0utjp3Hzne+otrFCiqqOvY+RiwgdSvPre4CRmGYunhtoDk
         RQgw==
X-Gm-Message-State: AB4q+uFpLp+IhyWYd/imnfAAB2I6/680ebMKOS/RWUVtt9SovBG6kpL6
	dMfQrGCeVDEDtt1b8Pxa3MvFMZpoFgvJ3w1p0o76dTxWd3BfRN2yxgwSaXPDdbZO
X-Gm-Gg: AZFdTZdx8RCyTMK9XY53vaCvrslgEiov4Bz2UMMjk0c3t7fOvSBn4Ob692s/FEDl0Wc
	GDP9Doznt/33h2mgBwS1JcdU3msv6RMLY5RNmevIHfYRWiCOtPO8L1w/wMn/ypxLVnc9ZL3uhBU
	XKDhWzeej5QB4bmi8r58MW9h5szVAtRVgCEn6hoLHAt2zSXinGc8ozZrCZkvl1jgecbnZNI5BZQ
	EMJ7z9F+nKJ9gNDIlguAMWuft+OHYidqUyX6xBC4mdV5H1YJx5xiZIdpgSICAdJYPqrafJK9+C9
	Nm93kPyVpdoJCipuwDcilnY92Mqj09q2oUfqYD+/qV+XbjHbJ3Aki63rrNRF4yy2DwfXTlNyAie
	0nrS9droRMdH5WcfKUarS01Dn/Q27cTExoM6remj9b15ZtqXQ0mDpN1wxWdsI6DS1QCOrbk6DwY
	kq+vCaHVyybpgVu3gA05Atyzx4sBn0SEZ5scx7osarB+umc8moA/cl8T/Bep31SUEKZKkrH4fcy
	8U7q5mPVGeA1+HO3OFeDshnKJDchjKP82nEG2MGHkkBDQMmAe6RE2wphnRK2Ksu/0y5YPXtxwaU
	WkGFO1n28KZDojjSumy3V9iJSaOdjwbHSJvIxvCHHziYN9VmEplUks9epPxr0U+PRHug2NDBxFa
	46r6bGVqaFWka6HukuDzf
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr37067345e9.32.1797947078454;
        Tue, 22 Dec 2026 05:44:38 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:37 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 04/08] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Tue, 22 Dec 2026 14:44:29 +0100
Message-Id: <20261222134433.120031-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

While at it, close two races around the reset: hold a runtime PM
reference across rocket_core_reset() so autosuspend cannot gate the
clocks while the reset lines are asserted, and serialize the reset
and the detach against BO map/unmap with a new per-device reset_lock,
held by rocket_reset() around the reset+detach and by
rocket_ioctl_create_bo() / rocket_gem_bo_free_object() around the
pending check plus iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO
can be issued while the AHB/AXI reset lines are asserted.  create_bo
fails with -EAGAIN while a reset is pending on any core (checked
before allocating the shmem pages, and again under the lock together
with the map), so userspace retries.  The pending check loops over
max_cores, not num_cores, so a partially unbound multi-core device
cannot skip live cores.

The device mutexes are initialized with drmm_mutex_init() so their
lifetime follows the DRM device (open fds/GEM BOs can outlive the
platform devres group of the last unbound core).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c | 15 ++++++--
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 51 ++++++++++++++++++++++++----
 drivers/accel/rocket/rocket_job.c    | 47 +++++++++++++++++++------
 4 files changed, 94 insertions(+), 20 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..376a4ebe7 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					 sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
@@ -38,7 +40,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
-	err = devm_mutex_init(dev, &rdev->sched_lock);
+	/*
+	 * Tie the mutex lifetimes to the DRM device, not the platform
+	 * device: the devres group is released when the last core unbinds,
+	 * while GEM BOs of still-open fds can outlive it.
+	 */
+	err = drmm_mutex_init(ddev, &rdev->sched_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
+	err = drmm_mutex_init(ddev, &rdev->reset_lock);
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index 922d667cb..5a60bfdfe 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -16,6 +16,7 @@ struct rocket_device {
 	struct drm_device ddev;
 
 	struct mutex sched_lock;
+	struct mutex reset_lock;
 
 	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..995807250 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -14,12 +14,16 @@
 static void rocket_gem_bo_free(struct drm_gem_object *obj)
 {
 	struct rocket_gem_object *bo = to_rocket_bo(obj);
+	struct rocket_device *rdev = to_rocket_device(obj->dev);
 	struct rocket_vm *vm = bo->vm;
 	size_t unmapped;
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	}
 	drm_WARN_ON(obj->dev, unmapped != bo->size);
 
 	mutex_lock(&vm->lock);
@@ -65,9 +69,24 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
+	/*
+	 * Fail fast while a reset is pending on any core, before allocating
+	 * and faulting in the shmem pages (they would be discarded on the
+	 * -EAGAIN retry anyway).  The definitive check is below, under the
+	 * reset lock together with the map.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending))
+				return -EAGAIN;
+		}
+	}
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
@@ -94,10 +113,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
+	/*
+	 * Don't program the IOMMU while a core reset is in progress:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Hold the reset lock across the check and the map
+	 * so the reset cannot start in between; fail with -EAGAIN so
+	 * userspace retries.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending)) {
+				ret = -EAGAIN;
+				goto err_remove_node;
+			}
+		}
+
+		ret = iommu_map_sgtable(vm->domain,
+					rkt_obj->mm.start,
+					shmem_obj->sgt,
+					IOMMU_READ | IOMMU_WRITE);
+	}
 	if (ret < 0 || ret < args->size) {
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
@@ -119,8 +154,10 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	return 0;
 
 err_unmap:
-	iommu_unmap(vm->domain,
-		    rkt_obj->mm.start, rkt_obj->size);
+	scoped_guard(mutex, &rdev->reset_lock) {
+		iommu_unmap(vm->domain,
+			    rkt_obj->mm.start, rkt_obj->size);
+	}
 
 err_remove_node:
 	mutex_lock(&vm->lock);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index f77b484a4..3192356d8 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -383,10 +383,12 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 
 	scoped_guard(mutex, &core->job_lock) {
 		/*
-		 * Stopping the block belongs under the lock. hw_submit() writes
-		 * OPERATION_ENABLE too, and outside the lock this zero can land
-		 * after that one and stop a task that has only just started.
+		 * Mask and stop the block under the lock. hw_submit() writes
+		 * OPERATION_ENABLE too, and outside the lock these writes can
+		 * land after that one and stop a task that has only just
+		 * started.
 		 */
+		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
 		rocket_pc_writel(core, OPERATION_ENABLE, 0x0);
 		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
 
@@ -407,7 +409,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
-	bool put_job_ref;
+	bool put_job_ref, pm_active;
 
 	if (!atomic_read(&core->reset.pending))
 		return;
@@ -432,13 +434,24 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
-	rocket_core_reset(core);
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		pm_active = pm_runtime_get_if_active(core->dev) > 0;
+		rocket_core_reset(core);
+		if (pm_active)
+			pm_runtime_put_autosuspend(core->dev);
+
+		iommu_detach_group(NULL, core->iommu_group);
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
@@ -490,7 +503,21 @@ static irqreturn_t rocket_job_irq_handler_thread(int irq, void *data)
 static irqreturn_t rocket_job_irq_handler(int irq, void *data)
 {
 	struct rocket_core *core = data;
-	u32 raw_status = rocket_pc_readl(core, INTERRUPT_RAW_STATUS);
+	u32 raw_status;
+
+	/*
+	 * No MMIO access from hardirq while the core is off or resetting:
+	 * the PC register window is power-gated with the core, and a pending
+	 * interrupt can fire from idle while the core is runtime-suspended
+	 * (reading INTERRUPT_RAW_STATUS then aborts with an external abort).
+	 */
+	if (atomic_read(&core->reset.pending))
+		return IRQ_NONE;
+
+	if (!pm_runtime_active(core->dev))
+		return IRQ_NONE;
+
+	raw_status = rocket_pc_readl(core, INTERRUPT_RAW_STATUS);
 
 	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_READ_ERROR);
 	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_WRITE_ERROR);
@@ -499,8 +526,6 @@ static irqreturn_t rocket_job_irq_handler(int irq, void *data)
 	      raw_status & PC_INTERRUPT_RAW_STATUS_DPU_1))
 		return IRQ_NONE;
 
-	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
-
 	return IRQ_WAKE_THREAD;
 }
 
-- 
2.39.5

