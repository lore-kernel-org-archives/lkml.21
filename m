Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804812;
	b=gGOe/C18dRgB4pCf+i5vQOUN0svExnfapTAlFLWLvO/y6flfF8dqa2RCJW8YM2drujuK
	 ZNnnDm40FnxhJm98dGnj0ELC1JEecvIX8Kq3d6nMad/GFcpAfA90sIAXwuiTqR/1692x8
	 Y/LhalbqBoong2qOq38c30PS4rIbkbkcVsW+pevtqkTAtmjHyxfxOjcBlEMJghpxKDc1n
	 lf7BwzhnkXN08O/0Jj9noerieptWnDSABAJ2nabe80Yl2LgivHlISTMXrW4rEHGiC30k8
	 gkwOmeUEneIYMuU3pHUUILbBlaKaw8Jg+WW4rJ/ug5BsWAVIaXdsXrIX5yMHZYW68cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zkl09ELECTQIoD8t2/5xIohYTGj7hlAMHkGsSr4p3zs=;
	b=kJCsrwNIluQ5P+H2Py9GVqgJLanc7zRaGcz5n+7SBnXllifdRWGIaz8jdLtWiwltQgbg
	 awiNf1xfjCOJHOYiIJ/kakdr+uXvkIA2KNxOpVK6t67+B5WkqjbHB6gzUIYLjA+o99W3X
	 ph/Rz9uQDOt4rJx5Rp/3xdMRgfWI4DwFJ0Q6VuXkVjFSKc0TWx1U6aFDhmGTE+MXh0xKg
	 m4CEYw9xNbtkGCvUpD4ZckB9pxpHndT8sBXjzK68owOYyt5k+JEOIOTk6wAP71vT3br12
	 ns1lIAHJZJ7D16fO2gGXtA7EvnGkagbpMWYQsC/8J25gxDhVmSUpRQ95lvBXEPGubNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXy9aDhF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A2B606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A2B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXy9aDhF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36165515e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804811; x=1798409611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zkl09ELECTQIoD8t2/5xIohYTGj7hlAMHkGsSr4p3zs=;
        b=cXy9aDhFEvONXKRh7htpHAW/r+2jYkJQ9mCCgXTyaxQ2FC0GsJyITJWVto/v+/wcZG
         E1WEJHldhXZNlEZoqWMWejefKtedCYLVCXcBGyfCTyrjyaakC6o62Y+Jugi7teFn4r6s
         9kf+4rr6Hx0YKYP5rGALcsloUe4Y/9m63VcnSyky8ugbSsAHCSwBgdhOviooJ+SQG23a
         04s/GdsSkCYRMV+3UYAgHUiwsZupbymSmTfA6VFC7LkuFsbNRW2YCD7/wHCDo9/F3Bv4
         ys64V06C/EjiS11MxxqMmP2+2LWN30J0u0rEz5KjSdf9TpgdN4+M2AYa0Ilsmi50W9eb
         HW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804811; x=1798409611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zkl09ELECTQIoD8t2/5xIohYTGj7hlAMHkGsSr4p3zs=;
        b=m0olGY+4XoY+/cMU59ZvE2OfNfp8lsRGzwyrsXqKtiXi8aJH/vZt9TJCSjxWguPHjp
         sKI+9wbVRJxveKjIu0dMcl0R1cLuODkFdsmZ/Ucc+vR5Ia6tALL6p2C4e3yWkG5ZpCZl
         HQxg/mrTYXhJA3ImJT3Iwy7fj/ujFsiKQalx1nooGJsk6srGo8DAUh/pRP5pNzayje3U
         nwb3e/K+U4kdb9DRM1uuT/SyBwmTkwrkgmFymcxNiaUmf0sDZutAH86k8kKtCjrmfP/b
         /J91niUNyW0MGn1J8mnWOWIyMC5vx1xvBwsrOxDp+AAXG+91UO6U+mACEOQXrgG1BP09
         6/RA==
X-Forwarded-Encrypted: i=1; AL+hErH+x+l6C+jlYlXJCugAVicbeXQB1AmbBRdM0tavlRwRN2GH+o+Ux5YPOtu+KwZ7XngA0qJDzBvmRoMBVpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHojWrDeFw7a0O+JnjK5OzsTWLqKTebnTPevm0tBNc+TOHXeFIR
	WS85aVaG2sPxZQ/sYm4HDs3xLal5SF9LeN5mY0+ofQ0gtPGmALw3LQq3
X-Gm-Gg: AZFdTZcioKOSLewPMliexocNOFD6naOv7XMhGeJm06b1awr0IVM2f564UoToMNllcyP
	7/5ls57DAStnhU+EbfzwbaeYxrDByltKKPAFlWebVpoDyLoN1hhHMdwSL5UG0DUqgmY8IX2uFgo
	SQRKPV5Wgwn2ufi7QomSiMLFt4uoNnsGdon15wjk2MET31XejoTYcw7jBOJ+Swfx9PeHVwccb6k
	tyHC/Q1kKaGi1610bQAWGSxIvd0NusTdK9due4G43eTxm3u/tS/EoBPnpSdrt56Mxy1L5tFXFg4
	W3B84XJF1uj+y1GhVejIQJSJxdDobEnX159kc8RM0qBr5NBocw3SqFe7B/zdoMhnmXz7jsblE6H
	TC0hCugJyvv1S0jD7pqxy9QYvQQuLgkiICYrepzjSgtiS/BAE/hYjt3/J0GEpansyBeWyMqM6yM
	2HJAe4OYZn/4XhHPOtid3+8IX/HYbqF4MwrA/IANzNej3iwsXh7wacKmNb8EM/NQExqcrw+EX13
	1k6f9k/1h9f2mOhH5XKZn6wbP3yO4htl6A2LTodNLgHI4mmIhSReEGBAEwgbyTmCE0b8J/UIQBb
	olqKYb91+sKsapcDSMrUvYaaRGEGDSh9OpDTjyquecuOznTyCmNttcIYwbwI/rLNcrvHAB0+p5Y
	INDuDfUlYJHYz8vLZIvc9GXeb682Sajv2DqH0ZxlsOx5Vt8bmGr1lQvFdT9kthbkUzVAloQ2J
X-Received: by 2002:a05:600c:871a:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdb256b385mr84621095e9.6.1797804810578;
        Sun, 20 Dec 2026 14:13:30 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:29 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:15 +0100
Subject: [PATCH v3 5/9] drm/etnaviv: Skip cooling requests that keep the
 clock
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-5-87db5bb351af@igalia.com>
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

The thermal core does not compare a new cooling state with the current
one. The fair_share governor sets the state on every zone update, and
the step_wise and bang_bang governors and sysfs can repeat a state as
well. Return early in this case instead of programming the same clock
again.

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
Reviewed-by: Lucas Stach <l.stach@pengutronix.de>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 693261c947fe..872e0cb61c9e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1782,6 +1782,11 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	struct etnaviv_gpu *gpu = cdev->devdata;
 
 	mutex_lock(&gpu->lock);
+	if (state == gpu->freq_scale) {
+		mutex_unlock(&gpu->lock);
+		return 0;
+	}
+
 	gpu->freq_scale = state;
 	if (!pm_runtime_suspended(gpu->dev))
 		etnaviv_gpu_update_clock(gpu);

-- 
2.56.1

