Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716382;
	b=CqqLkRREnnQflmwWXFhMFMF7f3UdvwQCTFl0YIapMj8FS03cFxYpLozcZhfMETT+4kqT
	 3eWsQRVq1mk2CLovQ5ozAovBBOa3DdD9dWeElR4CpdVVVDWuzqr/2Ctbbx9eSckTLNdKc
	 74jcrzpk24ZAXiP2yz2esWdwysT3CkLOshRBG5egRtv1XIE/pns4qPyvHKOp/e59JHGyS
	 VI7Qb5ZhOv3K4kiUALxZBDzb2OcAyZpwIREgbqVo4T4NtzA7TNZGY4cVTmuz8CxjW1By2
	 m1DvDYUa6gWj1+Ws1XxRQzwlOPhicMDJTkzZP7XBFRq3ALoFHZHELN7p4NgIeaL5VKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iPSoFt8pqJa0jKeq3oCFIvy9iwp4Xa2MPcc0FIdZEQI=;
	b=RS9dWtiwuTW489rYygqkCLTye0FRh188JXNcA5hIEce6/AvbpON7S45zCxFk9TB/ovwl
	 vFXF3sxyW02stAe+5l2BO1IHVbQHGKhmby7gh2c17eBKXlnLIH1v1f9+VFx6EIa0I1jWV
	 gsCmEAR7Hxutfzleed7vb4BKfNmDlqHyYAQ0VZATWlfAblsr0Rgi4QzmmJmbAL6WU2MZS
	 LZc4bE4jXrTDeco8Q0DEoyrQkEFju+grvpgBpQ33D1JUmQbiOr4tONJ9GKzuq3Hca5wgb
	 rTbvcxi7H9lGg+TNjAEEC2mrCJz12no2Pt2jCr47xHtNrtz6/tK7G+UHd+/dPl3Cwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjKJetQx;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111C5606A69C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111C5606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjKJetQx
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so22657825e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716380; x=1798321180; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPSoFt8pqJa0jKeq3oCFIvy9iwp4Xa2MPcc0FIdZEQI=;
        b=HjKJetQxRlkoEGzbIe7bjpqLVxxxmHcQy2bBLnc0qSbY7NE4pgIIfM2lMcXvo847dp
         Bs5UCK0bME3Z3PU8Nl2m91qPRNm9B02j8Nm7Qe8yqOSjuaSweWowYjtDs7rgMJytWfKN
         LoEN7qlq8Oj0uC/tF9h8QSNe6amdPhS4gEQQr6xpQ4j9M8a2j+t+0nmYzoiAM3/Jkwvq
         FPnkAYzvj05Pe3GXFVgRM6h2IXF8wHmyGyCv7mx8WgFsfIP/ZH+2dp5mTLp5dDuO2Ty9
         F5bifFXI9x+a+eq8aTyYzLsTTDElt5Yr2Yh5hLTivDdWxV6h/1b2zUl0uJLnHbaIYntD
         Ddzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716380; x=1798321180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPSoFt8pqJa0jKeq3oCFIvy9iwp4Xa2MPcc0FIdZEQI=;
        b=wR7IDdN0CAaV1cF0UMpZdPkQD73Ufywp9NxEMqiJc88YYoLL3HfL/5D0h73IPy5wur
         ayvUfqS52Iyg2ZQuNwW6SZikXCKPRkFvFR8IMerN8OthDgcGUW0JXfXZBacMplPlBxOD
         rjwVRjCv4OWmSPyay4VUejI3RxCT9bzqZc+1sNzJsSLbQWxtm6xTzVJfv4Jc8tqLilDA
         kWEtNZ3Y48pXn5WlAZWMQ3d4LIogn5ZdVd8Zm40JVOtp3cEmrByXq7Yjoh3a62zPnFDk
         d7JIxrSvAHQDq0vOCvLeivgeF6KZQep1vgnnT2QICHzfhateb47rLuJHaZ3wTyttGl+y
         dZNA==
