Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716369;
	b=g+TpcEurm3PEN+HJ0CMtoVOFxh6A0bA+WXoDHT0FZTl1V75ypHwf+AxrsCECxxz5Xkxx
	 k7TMibktJmybXBS1dHP6z6l1NjbazIqKQLo+xC+xuQx6PP7kAJYJ7Mm5rIG+NsatLJhqo
	 FvFrS9KwZBtfoYqcWN2/AI9L6XYB+PPthfgNYaWJglC5gdxqx3W70KTXBd6lvtSoQegwX
	 4tlK6EPeggkPzKurMHI7cNXdpz6kXMg9TD6FM52auk2JiVKTP3V4FuuXJZDdK9y2ssKpz
	 2vLQHIT17XDnhBuvW6IDNINEPDsTGGGIkSfDiZoe00mT0F0Ide6Io51pz1Ki5GqoS/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
	b=fbpj2b0tYiEzVUdMM3EXWVpnON1bCDkYtg9PqkR4jd5zUowmHej2XXjBxrNH0sFQSkwr
	 EcQP+dWcqHxxdFBphdLdL/9oJp6I8PfM+qO57be9grSquKmNARpe96a2/baOvU0YR89TQ
	 57szCJP9hUh71ZUFJc/tOFYt0ZRkoujiqNTIG+jDkM9ld91qd8S7W85V/geVr6M5Wm4LQ
	 0DD9nZKTtTmGZChJPeKeKEyROiPig7hJ03pdwE6vokEuxiytq7OVaFa4KZwyOZPUuKYXO
	 ikvND6FJrTOWqTDQrkDHVlV+5PTs8+2on/FdndthJUhk3BZW/EcBb02Wfnh8ID1cszw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdCmYgQs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A7D606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A7D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdCmYgQs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso1438235e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716367; x=1798321167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
        b=zdCmYgQs992qMsnc4eREfWOuVtbCW6t2kVzaM/J6Rx1rgP0laOtvBn8nEM/t8pbBex
         gz2wIo8qQkcWkDKBWw8Y37nBtFU5vEVHpY5a9Y2vBrbSAjFJPmraIjwMDZKA0sxjX+MG
         51gOoJH1P5Jyy7lvk41UGN4NlBLPlhskvhvGkNIx5TkUjyH5p0oV2wJZk/IPuNR0+G6i
         uU3jLA4FBx1Z4Et2myrOBUxUe+U8BrTeKSgcn+gEUfIklRmUVKdDwfUqktB60Nl/aXPt
         ZDN8G3MUoWFwZ9Mzjc1vsLQ3zLVkxAYt9YOiB1nKZ7mbPfDuYeGbbxoWLXiDRrPbXoM+
         /sdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716367; x=1798321167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
        b=OkR9CXiMFgkoiIT6+pookLPCOZh2TXNe+BYUMfu5u7MxdY8Gyro08VcR4p1sEXPseJ
         4M0HBICB03xQctJBATSk9uvzh1hku2K9Ygl6QVplXioNup1JNj/zdY/zGpDHhIrUbljt
         IY1O9lB+rw9USOTlVLEcWwibrDjpjHHEcAuAfKXFfI7EWzC0RtPAv+G9AqXp5L/UN8MS
         4uACQGuiYxoCZo+30WLV/OXVX8hZFeEAsMMlYhnOUoSj5MjtQA1LeKP14y3xyP38RzFa
         kVOfAwG1rlyRbln3Hgxwo2TGyBOuyumb/af4CPxel5ViG2orFVgQadfAJWOxlc3kB26W
         S6ww==
X-Forwarded-Encrypted: i=1; AL+hErE9vZ+okePGw1icYECGl1xoFvW6B01OpnQCGzALCC0Z42iI0GRQvmLvFePsjKLK1MyJuji/r1xh3zU9M8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoj902G6+Agzq7le/aJQku9s2lmGnwaA6kqxzLqU8W+nNoON7k
	YAHAKdz0M202kyJvKzy4J2Jgr+ZaGKkt78BEemBZquXCrbgXM9f1wIBmplE973rl
