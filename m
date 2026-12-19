Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716375;
	b=S7FziZ96zON5U1A3jNNAT82Y2ZKglAFnkvt0Q71u/ZbKsJyYj0xVn7+ySTygFC1xlUYi
	 EkDmSC5+xZIo3Y28Zb/2PoDDiiLZhkm6Fl+9zUHTKOkt/yHgEckcz5PaNFA8nJPbfTV3/
	 nhuf0XSsQRA8jJ/9MoHEmeZPKVQamyDI1XahSZOVBhh96FRbhcAXzPAnqKyrn3fiXxOTZ
	 9eDy94qJsQMD71tj5bp5z6FUAyda4doQypU/c0mWUCaEgqXWJWwfs+XrTAsVXXPkN79Ks
	 PrndGRrIaUGwKO9ykY1hnKeo1puQTjAYLm2CPrTUISgs2IkE/taRc90SjF3GgNGno0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5ZB10U4I/3m4JDglVtd6R022uWYfDrcTFW6qNqAx0k0=;
	b=VKRgNB05jsMffGBcNuo4vjuuu83zM3zXJS4Fr3JLCngU2m6btHHdwqXTgvJEdlInFzcV
	 CF5TCluPw3YYej9gQ4f+ut1eN2/Qbz7dtQGijqmfcUqmvp/jChBQwJeNXsmysYCwPxzx4
	 4ud/tsnkEKHsnhm5rf1EEaIYXKQwdF+x1mwqOXXyamJaw/5roR2yv0aVAEhE8ldCg48GD
	 9Gy87yn4v8Ar3oJ9tUgc1lgCyHPcwgCH0hMdrZqGnGWxPm7Z/j5RaDV7TPC/xfwPvFA+I
	 5L8npJTLz1sLkEv+pE/nDQYbdn/pHbRi0kQTuf12NdV2vSaySfBUYdCI8GIR7AwzFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="np/pwWTS";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D317B606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D317B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np/pwWTS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so1999373f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716373; x=1798321173; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZB10U4I/3m4JDglVtd6R022uWYfDrcTFW6qNqAx0k0=;
        b=np/pwWTSzPDTiaX3YlC0+Z72DHdmoZBzG7+YkaEs4JtnvbRgoKPgqzQRTeiBZ/Ka8p
         E0nP7RWO+z7GGWdoucU+FxUHdnANHusnaMHl098QAPffxtbzjZ9cP8Pzo2VUtxmWruS7
         BDT8Gne8tf8QtxPDs9+SyfSPjLJjV6WpiVzqBvwjgT+O+bEG0ikfV9AirhEONf9QGmbG
         rkIQrIsodUVQKRtW4uEEHI14U68TE5u/ZdapwX0Bgd6agNCGuECpmN9qhP8T+75jDUA5
         rwoamLjBI5maeYUv9j49Z2TzCjsHL7EWrUIQQ1oYTI0c/wCylZYiXQl5iIsMCMRXW3Ne
         Aazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716373; x=1798321173;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZB10U4I/3m4JDglVtd6R022uWYfDrcTFW6qNqAx0k0=;
        b=DZNXAd5jnus+sgOVPaGHKRVX8V+C/IR+3UBogtzvKvSrqnvMK1uaIJib4phfUB0+CJ
         lsYb8tEPXjN+PuQ2FBiuQqJByekNMJC4IVpgdHkHngdXtGq2q/MhSJ38Xh1iui27k3Lb
         AFpCAF27qTFC9S2+C7q2xmjZj+HvC//LuVkg7zSM20zN13RhD34ZhmdyxcfWAMawhf95
         alwo7Ddb6/NjUgOebYQIgQE7PwzquMVxXaTV9TwQ635l+a6l1aBTeruR5rv7j9g3omiD
         boi+/QTgIMY25BQTLjs+qewTiJaV1OVK98owsBdw75NzbkYT4dpFQVFQ9A/Vmsv9k518
         rwAw==
X-Forwarded-Encrypted: i=1; AL+hErFn/EfNKX9kyeAYwi6Hb4bv4i+DMfTd6VnpBwH+TTEyjQ7S9GeaRk3DLFpunsMbggn3jXUEUpG58UJS4Fc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlzAf5pff3IguGLvOpq9kZfq0kpqBDiiHTsxi7gDbokj8PLgJZ
	1ZjGeHCzqRYRhukclurwxltW7a8J48mIk/fFyhWD57vDYyAQYaLY7ivN1akbKL5P
