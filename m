Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804817;
	b=18jR85Aew6I6U1Qe1YjIikBxR9qqBlM8W3Tp7typ5ksjz/4rLwcxPEpUT3Ghl41fdDx5
	 1b3ZIiaHFxU9cY2MZb+5jQKETh3sLRoJ35LB7qMPrEohg6GluqrSPwQ9KOBhNRKO+0X2q
	 bhmSExm5Xu3eufGY3Yx77HJEn9F0QVNlNSAzBjECKQ2B7y/5FdlnPCdpNY1njGNJNPnov
	 IlrpzpzHxnRMBPT4c4JuqvhKGtRCPqpvo9C10aS/bW084+XybAjWgFd0Gbqc7eOPKab4P
	 qo+Khnn+iwqms45vz4Ja5J7TChwR+e4C+Upl26dVk6HfR0KxDWZO1qNM5Hk99GS1pgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CL74bNgokyxkCeLMFPTvuEngeubi1/CavFzBUN33GM8=;
	b=M5H3JYpYeZCfN+eyp8z3BLCAR4Aypei6tW/c6uxsY5M2rlN/F9y1Hie+xDyNrrIKtpR6
	 Z+lEfCvHatUph98vEOvxMTdZPcspf+6fgDRM7/mmELIrv9u+Ygwb8fbdmj+P2QVmjvaoQ
	 Mjy+RVw6xGN/4AjmqgxLPg9R+clQ4eKGzzdfXkbnoCbcdhMSmTQOrR10MCoqSKrQv3V5i
	 n/RpgZO9ib87kR6WlkCaGhcSDduKyjn9t5N6PUsKWq565ExYpQxQmBqVONCBlpInium1D
	 1SD0rf9Akc3nun1GAylrDmTlHxssmRrGHkt52UIMIyh0l3oTXkcRom8nhKjoA8xF/tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2aMh07C;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284FF606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284FF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2aMh07C
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd999df950so25892315e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804815; x=1798409615; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CL74bNgokyxkCeLMFPTvuEngeubi1/CavFzBUN33GM8=;
        b=m2aMh07CULhIBp8/el04zcUU2w+0DwR2CxXjfdH6n+w/gh1u77mEJjCEj1GGhDUY3x
         r4CGtkF0pFUVhmuXmMm+VZYzJccr3pdOR0x6v5GX4mxsMmM5GApypOUbZM1OeLOxuje7
         ptnFmPApK6y4N9AwTxjer08tA9jwnAvcjnnjvvBj7DuofBLXsWCzQad7cd8GbCRnd8eh
         7e4Vx4jF6cCDO/sIq5RJ56yCMRd9aySgsCPplXQQJrXe8pZ9fsUpO7skwV/QvaS5ce9L
         PzW3OvDrlqsj6Q2Nye2dOe7dUBpyQAuxcKUEIdPaJoqYCiTVg8n8VfcJ9hElMoZ1rLm8
         kOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804815; x=1798409615;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL74bNgokyxkCeLMFPTvuEngeubi1/CavFzBUN33GM8=;
        b=KpHpIfX5UbUqcHjKHiTTuRupWgalFOEO9t/f9O6vydFqMHpaUU8vMR2HvEXImUmqO/
         RcEllNoDodlrW2jdXy4t0TV7Ntnk5A2u/hEOvuWaKyQuBR9JkipoNVaGQ2JrwzLPlru3
         BeJGgsHUDab7+WTDCFcGjMbmbdrZFrPbdFTecM9RyhE73CbiKlpYW7jiLnal0S6Uv7Uf
         XiOIkjDU1KSamfbzsBKRRxiwFiLRnu5f5qZCRl77AQKLigevu24LX71JXc+sanHUEXuS
         2D7MoEYRiMPVQzzcOaCGpF3SCq/H4Mn9l3cL9TdAPZ8v+5/COiiP7lpZjgTktuYm2Ksp
         CcWw==
X-Forwarded-Encrypted: i=1; AL+hErFOaR5/GqHXQ6jENuRBm1AGHkRufGStTdI04b2yuwTqVNn561S+docVEFWiKhmkZrW9ETJH8+kFUI17yzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDT1IwSF8MtM8QKZWTqNdpBlzfYQyqVp4xDMvGmCJ1rcBEciIx
	tNgxA1FkrXclbqhF2u+GmdPzQja4tGp1kNa8aXdgy8LiD5TSi8BdnDGp
X-Gm-Gg: AZFdTZeDHn7+NWmE9jqtAiXcWh+XvWn3YQOkwS5433D0KrwK2AcGRGiOAcmiPQ1jF2/
	bM5JsyC1pZiU8AIqKvQp5nAmmyXUai8G0if1EKoDrXbja5I1O+yy2RSU/n3tJR5Vm91UHq7SdZr
	gBFhQYnepNIFr/CNQkSRw/sBz5dT8aPRUIGdpMvOglWPMn/NA3WZOlMt2nvvPnAnGWzLa3m+3hm
	qH406XrvcbcmC39Kb88d6O38K2OQea0uSFov1xVMaBPrxX1LbNFZFCsdc9dy47TLN7++NXLV3oX
	9jdeMD4+/RezYtMqpx2A4+I0tbRQw/UUxKUh+6QQzhTrwAOeqz8s8QfLmoVqgiJVhLpFIZ0NoOZ
	TR9cMeaVAc2sTMruFDGq80N5a625SiwEA+nyQT6Wn3EzQ1kTXJiqrpothQ7WqiU3pE9VDxPNp+R
	lG+zLdrKqWDC7ksyEEpZsnzG/ZSF0+v8RKkhXk82+OH8//hfRSmcxD+1RcVydXsM/y8aB0SJXTH
	YV8QbMMCH+bY4sBNmyA6auTWPxituRPF37yVvei/BiSyErdeoXyF+Ls69ituCiLrVuGgdDhFmN3
	35VGwYi73wIN6VIZPeY8H75FnJ7yUvmaljhnXw3PvcUHTyhZRmCKSCSxg+B5Id3pFwJovms9jl5
	1JthI7doggD9nSq6IW1OPQjeyd1OPGBPWlSTXjfGGx+7t4zH1JzCe03lYre282Xd24K0HxaD9
