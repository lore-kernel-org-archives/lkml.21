Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804807;
	b=hRtzTNc3jlMY4/2kyivUI5JIlWvlF4s9HIZTNgRzneJHbSrK7jvJs/MCYd5O365MtL2p
	 LIRGxLLeCzyT7f58U4FvZTuLQBsTm0i2zeFD8vS5vhQ99evPgxSgreW8fLG7I0yTQMr5d
	 c8QB7pyCd/DCNILMv5OMOcuveSoAVWUoj7Yo0IssS2lXN4xFOC8zgTLlQa3SvVWguEKWy
	 jJufR1y+En0Ep1y85vaaww1HxVz1ZSyrlz4fDM7bDWIrnY4/bTIFP9tRYKaMJhV4JMR+X
	 kL+Qd8YPp1nMzuX+BldGAwGKaNZv8IwFpQCoB9bJrSqUn5QAjGDY2Rb5lV8jjQe/TkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
	b=xI/BYDaH/MbuAb9NHUqOqy8YIA32K7XLDDZHjstuBbkfA8Prvpvho6OgL40JiUVAXAuF
	 GAo+y9GbZtJlncwm4brKnoRR0VvH9sVnbS5L+VubdJThdk2+mmhBcaEK9jG30MPDtMhAE
	 MY4hVww1Rs/yDNCbZaFmIE4G80Nozg3mrTffoTk3luY0x2B7M7i2ctvOimc7LdEm4EUqZ
	 UUkJdQgXLLF8Wd/DshkpPU1avdCArdS/vXlowIYHRVheGrEQxrqf+wSuG7JhDYMfNKcMr
	 KuYucZwFyNleLLXk+2doTInOlqIkriPZHGz4Eqa/Y4y/LflpCe43lze62dGXgThX5BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy4Nv8cY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9538C606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9538C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy4Nv8cY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3071214f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804805; x=1798409605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
        b=dy4Nv8cYP4Wc1bZEytaLNfld1qoGJl/AKexSYYebMDHx1RgK4U+LYsgDqzZj9Xka9E
         k25tK+bKQ1xU8haW7IMMigTMCvtDUo9fwpefXjDIshxLbepvyOamPjWuVhJGN/bNBaTo
         QXMB+PIPxY3k51SCZ2QX35DoeA6xXMzJAc7XD9RBtVbfj700Uvl9Mml833+o9otHXlvU
         +a2qo35bhp0vB3kWCaWnTnqaHkAh5LwZNBGrGUPrRmx3XEK0hG+mLK6PORAjTDTpe3Cv
         q/mnkSOfNSl9kWONvGpeuvqw/xSF452BwPJACnUrlAfJOniqlJxrRwrUBkniNY8bbviI
         qCaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804805; x=1798409605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
        b=LHtmoB7l0/z71IXB46JEo/yM3V5+VieQ5AOKXpsTqtw5S6jR7/d1qfMk+x99GQ5QLH
         gvEq786otXPwP9H/jjdsJZTAdKetQsKhMSGSegCENwo84gHSPb4veBIPhaCDq4LEd8Op
         +in9v2CX2XORr5yqAl3ftnP4ggc8iN0HJCnOoLWa74VicqIgXC/DoFSVrmB58q4lAph0
         XiLj84YJ/ZYaTn+X4gAV4oGLFlklZ+35mXLSaEzTpTNWq1CwQV0iYBkQlPntROnDtobX
         QXjnUPrkdZrBXmzWMCO7DzVjVSDSZwP+kiX8+/rjcLV5wrrkPEfRh7rMbIr1DfK8tTz6
         hEKQ==
X-Forwarded-Encrypted: i=1; AL+hErEKseezD702Tr8vP4dqjj016PPp8+lJI1aV/eEarint0aopu/t5cjLItuHvH4pXYXkd2omIsIlhEc25FPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI0RciHAF8bcIvrY0eg2IAvu5P7Xv0vCeO2EXtnEv7JYbK15MN
	ljQ5RKpeGNXC6fRoyKfF6ppHwovxDWwuvWo1IyCh66S5RHlPfUVoAtoT
X-Gm-Gg: AZFdTZdlYWhoYHJug+77s0yC7BBme+AgETtGNk5mFFDiYCx0tHeYtxsEg9yv9w4XWUq
	mYhKGtJ7q9kDv8q0bZvnVssP7JpUaYRDW4KiQ9VfxrxspI5FoH4zFCyC/elwOUSCrgTmM7RpNTu
	TinQ0nPGlu5IOFktWgfUiKFbGy8CSoiJVOFruohkUy1pXlj8ftSQ92QUZ5J0Dkg94MNcK9JJsE1
	dgDHwpCuDBBF+TUJNXfWfQHjTFVBnXuIcU1im51zVfHL4Gwt+XkHD/c6hJWScRp8GnZCjSUwUAr
	Nbocm4xOWBpTExDSW9A/zQmFYLY0QTZbOK8wOUWdYuOCEoyTtA2SdjuODUYMk/x50OB/3Tnw9b2
	7OwfjsGOghRmY0dqwRyOZODM8x63RTbNaf0h3CRdxN9xTzb+sXHhxxq9scOrwLiruIJkmQfQvZh
	d1qC8fYOgr0dsXlxpkpYp1cszGfYfBeVnNvogre/CmLdHkRJHaJIDZgazp3Xd3YBoZbelviq71S
	ajs3ksX5p4IMwPeWMQCyMznjF1N26s00GCwvTRIKy+u4Y7EQ+jwQ0HV44vCkZJ9UFViq9pVU7W7
	ht8ftoyyQrzBurZGMP6bPEfz2rk9ksKybqOQ42GFE0fRyLfoHdOBgzQhvJV+O/mMoHUV1ESTNzl
	aCGW8WuLs8KMLV5bO/N2eeHlywDXEbq8zQPqmkcltfiv2XIg4VV8rj+borNUZOHvGYNw9j2AY
X-Received: by 2002:a05:6000:2405:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4eee1cc0b4fmr9184645f8f.30.1797804804945;
        Sun, 20 Dec 2026 14:13:24 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:23 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:13 +0100
Subject: [PATCH v3 3/9] drm/etnaviv: Don't set up a GPU on resume that is
 not initialized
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-3-87db5bb351af@igalia.com>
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

etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
which is ignored on purpose. The device stays bound and is runtime
suspended and resumed later.

etnaviv_gpu_rpm_suspend(..) sets the state to identified without
looking at the old state. So the next resume programs the clock and
runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
unbound GPU keeps the identified state as well, so the next bind sets
it up before it is reset.

Go back to the unknown state when etnaviv_gpu_init(..) fails and in
etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).

Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
bind after the first.

Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index af0db49d351e..a5ad7a13cddc 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 	return 0;
 
 fail:
+	/* the init failed, treat the GPU as in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1870,6 +1872,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	/* an unbound GPU is in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -2015,7 +2020,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 
 	etnaviv_gpu_hw_suspend(gpu);
 
-	gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
+		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

