Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804820;
	b=SzHaJmo+baqzvZCGUxSBWJypze/vvmGxdoIwVye0KcJTwDmtsBt+1fmcp9Ga62r/qZ1D
	 hjI/6oP19ELUDvUyhBBV4R9WvO+SYsoBKUwxfhGyOqi09KnDgMdQf0oDt3hWh5M7SKFBr
	 gTMBv0DnLfrSWoy1OVq2BxccU7nyjMuiSwpJCYI5VumB7B26UC1qsrLmXqME3gY6YvlaP
	 i+gx1LwuiRkOCSyP6mxJeqBqxsVvT1Wk1lFvYiwXi35Crx09MUxx7LlH8i8wNrzVasRC0
	 LZMZMUPMi0lDZ7widE9MZJGYjZ9MDHYYPUjglZv6xalZr+NSwxEkjtgOjdetAjgRayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KY4TPUzJlLUytxFKS0z/XAZUd9jXuRu6ned9FTEkrN0=;
	b=VfFobOhQFozae8BJxolz5dz40A+wxlUx7PXYVygv9sANgYbgFH0IfNeSpFy2T9wPsP2W
	 fV7EdSfS2ZTQKj93FCZsGSdAehWN7EkmKUup7Tt7IfhJANrMMo91EtA+lPlpYLKDdJlJX
	 wez8PQPLL+T5+51II7r4uuQPs20ZBq5O0XFcBDLIQDsjpLPNKaABwzJgYBnYCv50ZbMMS
	 x4xlljp9jO+JiEbIjzvt4s8ldl2GCgrr9oawZVum8R8iQ7zDm8VdN2iKVQnCuCIAUX5Fm
	 rE6n1fMoSdWCbVsggC5jRwS98HJtwstZ0rvE6/QOgX8zJguEGHNPt1TY2lNB0kpToaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhtmymRz;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63C1606A339
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63C1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhtmymRz
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so32220265e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804818; x=1798409618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY4TPUzJlLUytxFKS0z/XAZUd9jXuRu6ned9FTEkrN0=;
        b=nhtmymRzrJ+W7eGQdGHEVWMEmFQ7ekU+kp6h5kiupwlS3F6FtSNmnakIjKh+3vc2pS
         p+RZxP96trfQIE7y9cWzwJceKo3bt+KLpRSfSbPDDwU6ti11UgkVY7j11VA+NefC30Tu
         giJIByMANV9sesP2JRe36+pNVfK61/GKvit38ql3ANymHITFaCBQxMd9u6HPozki5cxC
         vNTyUbmtbt6dZc2kTzGGijgbD+SSKw3mOtGEkA7fcGoBPJZcSzUiMuhmbkt8fggS5r+g
         Jv98mQ92stJas8NWbd3lczJcieSlNcaNoRbOjH+hF3mtKaaocWS58b+ISRLSQh4o1cky
         2LUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804818; x=1798409618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KY4TPUzJlLUytxFKS0z/XAZUd9jXuRu6ned9FTEkrN0=;
        b=wD5vspiGlJ7fE1DOkNYAFiwg5/FEjXti4tzfUZ5/NMcwOcljEUXieKSMhrEmXecjVi
         HZgj3ZhU8PX/u6FFTsMfOf64Fdv9ZK+PjUhQnZ1UmaDfQ61AfKmsEubSjxYNgYaCckaT
         crS+EhizhnpdKAYyiB84hMU/M2Ei7XYiurz04BqNKRRiH6u+2UUSj66HOqZinmUDFHdZ
         JOjLcStcE0PgswWCk5zKPmMbh5HNmu76STPAtRIKT7eJe1LPHwNF9E2T1UKAWXXMrSXZ
         pjrGnMjN4B7fF+W+no/M5yzMhG/XqFzfNTXbaY6DTGAWlAhOCp9M+6adOWZMjGqBZEEa
         9Bjg==
