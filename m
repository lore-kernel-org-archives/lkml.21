Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466668;
	b=hoKb9vWSSZRi4G5JtkWy5LZWQ9FZBcEL8U9R2x5GP3dawkema3ji1zpZTD1uUH2qFkwu
	 UAw22HFUwrRTs8nLe9IT+kWBSMc2wQo+LGQRn3eMZLSw0+adxbwAsozs+rApzJCHviQdz
	 6SEQA3JXxV1psh6yYcWIXE9PIkEPZh3Ja4bUbePLd4Wxw+cQKIRVtuJoj1qr1urksTqfS
	 aXN4p2F83ngTWYpS11h8PFo8Y4Bux1c2ntvWIM12AL2fdBKE7JdnRD+pgD9qkDXIYq926
	 fCqArJaTRKQhZ3M00MKtTg3ZQoKOFJp4DyWcU3Ty5Dxc2w4w9yYKOsMJBaLiTpnjhaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WtDohrwlHgpd76BcdRsyLbh+BbyaJRgVCMv6Wt+X/fo=;
	b=vxU1/tX/LNcIyL9YB999qffUtol3eoV1LLeHJm1AyThzGKSrOeAVV0S6pQlLnqzz1E1G
	 WwHS+lETQ6fWF0YI6LXZO8rVfF7VGzhl3i7/Kxa8zyLz7oKjWxbpKznTLvNlLZqXEGqCx
	 3eb6XU197zQYBUdEaIWZzFLeC0PaEwBTLolMEwFP2qxsFi9gOTIDvasmfB2gQQw2vsg2Q
	 vcnVFnnifOvpMg6EKKgCBWvCRwNremCEaAODtLty7jaIVUptS63fyew/hhzzN+iGA9VhG
	 VEgn7MJwrcjUfb2vijTioB7DhG9WM56iDYJV79C95vjA0IHvF7RAWMR99LIFp+tD0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmG8GUzr;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2317D606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2317D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmG8GUzr
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so1632555e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466667; x=1798071467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtDohrwlHgpd76BcdRsyLbh+BbyaJRgVCMv6Wt+X/fo=;
        b=dmG8GUzrYKD6M+n1ESI5ntGZTBpJXxO17VmgRS3p037k0ElPm7g3nUXadu/GXzO2JD
         sCPicLYMCVZugN3uLy6Dz7Bl25pk7OobKm0GlAJsXeFfsfV9Xs5OMmK26hD+EZH+n46k
         PcUhu+6WPM4b3idgtTnXf6avHshVdOItQVsvRKQqf3H+EQ+SMw2TsZcNcb7EhUGZnN5Z
         Z8ghjQxi1kI2mtMIG5yjvx4my5K3MntCck17MRWqACmqwW1AE6J/CfgyNiHLTIwxL9HD
         g1ADBpxOghf6ahAZkqkgcmaUwMFjnupZpQgZoedZSzVyUikNdSG5Km4g+LEOxANZ/RmC
         p8BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466667; x=1798071467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WtDohrwlHgpd76BcdRsyLbh+BbyaJRgVCMv6Wt+X/fo=;
        b=bVAAOjLA4LTShOQyZh8sgy21sXtYC5SpOpOE/M7avDKDOXn0ukCX2wOj4mvmktArtv
         n1K5xn7OJvQtAtVZCny5C7aMQrQt0AmuLMSuAD9JKM8Q9aAMP6Z8SqZLrB+zkEX231XN
         DcbT1L0cbsqqppnjuIASyRsXlebPw/Xd0Nu+/ZnjIZQf5RJBEISzxsWo/n0/GksfeKSP
         8gWR17cKFQ/xjRORYrQX99fRKiRQtYPLtAoVnDNEew9aFbak/UESZxEbOIPesiZ111tO
         zF74ZzxuJyPY8MtSpz8Ex8aTyrWS5rgOn0JM0APe1CrOAY5za0ETqBN+RjBnyOd0NfE1
         DusQ==
X-Gm-Message-State: AB4q+uHEtQ9SAnHdR3K1ONTZ+rOcuEGm75IkmRdyIVQTYkBI/pxsrsLT
	RI/YCgqlP2hOUuLzQ3Qelng4iD9dQPbimDhR8HzfImOJzdzRzbP6qoBIweMT9fxp
X-Gm-Gg: AZFdTZdFUNJzjL+qT5eBeykBY8RoqOZ8QVGpil05/+t9sWQnR+DxVfPiPHYdSKnZFEy
	ME8pWTaEkxHfilzzSO8/PD5uV/kd3+JbiQDJAVtBSYrLS/85d+dI5NfnSCFlku8bjW41suJFHzq
	dqdqztSXreRs+a4Vazzo92eMrTsR/KjsWq/Fu/Wd5ssp7zqTvAxx1SBDjVQ/M1AaKNFjmQqASeE
	ZSIrRy3YxbiLo8As8fYm1m0yt+NUsprmeRX2SoAmjw70GSP/Kv3BSIPLaLwIFfwh/2BCYVWvThC
	pVaC9RdwhrnYgRhD6k4Zt3ZfNttaNn97Zd439NT51Httpz15hkoSzPOpzldljM9Fq6I8ITw8Rv4
	YsxCWgZdWRT+5mXbjBGR5LWVupRWH+2Qm6aFEKFw5siuxTt7bQwfaHOr3UJDkpiNDyJJ+LLzWhg
	c5W3jwePVdJ0Sznj+HFO5QxrHX469rxLE7XKxMlBoLyrwRPNIPPhgjGWGv+uDDHKmm9H4CjSFbs
	RgauZCzGsIT+CZ4w2i8P8/RCy/Op1tHZbaLZUil7VlI7T1Of0eVQlgNxU9ruv1zabNiu/uqUzWB
	USi6vRX6FFIkaS5FzNas7jv2ME1o48FvGfD2t25YaMhYbhfVx+h3aKy9W/mnSUnWYSPk0Ysd41B
	JEkOqA0iTJ3CS1cphUZpJ565q