X-Received: by 2002:a05:600c:4e56:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdb25548ccmr81776625e9.27.1797804815396;
        Sun, 20 Dec 2026 14:13:35 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:33 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:17 +0100
Subject: [PATCH v3 7/9] drm/etnaviv: Change the GPU clock between jobs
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-7-87db5bb351af@igalia.com>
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
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

Thermal throttling changes the core clock while a job is running. This
can hang the GPU. On a GC7000 rev 6009 I toggled the cooling state
every 200 ms during glmark2 runs and got 25 hang recoveries in 24 runs.

Change the clock of a running GPU in a sync point instead. The cooling
device only stores the new scale, and the next submit queues the sync
point in front of its job. Like the perfmon sync points, it stops the
FE once the queued jobs have passed the PE, and restarts it after the
change. A GPU that is initialized but not started changes the clock
right away.

As the submit allocates the event, the scheduler keeps it apart from
the hang recovery, and the thermal core never waits for a free event.
The perfmon sync points now drop their own submit reference, so
sync_point_worker(..) works for events without a submit.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 50 ++++++++++++++++++++++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h |  2 ++
 2 files changed, 48 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index fb7013609ea0..f2089d7c77a0 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -522,6 +522,9 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
 		etnaviv_gpu_load_clock(gpu, clock);
 	}
 
+	gpu->applied_scale = gpu->freq_scale;
+	WRITE_ONCE(gpu->clock_change_pending, false);
+
 	/*
 	 * Choose number of wait cycles to target a ~30us (1/32768) max latency
 	 * until new work is picked up by the FE when it polls in the idle loop.
@@ -1387,6 +1390,8 @@ static void sync_point_perfmon_sample_pre(struct etnaviv_gpu *gpu,
 	sync_point_perfmon_sample(gpu, event, ETNA_PM_PROCESS_PRE);
 
 	mutex_unlock(&gpu->lock);
+
+	etnaviv_submit_put(event->submit);
 }
 
 static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
@@ -1412,6 +1417,16 @@ static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
 
 		*pmr->bo_vma = pmr->sequence;
 	}
+
+	etnaviv_submit_put(event->submit);
+}
+
+static void sync_point_clock_change(struct etnaviv_gpu *gpu,
+				    struct etnaviv_event *event)
+{
+	mutex_lock(&gpu->lock);
+	etnaviv_gpu_update_clock(gpu);
+	mutex_unlock(&gpu->lock);
 }
 
 
@@ -1420,7 +1435,8 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 {
 	struct etnaviv_gpu *gpu = submit->gpu;
 	struct dma_fence *gpu_fence;
-	unsigned int i, nr_events = 1, event[3];
+	unsigned int i, nr_events = 1, event[4];
+	bool clock_change;
 	int ret;
 
 	/*
@@ -1433,6 +1449,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 	if (submit->nr_pmrs)
 		nr_events = 3;
 
+	/*
+	 * A clock change needs a sync point in front of the job. The flag is
+	 * checked again under the lock, a change that comes later waits for the
+	 * next submit.
+	 */
+	clock_change = READ_ONCE(gpu->clock_change_pending);
+	if (clock_change)
+		nr_events++;
+
 	ret = event_alloc(gpu, nr_events, event);
 	if (ret) {
 		DRM_ERROR("no free events\n");
@@ -1456,6 +1481,18 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 		etnaviv_iommu_context_put(submit->prev_mmu_context);
 	submit->prev_mmu_context = etnaviv_iommu_context_get(gpu->mmu_context);
 
+	if (clock_change) {
+		unsigned int clock_event = event[nr_events - 1];
+
+		if (gpu->clock_change_pending) {
+			gpu->event[clock_event].sync_point = &sync_point_clock_change;
+			etnaviv_sync_point_queue(gpu, clock_event);
+			WRITE_ONCE(gpu->clock_change_pending, false);
+		} else {
+			event_free(gpu, clock_event);
+		}
+	}
+
 	if (submit->nr_pmrs) {
 		gpu->event[event[1]].sync_point = &sync_point_perfmon_sample_pre;
 		kref_get(&submit->refcount);
@@ -1489,7 +1526,6 @@ static void sync_point_worker(struct work_struct *work)
 	u32 addr = gpu_read(gpu, VIVS_FE_DMA_ADDRESS);
 
 	event->sync_point(gpu, event);
-	etnaviv_submit_put(event->submit);
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
@@ -1791,8 +1827,14 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	/* a suspended or not yet reset GPU picks up freq_scale later */
-	if (gpu->state >= ETNA_GPU_STATE_RESET)
+
+	/*
+	 * A job that runs across a clock change can hang the GPU. Unless the
+	 * FE is not started yet, the next resume, reset or submit applies
+	 * freq_scale.
+	 */
+	WRITE_ONCE(gpu->clock_change_pending, state != gpu->applied_scale);
+	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..44c7e9788bc0 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -162,6 +162,8 @@ struct etnaviv_gpu {
 	struct reset_control *rst;
 
 	unsigned int freq_scale;
+	unsigned int applied_scale;
+	bool clock_change_pending;
 	unsigned int fe_waitcycles;
 	unsigned long base_rate_core;
 	unsigned long base_rate_shader;

-- 
2.56.1