X-Forwarded-Encrypted: i=1; AL+hErEazPPmFm3SaCdl5WvaFXFgsu10/pQH+RNltaZtwtniBSUJxi3iR2vP9scBW4yGC+9JWJO2MUycOBM52Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL3apOU+2bi/bWJEfVzJjFcuGnvrp5jIKBQuMsjDmTyURIYHfL
	18rDOey9RFCQks0VLhzw7qw4VeYT6LWc0z9/I3/PBl0MVy0vkxIBliCo
X-Gm-Gg: AZFdTZeyv3/nru3jy1z4Gi4g+olFcRED6FDo+srxZEmzbhLTeuD3mDGZpWP2qxsKpUX
	QIj5iwnToX0xQrqRetzhGtgETm/MEpkl6vNuYwHGhfR0AUhxr8uZQ1VLMQtcL8hC68qnIzVeYRV
	A7wOI38HOYsG/scLetuIkfqT7JEBW0M3WCa3UL64y53F60lIvd3//ih9de3v/cSdCiDJ89WxraR
	2IFYVIRTjsHfMXL2KJiKw9DHA5hlNMo8oQteMun0rw4RAENWQdMDKe3SQWTmjojM0eHJ+AQVd5U
	vvnKNwdIxyzeeBN7Gh/Goovn6hwGCPj8CSFbcKXOkHcg9mLl80RUhZ4EOmwlmDQOdhBJCUpmCCE
	3ALNpwzNXZ8phmRUIVXG3T23izw3CuG8Rdq6DVzSw8Cmuj9knLCsWZbgK8HqHljP+/0XhqbGunv
	REBUpwSxqCotQpAnasxcDok7eGI+/e5ojhkrHPZzZ7kr2ncWbWBBCHkuvSMmMGknJ/jOFIy0sW/
	nrMBZJUdM2HQNiN0tG9QscKVDFDwNfOaJ4jAIQy0ofcxqKMsA2Vw2fRlD1Ri8Nh6ec3CuivThVC
	Rd2BCDIXuKa4c08FIRx4osoNE4sqV3GIfD1POYCozo1mwi0MMqw545e5B16aLbPHKJbWCPK8R25
	cSrV6t80t6KkdGPaBSA5IgqZeN6nHLGwVan5BPg4INUg2ZxDb26NRsr8oyUFzbcvJUJgA7japtA
	==
X-Received: by 2002:a05:600c:3b9c:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdb9c908d1mr39467585e9.31.1797804817798;
        Sun, 20 Dec 2026 14:13:37 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:36 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:18 +0100
Subject: [PATCH v3 8/9] drm/etnaviv: Add a GPU clock change trace event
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-8-87db5bb351af@igalia.com>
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

The GPU core clock changes via the thermal cooling device, on runtime
resume and after a GPU reset. Userspace that converts GPU cycle counts
to time (like the Mesa GPU tracepoints) does not see these changes.

Add a trace event to etnaviv_gpu_update_clock(..), which all three
paths use. It fires when the rate changes and has the old and the new
rate, the time right before and after the switch, and flags. The
clk_set_rate trace events do not cover this: they do not fire on the
FSCALE path and they do not tell the reason for a change.

The flags tell where the change was applied: on resume, on reset, or
without a flag on a running GPU.

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/Makefile               |  5 +-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 37 +++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |  1 +
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        | 67 ++++++++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |  9 ++++
 5 files changed, 111 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/Makefile b/drivers/gpu/drm/etnaviv/Makefile
index 903101e8751a..4fb9b83f2808 100644
--- a/drivers/gpu/drm/etnaviv/Makefile
+++ b/drivers/gpu/drm/etnaviv/Makefile
@@ -15,6 +15,9 @@ etnaviv-y := \
 	etnaviv_mmu.o \
 	etnaviv_perfmon.o \
 	etnaviv_flop_reset.o \
-	etnaviv_sched.o
+	etnaviv_sched.o \
+	etnaviv_trace_points.o
 
 obj-$(CONFIG_DRM_ETNAVIV)	+= etnaviv.o
+
+CFLAGS_etnaviv_trace_points.o := -I$(src)
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index f2089d7c77a0..720057bb1377 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -25,6 +25,7 @@
 #include "etnaviv_mmu.h"
 #include "etnaviv_perfmon.h"
 #include "etnaviv_sched.h"
