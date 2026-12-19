Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716378;
	b=iM7K4hC5iDaP1RsaXG73Pk9oo1ZcdRHkBSPJgiwuu2iZLzN/EXXK3O7+AI41bYZ6+xKO
	 gaSsT0Y2OyfePOCeA+v1ZQbqI6uQo19+UILLcDAyFAyB6R8Z90kfyIwSDyfGciE5r14Se
	 OxwGse56J+ZHBo6rcfuu1WfSX4bhUno2Z5BTdNjthK0mtI2gBdU8hbjz2s10hnuzGkNlv
	 diHX5j3F82ZSbgeK8xDABPggTrLY5dKtqNEEIQhZpuB2zS2pdFpZ7FKQo6yJg4t/VGvW4
	 rlL0d0Ocwl/TISjjUbHZgwiPZy6iSZyH8FPM1xri+GCKFQYYLbFCQkqxzaOE9q+RsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TmCFXKlWfseYF/rqFJ4oEovKIh8A32rgGaGZeWyK7w4=;
	b=2I/mCBPXAW63eIdKGGUj06mIpC0iS4Snbu77NNBxSnNJg514az0tfuyVKttZXqggsyOU
	 y3HD5ELUNFTtIi6Jm71DGT/2LRfzOFhMZZH2+Acwt/vbvu46Yh8xOSx4jAMSJmsQxXj2k
	 gf3Y4awFof076gBBPf3ZSyPKxhQAMyqXecukCDrRMVTMB5J5ueWd2DrJiYJoXjQ6iRTI9
	 MYvcI1zPH6ap8FaZoSrOosd29wsT3ia1zl9ahN7c/4xUJHBPBJo0yLXMSCKoxIZ/8+A0a
	 34SyiwKycTJaJ0SUjx63c2tx7N66Np0K/XQPj41PRLt1Dk9u3oZ878agvpepJmQyHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvPc626k;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D41D606A68B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D41D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvPc626k
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25746775e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716377; x=1798321177; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmCFXKlWfseYF/rqFJ4oEovKIh8A32rgGaGZeWyK7w4=;
        b=fvPc626kd4mj+ssODdB79dwVCRihaItNyqUet1iXZOrcwU8L6Dzs6ydGDtP0oSv7Uj
         dAnafZF2wajfWhSVJM/pKcVgnMQobnug0ihylsGYuWQiUtoqDvDAf1OTb/nJ7vl0dbl4
         XUs8Fn0jdB4OH4ipPL8g5qR0SK7rT151dA2eQjSnOuco7xT/Npz7ksWDJhwVkJMazIC6
         Z4nVzFtfO1H4ZysPT5Hq+1GdAO1DPBJlAYC6D1f1aNKpzBdrI2g6gINHvcwc/uvafOpg
         WaXk4HbEhPQyY+h5ati06179GOlgkrt/WuFUJdZPSXGaIXTyJK6CTllNzFPLYR3uRMKs
         xrtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716377; x=1798321177;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmCFXKlWfseYF/rqFJ4oEovKIh8A32rgGaGZeWyK7w4=;
        b=ImJkXBG4MJAdM+qVnGlmeUR74LWDTcK7F9pPXpBjkfU1wH1CziTWPAMhZwPLUxZ3Cp
         72kQQGRTiCvBHk7JIYQOGSawFtsmBkaV1oVXkZRUZmBx8wWrvKdZ0bcJaMkUOBjQxVHz
         DbhXtahhlmF4XqqQ7k4YAS9ff3mO43AoxmSrcrnWGm4naUNhm4ACCrHE5B3NVDSNc6l0
         GswFyubtVbDm/AEE3A8rtJ9pLm5vWWxX4etTphwbv2t315hSe0GDaFqMt9HDuLQvvc8n
         WlsPteEn2lzSNYIidI0jLiccQ9FtvWCmNngr6hbZAbWpRc/7HyZuWwaF365YvEasxTjI
         bGig==
X-Forwarded-Encrypted: i=1; AL+hErF0JqG/qCzdRelH8dEzFpB2RQSQe0k6cfgybufi/lRj899fZgrCmcYtH3qKwvS9MV9cDQqTvw9+SfPwmFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE59EQoCCrEYA7CZN9Z99OmD010yNatOfBe+kOurd9b5Mr5t3kr
	Azg1wZ7MR8SFgUaQl8KTq0KQnwlb2tE8eMaLTYB/XkELnH0BVfzTIknuBjlbhVD6