X-Forwarded-Encrypted: i=1; AL+hErFp+F7aoiaXiTGU/YAFBX6rNItVVzC5ikug299psqL1UnE/Boi+b8rgdMLmHYFwA7JSL+bnmaWVR0vf94E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgS8Nn2UaWPd3K5RWbJ2yuTT/jB4jEsTP/jvb/lFUif7ykyZbk
	37XrILL4Wtb3CJfOfyo6kmxjl7b5ld6aXHV+Tj6W0ZHlBlURtgP9UH4OoEksPJgM
X-Gm-Gg: AZFdTZdQ4fxwveMACOMfy6K1XJm67fQIgTISY4tUq40HOAAoZ4EiOKrx0FmOF6PComr
	bsl1YijfSa9qpCoTOn1mHLB9gCRQqydf1eKslAzeML/ob2Mvd6y5ejl4p4IZkCfzlVEFmZcgngm
	4RuK6ycYKWuu20mGoJVu+bb5WYo0eGSSewQlZVbnGLXs2wcK3L8Zb4n/71yVhFjAqoXsZm95gAG
	B8liOVU2vQM0hyFaf4BEuAGo7l+JAgliVhJaeQLWn8+sK/chiGHDx7WTV8QeRGCIh/kbn+C2ioX
	HOmVXuXglPuD3vnhGGqs0j2dIuZvxqLYwCK5ESnrbfB0zqzJY2X4e7P99wm2GAasJSQxiJje/Ku
	4ZCR8sLVaxKTyPinS3lOY39PJijpXfZkBqMWopuxuCp11P3umTCTb8F/Ml1gf1OJH37oKhu/kKQ
	cpGIZou3G+/3XPtzdjMTAGrUYPZdFvtjA24mFBDLRWYlo6hjwIrKWXGYnojD+rj4RZWN6cK6c0c
	5HODpV8tclAssgrlowRxM+JIWVQlBcbdWc/EGMAnxMlQnEKDkwFWhn8td8k1nihV/Dgu3yAQpUu
	xNaqrDzVNm2YBgKVczHtyZjb57XBVwuk8JA42ifWIi8uqeEkDJHSl+yh8VJ0Ndot+Pd90yATauw
	cLYwUFVnJCsTXIUlxRigpgVtkwTR5WSV/xRn00b2obyoDONJEQkfYiqJIKysbNeHrWuyqCs10
X-Received: by 2002:a05:600c:19c9:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bdb253d589mr48049195e9.15.1797716380132;
        Sat, 19 Dec 2026 13:39:40 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:38 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:18 +0100
Subject: [PATCH v2 7/7] drm/etnaviv: Add an ioctl to read back the clock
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-7-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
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
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c         |  32 ++++++
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h         |   3 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c | 152 ++++++++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h |  24 ++++
 include/uapi/drm/etnaviv_drm.h                |  48 +++++++-
 10 files changed, 286 insertions(+), 2 deletions(-)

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
index ef4c46381439..a5abbfcafc9b 100644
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
@@ -1299,6 +1300,7 @@ static void event_free(struct etnaviv_gpu *gpu, unsigned int event)
 		dev_warn(gpu->dev, "event %u is already marked as free",
 			 event);
 	} else {
+		etnaviv_job_history_put(gpu->event[event].job_history);
 		clear_bit(event, gpu->event_bitmap);
 		complete(&gpu->event_free);
 	}
