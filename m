Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466667;
	b=Bt/ExHVO8HJK1FCzjqvRt2X3WaqATAnn0dvmGrw/P6MNUvl/Q6q3PVZor6vJLq35E2KM
	 K/6guu9CZrH6OR5Y7kXFeOIuLaex8G/rsGyu5re5FULLCSsUsima6Uqu0EUUqwk19ngZA
	 Q6BlyncLBWf9DD6uqzZxV6YWykITPTyw10lwbCye1wtJ/xN6seXipNE8MVHRLeLAhyBSP
	 TXa6pVc1Tn0bBlSScbxZMviWU4f/kwkCGpNqv1CtkeK8TZtK0ly1SXnr2xEjNQ/xpXyob
	 d/KBGCkQ0iS3qQXpOLNj3qtZ++e62ynHiufPK46PGECM6vMNOyo2cEAZ9U1W4P1Ww6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
	b=1gsU5srjsR9jareDFN8dj+lsTGknVXWjRxGErcX1p4LpSBPwayKpzFCkTlUx6+OWW1T0
	 TpLLoYtwjo0HPxanIXIfCJU+y+0JtELY2vO+SsVNv8wrysXypI6T7z1mqOVMfoayVRA2t
	 GU3t5K/HBvY23afDIlEp2H6zgtYWvyRPJynmvJGjXzV6h4n2b+E2Eof/z1PZuSLC1LnIR
	 8/1JZQBzoxir+BYm8vZTAIH27xnY5SFTIi8oJIghMqPcSY38IBaFGL9D1ghGEx5g1LHYK
	 dJR6bhfxJ87OEEHuWOk9yYbJDTA1XMlqwReVP2kEGn4XiCMaA5OEbdjxC+i++hmljsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpqsnudD;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3A260A2611
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3A260A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpqsnudD
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so694f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466665; x=1798071465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
        b=dpqsnudDP8gYrcZX5heLj3SMh8wHSnMnzujhs8a8tZVA/qXul7vR9FHT1zFSTMLKfQ
         6h4kUPNQVxhpwje5MZoC4nsCZDlHsFBXiybomyLDYKpBO9eDtpIYtE0g9cfMVQIqCYab
         Tl/R/KIdVwzcmS/c7bRq4Smsq2wovLDTQ9ocHs2wWlbC8oyptkLGftRB3GVxiEVwdHGr
         Jg5RJaA79hKFcoL5f7WGpTq7/Kd32GKXPf+AEqzeXmV4IhoBYGypjwfJKt2fvpnQeJGz
         Mb6SM8PQ9aMaJwnE6GW/osFFoZzB01pq3J9s2ZYxQd/zDOIKx0Bvv+yzUr9dVdigDvvE
         WO8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466665; x=1798071465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
        b=19MmHybqhlv6lZmfYBloWCe6ZAopCgOH4/7JZbDARSU09Fn5MFdHtBxRiGrUAUMJV6
         gRJ1culBi4BRCEy5QJalHXHY708BLby+bUCrEhOpNdcYdTuLQ4HfHb/kdskreDGosOXS
         bg1RlOKhIBHJJVbcVzUDADzKxu2zxuwH5VuwQxgS4t3b3LW8PV0uq2GVvnVXa9cv02fe
         gkZf+2uZd717aVe7cHG8CrICSlOLo7KHWZ2kgcpKVqvaYqJLv8SdAgrFACliAl46ZjIo
         eHZKlKpbPZqol9piYX4Z62CmThEtVlvz3ro/pkk+p6cDyKN91GH2ykOQcu6mIeS1JH4B
         wb5w==
X-Gm-Message-State: AB4q+uEmVNe3jAqbTzx58thB6ayvxAMmukipE4op3QDvC/Cpvvyi+Vnp
	EgO8Z5wFAwaHarzjODofK+P0gq777T64unyW/zzx64IP/0seeqC6YP4JYXf8We6T
X-Gm-Gg: AZFdTZeemX1FGbPkV0qrfRdLhnn76tWmBBFU60reI+OsB9UCKaApzk0KUfwhqh+EmBS
	pkZBz6i6g67Q7s7gYgm2S0od//470OoDCUq92hsqMIDJ+QM9JfEE9djIPL5c6EgHGU0q0cEiFcE
	UtfsQ572CjLRsiVACbVdAhIGx1qG0Zl5FPDZSIyBQ2Sjy4KehPULqlMxAbxwqwG91iNgz+EJ2XZ
	nhyPqX0oEgi6Z5ft5r3LpM9Sb/hBa8ydnMdjKSKKjSrUpQtw18W+XPKI94Z5eAAhdyVA2HBgcie
	AihwFqtzyVtdpKgs+IWI4rAvZnygxqjzih55/QI1IDR+6NNC0ocrqAtueg4LXdjo9DvOz0GNEs9
	MhRCdE5K/Gp76Zo3fjTsaXC85GJPhND8gfH93Y3OqRexAR1faqSGE79CH1/RtumeeWOZnFUtban
	hC1Ju22CPArdn2ODZoKVBQ6ZFhcNy7Tj95Pz9BiBEX9rZtA2acwp1x3E1YyKGipghUdDFFULMII
	iEO0RkO/pcqaADdCZVN/wi6CBdlYO5Fk85RQ7pPE7rWn5KQpDMoUD1ESmQ6o8jRAuGv9S3kV5Ox
	yrD9gw3uGHmiZSGbzH97XdPKStMKOGUPFu0P0bbdTs10C4kYnqcCcxOKU6H575G4c+LFW8VUxQ5
	B2qdDMoB+pwfGktO8mvBdV+t0
X-Received: by 2002:a05:6000:240f:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4ec1b21a25amr244499f8f.3.1797466665375;
        Wed, 16 Dec 2026 16:17:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Thu, 17 Dec 2026 01:17:30 +0100
Message-Id: <20261217001735.3242899-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
against BO map/unmap with a new per-device reset_lock, held by
rocket_reset() around the reset and by rocket_ioctl_create_bo() /
rocket_gem_free_object() around the pending check plus
iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO can be issued while
the AHB/AXI reset lines are asserted.  create_bo fails with -EAGAIN
while a reset is pending on any core, so userspace retries.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  4 ++++
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 32 +++++++++++++++++++++++-----
 drivers/accel/rocket/rocket_job.c    | 17 +++++++++++----
 4 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..82e796ea3 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -42,6 +42,10 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
+	err = devm_mutex_init(dev, &rdev->reset_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
 	err = drm_dev_register(ddev, 0);
 	if (err)
 		return ERR_PTR(err);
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
index 8f802df3e..5443e4c16 100644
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
@@ -65,7 +69,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,10 +100,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+		for (i = 0; i < rdev->num_cores; i++) {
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
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..288bd6452 100644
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
@@ -424,13 +424,22 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	pm_active = pm_runtime_get_if_active(core->dev) > 0;
 	rocket_core_reset(core);
+	if (pm_active)
+		pm_runtime_put_autosuspend(core->dev);
+
+	iommu_detach_group(NULL, core->iommu_group);
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