X-Gm-Gg: AZFdTZfXv439lrTJE2ugMDjtbSwJpI6PwRAaZMwAyujx94NCLObFZR40BbUIhToqqi9
	TH08sVUPASiu31PTz+0IN1WrpRSZ6pZBP8ur0QKWW0p7uwoZA5+P9Zm3d9wNyP5ZGKu5UugKktE
	kmX2dFua2960etRk1EQaCZcoS7RdMNPKUWnz+Dxghxjn3CtTJPXKgSpHTjCdXV1nG1MtzWz7i4S
	65jtSITul2H7FmWYlUN7jxNqjpp+HWfsuWOsXs3QuIty0EjIVo2fe0Bau0G0t+pt0TK0ygknjdh
	A1LGJXNulGv03e6t0OWoKrTdpjSEaCgncPSPY8LG7Ki80ywxW9Ep2FU++pR3whk2orodJJOm2Tp
	uXnfCJeT36O1/vqK1uWNjP2+LtXF//L8WlWmKZ0oQinAreHnq2av90oCK7JVo6xyFp8wF0FV7wr
	fSQxQSPr35OYV0kdvsEvEO+U84V5R0ZjEBgDdUXkGrNSiOn7MZSEFMe+cHSCEMxefO9IwZ+Dgmm
	m7b75elymjglLG8aUqcUl7VMa/5uj+0yKpnSl71RL2sbzunVCOCcdiIHu1a6XjHNELDgPDvB8Ru
	9vUeubIiGofjhs6T/Iy5pd1QRzKgzz3mSzR3PehExioH/hnfEELttMatbfwvDH6GbYcTB9Mwe/k
	Y6/7nHepbOF8TaC5BVOF5bYtaTslm+SxPvjCDWFfQnGd/kJkXp9LwaIliHGRsRoTMHg11N007c9
	BgAI37kXXOlc+YrLr13g==
X-Received: by 2002:a05:600c:a47:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bdb248611amr49463305e9.0.1797716373063;
        Sat, 19 Dec 2026 13:39:33 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:32 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:16 +0100
Subject: [PATCH v2 5/7] drm/etnaviv: Change the GPU clock between jobs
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-5-3cbae1b35172@igalia.com>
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
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

Thermal throttling changes the core clock while a job is running. This
can hang the GPU. On a GC7000 rev 6009 I toggled the cooling state
every 200 ms during glmark2 runs and got 25 hang recoveries in 24 runs.

Change the clock of a running GPU in a sync point instead. Like the
perfmon sync points, it stops the FE once the queued jobs have passed
the PE, and restarts it after the change. A GPU that is initialized but
not started changes the clock right away. A faulted GPU gets the new
clock with the reset of the hang recovery.

The event is allocated without gpu->lock, as event_alloc(..) can wait
for a sync point or a runtime suspend, which both take the lock.
The perfmon sync points now drop their own submit reference, so
sync_point_worker(..) works for events without a submit.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 44 ++++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index eacc497e6b36..505caa3749ea 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1387,6 +1387,8 @@ static void sync_point_perfmon_sample_pre(struct etnaviv_gpu *gpu,
 	sync_point_perfmon_sample(gpu, event, ETNA_PM_PROCESS_PRE);
 
 	mutex_unlock(&gpu->lock);
+
+	etnaviv_submit_put(event->submit);
 }
 
 static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
@@ -1412,6 +1414,8 @@ static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
 
 		*pmr->bo_vma = pmr->sequence;
 	}
+
+	etnaviv_submit_put(event->submit);
 }
 
 
@@ -1490,7 +1494,6 @@ static void sync_point_worker(struct work_struct *work)
 	u32 addr = gpu_read(gpu, VIVS_FE_DMA_ADDRESS);
 
 	event->sync_point(gpu, event);
-	etnaviv_submit_put(event->submit);
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
@@ -1754,6 +1757,14 @@ static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
 	return 0;
 }
 
+static void sync_point_clock_change(struct etnaviv_gpu *gpu,
+				    struct etnaviv_event *event)
+{
+	mutex_lock(&gpu->lock);
+	etnaviv_gpu_update_clock(gpu);
+	mutex_unlock(&gpu->lock);
+}
+
 static int
 etnaviv_gpu_cooling_get_max_state(struct thermal_cooling_device *cdev,
 				  unsigned long *state)
@@ -1779,6 +1790,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 				  unsigned long state)
 {
 	struct etnaviv_gpu *gpu = cdev->devdata;
+	unsigned int event;
+	int ret;
 
 	mutex_lock(&gpu->lock);
 	if (state == gpu->freq_scale) {
@@ -1787,9 +1800,34 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	/* a suspended or not yet reset GPU picks up freq_scale later */
-	if (gpu->state >= ETNA_GPU_STATE_RESET)
+
+	/*
+	 * A suspended, not yet reset or faulted GPU picks up freq_scale with
+	 * the next resume or reset. A running GPU changes the clock in a sync
+	 * point between jobs, as a job that runs across a clock change can
+	 * hang the GPU.
+	 */
+	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
 		etnaviv_gpu_update_clock(gpu);
+	if (gpu->state != ETNA_GPU_STATE_RUNNING) {
+		mutex_unlock(&gpu->lock);
+		return 0;
+	}
+	mutex_unlock(&gpu->lock);
+
+	/* can wait for a sync point or a runtime suspend, both take the lock */
+	ret = event_alloc(gpu, 1, &event);
+	if (ret)
+		return ret;
+
+	mutex_lock(&gpu->lock);
+	if (gpu->state == ETNA_GPU_STATE_RUNNING) {
+		gpu->event[event].sync_point = &sync_point_clock_change;
+		etnaviv_sync_point_queue(gpu, event);
+	} else {
+		/* a resume or reset since the unlock has applied freq_scale */
+		event_free(gpu, event);
+	}
 	mutex_unlock(&gpu->lock);
 
 	return 0;

-- 
2.56.1

