Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414831;
	b=fFEbZSCleSG9IkaEEXAGoa0gmKgus2LD+cDxpFG+X02dORHeXcVk1U+HRBcV+OfzMsh5
	 JZs5O0ACKeQKHmJWpg7SlW833dDyWVAgjs1XUde/mjRfdWeW8NN1Fbp3wlNAx+kiuKTjI
	 NHmleti6u2g9cF0EvvTA7Xnu4/5E/ISLsGfSPe0x7uYCIMJaiHMDDebVtUHP6+/ZDzFWY
	 2XJexLfdyDyjP9SIyTHEt2ODtAnfH+e4Hd/opjXmvRglPKrlW6e4HEU67lsC40bWiN/rl
	 YJ/SaAli+lRZC5lK+HK+87j1QXnEdiMh1DY6CmkAQwiCL8FyIvaRA8NkSnP6MlMa7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
	b=Nm3zwfqzIbq+is7Miu7cG5+HWDzu3wyV2rJ3WkyEeHpAg/XPwglcEt2DJlKZEfiVY2Ol
	 2hyVhD+5YFuutAGSYgc76I7cSIfZ0reE5R5MADM9VmgKr6basfk8fduZfsqfGsiKeeW6H
	 2E3WBbUHAosWxb5WWizkLfsBX+rGvGum5nf1NMYz+pSvLxUzNV8wcLDJVm7xxXj4BLDXw
	 kon+QaQPorNs7oPPV9qFKyGP7OCJxqpkqxocoH0OcJuEp11DvAxK/UV2NLixtlcujtUDN
	 FNnu+ghXT7iU3K3vgC/8MdYuHVfAPGYudZCpnwrtBdYD+ODDKH95m2lQM6I5XjwmdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qk6UTDRj;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BF860A2603
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BF860A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qk6UTDRj
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1076464f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
        b=Qk6UTDRj1wEk5mh+odG0f5PhQ9VG4HGklI0PmXz8y65aniEZz7/XcCCKZVgKv+JeV/
         3z6BZSnfUXIOab/QlETn1vDrp+f2fp4WVuTq2kxExRcyRWegI/Uej++InZ5Hlese3npu
         Mi/PSpJoiy+8CeXkSnxfPitKOAifm0kR5N/RuhSmfuY16mHpmMCG6+BPzVKmAbXs6CjH
         xL7x7OM004HnwOb/BjAOPTTSvXkeuXYu6edCBs/rpcAMOn7jY5kiwY6Qc645RzaBnXEH
         g60PHp5NsfMf3pkO0V8kn8HAi4Kh/eAJ1ZRxnzLFpmxV39qajXgrPRCKxla3gnMEg4WT
         80uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
        b=JDdIeDV1zJVYpgKrb5x0AUEw3AnuiR14tzCMFoneYkFtdQP4IxO6wSFwK7MzEc/owM
         zujkqRY/EwkSrk7kRkKFB2dOi6G9nOoMO3BNGmwXnKXP7L9Xap3MdtpooASscxc1eICo
         8Hp7DJK/Fv4UCnVejoQcDEWaKxlNaJLCUhrMp9voKbuarGQJHvGTiYunmlIFp7aYFAjP
         aPrC0gtg5eghz0ngeC75o1vePe417t6wdQrripD688ZvrU5S2gYYoe5xDNnl2/QuU2jL
         QvOLFCV/Qi0V/o1koOjlCKBVgPI+wdIyY/nzM0Xx8gIUVHm9UaF/0fmDpJk0Nl5PCDLl
         IIlw==
X-Gm-Message-State: AB4q+uGF+1MDzqBA/j8aVO8wd0L5WiUj8KJVmN6x0RK/MGFIF5/7Ctf4
	GoFuGtjpigZE7VNsVqQ/RBQq64X6TnDVB8Oi2OQwRER4FWT/WzsP4wNNURc+UAXf
X-Gm-Gg: AZFdTZeg4r0Iw0Fv/KDbRbEh3p1hbFR/LAhzUhMX72xJF32y66u7ww1RQUqZikQZjhH
	X8AbaDN4aF+h934P/XW5airUoLOkwpcrTqRKRGEO2AJU0ND4DWKaWLz7Mz66eRmUdn1lV3L0whx
	8SS7CPpCvQLwh7zlcROiQMIgZ55dipOgQvG3S0bbPDMyebL1Fu91O+69bW8Kr+pt+/ORDDXALkg
	tfnLJK3aHCVkbGR6k3JO8GI+zZpP92Rs614a/TthMkv1zutqMiW3mJF8tPskkzV3gxr7pdyJoXz
	YYo9RMH7QM4RcBfvmzMFfgV3Yu+ZbwbTuEkJCrXh6bGMaq4TYRSDMYoYayIBZCTcfMvHekUIQkO
	cxgWh4go7Ald+IhAL5EH+aawP6Ml86od2z5lDnAJLK9eGSnfW6GUTdeuDVy8pNat1hQHzoE5kM6
	2lWqP3XszIyG/5F/juwEURiMbZK+ZoEEYuPyi2EtIm1sMJeunQVVutw7j1iqRJuCZmEM0CEWtzY
	IW2rcx8CE3lBLZ2tDlQEyZwjJH4jrJVa5a1xhELATPRe49HAJ5+eyPtfyf0zLU0nBxwWpEry6ar
	kIMsB4O5yGDlGN7YzrytUc2OUChSt9rbv/LvNYJlh28y50RV2S1rvCZkEEziTjkou4qWXRmnYS8
	qsRTRWtvE688oxYTY2BCcoAG9RkawtuPEXv1pPg9Zrg==
X-Received: by 2002:a05:600c:4e14:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd92cfd228mr38891585e9.11.1797414829232;
        Wed, 16 Dec 2026 01:53:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 10:53:38 +0100
Message-Id: <20261216095343.2504526-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
clocks while the reset lines are asserted, and make
rocket_ioctl_create_bo() fail with -EAGAIN while a reset is pending on
any core, so a concurrent iommu_map_sgtable() cannot issue IOMMU MMIO
while the AHB/AXI reset is asserted.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 14 ++++++++++++++
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..7ce991771 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -65,7 +65,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,6 +96,18 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
+	/*
+	 * Don't program the IOMMU while a reset is pending on any core:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Fail with -EAGAIN so userspace retries.
+	 */
+	for (i = 0; i < rdev->num_cores; i++) {
+		if (atomic_read(&rdev->cores[i].reset.pending)) {
+			ret = -EAGAIN;
+			goto err_remove_node;
+		}
+	}
+
 	ret = iommu_map_sgtable(vm->domain,
 				rkt_obj->mm.start,
 				shmem_obj->sgt,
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

