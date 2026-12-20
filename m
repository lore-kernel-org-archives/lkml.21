Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804814;
	b=0tHkybpIMFpHcMeoMgI6Hjw07QTWcEII3fPcsDh/+jzMROrJUcHvPnR6YYq/iOF1OElv
	 MDm0rze1G+TFKDYIXcw7NRT2p5l7HLS7ijRFWaXHcmnaDjbDOUgUrrR4tkYfjI8j7MXFh
	 hnPwqoCwY9JZCCSolwkvRAs9U9JtaaC/tu3CDUEzKCKQ4QxePC6hQc7Cr4mqritIsW75Y
	 5B9lNZc7Zg+c6iLUpu2okLWGl7aBwIZnJa72YkqvIQTJvuopDc7djEV4g5gdCFxlSEUOH
	 IQbS8DYegBorYicr4hlFN0FhPrt6KXdEeHXaL8oAy1iTwm6LTtU7EqeN4GpAUeuLzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
	b=4qoQ0wcaZbajxVGqz4fy1Yx1VTvBlcgEJF2k1aXVpzQo0yuuVfC7bAS/HvtwqgNNlnNk
	 eK3vS7kJULSKQ69P4h2QXB4VUGCYk/Ax+yXTUchXLTrakfiJG4634IqKIk5kTDJd9iZvP
	 7j0UxAPe+n2coXxZ7bYwyjzwJ/8iRaKp/1M0jl0ZUAXmiZHwnSQrnjIOW9YI2Y4PUypuR
	 SCiFZ/MDuvMDE+XkDsObyUb6DhS4NMlVrVGZHyQ+/IJlxuwgW8iXo2rBUU6nOZA3qRICg
	 lJyd18mkU4khaen0xRfJU1EXt2oRRNkQfUqBhyFxBaUSUQXPLAYf2VtcfY/qzoOId+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tT5XKoNr;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF406606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tT5XKoNr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so31502705e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804812; x=1798409612; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
        b=tT5XKoNruXcap0zkXadwg5Iss21etA1o9cDXjkSJc2vvDcH9xEbUblf4AXwwAWDs5M
         a2DsTYtyD+YglygOH1TWxCv+jPLL8M96q492GMMG8E0OcUjnv22oS14P2+fX5Dg/CadK
         LRfcdl+hmxUnMqIojtg+wYBENusOC6bFnXxdEDXb9VVIfLmCdLMBUsm1x0B6TFZ6aWZz
         YaD70UsS+hfDa/ZEz+8OFoKuGk9HzYVNVkdIik8S2dpFApPgCxoKxJMPy+Q6dAi6GuSG
         weYNQ/qWYaNET24t1A6r7LzGNVaKDvwAmZkOSVKU6T8cxaY9MDudl4gvAYpyAG/ZtNez
         nCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804812; x=1798409612;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
        b=rXMn9khob4/gjxrs6cLHlObNkoKs2YDcyCQl4lxOelpmiI5EMSnlTItlLB8i2U90wr
         Cdc9Clk8TjDSa4vZQl3E4vbOjtiPKL94JzR7+bJ5lTe8SSQmqLV4KknmdJ1SOxovyJCf
         8WdFCitKB5KM6nv3lXw055L9ES7rtaql62E2FG2UqGZCXVhVNlZX61rbBghYrbrAH8Q9
         Qg38lyRCK2LEmGJ30DbnMs57EkoJkNNNloG/JTis7yrKoaGFJhtG5STPEQkgGTqbMDIg
         DrQMg4Mj9Gw9yJ7l2PGww0GsWx0lt1/B+h7P/fExMfy391Kl2nFlmgogzE1paMPxIhxV
         9nFA==
X-Forwarded-Encrypted: i=1; AL+hErHEgnlaCSQVDXRorJlSpdAB1fO6ODnNFaWW5Q/VUjQbZteXsZyQRGlow+/un6NOoWFsXNJV/KREXn0Qarg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDdPhYZ/l18WQ0YJEZg1r3Nzursgjvmt73KtCmIGrJtzk/xVdC
	xe1ivhHgjppbdZs0Sijmj0hsjqZxnfkyqLhL8fEWF7KKqJGK6NsGjERB
X-Gm-Gg: AZFdTZdwkxqBM2agoISOy/kjTrHp5EMrX4lmjueYQhTiz1udvb/uIClb2RdFUjlzkTH
	XokLuyzI1luRt2XE0H+Ajo1XFX1B50tlL9F9lVFXeigzzq82R/Vjsc0/Gnj+VNoDXubZiLkxjhX
	NDTFV1ffWOeUI6hmjO1Bbi4s2veFVlyTtJRJ+2sInlfA+Unh40G8kDsVY/RFhxxZ+APA72eYiKg
	A9d2C5NWIIGSjTRo6OGCk8575uZftXuzVrKLfGK54xCKEIjOigE/Sb6zRn4hDCgTnN4HGeJh6mM
	s/3VC28VK1hz49O/dB8XbFNIEbNXzf7+3pBXEBlaFRPTX7OecuDaw+DN/iS1fc9/2J5isMrMlqB
	Y+5i1J3cLPWFpEGevyx8GaxKCn0Ja40AGNSybh+5KWWA0E4ltoUgCUnqAicP4Y613HgHqgx1aVs
	PcfJ30LD8cVs5Yq+VrHCykozYJDbU2UWt9WtnDdzvSElJrXj+Y9uLsdvFN88Dd7AGtGAOANZWj4
	SKuFDAnCHtKYOa3oqCOZtNrsBEvGDWhBBLeHWU08yGvEPpH+VEBG/oZyIKvuwl1XMVa08tKG6h5
	ajSEtqQGMo8a3ydQMxcsVzsjshGpBkVecqfGyLKw6Po8pU+ohvwq0uS7s5vj+3t0OGlwRxtrcXG
	6Hv2ZCOZGwilu3jFBMLwo8QmO2kebwRGF5NsmgIaie+DxeDM+rwXj1bZd5OzcpEgSA4hNO9js
X-Received: by 2002:a05:600c:a00f:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdb25585a5mr98855735e9.20.1797804812031;
        Sun, 20 Dec 2026 14:13:32 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:31 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:16 +0100
Subject: [PATCH v3 6/9] drm/etnaviv: Don't change the clock of a suspended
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-6-87db5bb351af@igalia.com>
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
index 872e0cb61c9e..fb7013609ea0 100644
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
@@ -1720,11 +1723,11 @@ int etnaviv_gpu_wait_idle(struct etnaviv_gpu *gpu, unsigned int timeout_ms)
 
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
@@ -1788,7 +1791,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	if (!pm_runtime_suspended(gpu->dev))
+	/* a suspended or not yet reset GPU picks up freq_scale later */
+	if (gpu->state >= ETNA_GPU_STATE_RESET)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
@@ -1877,7 +1881,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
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
@@ -1893,6 +1901,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
+
+	mutex_unlock(&gpu->lock);
 }
 
 static const struct component_ops gpu_ops = {
@@ -2024,10 +2034,11 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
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