@@ -1489,6 +1491,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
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
@@ -1609,6 +1620,23 @@ static void dump_mmu_fault(struct etnaviv_gpu *gpu)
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
@@ -1617,6 +1645,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 	u32 intr = gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
 
 	if (intr != 0) {
+		/* read before a sync point worker queued below changes it */
+		unsigned long core_rate = READ_ONCE(gpu->core_rate);
 		ktime_t now = ktime_get();
 		int event;
 
@@ -1667,6 +1697,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 			 */
 			if (fence_after(fence->seqno, gpu->completed_fence))
 				gpu->completed_fence = fence->seqno;
+			/* a reader that waited for the fence finds the record */
+			etnaviv_event_record(&gpu->event[event], core_rate, now);
 			dma_fence_signal_timestamp(fence, now);
 
 			event_free(gpu, event);
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index eb2c4a5427be..c5c3bb0ba708 100644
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
index 000000000000..0c5ea1917e50
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_job_history.c
@@ -0,0 +1,152 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#include <linux/kref.h>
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
+	u64 last, start;
+	u32 size, n = 0, i;
+
+	if (args->flags)
+		return -EINVAL;
+
+	/* records can grow, a reader gets the part of each one it knows */
+	if (args->record_size <
+	    offsetofend(struct drm_etnaviv_job_record, reserved))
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
+	spin_unlock_irq(&history->lock);
+
+	if (args->since_seq < last) {
+		start = max(args->since_seq + 1, etnaviv_job_history_oldest(last));
+		n = min_t(u64, last - start + 1, args->count);
+	}
+
+	for (i = 0; i < n; i++) {
+		void __user *dst = u64_to_user_ptr(args->records +
+						   (u64)i * args->record_size);
+		struct drm_etnaviv_job_record record;
+
+		spin_lock_irq(&history->lock);
+		record = history->records[(start + i) % ETNA_NR_JOB_RECORDS];
+		spin_unlock_irq(&history->lock);
+
+		/* overwritten since seq was read */
+		if (record.seq != start + i)
+			break;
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
index af024d90453d..0475ed771ee3 100644
--- a/include/uapi/drm/etnaviv_drm.h
+++ b/include/uapi/drm/etnaviv_drm.h
@@ -265,6 +265,50 @@ struct drm_etnaviv_pm_signal {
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
+ * sees a gap between since_seq and the first seq returned.
+ *
+ * record_size is the stride of the records array and at least the size of
+ * the record below. So that the record can grow, the kernel copies the
+ * smaller of record_size and its own record size to each element, sets the
+ * rest of a larger element to zero and returns the copied size in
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
@@ -279,7 +323,8 @@ struct drm_etnaviv_pm_signal {
 #define DRM_ETNAVIV_GEM_WAIT           0x09
 #define DRM_ETNAVIV_PM_QUERY_DOM       0x0a
 #define DRM_ETNAVIV_PM_QUERY_SIG       0x0b
-#define DRM_ETNAVIV_NUM_IOCTLS         0x0c
+#define DRM_ETNAVIV_JOB_HISTORY        0x0c
+#define DRM_ETNAVIV_NUM_IOCTLS         0x0d
 
 #define DRM_IOCTL_ETNAVIV_GET_PARAM    DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_GET_PARAM, struct drm_etnaviv_param)
 #define DRM_IOCTL_ETNAVIV_GEM_NEW      DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_GEM_NEW, struct drm_etnaviv_gem_new)
@@ -292,6 +337,7 @@ struct drm_etnaviv_pm_signal {
 #define DRM_IOCTL_ETNAVIV_GEM_WAIT     DRM_IOW(DRM_COMMAND_BASE + DRM_ETNAVIV_GEM_WAIT, struct drm_etnaviv_gem_wait)
 #define DRM_IOCTL_ETNAVIV_PM_QUERY_DOM DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_PM_QUERY_DOM, struct drm_etnaviv_pm_domain)
 #define DRM_IOCTL_ETNAVIV_PM_QUERY_SIG DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_PM_QUERY_SIG, struct drm_etnaviv_pm_signal)
+#define DRM_IOCTL_ETNAVIV_JOB_HISTORY  DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_JOB_HISTORY, struct drm_etnaviv_job_history)
 
 #if defined(__cplusplus)
 }

-- 
2.56.1

