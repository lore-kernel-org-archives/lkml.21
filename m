Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804822;
	b=tJmjUsxPVBNI9W6gHXbTq73pCclMJjhmsUIPOuqiAGaQuXkBQZWf7JelyN0BNkNgN5iH
	 hT1CMtjIP7ery/n8I8Pud2IrWukX6d0Z+2Sv1hbovYPrH9nBX30KjIV9p5ofQ6FKb/V5f
	 3aqwlwtl4TkmdzAjTv6vWGEkukWpLS7dLZRnxS+pvmItGyeU4CV1bkGMnjQzivFZJ/5t+
	 DE0E80r7HPmCu3BxPG+14s/7wxTL/8o4c7rddjyTJ0TwtDe2OalUx85T0B4Vu6LnKIakk
	 7oINVNiO80tXbIVEP42+foqaLvIkppF3iDcyF2buK3pIpqK/gGKvCnJgWPGgJ74bVKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lSZ9ZohlLCt/VWb/4o/BwxSJtt7ubqw6ceXEMxMpo5U=;
	b=vLhue455Q1voX6ngv355BjBCfnqIYd/sARARBY2N7CgjNThUOkV5xcYiDuEXt6scqcwi
	 CJb9IMnI+THF7XN31FSMfefxj/cuzAgEg5fJo+7QYmtyvlKR80CVw6GfmbO8muoZjQMvi
	 XQiEogkHHUc/Vtt2wqJWsqs8HGctkSUxchul6kTpPkcnPUNU18nU3f7itBpEKRz00AOG2
	 89w4xWt7ElmbpIPs/pctaBYvrwRmxhTi7cqhfR8SvO1AX51Brnku66dta6LVwU3XBnUeu
	 nTqD2+oUAasI4BX/0jo0sx0ujUaITK7OhhdbOi6EBOLvCWNwUs72Yic0ykNT4jtO0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBdfuCUj;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC35606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBdfuCUj
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so33530225e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804820; x=1798409620; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSZ9ZohlLCt/VWb/4o/BwxSJtt7ubqw6ceXEMxMpo5U=;
        b=eBdfuCUjxJP7Azhpsjw+JFNcmoLthwglrJrBMf7dIReKjewe/2BklRdPIucJ5HoZfz
         Q6sOA5PPQMTNyY1dtAKIgTVXhPJgH9BI08bT3pduc+r85dn4UbaEmlgXYlIjndRlHkQP
         bhpYo3FwRFn2zU9B95JOZ52Qz3rjpFQyg5rsiQr0jUN6j8FJ72m1F4g1vpfah8GPxyhi
         UgRJbZN12gas5D6z5Css42/d/YgyRQ54Y4/wTHu6pBMpAZnRAIp73wxZ6gUUXvPn3dwI
         U0SnJOPU9XIWuYUlNmXzv+AhBzVQq7QJz4KgJ5Y3+FZbO/HahP31tMcbUZBCT/bgnfxm
         nqAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804820; x=1798409620;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSZ9ZohlLCt/VWb/4o/BwxSJtt7ubqw6ceXEMxMpo5U=;
        b=UaIr64AbGuGXpDd8uML75rXJIqm+r+SC88ULVh0FRxtqQrBTLTrdOwiKEZmL7aG9+D
         Bk2CeT68IXtRF3pJ3uJrkUG2JZpvZUoLZGn2QHIiiPrUp01/v9Fh1aEVjqy2I+ZIKKAM
         lv1/pSDVOkiu4rLi3XwPIc+GWz/6DH73j/J/LXc/Ghx737TwmaJvs6/ugCLwt/cEjqhH
         BFVa7+6remfvm5G0tNnAy0O+LCUd2SpS3R9ganinORkCyzzRwDhMGtR4yBBK8yKn2CoY
         jpyToBHutRpn+USbYoZ73LBc/Pe+qUKbX245Ax3bP2wF4O+fGnubdcL7thwMbwKhnYbl
         o1MA==
