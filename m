Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414832;
	b=2KFFxAG9Gc/dWxXzvt8+a9oUUWhGWxoMUy/VGqjM6yiEnXVND1U9YKIaon71yy0mbHUm
	 7WctmGxztSGBWgQW/cUWNk6g2h/rnX3VfOna1c/oa8h4A5iwlBv0fQEg0PLW4rE5y5fSn
	 2Qq0S60nh7mWiJ46tc5MZnTS5+S1qrb+tV0eb9u8X7FUjBc9jVitOJmolKxMqB9mBrsfw
	 UGP8nMH8I9PUCw4FUSNvYm7N9vBydDFnkQLVyeJK8t8UjzhEgvKAgWqji3Fk2ira6wuIt
	 nLvwzKqO7vUjyp5g4twTuogcNHKUBSWxk2YHbrgM4U9uHC4MNptzONfjEWa3TbVUtgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mnIL3rAsK1zXneQ3GynQKn4KlatwHptczhWkw4aAYHk=;
	b=zfeZacU44ZNLKiJ8+QnGGzy5PVZzlY0299a7PJBMm1QHb9UcK8tI21P6DOmwAe6WlPkw
	 S+9ZX7yOY03V2Gd2aU67rRUMNYP0udy7OoYqoBJgxwY8GQdO0LBoeKJ7vtNKmlmVsgBAx
	 z6uFhPA7lfljB4bz5vXixXcBZmHCeFr+p7uHhVUQmyUeF7NZZZm/vH+1W2vX9b/ChSGOJ
	 wsLuhojjNMrVv3XQvuC/V1jj5i5OKA6TOTmPLQWmtW1u3rFOoXwCrywUD3yGTDZ24wPW+
	 BOxDGWaUOnCE8JKzxWVoH/eSuCxG8EbcVUv5ojNC4KbBOv2E0KIjMOnvbkw2pCYd54A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tNDc/cGO";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C483360A2600
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C483360A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNDc/cGO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd81927addso15173855e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414830; x=1798019630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnIL3rAsK1zXneQ3GynQKn4KlatwHptczhWkw4aAYHk=;
        b=tNDc/cGO9ND8zRi55hfBav4seO60k58QZya7AAUj8L1zFzTt8a3iIZtlFyznpygO9q
         /3YODnBJvGssI2UOf/u6E++lVpU5KAHiaTZ/0BaWZ17xUCpWA2wwXwV7O61WiHt1n/H1
         4A6IS1q2yW9kG2/WGVdLaj3DnGN77UfIMLqB9MWPoi1HfIAgSSnN/FxF0+Mr3HFHLNvC
         90s04J/JoTKvnki3Ox5hyGFm7zawI8hsMJHrXiDZwfJILsDJTXF3mHJg338M4TgCO5aH
         emzcNUutaYwqkay/A42DwZlEYRC2AFD3M+Kt3PHJS2Vl9owtylNcmwo+pd+BFVXfY6yA
         YZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414830; x=1798019630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnIL3rAsK1zXneQ3GynQKn4KlatwHptczhWkw4aAYHk=;
        b=zgsqTWTbctlWZYA9dCCEgShU7TEzejFS+tr+/cjLwJd46CF03OjnWEJH1ZEI0cD9m3
         bf1+072cEJUde6oPToIedefvS5/j7GifP2QmTO5vppyOkKUdPn4OjW0E/DjjfYpQ2RZL
         MQ00nUU5XjCipMAPQ4qToDUbJ2v22Jzuo05lK5PZuXg2P8Y1VZLAzVz10zU0bXQfZKnk
         d8I2hdV8vY/bLAZzcjKiqd6VyuHO/VFIG0YA057uHq9yU5yuiiwNPxf39Ieta4HmT4jG
         KhjaogbrVeMidjCRCAvYo6vpI/GfM8s0LScuDrg2SxbYrhuwQgWSf/VyDUx1huep/U1J
         960w==
X-Gm-Message-State: AB4q+uFSwgzIFDY39X7fIIhbVBwUjZjnfdTQend8dsYvJS5IO86JuBOU
	DctlypbL2WlMKv4OPaP8q8Jh/WAFM/HXxvh99WGVfi410WBLUKu+xD+nfY1NZzGY
