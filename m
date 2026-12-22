Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947081;
	b=qFXXTpjsHf1d+vaVvq1DxT5u6Nnmv0OnNaxpa0fEzBztWcKTzPAvs75Q4SvrMtRbRERg
	 QuPDoiFs/zsfpJWLQ5FXVWMrL9RCngFPFFVsNvsRKCKXsxf8CQ609ErDlwYxImog5Y06k
	 f83jofnaHbvasZBTGy5Yl0hEv+e40ca4LDU+zwdMXQBcWjVuAYjAQRANQZjHDBYKFiH1U
	 bUbFcgCW50RMFROc3iU0FQRmHtpkopfxIx3h96XX/8P0sPFn6UrdmFok8BAfMWNjgmHwr
	 LDm9Rpn+zlM9tBhO8Oc8bRSw4uG4Xt6RprJBQ1+kgF2tKajzmMiN5p9SLK22waajopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/82bkHRP9ns71PUBUA2/O7GueUpN9n67pK2+5e+Smc=;
	b=eKPAZ5RfvOUs5UXiwaRFfsmVqGEdGWev/dMhpBx1ehjaWRx8rlKH/oJcTimCM1FV4rgc
	 Rxop0xAqw9e3zpLcbxw3sQ9mauml5yInvddrlcPD9UrOPNn4vQK4piEH3FrY6YJqzkgND
	 yGvNPf6gntOvP8VFL8w2HTZndTIhebZTd119J8LVH5PdgJd2EMZLetrhv3gVDZpTMys2I
	 b+OMxrdnca9dxeITtPqgZWo/KBRTo3gZpPKbZeoJyihWKhcdvYqHi2iH0eXhMB+gfCvA5
	 FbxH8d8+zZRDOB0osOUVY7ABja2o83+9XhN9sYRu3DHOM2YiY5RyP67MqeWT0nOudqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdKpSEk6;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03B2606A6BA
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03B2606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdKpSEk6
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so416251f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947079; x=1798551879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/82bkHRP9ns71PUBUA2/O7GueUpN9n67pK2+5e+Smc=;
        b=fdKpSEk6FfSSKfdt9iq8ixFxHNJgSJ4mjLTvMcPJ45lYzP4OheiuA/KOb6l/1cim0m
         eXw+LJ9eXFyqHZ6OHbwYWqbO31B7Hxn9GpqYKFnRyI0f3CN06/YHdu6juBOWYKD4Uf1O
         vTXkly/nU/qQE1MI+tDaUuqPgavHpVu+vmgZQNUBBfGdrGJkGpA5Cyk5cjY7umrYIE+5
         zou7h53RfyU44ShpsDuqJAKLGttrK1hp39PFrCDpUPRyc9EtLOAAOWApSpAcDSGrpNTi
         zcQQdGseWstCy6/+agEpHL4XH2BxLqWIBbwJBOLX2+1is3cYPAhk0Y2G0cYLZwI8hWKZ
         QzXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947079; x=1798551879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/82bkHRP9ns71PUBUA2/O7GueUpN9n67pK2+5e+Smc=;
        b=SLL/1VbviarjDJbERxARNN2FjJY+xR2NMpZ63lSCDoHGd3bCvvvxmioh4nUSGqT/kX
         6Y0HmNComGbFT/QmIpTdkBoee2o1mJplhzaG+zEQ0V8AdjTcwhx2BV7nU3DVbBffytfb
         HvmrUzejlgFRu0NTsNQd5AKmfATjnNw8EcVwCYNcttRGoGDTNzX24fNh4LnmxDJZmSfp
         ij7B58TCkCc79vPtZ4J4PLWH3CScAWK/ORema8f/hoCSNMhoKsXGnW4x3l9yivvhIZtS
         llxFFTTrUeWeoCc60nfbxbywAIcbWnUQ0Cq6bvyBHXyn5M20q/c021C4LCffuvg0GWDV
         4BDQ==
X-Gm-Message-State: AB4q+uFZwLOSztDR5HlLrLGYJgQ+POg9MXko8jHxQuZFmqu9E44Q8WAP
	KzNxo8tWqrFsmEMJvjjcOjRYWxQFnKpgUETfFRmDbMY/S5Fsa2VBdGhXWUDSsWcd