X-Forwarded-Encrypted: i=1; AL+hErFD6oj1WrMqSYVPahkBJJGZ34YDF+z2RlcXyqV3zuaY87NK9nvmlaXNY9VFWPR994cgQzEiCOvN8IylYwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0GMeV2yEKArfrFZOFR4FnKBipC3HrTLzpL2ySiUO0IZUB5/KB
	q6+7OFSDTqdgKMviSvWCw0FL8FVDK33dsdLY/MgyFVnYCg6Fo+xvBupg
X-Gm-Gg: AZFdTZemFoUHR0t3jrzT5hGAFbelcd8RlS1MTN/vsp3pVlcOKUUaZQvSzLs+GBP7am1
	T9OwchRlOWjPgxVibZ7RSRtvcPYFiBfKOuBubkDONKmRX65fktKxYblGCpWnR53MH+pNO69/1gG
	4T7C7FbYJUPf0cMJiQnLuPm0b+KLvkg/aSUyLIxKpxE4C6VtqZu9TWMj3Xoor1DELi9GgFxNzdD
	IBX9mHwApXrskEMrF3ro/rMLKocSgb5T7vCpK0Aco/xzyvFsxVkEAcOa4FZppYLQDaKPR61JlCW
	iA8DnGsDT4ibQ+Obbd5fKSzdcCC5DpT0cTYItjw8cQ60BjTECbk0xOOuw7Jyz943r6REUUQpiEf
	akLU37Sx+K5kcpTy3OnFpXxVbCFhmkQWBTT4mRCMCeJ2pafQ6qn6Z2tz0sdgWT0HBT8HDxJfR54
	z+UBbj7o2x2Uh4vxmbFbl7NvqcYXaVQpZIW50u1rK+v91hmh5tFesbhW5I/QrgNAqrq53S6xa46
	FzM0TWi0c1CTA2ZFe7js1i8k+8vGSuYZ/1QyvOouD3X0fdM46cOxCjku7gqdPg73vz9cnTjFlks
	OY63c0p1sLGPn4ITAIsMEPDBf3/HKP3e4qFJlPpHX/qsXzB/6OAs3Fh5mgPwsebcsHJeOz86fiS
	nmrK2U52L42bQZTXOVNKYTwJO4IJAsdOHXajxONFOddFtTCUVEY/zCbo8pn/JYkkkTKcU9+5M
X-Received: by 2002:a05:600c:a085:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdb2557a8dmr88126255e9.18.1797804820229;
        Sun, 20 Dec 2026 14:13:40 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:39 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:19 +0100
Subject: [PATCH v3 9/9] drm/etnaviv: Add an ioctl to read back the clock
 rate of jobs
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-9-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

Userspace that converts GPU cycle counts to time needs the core clock
rate a job ran at. The trace event has this information, but only a
privileged tracer can read it.

Keep the last 256 jobs of a file per pipe in a ring buffer, 14 KiB per
file and pipe. A record has the fence of the job, the time it was queued
to the GPU, the time it was done and the core clock rate it ran at. The
IRQ handler writes the record right before it signals the fence, so a
reader that waited for the fence finds it. As the clock only changes
between jobs, the rate at that point is the rate of the job. The ring is
allocated on the first ioctl call, so files that never call it pay
nothing.

Add an ioctl that returns the records newer than a given sequence
number. It also returns the newest sequence number the kernel has, so
a reader knows when to call again. A reader that has fallen behind
sees a gap in the sequence numbers. The caller passes the size of its
record struct, so the record can grow later without a new ioctl.

Bump the minor version so userspace can check for the ioctl.

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/Makefile              |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_drv.c         |  21 +++-
 drivers/gpu/drm/etnaviv/etnaviv_drv.h         |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_gem.h         |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c  |   4 +
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c         |  39 ++++++-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h         |   3 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c | 158 ++++++++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h |  24 ++++
 include/uapi/drm/etnaviv_drm.h                |  49 +++++++-
 10 files changed, 297 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/Makefile b/drivers/gpu/drm/etnaviv/Makefile
index 4fb9b83f2808..e2051ea33a39 100644
--- a/drivers/gpu/drm/etnaviv/Makefile
+++ b/drivers/gpu/drm/etnaviv/Makefile
@@ -10,6 +10,7 @@ etnaviv-y := \
 	etnaviv_gem.o \
 	etnaviv_gpu.o \
 	etnaviv_hwdb.o \