X-Received: by 2002:a05:600c:8010:b0:4bd:8131:517f with SMTP id 5b1f17b1804b1-4bd9e0c00camr2246525e9.21.1797466666608;
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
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
Subject: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Thu, 17 Dec 2026 01:17:31 +0100
Message-Id: <20261217001735.3242899-10-midgy971@gmail.com>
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

All accesses to core->attached_vm (job run, reset, core fini,
postclose) are serialized with a new per-core vm_lock, so concurrent
fd close and job submission cannot double-put the VM.
rocket_postclose() detaches the closing fd's VM from any core still
holding it -- unless a job is in flight on that core, in which case
the detach is deferred (the next job or reset switches VMs anyway), so
we never detach mid-DMA.

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then take a runtime PM reference (which also resumes
the IOMMU through the device link), synchronize the IRQ and quiesce the
AXI master with a core reset under the reset lock, then detach under the
VM lock, and put the PM reference synchronously so the clocks are
really off before pm_runtime_disable().  (No disable_irq(): the IRQ
line is shared between cores, and disabling it here would unbalance
the disable count for the next user.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 41 +++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_core.h | 12 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 23 ++++++++++++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 43 +++++++++++++++++++++++-------
 5 files changed, 115 insertions(+), 10 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..85e532c1e 100644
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
@@ -98,13 +100,50 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
+/* Caller must hold core->vm_lock. */
+void rocket_core_detach_vm(struct rocket_core *core)
+{
+	if (!core->attached_vm)
+		return;
+
+	iommu_detach_group(NULL, core->iommu_group);
+	rocket_vm_put(core->attached_vm);
+	core->attached_vm = NULL;
+}
+
 void rocket_core_fini(struct rocket_core *core)
 {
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
+	if (pm_runtime_enabled(core->dev))
+		pm_runtime_resume_and_get(core->dev);
+	synchronize_irq(core->irq);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		rocket_core_reset(core);
+	}
+	scoped_guard(mutex, &core->vm_lock) {
+		rocket_core_detach_vm(core);
+	}
+	if (pm_runtime_enabled(core->dev))
+		pm_runtime_put_sync(core->dev);
+
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..6ab62b08d 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,8 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
@@ -63,10 +65,19 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	/*
+	 * VM whose IOMMU domain is currently attached to this core.  A
+	 * reference on the VM is held for as long as its domain is attached,
+	 * so the domain cannot be freed under us when a client closes its fd.
+	 */
+	struct rocket_vm *attached_vm;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
 
+	/* Serializes accesses to @attached_vm. */
+	struct mutex vm_lock;
+
 	spinlock_t fence_lock;
 
 	struct {
@@ -83,5 +94,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index ac38dcde7..a90342fec 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,31 @@ static void
 rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
+	struct rocket_device *rdev = to_rocket_device(dev);
+	unsigned int i;
 
 	rocket_job_close(rocket_priv);
+
+	/*
+	 * Detach the closing fd's VM from any core still holding it, so the
+	 * domain's page tables are not pinned until the next job on that
+	 * core.  Skip cores with an in-flight job: detaching mid-DMA would
+	 * fault the walker; the next job or reset switches VMs anyway.
+	 */
+	for (i = 0; i < rdev->num_cores; i++) {
+		struct rocket_core *core = &rdev->cores[i];
+
+		scoped_guard(mutex, &core->vm_lock) {
+			if (core->attached_vm != rocket_priv->vm)
+				continue;
+			scoped_guard(mutex, &core->job_lock) {
+				if (core->in_flight_job)
+					continue;
+			}
+			rocket_core_detach_vm(core);
+		}
+	}
+
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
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
index 288bd6452..6a4cc1f58 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,24 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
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
@@ -388,7 +404,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -434,12 +449,21 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 * also wipes the page-table base, so the domain is detached below to
 	 * force re-attach.
 	 */
-	pm_active = pm_runtime_get_if_active(core->dev) > 0;
-	rocket_core_reset(core);
-	if (pm_active)
-		pm_runtime_put_autosuspend(core->dev);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		pm_active = pm_runtime_get_if_active(core->dev) > 0;
+		rocket_core_reset(core);
+		if (pm_active)
+			pm_runtime_put_autosuspend(core->dev);
 
-	iommu_detach_group(NULL, core->iommu_group);
+		/*
+		 * The reset wipes the IOMMU page-table base, so drop the
+		 * attached domain to force the next job to re-attach and
+		 * reprogram it.
+		 */
+		scoped_guard(mutex, &core->vm_lock) {
+			rocket_core_detach_vm(core);
+		}
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
@@ -520,6 +544,7 @@ int rocket_job_init(struct rocket_core *core)
 	INIT_WORK(&core->reset.work, rocket_reset_work);
 	spin_lock_init(&core->fence_lock);
 	mutex_init(&core->job_lock);
+	mutex_init(&core->vm_lock);
 
 	core->irq = platform_get_irq(to_platform_device(core->dev), 0);
 	if (core->irq < 0)
-- 
2.39.5

