Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716373;
	b=F/TUrOV2DGvNRArpJDdSZNE8no2GoHdq16p0/lLEITYwtHfcSHNkw4hcI16ZQQW3lY5k
	 0T4RL8kNyxjz1iT8fikNop6lCNgMk5wYdgDvND3J1z2HohX91WtgwSwNihcYjD9Hkho5X
	 +84qUBm/GdjQQueBmLNs9uDwbvKQfcsDh4wsPHZiQ0KrULTaV8DX7FzcJj3Qypk5mMWbS
	 dKKwmlakyygz9BVS4s33K5rfSnYiahDRfIIvL0DV848R6T6hKUUJlSDRzrdxXCU8CRfwC
	 wTcddT4kFIlTP6qWh0R1+cNKUCfgEbyUsWcq0L5eR1EDxgEtjSf6RfLtGyyaRaY0ULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
	b=Dy/bbqHiUP91FnHOlVLJaGIm0MN29dSv3wER11PkvzMFyiIxzyR7ByGdEAyMM9E6nANC
	 kpvzPrPkRZfp3ALR1akmUMWAXOJilzmKbk3YOcOHTa4amJHA2Ft1qSkHRLxAd3u1Spi6f
	 +qwiTeML8gLKJtiva8raIHUi2czOq8rXTuyozrAVcscnFxQotICBPRNbPTcO/f2m7cy/x
	 XP2z5wTKeaHudETjoBLwQkaZWjDq5UF5iSzIcCWB4GfQT5pF928lFXVAhmUeHIm08uk70
	 5eMG/bIxaUIr9Rtg/kOSMOPT2BqYr0gU3WpAGeMVn4DWWR8V9T/jqZ8ixk11npqjVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRnlVZYn;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693E5606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRnlVZYn
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so17081955e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716372; x=1798321172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
        b=rRnlVZYndvDsiegSIl8p6qJPlefqWVzBrwI1WbeBCipRQtWUb8sD5iToxI9KTlP4z9
         gv74TMzjEZtKN5W9RaeqhrIk9NGJ88QRUxkzdYGtxewYiaZBs6GJ9hhyZ9ihg2KTuOyw
         bFZg47fS/2sCfiwEe5N+FsTAClMHIyf+Ts1AuWIqdAFOd6W8oVUhY6FxSufBi4ctIt4Q
         bntKKW8Kiwmlo7+Ycrz2FO2ieF9xplkwWTYuCjVtd14uzmDa+VyOEojoxkSGeqdSC85p
         Vwqe6p5ytA/T7XsRynGmcoEKFPnGCbWaQ1DHDnXX9v0fT7JD52f7B9bIPmnyvSZwaDO/
         WfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716372; x=1798321172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
        b=0zP16+Jok2Iumo2feo7jrj/6cVGTjN3dQo8+9pCdJNZYqZ1sxG1rvZSabJVOA/DiUv
         F0U5Gq3xzZFEacdHs6oDxvk+epZA89RmJ7fvvvGr7WpP0C+VvNJXWy03Cq23z26w0Uza
         WZv3tCQi8LQco8hIeTj6SAQQ4TrkmfvASiDTBW3MBUBiwFlhbswD4+hZSVYa/Y68iahF
         HD3iDP8PN8eejUQiaU2tIIu7b8bNufhaAFTdbk7hYiGub5ynebOu1oIFTp5hXPJ+RHiq
         D01l8TNceU6LQei6J8c/eIWPGe9311lou86Ol+Ce0ht1AZg7crwWbayhNajuC/NqbPiB
         XOAg==
X-Forwarded-Encrypted: i=1; AL+hErEl9/JbPWYxtYhlPZ+YRyThGVfK0Ht2baTlYr/M9d0+8mLDTmLPT7xUyDj8nGaB7dxIlHHrsXh08BddfVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd/Be/Qbn+byv/VXK2mT0zvKShKbYmW/8orWtLgXx9vnHietXE
	bb5lIOD4CvzgTSfFQqDAG4zDNCP8ZM3Cs+x2hMRY2ewHkhVaPfojN4XnHPiwZ2T1