+	etnaviv_job_history.o \
 	etnaviv_iommu_v2.o \
 	etnaviv_iommu.o \
 	etnaviv_mmu.o \
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index ec1352c1b09f..15bebd8d1109 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -23,6 +23,7 @@
 #include "etnaviv_drv.h"
 #include "etnaviv_gpu.h"
 #include "etnaviv_gem.h"
+#include "etnaviv_job_history.h"
 #include "etnaviv_mmu.h"
 #include "etnaviv_perfmon.h"
 
@@ -114,6 +115,8 @@ static void etnaviv_postclose(struct drm_device *dev, struct drm_file *file)
 
 		if (gpu)
 			drm_sched_entity_destroy(&ctx->sched_entity[i]);
+
+		etnaviv_job_history_put(ctx->job_history[i]);
 	}
 
 	etnaviv_iommu_context_put(ctx->mmu);
@@ -473,6 +476,21 @@ static int etnaviv_ioctl_pm_query_sig(struct drm_device *dev, void *data,
 	return etnaviv_pm_query_sig(gpu, args);
 }
 
+static int etnaviv_ioctl_job_history(struct drm_device *dev, void *data,
+	struct drm_file *file)
+{
+	struct etnaviv_drm_private *priv = dev->dev_private;
+	struct drm_etnaviv_job_history *args = data;
+
+	if (args->pipe >= ETNA_MAX_PIPES)
+		return -EINVAL;
+
+	if (!priv->gpu[args->pipe])
+		return -ENXIO;
+
+	return etnaviv_job_history_read(file->driver_priv, args);
+}
+
 static const struct drm_ioctl_desc etnaviv_ioctls[] = {
 #define ETNA_IOCTL(n, func, flags) \
 	DRM_IOCTL_DEF_DRV(ETNAVIV_##n, etnaviv_ioctl_##func, flags)
@@ -487,6 +505,7 @@ static const struct drm_ioctl_desc etnaviv_ioctls[] = {
 	ETNA_IOCTL(GEM_WAIT,     gem_wait,     DRM_RENDER_ALLOW),
 	ETNA_IOCTL(PM_QUERY_DOM, pm_query_dom, DRM_RENDER_ALLOW),
 	ETNA_IOCTL(PM_QUERY_SIG, pm_query_sig, DRM_RENDER_ALLOW),
+	ETNA_IOCTL(JOB_HISTORY,  job_history,  DRM_RENDER_ALLOW),
 };
 
 static void etnaviv_show_fdinfo(struct drm_printer *p, struct drm_file *file)
@@ -515,7 +534,7 @@ static const struct drm_driver etnaviv_drm_driver = {
 	.name               = "etnaviv",
 	.desc               = "etnaviv DRM",
 	.major              = 1,
-	.minor              = 4,
+	.minor              = 5,
 };
 
 /*
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.h b/drivers/gpu/drm/etnaviv/etnaviv_drv.h
index 55a9e745604d..fb28d5554596 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.h
@@ -25,6 +25,7 @@ struct etnaviv_mmu;
 struct etnaviv_gem_object;
 struct etnaviv_gem_submit;
 struct etnaviv_iommu_global;
+struct etnaviv_job_history;
 
 #define ETNAVIV_SOFTPIN_START_ADDRESS	SZ_4M /* must be >= SUBALLOC_SIZE */
 
@@ -32,6 +33,7 @@ struct etnaviv_file_private {
 	int id;
 	struct etnaviv_iommu_context	*mmu;
 	struct drm_sched_entity		sched_entity[ETNA_MAX_PIPES];
+	struct etnaviv_job_history	*job_history[ETNA_MAX_PIPES];
 };
 
 struct etnaviv_drm_private {
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gem.h b/drivers/gpu/drm/etnaviv/etnaviv_gem.h
index e5ee82a0674c..973293680df2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gem.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gem.h
@@ -93,6 +93,7 @@ struct etnaviv_gem_submit {
 	struct drm_sched_job sched_job;
 	struct kref refcount;
 	struct etnaviv_file_private *ctx;
+	struct etnaviv_job_history *job_history;
 	struct etnaviv_gpu *gpu;
 	struct etnaviv_iommu_context *mmu_context, *prev_mmu_context;
 	struct dma_fence *out_fence;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c b/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
index 1a77a09b3377..3f220b3800ce 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
@@ -16,6 +16,7 @@
 #include "etnaviv_drv.h"
 #include "etnaviv_gpu.h"
 #include "etnaviv_gem.h"
+#include "etnaviv_job_history.h"
 #include "etnaviv_perfmon.h"
 #include "etnaviv_sched.h"
 
@@ -398,6 +399,8 @@ static void submit_cleanup(struct kref *kref)
 
 	put_pid(submit->pid);
 
+	etnaviv_job_history_put(submit->job_history);
+
 	kfree(submit->pmrs);
 	kfree(submit);
 }
@@ -527,6 +530,7 @@ int etnaviv_ioctl_gem_submit(struct drm_device *dev, void *data,
 		goto err_submit_put;
 
 	submit->ctx = file->driver_priv;
+	submit->job_history = etnaviv_job_history_lookup(ctx, args->pipe);
 	submit->mmu_context = etnaviv_iommu_context_get(submit->ctx->mmu);
 	submit->exec_state = args->exec_state;
 	submit->flags = args->flags;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 720057bb1377..0f521cb59ebb 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -22,6 +22,7 @@
 #include "etnaviv_flop_reset.h"
 #include "etnaviv_gpu.h"
 #include "etnaviv_gem.h"
+#include "etnaviv_job_history.h"
 #include "etnaviv_mmu.h"
 #include "etnaviv_perfmon.h"
 #include "etnaviv_sched.h"
@@ -523,7 +524,7 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
 			     gpu->base_rate_shader >> gpu->freq_scale);
 		/* a rate read back may call firmware, do it only on a change */
 		if (!gpu->core_rate || scaled)
-			gpu->core_rate = clk_get_rate(gpu->clk_core);
+			WRITE_ONCE(gpu->core_rate, clk_get_rate(gpu->clk_core));
 	} else {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
 		u32 clock = gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
@@ -532,7 +533,8 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
 		clock |= VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
 		etnaviv_gpu_load_clock(gpu, clock);
 		end_ns = ktime_get_ns();
-		gpu->core_rate = gpu->base_rate_core >> gpu->freq_scale;
+		WRITE_ONCE(gpu->core_rate,
+			   gpu->base_rate_core >> gpu->freq_scale);
 	}
 
 	if (rate_before != gpu->core_rate)
@@ -1301,6 +1303,7 @@ static void event_free(struct etnaviv_gpu *gpu, unsigned int event)
 		dev_warn(gpu->dev, "event %u is already marked as free",
 			 event);
 	} else {
+		etnaviv_job_history_put(gpu->event[event].job_history);
 		clear_bit(event, gpu->event_bitmap);
 		complete(&gpu->event_free);
 	}
@@ -1520,6 +1523,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 		etnaviv_sync_point_queue(gpu, event[1]);
 	}
 