X-Gm-Gg: AZFdTZeP+IrheFkKvIKjrKTQEOaa2Zib/DqSs3/V/p4YIbKdCNc6bl3S8XcflAMj2v4
	8c9M1aUtfiKX+OcXol8GF+AGCBDzgImHpgaYFu+yVpWir0Pyd3gSPR9M89A986Vuc4azUfXzWbT
	zhaTrjngCxLlTz5Aa2rmgFdyRa+7UPk5jsc1NoySLUhZBLAPtWvzR8gm45VxpeABJZhMnhrfVb7
	uRuz7560bYW9doDYjJ1itpBu5nWF9o0XeI9q8Dwc+pQ4Nh+bv8//zRHyEw6h+/nNBA8jjFbdZr7
	4gOh9T8zUCvpYGzEt3UMfQONsrwIU+Sgj3XoLrTJcrYBIC4/K/Iph21t12AddgdmGKSEuew0n/J
	BeLkOzSGi04yaBcCLoSQj3LQg3BWMLByf8opT+OiiMinPK5vVsv2/R8sL7Lt2kSXt3ChWaiVCGc
	mYdqRndu7KqUBNq7FZWcQQ1OKQfFpURaUUzi5TDsTwz0VqcatH+3qmngWCwsClY+jOm4yQUdrmq
	Di8x1MCu8xiz6hyB7GrwbrcojlI1keShIRqq/hZcJn3AG1s6vfhkGcPbjyetajgE+wLdNLy+7rZ
	NkDhbxHxLfYn8LIM8qmU+F1mvH8+eKH0eH/oWDnfa+vXZWhESdUfA1E4U7Zy6ObgRH5+gwys/dR
	LY2a9yYXv4UEchN8x69NOCEWAfbfb3CLIV+w6AVuYkaOIntRWEBeJOAYrP8ZHv16Vg1BFUlqC
X-Received: by 2002:a05:600c:4e54:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bdb254090cmr45924315e9.11.1797716376574;
        Sat, 19 Dec 2026 13:39:36 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:34 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:17 +0100
Subject: [PATCH v2 6/7] drm/etnaviv: Add a GPU clock change trace event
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-6-3cbae1b35172@igalia.com>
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
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 38 ++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |  2 +
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        | 67 ++++++++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |  9 ++++
 5 files changed, 113 insertions(+), 8 deletions(-)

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
index 505caa3749ea..ef4c46381439 100644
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
@@ -520,7 +531,15 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
 		clock &= ~VIVS_HI_CLOCK_CONTROL_FSCALE_VAL__MASK;
 		clock |= VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
 		etnaviv_gpu_load_clock(gpu, clock);
+		end_ns = ktime_get_ns();
+		gpu->core_rate = gpu->base_rate_core / 64 * fscale;
 	}
+	gpu->applied_scale = gpu->freq_scale;
+
+	if (rate_before != gpu->core_rate)
+		trace_etnaviv_gpu_clock_change(gpu->dev, flags, begin_ns,
+					       end_ns, rate_before,
+					       gpu->core_rate);
 
 	/*
 	 * Choose number of wait cycles to target a ~30us (1/32768) max latency
@@ -536,9 +555,11 @@ static int etnaviv_hw_reset(struct etnaviv_gpu *gpu)
 	u32 control, idle;
 	unsigned long timeout;
 	bool failed = true;
+	u64 reset_ns;
 
 	/* We hope that the GPU resets in under one second */
 	timeout = jiffies + msecs_to_jiffies(1000);
+	reset_ns = ktime_get_ns();
 
 	while (time_is_after_jiffies(timeout)) {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
@@ -638,7 +659,7 @@ static int etnaviv_hw_reset(struct etnaviv_gpu *gpu)
 	}
 
 	/* We rely on the GPU running, so program the clock */
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, ETNA_CLOCK_RESET, reset_ns);
 
 	gpu->state = ETNA_GPU_STATE_RESET;
 	gpu->exec_state = -1;
@@ -1741,7 +1762,7 @@ static void etnaviv_gpu_hw_suspend(struct etnaviv_gpu *gpu)
 	gpu->exec_state = -1;
 }
 
-static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
+static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu, u64 resume_ns)
 {
 	int ret;
 
@@ -1749,7 +1770,7 @@ static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
 	if (ret)
 		return ret;
 
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, ETNA_CLOCK_RESUME, resume_ns);
 	etnaviv_gpu_hw_init(gpu);
 
 	mutex_unlock(&gpu->lock);
@@ -1761,7 +1782,7 @@ static void sync_point_clock_change(struct etnaviv_gpu *gpu,
 				    struct etnaviv_event *event)
 {
 	mutex_lock(&gpu->lock);
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
 	mutex_unlock(&gpu->lock);
 }
 
@@ -1808,7 +1829,7 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	 * hang the GPU.
 	 */
 	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
-		etnaviv_gpu_update_clock(gpu);
+		etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
 	if (gpu->state != ETNA_GPU_STATE_RUNNING) {
 		mutex_unlock(&gpu->lock);
 		return 0;
@@ -1936,6 +1957,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
 
+	gpu->core_rate = 0;
+
 	mutex_unlock(&gpu->lock);
 }
 
@@ -2080,6 +2103,7 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 static int etnaviv_gpu_rpm_resume(struct device *dev)
 {
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
+	u64 resume_ns = ktime_get_ns();
 	int ret;
 
 	ret = etnaviv_gpu_clk_enable(gpu);
@@ -2088,7 +2112,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
 
 	/* Re-initialise the basic hardware state */
 	if (gpu->state == ETNA_GPU_STATE_IDENTIFIED) {
-		ret = etnaviv_gpu_hw_resume(gpu);
+		ret = etnaviv_gpu_hw_resume(gpu, resume_ns);
 		if (ret) {
 			etnaviv_gpu_clk_disable(gpu);
 			return ret;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..eb2c4a5427be 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -162,8 +162,10 @@ struct etnaviv_gpu {
 	struct reset_control *rst;
 
 	unsigned int freq_scale;
+	unsigned int applied_scale;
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

