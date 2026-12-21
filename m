Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844544;
	b=eBGoI9eCSHev1zmaktshGEP0s5RUOk6rJKqMc+uWubUsTmb020NLHm27USV4fIGijNvp
	 ouChwmtgjEkNnbMMwrLwhouJLahcRb43+Mn6l3Dv7RTN2K7MXz63aeRtkWr2EcBL8eZTw
	 n2hImMGNldQV4YWnxuxVwv50rxrd3MORR1YJ/Yu3z/TfeUxNs+DIiOalcS7ZlGO6sLEuI
	 /3pAbD+cxwmq61xBFfbwLfKjDTbWcWFLnEJRpz6EJoCf2AAb+tjM3dVLMWoXbg3hewwDt
	 BwsPLb/3DdAB1Idh1DPyqn29fBUsIJE81pLMVGq6iHsAxFLYwCPHUy2uzK3/UDbU61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
	b=WZ/1H3J9hZ5/WRu6nzz2i239rf8KYb8KUKMz2nKPXguurUSdInDf/KXrVwvp24HuZenz
	 VkgVLX1ZHtHANnU8pFg+ymrfiz8UMjtpX4gtAG2EaRpvJnZXzZBZf2OqoCIqSNuoUqXCo
	 374m+1qQAG7wgxklEz8RRo10bWl1zcx9uFOxxLn8y/bJSHyuC2y/U2CTt8/PWmZ0HnAmB
	 4JqxE+Vn8DEpOT5G9DeVmrZNb19IEY4cegWaiabUl3yBxXuKhgj7JZa0XLDBRNPHSOvnc
	 pSkLWfkejWe5PAzd1jrOT7qtJu8XdqTrd0VdKxq7TPmnTyfL/Cp4SKznAlbE5Xf9UNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsI4l2R7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F0F606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F0F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsI4l2R7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so476132f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844542; x=1798449342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=nsI4l2R7WkZpYMN6nLcUj0rDbR3R3E1l6mjeAIvciJDEBqsBFw2M7bwYpI/KU06UPL
         RsfvLMXBJptH/jmDQHajFuF0gYDzJuZQ4yYpcrehWtA0Z/Jvg5H9skzA8zdnZQmTjTUL
         FEfYSLF6hfNLkBuAHV5XRKUiFg4tBQxkb2zUyyP/27C5JZjfIQPbtctoQilJ/+arlY9t
         x4pilda3mvPqjs+qafdsulzPKKe+Ix8xFaoqI48/S88oj1Ebv6JzyUp/a5+571DBnqbK
         3k/o1aWlYAnx+gM4TfLP7JHo9hRpYuNnobo5clNd/IfiKgu0D/rqrggAGmSfSISbyCek
         ieMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844542; x=1798449342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=FoP9H1c1UhxCFk2nU1HiGd2wJkP+SZmGvJGr/gh1hbkhoc/7R///NojrAt8hLb8CsG
         b/3Exy1qwmr86enunhhOgKCP+sUg3RpbunllWatTMBSEqgUr3yMjo0pWV+TVOMn1C5BA
         Q3ywbOxnyB2K++gusn3fvZiaqonYhVcbvMhKRu2gb+fdRVEVv9cFEOfvjoyX4r8zDVZQ
         zUIuNpLHvrcyMRLYPTNRqSOX8vngFczG2Lfz/xaVYlonDWMYA6E83wVyux30rPLsuP+h
         h1lmAO47t1z5+uZK1yoRh1Men41mXKAyHu+v02jTlrLxsjNa5rB31q63EXq6IFji90kz
         q90Q==
X-Gm-Message-State: AB4q+uEi/z32gyJYTk23JkmmtDF9gboC6qlmbUO2qgKQPonzSn94i++3
	OmfSXx2KZR5rCIX7rk8g1W2JPW2aQfU3rxRVChmJF2ij6ZkZjms241BU5NMSJxbK
X-Gm-Gg: AZFdTZfK5uyZFQnsywK6HMfsM6GQZR8b/fisfYqEdnTZMPkUedBRf3Qm+vrhBA1MGUw
	FbP0gmmTaOwzr1HysjbVtzB5gVozQbqYQvDA7XCYEfQFQycuR8Zq+MI9FeTJjBEvWuXqBnX8WGO
	XC/EdabLKM+YetV0412XDzC4WiAJ8naTkBnep9dcrMqnFuheSTg8ZrhzfAb2NgY0zfetNQ6/4Fi
	BPHoPTCnqUiGaD8xWZFsMD1XFOEzZhaG7t6BuVm8wn6UU3jbeR5oX3yv3ayxyDBQQA1UrzNHG9n
	1oipIqPIachvVLKkjyYm4gypr0GuNxqvS4LCbDi8Y5flOkXPK/AIybv3zXhMpbu9X7N1G/BrIhf
	v+EGPYKJGSglSolJPkxJLB5I+LIXIhykw5sU2kyRxwjzc5J3sSKQQuVwiJpuKlLoFOcTMnavLre
	bTecyJ4D5jbLILwYoFWv68vt6pCGXDS5qaA9s2PJb+QU4Md1/Xr6NYoXy83OqtG62w4njrQJwii
	/ob9pmw0YN0dCmdAh2z0b2JH8EQpkFH+AP4MH/iwYS1d66RaB0OhdJO0Ntyw2/6TZVV8rZs5r8v
	ZpP2bg7OBYJlFB7PwdyFkhTnAw1EcNKCD3YLEB05JJMu9JzQ0/zMmXFSln/yl9finCyoYW3PF1i
	Y8uiQVX2cMd5DfOaz2NCA
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr3360339f8f.29.1797844542363;
        Mon, 21 Dec 2026 01:15:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:42 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 04/09] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Mon, 21 Dec 2026 10:15:33 +0100
Message-Id: <20261221091538.17135-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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
 drivers/accel/rocket/rocket_device.c | 11 +++++-
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 51 ++++++++++++++++++++++++----
 drivers/accel/rocket/rocket_job.c    | 21 +++++++++---
 4 files changed, 71 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..a678f77da 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -38,7 +38,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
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
index 454d465a3..21d0094d6 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -399,7 +399,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
-	bool put_job_ref;
+	bool put_job_ref, pm_active;
 
 	if (!atomic_read(&core->reset.pending))
 		return;
@@ -424,13 +424,24 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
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
-- 
2.39.5