+	if (submit->job_history) {
+		struct etnaviv_event *job_event = &gpu->event[event[0]];
+
+		job_event->job_history =
+			etnaviv_job_history_get(submit->job_history);
+		job_event->start_ns = ktime_get_ns();
+		job_event->user_fence = submit->out_fence_id;
+	}
+
 	gpu->event[event[0]].fence = gpu_fence;
 	submit->cmdbuf.user_size = submit->cmdbuf.size - 8;
 	etnaviv_buffer_queue(gpu, submit->exec_state, submit->mmu_context,
@@ -1645,6 +1657,23 @@ static void dump_mmu_fault(struct etnaviv_gpu *gpu)
 	}
 }
 
+static void etnaviv_event_record(const struct etnaviv_event *event,
+				 unsigned long core_rate, ktime_t now)
+{
+	struct drm_etnaviv_job_record record;
+
+	if (!event->job_history)
+		return;
+
+	record = (struct drm_etnaviv_job_record){
+		.start_ns = event->start_ns,
+		.end_ns = ktime_to_ns(now),
+		.core_rate = core_rate,
+		.fence = event->user_fence,
+	};
+	etnaviv_job_history_add(event->job_history, &record);
+}
+
 static irqreturn_t irq_handler(int irq, void *data)
 {
 	struct etnaviv_gpu *gpu = data;
@@ -1653,6 +1682,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 	u32 intr = gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
 
 	if (intr != 0) {
+		/* read before a sync point worker queued below changes it */
+		unsigned long core_rate = READ_ONCE(gpu->core_rate);
 		ktime_t now = ktime_get();
 		int event;
 
@@ -1703,6 +1734,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 			 */
 			if (fence_after(fence->seqno, gpu->completed_fence))
 				gpu->completed_fence = fence->seqno;
+			/* a reader that waited for the fence finds the record */
+			etnaviv_event_record(&gpu->event[event], core_rate, now);
 			dma_fence_signal_timestamp(fence, now);
 
 			event_free(gpu, event);
@@ -1964,7 +1997,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
 
-	gpu->core_rate = 0;
+	WRITE_ONCE(gpu->core_rate, 0);
 
 	mutex_unlock(&gpu->lock);
 }
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index b9fbaeaf28f4..1f1c8058a49b 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -86,6 +86,9 @@ enum etnaviv_sec_mode {
 struct etnaviv_event {
 	struct dma_fence *fence;
 	struct etnaviv_gem_submit *submit;
+	struct etnaviv_job_history *job_history;
+	u64 start_ns;
+	u32 user_fence;
 
 	void (*sync_point)(struct etnaviv_gpu *gpu, struct etnaviv_event *event);
 };
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_job_history.c b/drivers/gpu/drm/etnaviv/etnaviv_job_history.c
new file mode 100644
index 000000000000..01484baa1d39
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_job_history.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#include <linux/kref.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/uaccess.h>
+
+#include "etnaviv_drv.h"
+#include "etnaviv_job_history.h"
+
+#define ETNA_NR_JOB_RECORDS 256
+
+struct etnaviv_job_history {
+	struct kref refcount;
+
+	/* protects seq and records, taken in the IRQ handler */
+	spinlock_t lock;
+	u64 seq;
+	struct drm_etnaviv_job_record records[ETNA_NR_JOB_RECORDS];
+};
+
+struct etnaviv_job_history *
+etnaviv_job_history_lookup(struct etnaviv_file_private *ctx, unsigned int pipe)
+{
+	/* pairs with the cmpxchg_release(..) in etnaviv_job_history_create(..) */
+	return etnaviv_job_history_get(smp_load_acquire(&ctx->job_history[pipe]));
+}
+
+struct etnaviv_job_history *
+etnaviv_job_history_get(struct etnaviv_job_history *history)
+{
+	if (history)
+		kref_get(&history->refcount);
+
+	return history;
+}
+
+static void etnaviv_job_history_release(struct kref *kref)
+{
+	struct etnaviv_job_history *history =
+		container_of(kref, struct etnaviv_job_history, refcount);
+
+	kfree(history);
+}
+
+void etnaviv_job_history_put(struct etnaviv_job_history *history)
+{
+	if (history)
+		kref_put(&history->refcount, etnaviv_job_history_release);
+}
+
+void etnaviv_job_history_add(struct etnaviv_job_history *history,
+			     struct drm_etnaviv_job_record *record)
+{
+	spin_lock(&history->lock);
+	record->seq = ++history->seq;
+	history->records[record->seq % ETNA_NR_JOB_RECORDS] = *record;
+	spin_unlock(&history->lock);
+}
+
+/* the history of a file and pipe is allocated on the first read */
+static struct etnaviv_job_history *
+etnaviv_job_history_create(struct etnaviv_file_private *ctx, unsigned int pipe)
+{
+	struct etnaviv_job_history *history, *old;
+
+	/* pairs with the cmpxchg_release(..) below */
+	history = smp_load_acquire(&ctx->job_history[pipe]);
+	if (history)
+		return history;
+
+	history = kzalloc_obj(*history);
+	if (!history)
+		return NULL;
+
+	kref_init(&history->refcount);
+	spin_lock_init(&history->lock);
+
+	old = cmpxchg_release(&ctx->job_history[pipe], NULL, history);
+	if (old) {
+		etnaviv_job_history_put(history);
+		return old;
+	}
+
+	return history;
+}
+
+static u64 etnaviv_job_history_oldest(u64 last)
+{
+	if (last > ETNA_NR_JOB_RECORDS)
+		return last - ETNA_NR_JOB_RECORDS + 1;
+
+	return 1;
+}
+
+int etnaviv_job_history_read(struct etnaviv_file_private *ctx,
+			     struct drm_etnaviv_job_history *args)
+{
+	struct etnaviv_job_history *history;
+	struct drm_etnaviv_job_record record;
+	u64 last, start;
+	u32 size, n = 0, i;
+
+	if (args->flags)
+		return -EINVAL;
+
+	/* records can grow, a reader gets the part of each one it knows */
+	if (args->record_size <
+	    offsetofend(struct drm_etnaviv_job_record, reserved) ||
+	    args->record_size > SZ_4K)
+		return -EINVAL;
+	size = min_t(u32, args->record_size,
+		     sizeof(struct drm_etnaviv_job_record));
+
+	history = etnaviv_job_history_create(ctx, args->pipe);
+	if (!history)
+		return -ENOMEM;
+
+	spin_lock_irq(&history->lock);
+	last = history->seq;
+	if (args->since_seq < last) {
+		start = max(args->since_seq + 1, etnaviv_job_history_oldest(last));
+		n = min_t(u64, last - start + 1, args->count);
+		/* the next record overwrites the oldest one, read it with seq */
+		record = history->records[start % ETNA_NR_JOB_RECORDS];
+	}
+	spin_unlock_irq(&history->lock);
+
+	for (i = 0; i < n; i++) {
+		void __user *dst = u64_to_user_ptr(args->records +
+						   (u64)i * args->record_size);
+
+		if (i) {
+			spin_lock_irq(&history->lock);
+			record = history->records[(start + i) %
+						  ETNA_NR_JOB_RECORDS];
+			spin_unlock_irq(&history->lock);
+
+			/* overwritten since seq was read */
+			if (record.seq != start + i)
+				break;
+		}
+
+		if (copy_struct_to_user(dst, args->record_size, &record,
+					sizeof(record), NULL))
+			return -EFAULT;
+	}
+
+	args->count = i;
+	args->record_size = size;
+	args->last_seq = last;
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_job_history.h b/drivers/gpu/drm/etnaviv/etnaviv_job_history.h
new file mode 100644
index 000000000000..7a89ee512515
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_job_history.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#ifndef __ETNAVIV_JOB_HISTORY_H__
+#define __ETNAVIV_JOB_HISTORY_H__
+
+struct drm_etnaviv_job_history;
+struct drm_etnaviv_job_record;
+struct etnaviv_file_private;
+struct etnaviv_job_history;
+
+struct etnaviv_job_history *
+etnaviv_job_history_lookup(struct etnaviv_file_private *ctx, unsigned int pipe);
+struct etnaviv_job_history *
+etnaviv_job_history_get(struct etnaviv_job_history *history);
+void etnaviv_job_history_put(struct etnaviv_job_history *history);
+void etnaviv_job_history_add(struct etnaviv_job_history *history,
+			     struct drm_etnaviv_job_record *record);
+int etnaviv_job_history_read(struct etnaviv_file_private *ctx,
+			     struct drm_etnaviv_job_history *args);
+
+#endif /* __ETNAVIV_JOB_HISTORY_H__ */
diff --git a/include/uapi/drm/etnaviv_drm.h b/include/uapi/drm/etnaviv_drm.h
index af024d90453d..23fdb19bb303 100644
--- a/include/uapi/drm/etnaviv_drm.h
+++ b/include/uapi/drm/etnaviv_drm.h
@@ -265,6 +265,51 @@ struct drm_etnaviv_pm_signal {
 	char  name[64];   /* out, name of domain */
 };
 
+/*
+ * The kernel records the jobs of a file that are done, per pipe. The core
+ * clock only changes between jobs, so a job runs at a single rate. Userspace
+ * that converts GPU cycle counts to time finds its job by the fence.
+ *
+ * A record is written before the out fence of the job signals, so a reader
+ * that waited for the fence finds it. A job that hangs or does not run has
+ * no record.
+ *
+ * Recording starts with the first DRM_IOCTL_ETNAVIV_JOB_HISTORY call of a
+ * file for a pipe, a call with count 0 only starts it. The kernel keeps the
+ * last 256 records.
+ *
+ * DRM_IOCTL_ETNAVIV_JOB_HISTORY returns the records after since_seq, oldest
+ * first. It can return fewer than requested even if more exist, call it again
+ * until the last returned seq reaches last_seq. A reader that fell behind
+ * sees a gap between since_seq and the first seq returned. Jobs that are done
+ * in the same interrupt have the same end_ns and no defined order.
+ *
+ * record_size is the stride of the records array, at least the size of the
+ * record below and at most 4096. So that the record can grow, the kernel
+ * copies the smaller of record_size and its own record size to each element,
+ * sets the rest of a larger element to zero and returns the copied size in
+ * record_size.
+ */
+struct drm_etnaviv_job_record {
+	__u64 seq;         /* increments by one per record, starts at 1 */
+	__u64 start_ns;    /* CLOCK_MONOTONIC when the job was queued to the GPU */
+	__u64 end_ns;      /* CLOCK_MONOTONIC when the job was done */
+	__u64 core_rate;   /* core clock rate during the job in Hz */
+	__u32 fence;       /* fence returned by DRM_IOCTL_ETNAVIV_GEM_SUBMIT */
+	__u32 flags;       /* out, zero */
+	__u64 reserved[2]; /* out, zero */
+};
+
+struct drm_etnaviv_job_history {
+	__u32 pipe;        /* in */
+	__u32 count;       /* in, capacity of records, out, records returned */
+	__u32 record_size; /* in, stride of records, out, bytes written each */
+	__u32 flags;       /* in, must be zero */
+	__u64 since_seq;   /* in, return records with seq > since_seq */
+	__u64 last_seq;    /* out, newest record */
+	__u64 records;     /* in, pointer to struct drm_etnaviv_job_record */
+};
+
 #define DRM_ETNAVIV_GET_PARAM          0x00
 /* placeholder:
 #define DRM_ETNAVIV_SET_PARAM          0x01
@@ -279,7 +324,8 @@ struct drm_etnaviv_pm_signal {
 #define DRM_ETNAVIV_GEM_WAIT           0x09
 #define DRM_ETNAVIV_PM_QUERY_DOM       0x0a
 #define DRM_ETNAVIV_PM_QUERY_SIG       0x0b
-#define DRM_ETNAVIV_NUM_IOCTLS         0x0c
+#define DRM_ETNAVIV_JOB_HISTORY        0x0c
+#define DRM_ETNAVIV_NUM_IOCTLS         0x0d
 
 #define DRM_IOCTL_ETNAVIV_GET_PARAM    DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_GET_PARAM, struct drm_etnaviv_param)
 #define DRM_IOCTL_ETNAVIV_GEM_NEW      DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_GEM_NEW, struct drm_etnaviv_gem_new)
@@ -292,6 +338,7 @@ struct drm_etnaviv_pm_signal {
 #define DRM_IOCTL_ETNAVIV_GEM_WAIT     DRM_IOW(DRM_COMMAND_BASE + DRM_ETNAVIV_GEM_WAIT, struct drm_etnaviv_gem_wait)
 #define DRM_IOCTL_ETNAVIV_PM_QUERY_DOM DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_PM_QUERY_DOM, struct drm_etnaviv_pm_domain)
 #define DRM_IOCTL_ETNAVIV_PM_QUERY_SIG DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_PM_QUERY_SIG, struct drm_etnaviv_pm_signal)
+#define DRM_IOCTL_ETNAVIV_JOB_HISTORY  DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_JOB_HISTORY, struct drm_etnaviv_job_history)
 
 #if defined(__cplusplus)
 }

-- 
2.56.1