+#include "etnaviv_trace.h"
 #include "common.xml.h"
 #include "state.xml.h"
 #include "state_hi.xml.h"
@@ -505,14 +506,24 @@ static void etnaviv_gpu_load_clock(struct etnaviv_gpu *gpu, u32 clock)
 	gpu_write(gpu, VIVS_HI_CLOCK_CONTROL, clock);
 }
 
-static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
+/* begin_ns is when the switch, or the restart that includes it, began */
+static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
+				     u64 begin_ns)
 {
+	unsigned long rate_before = gpu->core_rate;
+	bool scaled = gpu->freq_scale != gpu->applied_scale;
+	u64 end_ns;
+
 	if (gpu->identity.minor_features2 &
 	    chipMinorFeatures2_DYNAMIC_FREQUENCY_SCALING) {
 		clk_set_rate(gpu->clk_core,
 			     gpu->base_rate_core >> gpu->freq_scale);
+		end_ns = ktime_get_ns();
 		clk_set_rate(gpu->clk_shader,
 			     gpu->base_rate_shader >> gpu->freq_scale);
+		/* a rate read back may call firmware, do it only on a change */
+		if (!gpu->core_rate || scaled)
+			gpu->core_rate = clk_get_rate(gpu->clk_core);
 	} else {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
 		u32 clock = gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
@@ -520,8 +531,15 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
 		clock &= ~VIVS_HI_CLOCK_CONTROL_FSCALE_VAL__MASK;
 		clock |= VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
 		etnaviv_gpu_load_clock(gpu, clock);
+		end_ns = ktime_get_ns();
+		gpu->core_rate = gpu->base_rate_core >> gpu->freq_scale;
 	}
 
+	if (rate_before != gpu->core_rate)
+		trace_etnaviv_gpu_clock_change(gpu->dev, flags, begin_ns,
+					       end_ns, rate_before,
+					       gpu->core_rate);
+
 	gpu->applied_scale = gpu->freq_scale;
 	WRITE_ONCE(gpu->clock_change_pending, false);
 
@@ -539,9 +557,11 @@ static int etnaviv_hw_reset(struct etnaviv_gpu *gpu)
 	u32 control, idle;
 	unsigned long timeout;
 	bool failed = true;
+	u64 reset_ns;
 
 	/* We hope that the GPU resets in under one second */
 	timeout = jiffies + msecs_to_jiffies(1000);
+	reset_ns = ktime_get_ns();
 
 	while (time_is_after_jiffies(timeout)) {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
@@ -641,7 +661,7 @@ static int etnaviv_hw_reset(struct etnaviv_gpu *gpu)
 	}
 
 	/* We rely on the GPU running, so program the clock */
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, ETNA_CLOCK_RESET, reset_ns);
 
 	gpu->state = ETNA_GPU_STATE_RESET;
 	gpu->exec_state = -1;
@@ -1425,7 +1445,7 @@ static void sync_point_clock_change(struct etnaviv_gpu *gpu,
 				    struct etnaviv_event *event)
 {
 	mutex_lock(&gpu->lock);
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
 	mutex_unlock(&gpu->lock);
 }
 
@@ -1778,7 +1798,7 @@ static void etnaviv_gpu_hw_suspend(struct etnaviv_gpu *gpu)
 	gpu->exec_state = -1;
 }
 
-static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
+static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu, u64 resume_ns)
 {
 	int ret;
 
@@ -1786,7 +1806,7 @@ static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
 	if (ret)
 		return ret;
 
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, ETNA_CLOCK_RESUME, resume_ns);
 	etnaviv_gpu_hw_init(gpu);
 
 	mutex_unlock(&gpu->lock);
@@ -1835,7 +1855,7 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	 */
 	WRITE_ONCE(gpu->clock_change_pending, state != gpu->applied_scale);
 	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
-		etnaviv_gpu_update_clock(gpu);
+		etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
 	mutex_unlock(&gpu->lock);
 
 	return 0;
@@ -1944,6 +1964,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
 
+	gpu->core_rate = 0;
+
 	mutex_unlock(&gpu->lock);
 }
 
