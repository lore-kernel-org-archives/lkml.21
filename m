Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455586;
	b=NCyOe54tj/K4NjpEZWkUuDxrvQglu157wlsWgKItO42kF3K0R8e5vO3LYC4OUEU/hkWv
	 Raq5hmOamuje7fepQKw+j1NPAJtIHOiPPo+1Vdle+nnjPivoQnkwLRHIAQy8Y6Hxa/MjC
	 5ii/ep5GkQ6CPM4Iuaq2VMMtg9b8HxjwSJ6ek/wGCgjcmdx50GmwA7KTMbENkmuTDVwll
	 eF3I5Mm/VD6N1aPNpRpbtW03KXqr9Pz1iNkrHHrwu/Jnyn601HuiKHsIFcXXHC5FuLGHu
	 RhitHdaBGe31WnVIvYDutvFN+zCDGiEtHKPHeInUAo5hZtLzmLj424pkY6hZZ0gJeLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=kPJ7w9zZalQQFfu975X/DRdK0EEFdfYm0fkOEDK9JLU=;
	b=LhSH+Veotcspvc0qMMTebydXJm2YO4X+hwzb6eNVaMaXCWyLtIBYJTqVLopEfDPorPay
	 X3P+moBF3B/OTfXRZY1glYajEItffqD72MmikyqlTdj48vOlCxiFIsURRUhZPZM6H5mqt
	 aK8r1XW1tCGam8UjMewpYWv+9FCXW6946x6+68dGnUtGcN+JIX8KWs0kd5t6pb17qheLl
	 rC43dnGo5ddiYDo6H+NB7dy6K1B2NA16UdjdCYPc0IFpJ/NgJvXy/+kpuh47c/PmqoE8Z
	 +/lPkBZzd8gxtWESQHfQYoJ0+FmRFHuBEjqJjtI/E5mQcbXF5Da35Ks9zGLPP0Qz5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUdV7kpr;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B61606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUdV7kpr
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94aa672cfc3so1884185a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455584; x=1798060384; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kPJ7w9zZalQQFfu975X/DRdK0EEFdfYm0fkOEDK9JLU=;
        b=sUdV7kprxlBN8Cb6lJ1bUXB9GDe5Kqsy80wrpsBc0pG35HCcPqrJ45/vTBb+BKlFHk
         p2ZV0ABKHipYdVm+rY62++vKfidTM2MVsc1bGwp2e5bheXQrb8MJFyTVGIXWmGsOu0s6
         W5q8xJKOcahayG4aWFJEs6MP0Kbgdkh0JXodvZ51O5L6YY99t7MCiCdsa1Us8e4l++XQ
         4/Tfcgtvymypz8jPku5r7P6+vM0wpgVrtcg7zmv7ZuLaV9pdi97riyRRo2KCDTSsPSV4
         k1Nl3NECD5iEyPz8gH4H2Yn6Yn61kzatKOq7osneyVUS3Wdl7top2QUhH0dQfJ8BGYGJ
         Dc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455584; x=1798060384;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kPJ7w9zZalQQFfu975X/DRdK0EEFdfYm0fkOEDK9JLU=;
        b=wrZqH8JlFzhZcBSCcVGcjIq135uYV8lvvtMmRJKHCTyDiYwdOyPYBasubb70dvMWOj
         EdK8A9xMB+xVtjYZUnrN0FP2KsKD6OpTlaw/BgARbPQy4aj0e65HhuRXAVpPC8zJgts8
         3E8UtRIYpbXZbjoN1IWIdujWhPwlMvLJZs6f/r+X1CqGs+FevboAsar/bddG7aaqWKiI
         UgsVVVwa76LL3pkgGL5h/G3UDNBg4iLFq3Ywd8Ofx6LQKheSUbY9OEKq6HhE8aqCO8Cn
         k5M9XWxLl1/RbLCBmmFmlK+y3KGwss8/a4OAgpgbAXdnotZv0h5hBoWqPmnLRhQ+KTJn
         tZfQ==
X-Forwarded-Encrypted: i=1; AL+hErF4YSMQKoRFDVF2sGcuoONa4t7qPYPV/+MzdkM6KngrsosKvbW0YeWGukXih4H2E7crV30za7LpnY1WzuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCHXIPzZbMUrSnhuOBWUgvqeIsg2T9+PNpkXNGgWwRGh+aEDcr
	cESN9yVeAWsmkj2SORc392RR6QPjGjU74MaVmA8tZk5VHA01dMzB0sqy
