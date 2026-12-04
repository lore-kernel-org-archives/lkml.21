Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406035;
	b=m0Vk8g79upDWnkEwZuC+trhUBxkFQSYgKAfmuayi8VUU1n9j06undkmeCmlSq2tlNnYV
	 aeNa1kcSzU+Tk7uWm7D07ZT8RnkUQl9KJ9LD81VUFXySGEbVmQOSKsE25GidJJ1FWpHHJ
	 LO4363diddcj/0ufSLFDbhahVS0qF/k4fUDbVMRvtiF750rx/dWabbV1OoDOIbU1L2+OZ
	 fptsqxOQOJo7Xdm+mGXve4qf7/LZndONivhOJ7XLLfTrtr9fx3Yj21ug0PYdDKy4pmM+r
	 g+wrYPnSogbzfK3Jpu39mg/3TNDD0Mr5oWnd4kEEBuKWl+X1lT5oPEozdEIc2xN3tZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
	b=O7S+jsP8bpIpHoVzLTJVzKRTRgZb8iouhKjH/2SFiIAvRao7bbck8YRId1CFR51LzqM/
	 Vkjjw+fFNiJxDTnApoIdZ3/ELAjUqJKBqFS7QlMWNHaQYoiioQPN+F3zKBe4zdR/SauJF
	 b9znz7ygqzS24I4juUOuq0nW1hC8dISI+12P2gOlrtu7p7AtcnHEBJ7JfPIZUQrnzuHKJ
	 A8FYE2RnVqyQsuvg+uDW2bMD+vgVzt+W62cW8u4k1AAHon3alX0dPvudjo0D/9QYKDb02
	 yCg75q5y6TZnh/4sMDP3cBS/zKbvRmwf8nOq6QNfe+o9/Yz5FSV56O/E4/lNf3Z4ZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=aMnccbUB;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7150C606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7150C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=aMnccbUB
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so916304b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406035; x=1797010835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
        b=aMnccbUBu0skBu6CT8HIsgg5lMbgZUE9xDdfrhYEY0qj2QgoG98LYDndYtt9zwLd61
         klBx/qOQ00SPLCa0O+4zw3TfhwwKnPkJTvpFjVR9vuEccClw/r1Pe6PUyv8Dr7YCK1qu
         iXrt5ln4eafbxmEPddkLZJA6LUrU8JhnAkWXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406035; x=1797010835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpqdnSuB+znhrxcoUMf2zcADv34Ykf58TmOPlqIPuWk=;
        b=dhE8cWhVq8ZjChPSR6WNq/Zntjf0GzKs/jLponsP677har3dHr9+hvwa8IZb5zIYXp
         5qKACcxkTMxpyCHX7CSve5gC5Msabdv8Y9gtK+jnEvxi0Cg1xZHAYgl/nmFfUaxtmGfx
         vUG+At58p60XVqcr4Ua8pUjS0NVTzUY7i+8JtQaWXehSW6PJOlOp2j8xbG6hoXDE+d/8
         bPbdvxvmSOUa7v1i2M5JjKF83yhZL1+pxKqcJDJQjxifoWDVUea4wWePkk5GqeoUXi4h
         16g3pAGXSL7//6N5RCpzRGoTVRs5lG83t88IhIhCoj2z3klnJZFge1Fis6hu4FxBoRfs
         mUEA==
X-Forwarded-Encrypted: i=1; AL+hErFkZ4+F3Yy+2o4Bow7HfQl4MnvtCZ8V5MWDXpLOSUDxxAZZ2tMknpPXQy7nJ6iHK2GXm5kDUAHEmM+/h04=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y+pkbFav12E8ud81Nj7LwuaIiAd7ZKLx35TogtKsNzNaSipwP
	ceJossTdlWMOy2YhLZvKBo0hHqB4pzFGxm9BnDhn72/WYF8wg7JUqb9MFbxUPMwyPl5V6i1cwof
	hei2IwWA=
X-Gm-Gg: AZFdTZdia9cG761Ztwu4+YsZi7Uo0vg4kHo1TGXPqYc41cXv9vls9GJTjFT/B0+76zq
	sCvjciBpeZKj8H+MvwQgPqU+OgL2p3NTuASpZn1jnfcG5FlmN3miwehYVPBKHGNq+kDWJZnr0I1
	4ilK/83UwM5qyX1+tL7ARxodB8peDq9WdYufnQD435VJgMO5KOKTKgo6v45f0y01W3f+qsjug6F
	5K9Ix4vulykFk3NYxOK4vuycR+XWuU7dfTXYF62JCtztg3UAAeRViM3bknhi3VbnlUTszxlqF/Q
	AHuYw5kt6eY++O5M+WtuqxHTP29279QyCbyFhr/WQaGCPqSHQfbu8gagJ3Eg+xoShu7NICcbzBu
	dQC4JpLpfkZM+b4qAaIhK563cJNKQ/HHnx0v56K0c1tBWeNCBIq5GMWDzrvTsE/Z9gv8ebVLvdL
	w7Lf+djSVexYZAvFD94dXcmZFtxTrn+5LMy8aQ8jBkv1Q1NoGPoTCi865SMxFi44J/Tu2m+LY7H
	DdHKJMhw9rUzluWolw/ZX3voWkJLHinQQnuPaK7VSsPrXKE89d6Twfdj07ZMqp6CCD+gCwQ7PLa
	S9mbd0VcHp+C8SG/OJinjinAA4jvvR6sc7w+WbwTOf3N4hJE5h0yWxPOBSCpk6KKmlMVBo37UhR
	MmYRPQ/FL2MLc
X-Received: by 2002:a05:6a00:3020:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8de2da10397mr2765416b3a.43.1796406034737;
        Fri, 04 Dec 2026 09:40:34 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:34 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] accel/rocket: Wait for read fences in rocket_ioctl_prep_bo()
Date: Sat,  5 Dec 2026 02:40:09 +0900
Message-ID: <20261204174009.274509-4-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

DRM_IOCTL_ROCKET_PREP_BO begins CPU ownership of a BO and has no
read/write direction flag: userspace calls it before reading an output
buffer as well as before overwriting an input buffer for reuse.

Since commit 4d8cb7be620e ("accel/rocket: publish read fences for input
buffers"), in-flight jobs attach DMA_RESV_USAGE_READ fences to their
input BOs. Waiting only for DMA_RESV_USAGE_WRITE therefore returns
immediately while an NPU job is still reading the buffer.

Wait for DMA_RESV_USAGE_READ so PREP_BO waits for both write and read
fences before transferring ownership back to the CPU.

Fixes: 4d8cb7be620e ("accel/rocket: publish read fences for input buffers")
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 2fdf9cf6548b..586b7230872d 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -161,7 +161,7 @@ int rocket_ioctl_prep_bo(struct drm_device *dev, void *data, struct drm_file *fi
 	if (!gem_obj)
 		return -ENOENT;
 
-	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_WRITE, true, timeout);
+	ret = dma_resv_wait_timeout(gem_obj->resv, DMA_RESV_USAGE_READ, true, timeout);
 	if (!ret)
 		ret = timeout ? -ETIMEDOUT : -EBUSY;
 	else if (ret > 0)
-- 
2.53.0