X-Gm-Gg: AZFdTZcq03aRsBuk9dHAqrZaWuakCGemO2Eb8e8G3u6L8tq3E+PdNrktq7KTdmxndk5
	LatJxzEQyXIlZc2hgfSKEp1RDwrDkksJSVs7UCRKsjWvnqoUw7/Ae+J97i7RbGUpfe8fI9R+Hih
	GB6jbL9Lw4Vj6e1DBOfg9H3Z3ILcFOD6kQuIzAtHRqpfgI9t6e9uVAX69CbIzLaBePTsMUDJ+on
	Y8mxjvvKnPHrT3amX3YPttvBoWou/6raReCuxCk13W+6q6Gyc6SLZvPalkORENFIWytB9uEfJ/v
	OEsDGZwQtn0I0rv1nrqU2nxhqFCLhyKC8EgonEfV+dQ7QTfgsZMtiaJ7hg3jGWq61+XIn1YGV+I
	nLEzwt63OLKn7uFJLBhRhkHkcQ5bl+rovlBBe+jk/moNxZGUic9YO+whKPhilhiSvPGm8HgQRnO
	pYvWQoA7aq4QWP8dQkFxZKxBDQ72RV98zSQe9h7vGXn71+JNXcEAKBGgRFQM1gNxKUJN1Z0yovZ
	L1uJxN3DZq+INN6HG+RVkrlk30QnStvPe1tB3NRD6pO+yt6PXWpD/NEnKqDzYGqBP8uiUKNGypL
	39LUDFXygHPzrr6VgS6vsVZdhq9i34HmH78vd1RvwPad2NpKWFXNLKxhaPWFnuGwaIW5Wo4Rd23
	ZRk1aNLvD7SLPp7xTE0CM2+hPeSZ9WoXgfFqfA+LthZhKAlGrUrDYO9sqHQFjPeQciUCWlbNn
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdbba83d48mr988075e9.3.1797716371629;
        Sat, 19 Dec 2026 13:39:31 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:30 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:15 +0100
Subject: [PATCH v2 4/7] drm/etnaviv: Don't change the clock of a suspended
 GPU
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-4-3cbae1b35172@igalia.com>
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

pm_runtime_suspended(..) only looks at the runtime PM status and takes
no reference. It returns false while a suspend or resume is in flight,
and nothing stops a suspend from starting right after the check. So the
cooling device can write the clock while the GPU turns its clocks off.

Check gpu->state under gpu->lock instead. The state is RESET or higher
only after the runtime resume or the init reset has programmed the
clock. A GPU that is suspended or not reset yet only stores the new
scale, and the next resume or the init reset applies it.

The state must only change under gpu->lock. Then a cooling request that
has passed the check finishes its clock write before the state goes
down. etnaviv_gpu_init(..) holds the lock for the whole init,
etnaviv_gpu_rpm_suspend(..) also across the hardware suspend, and
etnaviv_gpu_unbind(..) after the runtime suspend. Only the IRQ handler
still sets FAULT without it, which keeps the state at RESET or higher.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 3e35516c870e..eacc497e6b36 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -842,6 +842,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		goto pm_put;
 	}
 
+	mutex_lock(&gpu->lock);
+
 	ret = etnaviv_gpu_reset_deassert(gpu);
 	if (ret) {
 		dev_err(gpu->dev, "GPU reset deassert failed\n");
@@ -941,8 +943,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		complete(&gpu->event_free);
 
 	/* Now program the hardware */
-	mutex_lock(&gpu->lock);
 	etnaviv_gpu_hw_init(gpu);
+
 	mutex_unlock(&gpu->lock);
 
 	pm_runtime_mark_last_busy(gpu->dev);
@@ -953,6 +955,7 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 fail:
 	/* the init failed, treat the GPU as in an unknown state */
 	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+	mutex_unlock(&gpu->lock);
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1716,11 +1719,11 @@ int etnaviv_gpu_wait_idle(struct etnaviv_gpu *gpu, unsigned int timeout_ms)
 
 static void etnaviv_gpu_hw_suspend(struct etnaviv_gpu *gpu)
 {
+	lockdep_assert_held(&gpu->lock);
+
 	if (gpu->state == ETNA_GPU_STATE_RUNNING) {
 		/* Replace the last WAIT with END */
-		mutex_lock(&gpu->lock);
 		etnaviv_buffer_end(gpu);
-		mutex_unlock(&gpu->lock);
 
 		/*
 		 * We know that only the FE is busy here, this should
@@ -1784,7 +1787,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	if (!pm_runtime_suspended(gpu->dev))
+	/* a suspended or not yet reset GPU picks up freq_scale later */
+	if (gpu->state >= ETNA_GPU_STATE_RESET)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
@@ -1873,7 +1877,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	if (IS_ENABLED(CONFIG_PM)) {
 		pm_runtime_get_sync(gpu->dev);
 		pm_runtime_put_sync_suspend(gpu->dev);
-	} else {
+	}
+
+	mutex_lock(&gpu->lock);
+
+	if (!IS_ENABLED(CONFIG_PM)) {
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
@@ -1889,6 +1897,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
+
+	mutex_unlock(&gpu->lock);
 }
 
 static const struct component_ops gpu_ops = {
@@ -2020,10 +2030,11 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 		return -EBUSY;
 	}
 
+	mutex_lock(&gpu->lock);
 	etnaviv_gpu_hw_suspend(gpu);
-
 	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
 		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	mutex_unlock(&gpu->lock);
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