X-Gm-Gg: AZFdTZdOa9Q+HOQFSdYBVuYnb8f37oVOTVRGl8j8Q6LwBWivhz/SnTZIog25kIjAM+/
	PyOwE8o1UBZezfYGYCiUuIQ8LYBPp9hwTev9m0iFylICIIuuW5+bpNRQ6OQjIFPlOWk4/SAA3Tq
	sGH0XGXUPUoiNnRPYZKtriI03UqVcy2zV1/ZHFlbjyYgtV2+5/YnD8ms2tB992Cxpm9ajp9kkMM
	Snr+JRV16QcKsZtYcvlXio1YAyNCs26L9+U1hi1byiCoj8IAFHlH1poapwEKMAoT83c10JpFubS
	J96BRu+h40EFmRBJURG27Kk4EOQtfmgwa4+Td8aFAUef0s7w3WV+azorO0dUce2PT+Ty0ALBxEH
	LOBNdlvvgOPGUhGYKCee/bw6nQSCL6Ypvwgw3q1hXi43SGKPGqHB26LQXyDe/O0gpa8VrY+oZF1
	T8R/x+AigkhntEooLaNw4K6+mJyx9gdxn6eJ8W94treOEzuNZ4rq81Qefe0j9w408SlxAP5d9T4
	WY4QccQDxGEoO+x95yKiMsIaYhoITscLa/2R3FE/3/OBjZdTUkvQY8PSjTOAjtyRMyG4zyev1kt
	Hett6vIlU5nBeinuzBxtC8QZmsY7dDgjf95jjj65X5NXwF81ps3oDe/QBlVDUwPbCdkl3i3rAJC
	ycOb4DSQf+oA=
X-Received: by 2002:a05:620a:6797:b0:94e:55f:763e with SMTP id af79cd13be357-94e055f809emr366112585a.5.1797455584356;
        Wed, 16 Dec 2026 13:13:04 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:13:03 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH v3 0/2] drm/msm: Fix MSM_PARAM_GMEM_BASE
Date: Wed, 16 Dec 2026 16:11:45 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NwQ6CMBAFf4X07Jp2wRI8+R/GQ1sWqLFiWmwwh
 H+3xYs3PU7y3szCAnlLgR2LhXmKNtjxnqDcFcwM6t4T2DYxQ45SoJCgK3DBQe/IgVaBQNXzDA0
 vBdfVQQkyLH0fnjo7b97z5cPhqa9kpizLi8GGafSvLRxF3v1qRAEcjNZKy5p3shGn3il725vRs
 dyI+JcFkwWJ102LukZZfVvWdX0DEwkn2BIBAAA=
X-Change-ID: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=3814;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=EnYH6iDRy1mywz7J7xd6RZnIBZGQUFysSFfskEEPtkg=;
 b=Vq2qwI7yeR1PiatV6HfRyZN15atdIpv3IQ+k35wCT+v9ieSseYjtJlaT5vR26yn8GzTzCZltM
 j1WocWo8m3lBHRSbqFyfh1rj1wygZnqozUqnCW3QMHwWlZLYPgg8OJZ
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

All modern Adreno GPUs have a "GMEM aperture" in UCHE. This is a
programmable region in UCHE where accesses are redirected to GMEM. The
kernel programs a base address for the aperture (the "GMEM base") and
communicates this to userspace via MSM_PARAM_GMEM_BASE.

Currently, we only use the GMEM aperture to read the contents of
attachments in GMEM as a texture (i.e. framebuffer fetch in GL or input
attachments in Vulkan). This uses a special tiling in the texture
descriptor, and it turns out that all the way since A650, this tiling
makes the HW bypass the GMEM aperture, and the base address of the
texture is reinterpreted as an offset in GMEM. We assumed this was only
true on A8xx when bringing up A8xx, but actually this has been broken
all the way since A650, and Mesa has been adding the GMEM base where it
shouldn't on A650 through A7xx. On A650 (A6xx "gen 3") through A730
(A7xx "gen 1"), the GMEM aperture disappeared, but it was added back on
A740, for use with "generic" loads/stores not through a texture, with a
base of 16MB. However, we forgot to change the value returned by
MSM_PARAM_GMEM_BASE and the kernel kept returning 0 even when the GMEM
base wasn't actually 0. On A702 we had the opposite problem, where we
returned a GMEM base of 1MB even when the UCHE aperture doesn't exist,
making Mesa add an offset of 1MB when it shouldn't, but that
happened to work due to the HW ignoring the high bits of the offset.

This all fell apart with mesh shading, which uses GMEM with "normal"
loads and stores and therefore still uses the GMEM aperture. There may
be other cases we want to actually use the GMEM aperture on A740+ in the
future too.

We already fixed A8xx, which was simpler case because Mesa already
correctly ignored GMEM_BASE for textures. This is a more complete fix,
which reworks how we program the registers so that they can never get
out of sync again. We also bump the version so that Mesa can work around
the issue with older kernels. It only avoids breaking old Mesa on A7xx
GPUs with a GMEM aperture by relying on an undocumented HW feature. It
turns out that when reading textures from GMEM the TP simply ignores
offsets that are a multiple of 16MB (the largest GMEM size on A7xx is
only 3MB), so adding the GMEM base of 16MB happens to work even on old
Mesa that incorrectly adds the GMEM base for textures.

This is the kernel half of the fix. The Mesa half is at [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47521

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
Changes in v3:
- Rework series to not add a new param, since it turns out that changing
  GMEM_BASE won't actually break old Mesa after testing on A750. Instead
  bump the driver version.
- Link to v2: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com

Changes in v2:
- Fix missing "return 0" (sashiko)
- Don't program GMEM aperture on GPUs where it is 0, following downstream
  (sashiko)
- Link to v1: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com

---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Fix MSM_PARAM_GMEM_BASE

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 20 ++++++++++++++------
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 drivers/gpu/drm/msm/msm_drv.c           |  3 ++-
 6 files changed, 26 insertions(+), 24 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

