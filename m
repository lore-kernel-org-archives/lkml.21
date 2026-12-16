Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443836;
	b=p7edSk9YFzj9WOj8Y6R0ZQ0tqOyfeFdMUxWpSb6b+TCHOwSlgdsFDGFJHvFru6lxQPJc
	 yfk5SRloFkckTO0lWwjXWP6MlRleUzYLS2zoHUy0XWK6zdGbtyqebt1znAfdENO2Hg6DO
	 VxiimpTAPBRdWfvl2T0/mLK0EqaBNKPiU3uE5WehhXlKmKSI3e3xcoaTskbcw2JzUrAzr
	 la8MiMrmd+JC101moUAKElpiIGU3jbZFPwowiZ9lcl1I2wHNwAkmPtB8aCVxFbsBud3Z6
	 HigBMsEzvNiPVr2hBgkM2UeH9N4MNatbayAcE9BiD0QHzn+VS6E+73cb0pcS6pEyAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
	b=XeoVhlJkXW1FlcjimN7grCSImd4C7nhgHRp4gWH7ZDT8uernPMfDYAJVgaFnQPxhUcSi
	 fPabdXkr5YopFYm17NI75flup0pt9/IktZBcZ1uxRq+Wuf7WrtYnoQP6dZAEr1UOrBJly
	 X+T/+c7ecQQnsswHMwt1kCAohkwCt7na8YI9zdi7ZeB3CwFJjW8qMO8t96p6zNlumqBcU
	 GT6TYEzJPfs7sMuB75ifsX/CSufi4tbOdpfKYP9hPyAfDrGom88GbLfIVaDeyyLqSR9/p
	 QTBbgSc59doA3T4ipV3cVXIriMxH0Rb7f6j3+gPism+pJV1MFyIdRt94ET20XhO3+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIpDBOnO;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA348606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA348606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIpDBOnO
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93cd206e16aso26735685a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443835; x=1798048635; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
        b=UIpDBOnO/WFaNru1q3u+RriUCgF6nng88ZraFUzaJhtz+GZwSSnDoChl/dfbeyCx9S
         LkNXg4efnuvjHr5bvYaovFuh5tB4VGNcofOPpOyXmyKUWCybC89yn5evJWOKLwjCwVso
         FX2PP1xDkQ9aW766fXR/FBI1aLaeLvKuQOPUXb9OrueIunS1w0p3ntmshLWU+7YugkNx
         +iJ4tIV1eAapDdSHf/k7ADBTc0RyrOUWkCuNfQcdi/iwReS5z8XUpknEJU2qG3w+1jCG
         FPAd4nF7aPbCfALDEvkRJG/Ouqtn5V7sHUXBv6A5Fab2uINAvy+USCbPoeoZ+GorpOwj
         u+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443835; x=1798048635;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
        b=Hgj6wq5rQkazF3aQPPQI1za9eL8XB5W9Tk9bIIqCCuFn7ndZMQBOkp5IyEybg+QDFj
         o/vnKfEXz1MRBGLDt6y/euPjay2oiS/LaKulGyK3l78VgzmpKOj6elUWwuoBQw9zfO0I
         B3sFWnz3/3u6nzubbWhHwSJU2sIihXiw+lgeS/++sLgZvGgZ/yW4nKlrrp5YXnS1L/4c
         VXPKPEuKOw9EwOUjZ+/LIniiioKWvHem1Gb6kBo8EOUROoZzWpMaFGWyk7UnjNdMkMKV
         jgXUA6dbzHowBtXeQvxqzhW3kwqBTJuAp0PTEI5Ketvice+nxE36gB8QFRTq2LsuZ96Q
         r9ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHckPduDwkBDGYiDVx2E4CXxSPeYArijZRpAoQdpiIFKjyHhBsStLa7eSbPkyhZRIhz0fomygk0Aw7JyaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs7Tos30PkvjtH5EK+zqcTVsciy3p3UeS7e+dXPytE2aDYQf7O
	+Xk2+HL5SMSRMdjb4aFG/XCCng2D7zePYoF3JzUT+sAzKn44O7Xm75JW
