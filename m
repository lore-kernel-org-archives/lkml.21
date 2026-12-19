Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716370;
	b=Mjlk0QUPxyS/BG4iRsb8nlA1Ju0IA5LRxxt7b4pA8KEHAQIdmJDJWoXo/BTHFOFtfEZz
	 nKd0IEXyzgEPwWpH9i5Nww4Q52xgeCxRD3cCuxvUYB3EKHO3clfGrN1QTQvkdAeJWpSow
	 Q7s/uAUV0LUJ9BNaSKSW7s9LqgidespiyVkCaF8iN+alxhgzhi7gKHzbyGymj7WxVOhKr
	 KVXVfRjFZ6HBB+sv+/P7JiIwHs6bJy3ISWtkkSphdspPDbOwVSNDkDDxZl/eu4Z5QTOX5
	 aNIaaAuDZbdu8p9WGgRjh6Fxc8Pslt5Hc0pR3lojou5x352efgXrx/AFzQq6NftA8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HwVMy+BC9A0ziU7H2QL582hTppbebl/gC9eYAZXBX8U=;
	b=hatajXzLFNOlZDE04YNE22Zi0Y0K7rAYLmjtj0/UzH7I4FgdbED8R8rLsD4akhOFrGqZ
	 BDc8jayVyAFbqPy6AtPIiBrDdE7xJLfWC5lYpKfYn0Sd81BJfo8ILBeG89w/i6NnXASyg
	 r65FnmzslcUQDSa1/3TT2hdd5UDs70G71LFT3yARQSF4aRwYngDBCDyHuFuCtZjdjwUQH
	 zCew/Uwb2n59Q5CAmkIGeH5io9O89t1wrQVJF42/4f6coIh52CJWhZYqV+8hPI2uxP+CK
	 uMU9lfdYfSnzwR9gyRvIPohrZ2g0biVtWHN2bNh3zXqxS36+HjNwndrMq/Ye3JPs4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBdu7AiS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D3E606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D3E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBdu7AiS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so24504285e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716369; x=1798321169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwVMy+BC9A0ziU7H2QL582hTppbebl/gC9eYAZXBX8U=;
        b=YBdu7AiSi4qIKccUeN5i68aAS4CNrOkoy5ngGC2zrJ4eCoyM2thri6Xn3FLNs8YAiO
         gsK618jSD+tgPMrsmepwKRN7/7nRHEOQvNuBqJv3QFFSAMMAIgEeTp79JXkwsOe6yB6c
         L/gwAftrKjQdpdjQ2nr3szalislf8ItH2s9PBS7iTxyZGEamfJ2T6C+qQB1ltTagf60T
         v9iH05Qj9/839/5chUnmy+TW197RK3JYbBApCVN2Qdy9+7VkjJPsDcGZ7I5rdoGPXFDo
         oKjUKF/Bhhk7h6xZ4Y9url/gOR4d0Y1SRG8fmBl0S89MxKrP4ISsrXsY0BHxn18xhv1T
         Apiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716369; x=1798321169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwVMy+BC9A0ziU7H2QL582hTppbebl/gC9eYAZXBX8U=;
        b=2frNv45luY2wMmwwfiLHhlr4SS577qMdDQMi08VseN26F3fUpiWqQHQpSzy+Cl/DTY
         IqcGOOlcKSK3XI6dp/kQqHDiz+59vuG731ToQAUoI9ArwPMcOMqzOccgHLim1lQJHm8c
         iM6lbkFY0pJJrbOXuXuMWXiKEditOHhMBLk8GRauu9AVXy2d4C7Hk5towJ7ZTtCv1V1+
         A7CYa5kvam6lQSLf52ZlDvziwhhZkAP4Kgnyp//+8nCv5N1rEov3YDmCuTF7/jd2vbrd
         IXoXakPVc5Eqq3Ipok2y5Ls722wdJtrvN4NMYF+Bt9FSxsWbQDP8xHJ7lP6N4KUthwRt
         RcNA==
X-Forwarded-Encrypted: i=1; AL+hErEY7y1iQsLzBgl0EdPUdRp02377lG+ISltEr2fi8JLBrfIPEZ5xnNPeRgOal22m0rFVmiXpPNo2PUAcaGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYm/D1hEWMv+vXDP1a3MOqhDY+v5jsF1g2K8aII72oqjYUryhy
	O0gmkM2T35BXRmVUyIGRntnpvWlWjByKKZkL2EczVIQKpegzkUVPuX6ewQUFOQku
X-Gm-Gg: AZFdTZfp6jSgTKPgEAr4hkI306MX3BhpqwK/Puglu57OXOVtq82waIgXZEHeePDhUpA
	ByAmPEC4vqm7nj8a2hYoiRoNIgHFY24FIgCZIf3ODcCIBhKpd6rYSgwh0ixM2fNEf7gQbDy1j0I
	NTkV377bnSkXUwLJ+b4t9hc/wN385CHZlm+XTeRMHpIKx7EeXIJsNwqdombawAJvN5LAe3hzVHO
	v3NBvNqU21N/iYbobR+4j448Df/KBkuKx74E/UMgR64k+ZwygCaVFrvVU158FL25dRMwKPDjdNG
	PsOnhMuiYCTwC5uEQIDCirzXtIPepPE1BBCO//YaK3WLgc+u9shWv98sMp/qfv+u/sNJ/DsROva
	2yw9NNMtmSP6FIX5LxP7buH3grxUjYoMBuKuZft7hSUQMfwBHzWp2A70dLNb1mkBgBh2D/uCZNf
	g9xa3Wqo1GtXMkfdzLJDaouQW/bWlvRt7qEK1s61EOaHUvdwihQGdSjrxLF7B1G3mUIjOFesa5P
	PhfVVNlxey1fhZe1EwVeOZe0y/wBwo4u5ghoM+8WLBfhMlm9tobAzKtKzmp4tqeDemgjH7AVbBr
	fl1W71xtgc8Em7YZvtT3igELCiMXpDAAo9DLn4f/NNBrUOCPMOlj79rdqMvVFdi0OzjUGcE+Qon
	U5gMfpcQNONkoVRIkmfOrp6fyaHB2h+A349yR4YWD4xJ1/iRve5nIYsWrikmW02uhamUV2sfC
X-Received: by 2002:a05:600c:3e1b:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdb9c9092dmr4910335e9.33.1797716368842;
        Sat, 19 Dec 2026 13:39:28 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:28 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:14 +0100
Subject: [PATCH v2 3/7] drm/etnaviv: Skip cooling requests that keep the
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-3-3cbae1b35172@igalia.com>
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
index 827673f8758d..3e35516c870e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1778,6 +1778,11 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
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