X-Gm-Gg: AZFdTZerreoYo+EYEhzkJ1561TR5gG7FoZD2q1+I7peLv1tlfd0cMH070rotRwWeahx
	HBEzW9mlKfPKLQaMGzIF+NSu45uiSVabDDLonrqGhJLCqMugnBIp8FyNkN94QrhbqFDmUBgsuUF
	KkLAM1BnS8evYkQ5kf1myI1QkvA47/wGxu1jKNJd6k4mmw+jXZkmSIaS/TXrTOzHdWXuqfdzHAz
	jDErfanLpgCQLtLkleRiFrP6eVtF4H8pdmYMAKTPlJ6d6QQrdf41WniOScb4kFAWRh/VqotNuEU
	K8m9Dtz2feVRhrcFX73zx0c3QDPKN2za1NgoJrDSw25/8+uE1nksJuwJSQARFdnc48XLmp/XSQu
	XPOmlaqRPAOt8h6sV7jcQHHXDBHXedQt2vJzd438pY1N0Hp3cEGMZCtqIvvR10STgs9oIvIly3G
	cQx6O/eGz/sd8nQKaSUXk7Zkz2ul/jyqBSdggrubZUZEAojaHfYxMX0dY302bL/H8ZEQ51lRWVi
	Ri6WaX971waATlclFC5t4JGv6aKQS+2wF1/pEuqQ6MMYjB/W34a5vFwSNshUXLzDgEwfRLP2ic0
	LBq94EwqyW8ZCpao9DV0Nu9dqrdeeKLHtMYfmGaeEeWsAmF8ag+27U7XwfwnZ/BB0ZCfoZM1qe/
	Ihyg+HdQabuqTB1pOrk00
X-Received: by 2002:a05:6000:451a:20b0:4ec:455b:9f6e with SMTP id ffacd0b85a97d-4effbcc8e05mr3135973f8f.13.1797947079175;
        Tue, 22 Dec 2026 05:44:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:38 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v13 05/08] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Tue, 22 Dec 2026 14:44:30 +0100
Message-Id: <20261222134433.120031-6-midgy971@gmail.com>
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

Re-attaching the IOMMU domain on every job toggles the rk_iommu
stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
attach the job's domain only when it differs from the one already
attached, and keep it attached across jobs.

Caching the raw struct iommu_domain pointer is not safe, though: the
domain is freed by rocket_vm_destroy() when the last reference on the
VM goes away (typically when the client closes its DRM fd), which can
happen while the core still has the domain attached, leaving a
dangling pointer in the core and in the rk_iommu (use-after-free on
the next attach/detach, plus the WARN_ON in rk_iommu_domain_free()).

So cache the struct rocket_vm pointer instead and hold a kref
reference on it for as long as its domain is attached: take the
reference after a successful iommu_attach_group() and drop it right
after every detach via rocket_core_detach_vm() (domain switch, job
timeout reset, and core teardown), clearing the cached pointer at
the same time so a failed re-attach cannot leave a stale entry.

rocket_core_detach_vm() additionally waits for any in-progress
runtime resume of the core (which runs rk_iommu_resume() ->
rk_iommu_enable() on the attached domain through the device link)
before detaching, so the domain cannot be freed while the IOMMU is
still reading it.

