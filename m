Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408726;
	b=D/7E5EyokGXsQRLSxUdBv5tIj16nMj9Rbb3fTVJCcgij00+Hz5iQBceLWSml4jxekRHQ
	 +9kAvNzs+v4t/QF9or0KLamgCfSV5iNinrgKW//dVIVUpp/d1TzxGyDFQtDoQWtuVfGiq
	 vIMfX3CYglMUZDGAk8m1y1UzQ6Hq8zE5RNYzuCr5uzjbO67bTPG9n493VjWkFkIh13SJ8
	 IPXTDyOFeFqRduwOCV7efSpSyd2gas+On/eIoQX5xOPBV5YefDC67M5saMQhL4cUtQ4Mt
	 FOJybAjTI9uNxzmx/XvWLrlxmfHJ9NvKF4YYWUMmd8P05hJDlOnYAxxRyKy86uuppyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
	b=kSHzyUii6ffaW4adETY+e5i2dr+EyJ656Upd77ysA434zMvzZhau3KrcnkxP+IPQKRUl
	 6YnheFnuSAE0hoCNb/8XQ7pm6lsJ34xI0o/EK4zwAEePmZamXZNCIfFDRPFhrXqCcDGy9
	 JT68S+ffg6F+jiWYjdntsw1TgxER/8pLcNsrhAJCDcvql/N+uE1L82clK5GM88jPhLl2n
	 FOpHMzNTGrXccL/lev2kVn3nL4ZoGU+79AHE2o3YyUhQl8XRwDWosE0vNLe25o0VS3o50
	 rt2fgiEj28717Lsgd7PPoOi9r8LiMrhGESV7DVXMeHIp1F9m0PUCG4/aCelQEn6xytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mp8xrEA0;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AEE606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AEE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mp8xrEA0
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55995a9ca3so228029166b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408724; x=1798013524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
        b=Mp8xrEA0I+crl7Lyd+SGkXEGJMVVGECVEGJqep94CwsjhxTpVYSX2pPKBhgaG2pOrV
         IcyIT+Y9dvfKRrTL6BKpQYPCoU3H0624rs3MJ0no9hc9wWYNX/6Qgo3dD2Ghp9L75d3j
         ZwydNOq0BJGh3JEWzWJkPoLo83gVsGF4296M0/xh873VjD9jlbSOtOwtR9XvlUmOMyxr
         bq8LVd6ioHRPMbHdPUCzuTUy9W2Y+nBB3k126nsONhh2j9vTnS32UJnXcMfLIquqfaGC
         OH27MnVj8kwjkpyLiE0Q5dvdvXpsDizStSG+iLwwhWi7tiKEplkqDSS+nnAtXg5Ex6Jb
         l5ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408724; x=1798013524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
        b=JGOkfpYDpLi+lXhdYCKfdCgC/d68Moi41OcwdS6rcga/9BiDfJM+e0PwiM0y62g01s
         PkVCJUPNY/GtUezwWeTEIGr0uSEP2SVgiMfvdCxCJrbYJZAspW+lU/LGGD5lNy3Jfj1X
         XTd5hAP97100TD0zFzkOURI0tMjjGK5ApDx2mJTGXj/I54V5bTwC2FYGKyPWbDW2o14F
         Mx2ZK8YfzQazDDlBgiAXNQU7OWsEtUSHbCbjLAcMJebvdmxpwD43edBjCYw2VI6UkkX+
         q3uFZcSx/VIM4E1SNQ70xkaOEY26z3ccdPGnI85594hhn8z7SS6itKikjhYPKq/SgZwz
         NhkA==
X-Gm-Message-State: AB4q+uEqcVnpvginRsiJef/VU3d8eNXb1tXUaUlAbosgGJ0HqIA1zE4p
	OoxYs3kBRk+peBDRp8lvCcY8XR9W/s61D9uS9jlNeqfHMJFfXWw9hkWhZyrD69kD
X-Gm-Gg: AZFdTZeCeg9NrREuq55ualyo5b64m5Ral4zh2BkFujc1ohAc00KroD4o/Z7ycvz4LHz
	2isirk7PLNMIdKqqb4GuB9TJSFkq2N8j8b8Y2/MmfiiAvZqJSEnR0U7wbK4L32g5uFdRkZHekuk
	5dfQVCHA8BQlRCNYtGdN7UcSfA5BSuYydSM3imV2ysA7IdSDZPmTY8ZnExlEDNMDFphQTV5dlTY
	7Shg1jQKxlAvOiCETovhOAX4dOVUAZKF3sqZTuevpbim/yDPZMfyL7aT+NNL64dxkuw614/NmgS
	2n4pvc3Bk9vJ8u49bgjHn4VbG8jYSM3hGQTJ2fTpPB6BPoTai/4wBJ4GBiWWMZ+14pCyEhIYPP8
	tfM5t18iBWCeK/o43Dc080MKHlZgJtGS3mV4DozVcsUXEuwIv/ybe3wPD8cuZ6wUjF+4fsx+kak
	x1HjfiN1bGaz+/Q3s/h54genXfG6+E1jJDVqUZnBpUv17JhomdmYtQIBjStYf8IydW3dnbwHb26
	pbYERElCzdpFcINflc5sj9PlwA6s1N/fJpbQ/Cn4YBVF5ywim8gqt33CyIbH4IbRc5KI44bArzN
	xcXnWLY8uX7ESo+19h7DiEMkgkVIX1gVK5DXSyo/3nxfWwc7PDxJiYJ7bUedX1h/d7GfX0LYcmW
	k5ZPLUvmnWcLjXNgAqg6Opw==
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2375206f8f.40.1797408712469;
        Wed, 16 Dec 2026 00:11:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:52 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Wed, 16 Dec 2026 09:11:39 +0100
Message-Id: <20261216081143.2332759-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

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
after every iommu_detach_group() (domain switch, job timeout reset,
and core teardown), clearing the cached pointer at the same time
so a failed re-attach cannot leave a stale entry.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 14 +++++++++++-
 drivers/accel/rocket/rocket_core.h |  8 +++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 35 +++++++++++++++++++++++++-----
 4 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..229f13d29 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -12,6 +12,7 @@
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -102,9 +103,20 @@ void rocket_core_fini(struct rocket_core *core)
 {
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	if (core->attached_vm) {
+		iommu_detach_group(NULL, core->iommu_group);
+		rocket_vm_put(core->attached_vm);
+		core->attached_vm = NULL;
+	}
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..f950af2e6 100644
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
index 9bc66dbdc..41c4065c4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,26 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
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
+		if (core->attached_vm) {
+			iommu_detach_group(NULL, core->iommu_group);
+			rocket_vm_put(core->attached_vm);
+			core->attached_vm = NULL;
+		}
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
@@ -388,7 +406,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -434,7 +451,15 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	rocket_core_reset(core);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	if (core->attached_vm) {
+		iommu_detach_group(NULL, core->iommu_group);
+		rocket_vm_put(core->attached_vm);
+		core->attached_vm = NULL;
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