@@ -2088,6 +2110,7 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 static int etnaviv_gpu_rpm_resume(struct device *dev)
 {
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
+	u64 resume_ns = ktime_get_ns();
 	int ret;
 
 	ret = etnaviv_gpu_clk_enable(gpu);
@@ -2096,7 +2119,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
 
 	/* Re-initialise the basic hardware state */
 	if (gpu->state == ETNA_GPU_STATE_IDENTIFIED) {
-		ret = etnaviv_gpu_hw_resume(gpu);
+		ret = etnaviv_gpu_hw_resume(gpu, resume_ns);
 		if (ret) {
 			etnaviv_gpu_clk_disable(gpu);
 			return ret;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index 44c7e9788bc0..b9fbaeaf28f4 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -166,6 +166,7 @@ struct etnaviv_gpu {
 	bool clock_change_pending;
 	unsigned int fe_waitcycles;
 	unsigned long base_rate_core;
+	unsigned long core_rate;
 	unsigned long base_rate_shader;
 };
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_trace.h b/drivers/gpu/drm/etnaviv/etnaviv_trace.h
new file mode 100644
index 000000000000..1232e2378bbb
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_trace.h
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#if !defined(_ETNAVIV_TRACE_H_) || defined(TRACE_HEADER_MULTI_READ)
+#define _ETNAVIV_TRACE_H_
+
+#include <linux/device.h>
+#include <linux/tracepoint.h>
+#include <linux/types.h>
+
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM etnaviv
+#define TRACE_INCLUDE_FILE etnaviv_trace
+
+/*
+ * The event fires on every core clock rate change: a new cooling state, or
+ * the first clock setup after the GPU is bound. RESUME and RESET are set if
+ * the change was applied while the GPU was resumed or reset, without them it
+ * was applied to a running GPU between two jobs. A resume or reset that keeps
+ * the rate does not fire.
+ *
+ * begin_ns and end_ns are CLOCK_MONOTONIC. The record itself carries the
+ * trace clock, which can differ from it by the time spent in suspend.
+ */
+#define ETNA_CLOCK_RESUME	0x0001
+#define ETNA_CLOCK_RESET	0x0002
+
+TRACE_EVENT(etnaviv_gpu_clock_change,
+	    TP_PROTO(struct device *dev, u32 flags, u64 begin_ns, u64 end_ns,
+		     unsigned long rate_before, unsigned long rate_after),
+	    TP_ARGS(dev, flags, begin_ns, end_ns, rate_before, rate_after),
+
+	    TP_STRUCT__entry(
+			     __string(dev, dev_name(dev))
+			     __field(u32, flags)
+			     __field(u64, begin_ns)
+			     __field(u64, end_ns)
+			     __field(unsigned long, rate_before)
+			     __field(unsigned long, rate_after)
+			     ),
+
+	    TP_fast_assign(
+			   __assign_str(dev);
+			   __entry->flags = flags;
+			   __entry->begin_ns = begin_ns;
+			   __entry->end_ns = end_ns;
+			   __entry->rate_before = rate_before;
+			   __entry->rate_after = rate_after;
+			   ),
+
+	    TP_printk("dev=%s flags=%s begin_ns=%llu end_ns=%llu rate_before=%lu rate_after=%lu",
+		      __get_str(dev),
+		      __print_flags(__entry->flags, "|",
+				    { ETNA_CLOCK_RESUME, "RESUME" },
+				    { ETNA_CLOCK_RESET, "RESET" }),
+		      __entry->begin_ns, __entry->end_ns,
+		      __entry->rate_before, __entry->rate_after)
+);
+
+#endif /* _ETNAVIV_TRACE_H_ */
+
+/* This part must be outside protection */
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#include <trace/define_trace.h>
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_trace_points.c b/drivers/gpu/drm/etnaviv/etnaviv_trace_points.c
new file mode 100644
index 000000000000..bd039899252c
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_trace_points.c
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#ifndef __CHECKER__
+#define CREATE_TRACE_POINTS
+#include "etnaviv_trace.h"
+#endif

-- 
2.56.1

