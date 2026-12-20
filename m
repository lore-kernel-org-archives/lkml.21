Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804803;
	b=Z8ElFH9ozISr6LqAXGhqQjqchlaXZ8t2i5EvIZrC3RxMu4dMfIezpXud9pkPSkAZIor3
	 MTdPYZxpvEk3cJa2pDSfm1DorJU1YKgwvBBfSmWCRRR0NbdbsYCNvIZXLyfCjBwjLSIMh
	 3kaiTPB9nM5rM1h1ezeLF8F/U6Uflp6ym3VKw1NiUCC6KTjrY6fSKr3mXPGorgUvyhyNo
	 KNTzKSLTIw1Uw12hscKIc9UWGIIikSU4rHH0jqZB/VDeHXvDqPwj6RTxtDXUugsewPbGW
	 lunePxdPgRqwV+/5RWsiP62Ih8UcbIXyvDjBBgHC/dZd1JRWC4I3L+s+x2L+bMEZxLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
	b=Zimb+sUuv8k72Blx9WE0gBqLm6NDWM5o1OESdMZU7fvVjuIx/yMfdACKlk+SdvlP3L9u
	 Ul8NHpzYY+Dv7hnJstn42lEvtFq/+9jwwuJHvk3nEGPKre5hQKEy4AwcnzDHP0M+Qtwb7
	 i8FSHifvlOhAC2uGnhw0eesDiYeeTgC1zpn91PJSdLKxxvlIgKdq+ij+8qOjMdNbrFmTa
	 7r51ND9AclWz1bwFzDyqs8vI0ZZdtgxLd3eDFTUfRCMA9z+rk6PJg5iIzQ6s7NuKXvbF+
	 /LFRPemYhhNOfSXHQE62vp5wGK3agOuBzVlBz84Q5m/F17KR8HAX6YW/Pq02q5Wi9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wr4BhtZ4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56406606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56406606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wr4BhtZ4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a6745so500831f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804802; x=1798409602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
        b=Wr4BhtZ4DcV8IhIlNSmA8jdGlDaVg2r7PLuXxzFAKzMPFFdgJpNHYEWTD/BF8begtj
         KDeG121vzW1CyoqP2Y1TCyGUCLW0s1SZghteejsuy+dv0HDc/12gLZLZ9r1mt38bVQI7
         V31quaztcSK/NE8H2tX0sEwOtULR4C5JJTvT02fn4OlaM5hiH78bzOkGOcEdA17kx9lb
         Zj5eRoylMCY1e+BHS5B5iqc8YY3a9WYEKGkp+UjNMsZAU1hBRBkZS5Iz8vQBFAjyorWH
         iZ/0BlDbrHcvUlyII8e5kmIaftCaDcJzepC1idH3gzKEnpFBEnd0SEe4i7rlog9I6cy9
         th/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804802; x=1798409602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
        b=OydrIqiAogsJ4HSRZ9DSZf6exbzE7nUS3gwXIX84rfnScYUZ2TOo+z6RTRsQaVlURG
         GLNe/7AY21/3hGKsvd7qVaBE9FCw5lsEwNZeRco7wX+eeDdbG66yWd42MllfEvF+S8/y
         +IoAJj/iFIP+Nfkj3vNH59YnAoeDoZ1UaMCcrfMyCevT7y+7844Ub98HXuFaZdQ+NMZW
         dp/jdut0FhJ0l4wMGWRd61xTK8f+WepFOMb/sa0ZHD7fcPFfZK0w5eyURN/Srfz8kyDN
         eiqRJkB18UP1ntnHbUZZaR5j9jG3aeek1d8lqm9FkLsLHfqdylP5LjN0Grlgk7Fs555c
         ejnQ==
X-Forwarded-Encrypted: i=1; AL+hErGxPbT7Z1P24L4I7tIwGhdrOjqs2uxvQCKBlp2cEfy06//LCZs6lpKwE7/BkiLqirN6/SK/FoL4ZhRSyoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuYInlsdGSzU7wlwksQMveOnTbaWYWb2AX9azaK/OxaCLBMV4G
	qZ8o3wdBMyB8jpmi67GwCPX6Qwz9eRCfDF+Ev4kptZpzHW+z99A9dLpq
X-Gm-Gg: AZFdTZe/zMSVEu4uvGG80BPr/ZOuegrQmG8M5lqnljR4qDRIYK/xyK4oI3NnjYvHJNm
	pnaZoJLCVOyb5USr2jIza1fnT1D3HGxJA8jBOd+DgdUqXDloJNZvZxS+y83whUGacDqAESadttv
	RE4wpu5wYhSI5orXJLMCliWTYVyapo+86n1EdReTiASnVO1FGanavMqT3sfijF7+1LsO5qPAHD3
	HlZnf4/Pnmq5umsjWEc3jd3PAudD5EHAN6hFx/5NjjsyRLMAoDvJgcE1VjlhuyOU5xKlotNYV4J
	mmi89L02cjAnEQZ/kyYCw4Yl8+baNSlj4GrkDpd5rv+k60QeOXvqI4acREJ08zgOHbIjzfXMDBR
	SNo+fSIkW+EzRb3JjUXCyhUM6f+lc/cXSVWMtNy3X1lLTPXLVafb1yhwiDJ1IQV2XGMbze3Lf2e
	8fMqvAKgGrrGFrpVW0XkET63d7DcugYUYMSX/4OWnKnfpF9UcWeUT/cZstFdNj7TbAUneLEHllG
	dTdkHEzDW+jvoqge6me/zqXyaBOD3JbjA1bd5+01wYif3Y4/1Go4K4eQl+WquVjEmg4P+MV3eZG
	ifKJK5IphDE83gWoNVpfLvf3SrTLHzOveRtiYOtJLB/wTHvAG5D/yO6YsMnmxUgPj6VXd+mU+Li
	hj+gcwVmenbVIT+fkikbeVibLSKFBZuIqk5Jea10QE3d4d/oP9BJI7AKQ2b+txEJftATJMh81
X-Received: by 2002:a05:6000:2410:b0:4ec:a2b6:3615 with SMTP id ffacd0b85a97d-4eee2a44ae9mr7783999f8f.54.1797804801561;
        Sun, 20 Dec 2026 14:13:21 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:20 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:12 +0100
Subject: [PATCH v3 2/9] drm/etnaviv: Stop the IRQ handler and the sync
 point worker for hang recovery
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-2-87db5bb351af@igalia.com>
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

Hang recovery frees all events, but the IRQ handler or a queued sync
point worker can free the same events. The worker also restarts the FE
of the reset GPU. Disable the IRQ and flush the worker first.

Fixes: a8c21a5451d8 ("drm/etnaviv: add initial etnaviv DRM driver")
Fixes: 357713ce9bc8 ("drm/etnaviv: add 'sync point' support")
Cc: stable@vger.kernel.org
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 5ddc8175dcd5..af0db49d351e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1516,6 +1516,10 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 	if (pm_runtime_get_sync(gpu->dev) < 0)
 		goto pm_put;
 
+	/* the IRQ handler and a sync point free events, finish them first */
+	disable_irq(gpu->irq);
+	flush_work(&gpu->sync_point_work);
+
 	mutex_lock(&gpu->lock);
 
 	etnaviv_hw_reset(gpu);
@@ -1529,6 +1533,7 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 	etnaviv_gpu_hw_init(gpu);
 
 	mutex_unlock(&gpu->lock);
+	enable_irq(gpu->irq);
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);

-- 
2.56.1