X-Gm-Gg: AZFdTZfidXOz7ySb+4GjLuCNaE+Myol61lCCZ1wx8h0wKFx6DjEG/Tb46/zq1JyU7TX
	vxvyi8eibfZV6IjUb1P59AwI3EwAz7Jw5pCYtEeNpz0YHu6gc125023Lkou9SQmE56X/hBS3TSt
	U6kujvNnBExfpzoVgt3XX/PezLXoFTXz4LSEnKbtWyOwL79iREF8MP3Z7VyIpz2mk6vl/YoDCrq
	NLyB98BXgOLOvdQmFjpu+Wz4nJfRv3snlGrS/5AkORWcrC8hyey0J4duLzUpwV2A/RMGf0nfRHV
	BX3EGOTnJqiS4ZDoAup6oeFN9nG+a4NMP+6+w0+EYmfHNOrA4imrlD6BWQL9KR6FbI03RNu/E7E
	dqX8KTfWqYoQE/pnizmVutyqhQHyT8Bv0v+Z0LWMkXp4y9LLWEDNesyci3v6CrhSz1oK30m6BIJ
	YzNnYUNuBt0yHTU1K6CvnJV4CVNQaKojZI4h5PCSr4rUk0qBFXgzU3Ne/oRAuEZ4h3f7qHCkWf8
	Rvym6fsiwS+PY03qNc5FpsjdMIZANhG+7SMvXpqNzJ7xwTw+YiW0p0BXWRUVj2G5O2knIcH0jOO
	tl9TyfGQ7PvuwpMFpbnexRJtn46P8mAsZVYQNkQqdtRi9UaSaQIpwnW1eK2O9Os/8XLkL6VBgFX
	z7mIBrGQp/Q==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr552002985a.2.1797443834641;
        Wed, 16 Dec 2026 09:57:14 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:57:14 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH v2 0/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2 to fix value
 returned to userspace
Date: Wed, 16 Dec 2026 12:57:11 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dkynYgmuvIdh0akD1FgwHSQYw
 t0FPIDLl7z//qyEU2BRl2xWiccgoe9WMIdM+dZ1DUO4r6yMNhYNWqAcokRoIkcgJwyumCYo9Qk
 15WeH7NW6fSWuw7R3b9WP5U0P9sMW24w2yNCnz3484ub9+xgRNHgiR7bQtS3x2kQXnkffR1Uty
 /IFfXYigswAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=3097;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=S233Mv3D+VwQkekrDRew58w5nAkMeKZcWTfCkxBOJcw=;
 b=K83tLeuvNYw0sOffNffmBKXzFvMVDPyvZTJy8EMpYYjo+/GKtzOsp4HQEKor6AKwBloSMS5g3
 XNH4zeY4JO4DnopRNOJJ6hFiu0f3SfooSPSn21RXJFaaXrx1BWtHKD/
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
all the way since A650. On A650 (A6xx "gen 3") through A730 (A7xx "gen
1"), this was hidden because the kernel also started programming the
GMEM base to 0, but this changed back, with an offset of 16MB on newer
A7xx. We would've noticed the breakage then, but we forgot to change the
value returned by MSM_PARAM_GMEM_BASE and the kernel kept returning 0
even when it wasn't. The two bugs cancelled out and it happened to work.

This all fell apart with mesh shading, which uses GMEM with "normal"
loads and stores and therefore still uses the GMEM aperture. There may
be other cases we want to actually use the GMEM aperture in the future
too.

We can't just fix the value returned by the kernel, because Mesa before
this MR still relies on the wrong value being returned. We also don't
want to fix the value forever in Mesa. So we have to add a new
MSM_PARAM_GMEM_BASE_V2 param. If the kernel doesn't support it, we fix
it up in Mesa, after the change which makes us correctly ignore it for
textures. This is kinda ugly, but is the price of backwards
compatibility. At some point, Mesa can rely on a newer kernel and drop
support for MSM_PARAM_GMEM_BASE and the kludges for it.

This is the kernel half of the fix. The Mesa half is at [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47521

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
Changes in v2:
- Fix missing "return 0" (sashiko)
- Don't program GMEM aperture on GPUs where it is 0, following downstream
  (sashiko)
- Link to v1: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com

---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Add MSM_PARAM_GMEM_BASE_V2

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 28 ++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 include/uapi/drm/msm_drm.h              |  1 +
 6 files changed, 37 insertions(+), 19 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