X-Gm-Gg: AZFdTZfSesggSqgDLUXM8ypBfd1l6W1Z4oErfMWa8hYcXvU6+gGsKQffuRHKblhPc0o
	GkzXqfz5i/Yb8WR8Vv+Q5iH0h5cxgydhc+Jr4tUuOBsq/5bUeA/LNFylp7stgfs7LgXNDa8GhU9
	obQzj1Z5d1cMLFqsLBsFUoa0Ek0jBigJiitWEekN2+Tq0Eoql3dPTu4DWJTIfXyhEbFpIS422xZ
	XtxJV5mr6HsYC2oNAwJHPhrnS5d/JpbX0kCcgWbVEzSIA6xzL1ELq3FqN4udq9yxQVxfjJ9izxg
	eqdjpZ4EIAnDT4Xb0kBPDb0b3at6qaoGq/4dYNsH4zetKc5fLOb/50O3ywi1yClhSKHYWLdWYHI
	6Ae8Fl8aEiaWp+Kj2RY4zSeLBkijPWIRCyO/u4mMswMyarNeZx55/UxByKTDcd55vufVWb1Aj/r
	O1pTAAVkLbK/nfvAIpOj2elBCijFabym/OxLmhWt5wYDVG4N9PhuFqQpbkK52tzzINHnAapxAzI
	q8vp6NAkoO8PLlaIMqqbHAXg+p18xaSvaI1SayBunB24B8raE0sM+S3SIHT1Pt7vlBxpveon+ea
	dH0TehJapedrsXq3Wr7+s2kEGh0NOrjiBdDBRgAgBz+y5eN7NVWEVqVmvkQhCK4AxJjQNidqS0B
	9SlorTW+FTz3RsaHdR+5x
X-Received: by 2002:a05:600d:3:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bd92d2f1c3mr28944075e9.11.1797414830147;
        Wed, 16 Dec 2026 01:53:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:49 -0800 (PST)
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
Subject: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Wed, 16 Dec 2026 10:53:39 +0100
Message-Id: <20261216095343.2504526-10-midgy971@gmail.com>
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

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then, while a domain is still attached, take a runtime
PM reference (which also resumes the IOMMU through the device link),
mask and synchronize the IRQ and quiesce the AXI master with a core
reset before detaching, so no DMA or IRQ can race the detach.
Likewise rocket_postclose() detaches the closing fd's VM from any core
still holding it, so its page tables are not pinned until the next job
on that core.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 36 +++++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_core.h |  9 ++++++++
 drivers/accel/rocket/rocket_drv.c  | 12 ++++++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 27 +++++++++++++++++-----
 5 files changed, 84 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..e90698a23 100644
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
@@ -98,13 +100,45 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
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
+	if (core->attached_vm) {
+		/*
+		 * Detach only once no DMA or IRQ can be in flight: take a
+		 * runtime PM reference (which also resumes the IOMMU through
+		 * the device link), mask and synchronize the IRQ, and quiesce
+		 * the AXI master with a core reset.
+		 */
+		if (pm_runtime_enabled(core->dev))
+			pm_runtime_resume_and_get(core->dev);
+		disable_irq(core->irq);
+		synchronize_irq(core->irq);
+		rocket_core_reset(core);
+		rocket_core_detach_vm(core);
+		if (pm_runtime_enabled(core->dev))
+			pm_runtime_put(core->dev);
+	}
+
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..3754cb30c 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,8 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
@@ -63,6 +65,12 @@ struct rocket_core {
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
@@ -83,5 +91,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index ac38dcde7..76d7c7d75 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,20 @@ static void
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
+	 * core.
+	 */
+	for (i = 0; i < rdev->num_cores; i++)
+		if (rdev->cores[i].attached_vm == rocket_priv->vm)
+			rocket_core_detach_vm(&rdev->cores[i]);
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
index 288bd6452..79570bdac 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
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
+	if (core->attached_vm != job->vm) {
+		rocket_core_detach_vm(core);
+
+		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+		if (ret < 0)
+			goto err_put_pm;
+
+		rocket_vm_hold(job->vm);
+		core->attached_vm = job->vm;
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -439,7 +452,11 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	if (pm_active)
 		pm_runtime_put_autosuspend(core->dev);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	rocket_core_detach_vm(core);
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