All accesses to core->attached_vm (job run, reset, core fini,
postclose) are serialized with a new per-core vm_lock, so concurrent
fd close and job submission cannot double-put the VM.
rocket_postclose() detaches the closing fd's VM from any core still
holding it -- unless a job is in flight on that core, in which case
the detach is deferred (the next job or reset switches VMs anyway), so
we never detach mid-DMA.  The postclose loop holds the device
reset_lock (so the detach cannot race a core reset), iterates over
max_cores, and never uses continue inside a scoped_guard (it would
bind to the guard's own loop and reach the detach).

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then take a runtime PM reference (which also resumes
the IOMMU through the device link), mask and clear the NPU interrupts
and synchronize the IRQ, quiesce the AXI master with a core reset
under the reset lock, then detach under the VM lock, and put the PM
reference synchronously so the clocks are really off before
pm_runtime_disable().  (No disable_irq(): the IRQ line is shared
between cores, and disabling it here would unbalance the disable
count for the next user.)

Fix (v11, Sidong Yang review): pm_runtime_get_sync() returns 1 when the
device was already active while still taking a reference, so the put was
skipped and the usage count leaked on every job; use
pm_runtime_resume_and_get()
which returns 0 on success so the reference is always released.

Signed-off-by: Midgy BALON <midgy971@gmail.com>

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, on the v8
version of this patch
---
 drivers/accel/rocket/rocket_core.c   | 66 +++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_device.c |  3 ++
 drivers/accel/rocket/rocket_drv.h    |  6 +++
 drivers/accel/rocket/rocket_job.c    | 32 +++++++++++---
 4 files changed, 101 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..a932c3e1f 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -6,12 +6,14 @@
 #include <linux/dev_printk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
+#include <linux/interrupt.h>
 #include <linux/iommu.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -98,13 +100,75 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
+/* Caller must hold core->vm_lock. */
+void rocket_core_detach_vm(struct rocket_core *core)
+{
+	struct rocket_vm *vm = core->attached_vm;
+	bool pm_held = false;
+
+	if (!vm)
+		return;
+
+	/*
+	 * Serialize with rk_iommu_resume()/rk_iommu_enable(), which run as
+	 * part of core->dev's runtime resume chain and dereference the
+	 * attached domain: wait for any in-progress resume to finish before
+	 * detaching and dropping the VM reference, or the domain could be
+	 * freed while the IOMMU is still reading it.
+	 */
+	pm_held = pm_runtime_enabled(core->dev) &&
+		  pm_runtime_resume_and_get(core->dev) == 0;
+
+	iommu_detach_group(NULL, core->iommu_group);
+
+	if (pm_held)
+		pm_runtime_put_autosuspend(core->dev);
+
+	rocket_vm_put(vm);
+	core->attached_vm = NULL;
+}
+
 void rocket_core_fini(struct rocket_core *core)
 {
+	bool pm_held;
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	/*
+	 * Quiesce the core under the reset lock so no BO map/unmap can race
+	 * the reset, then detach under the VM lock.  Take a runtime PM
+	 * reference first (which also resumes the IOMMU through the device
+	 * link), synchronize the IRQ, and put the reference synchronously so
+	 * the clocks are really off before pm_runtime_disable().  The IRQ is
+	 * not disabled here: the line is shared between cores and that would
+	 * unbalance the disable count for the next user.
+	 */
+	pm_held = pm_runtime_enabled(core->dev) &&
+		  pm_runtime_resume_and_get(core->dev) == 0;
+
+	/* Mask and clear the NPU interrupts so no IRQ fires mid-teardown. */
+	scoped_guard(mutex, &core->job_lock) {
+		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
+		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
+	}
+	synchronize_irq(core->irq);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		rocket_core_reset(core);
+	}
+	scoped_guard(mutex, &core->vm_lock) {
+		rocket_core_detach_vm(core);
+	}
+	if (pm_held)
+		pm_runtime_put_sync(core->dev);
+
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 376a4ebe7..b258bc137 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -34,6 +34,9 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
+	for (unsigned int i = 0; i < rdev->max_cores; i++)
+		mutex_init(&rdev->cores[i].vm_lock);
+
 	dma_set_max_seg_size(dev, UINT_MAX);
 
 	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececf..9dc11227b 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -6,6 +6,7 @@
 
 #include <drm/drm_mm.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/kref.h>
 
 #include "rocket_device.h"
 
@@ -31,4 +32,9 @@ struct rocket_file_priv {
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
 void rocket_vm_put(struct rocket_vm *vm);
 
+static inline void rocket_vm_hold(struct rocket_vm *vm)
+{
+	kref_get(&vm->kref);
+}
+
 #endif
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 3192356d8..8fa7f844c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -357,9 +358,24 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (ret < 0)
 		goto err_put_fences;
 
-	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
-	if (ret < 0)
-		goto err_put_pm;
+	/*
+	 * Keep the domain attached across jobs; re-attach only on change,
+	 * to avoid the rk_iommu stall handshake on every job.  Hold a VM
+	 * reference while attached so fd close cannot free the domain
+	 * underneath us.
+	 */
+	scoped_guard(mutex, &core->vm_lock) {
+		if (core->attached_vm != job->vm) {
+			rocket_core_detach_vm(core);
+
+			ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+			if (ret < 0)
+				goto err_put_pm;
+
+			rocket_vm_hold(job->vm);
+			core->attached_vm = job->vm;
+		}
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -398,7 +414,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -450,7 +465,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 		if (pm_active)
 			pm_runtime_put_autosuspend(core->dev);
 
-		iommu_detach_group(NULL, core->iommu_group);
+		/*
+		 * The reset wipes the IOMMU page-table base, so drop the
+		 * attached VM to force the next job to re-attach and
+		 * reprogram it.
+		 */
+		scoped_guard(mutex, &core->vm_lock) {
+			rocket_core_detach_vm(core);
+		}
 	}
 
 	if (put_job_ref)
-- 
2.39.5