X-Gm-Gg: AZFdTZfFmG65igyliHWHVjNtMhf+KOPAGs5E4kZjAUKYktZs8aGyod9D9IPDhDqXvXf
	aT5dgyijfOOGzrsHD+2iDIMWadNsFjzxQtsD8GOlRx04PgJx6akEjFadRVanAyc+/UppSr04eJQ
	f8b62mPivSthN+t6mZsjhb0x/Howb90097nOpjr2UcUmiVoq0UAxHsrXkyT/7CdKU01fA/ov1gQ
	QUszITYj77mDLVejv35mX+ztR0hTmcQ5+8DslZOLisLv4Z32Aa5GkoE70DvFMTVUluvew+asCAn
	ZzPvF6Nac9+IrE2oTXAOrcYCIUzquYVrJuEI2UaBcJATcJbMRpgL6XJydDmKgsQKYJLSnAijk6C
	7qYwkY+d+qt4TMxA92MUbKyLAVzykBqz5X+6MRGdSX28Vi/Cspm0y+FMv0AwPJ+tHpP0SHdFPM8
	s/xcvWK7E+yxjIlNe4QZLwg5oZvHEJDhCk30MleP/Tltv8q8+T5Pb03RPFDBUi3aEiZ88WuV39D
	yVDvB+ljtGsuUOFoK/usa5z5witGXvyr7bzNyUlQSJAC408ggpoQDyWnimiCarzrY7ADhINeqc6
	vvohpGPZYU0SmDCnygvKe3oSgUbjSxQWjYecR/Z6VYm4ryR94TfT1XszUN1LknYWH4RYRrIvTDA
	PGMMdELxq4F9RcT7rCB2wlF6nh5EwTnEdKVmZ+K1VC/ZjbGjzGD2w/4hRlORxq1KuT1KD8o2/
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr574995e9.11.1797716367398;
        Sat, 19 Dec 2026 13:39:27 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:25 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:13 +0100
Subject: [PATCH v2 2/7] drm/etnaviv: Register the cooling device last and
 unregister it first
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-2-3cbae1b35172@igalia.com>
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

etnaviv_gpu_bind(..) registers the cooling device before the workqueue,
the scheduler and the clocks are set up, and etnaviv_gpu_unbind(..)
unregisters it after they are gone. So a cooling request can come in
while the GPU is not set up yet or already torn down.

With CONFIG_PM the GPU is runtime suspended at these points and the
request only stores the new state. Without CONFIG_PM
pm_runtime_suspended(..) always returns false and the request accesses
a GPU whose clocks are off.

Register the cooling device as the last step of bind and unregister it
as the first step of unbind. A following patch makes cooling requests
wait for the queued jobs and needs this order too.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
Reviewed-by: Lucas Stach <l.stach@pengutronix.de>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 41 ++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 3a1a81fcf6d2..827673f8758d 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1800,19 +1800,9 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
 	int ret;
 
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
-		gpu->cooling = thermal_of_cooling_device_register(dev->of_node, 0,
-								  dev_name(dev),
-								  gpu, &cooling_ops);
-		if (IS_ERR(gpu->cooling))
-			return PTR_ERR(gpu->cooling);
-	}
-
 	gpu->wq = alloc_ordered_workqueue(dev_name(dev), 0);
-	if (!gpu->wq) {
-		ret = -ENOMEM;
-		goto out_thermal;
-	}
+	if (!gpu->wq)
+		return -ENOMEM;
 
 	ret = etnaviv_sched_init(gpu);
 	if (ret)
@@ -1832,20 +1822,31 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
 	init_waitqueue_head(&gpu->fence_event);
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
+		gpu->cooling = thermal_of_cooling_device_register(dev->of_node, 0,
+								  dev_name(dev),
+								  gpu, &cooling_ops);
+		if (IS_ERR(gpu->cooling)) {
+			ret = PTR_ERR(gpu->cooling);
+			goto out_clk;
+		}
+	}
+
 	priv->gpu[priv->num_gpus++] = gpu;
 
 	return 0;
 
+out_clk:
+	gpu->drm = NULL;
+	if (!IS_ENABLED(CONFIG_PM))
+		etnaviv_gpu_clk_disable(gpu);
+
 out_sched:
 	etnaviv_sched_fini(gpu);
 
 out_workqueue:
 	destroy_workqueue(gpu->wq);
 
-out_thermal:
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
-		thermal_cooling_device_unregister(gpu->cooling);
-
 	return ret;
 }
 
@@ -1856,6 +1857,10 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
+		thermal_cooling_device_unregister(gpu->cooling);
+	gpu->cooling = NULL;
+
 	destroy_workqueue(gpu->wq);
 
 	etnaviv_sched_fini(gpu);
@@ -1879,10 +1884,6 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
-
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
-		thermal_cooling_device_unregister(gpu->cooling);
-	gpu->cooling = NULL;
 }
 
 static const struct component_ops gpu_ops = {

-- 
2.56.1

