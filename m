Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366879;
	b=mwDYGNT/r86qR1NVuMne7f+F98bggtAQV8IIdohwW2D00YbReDSsoVBDaMqIjuRfohHt
	 sE/k4yqYmR6I1r7xyLatzHW9FFcrSNOiGZ/Pqhd/YLpMr/sM6arT2xLsHCLGX9tacLOTc
	 ZM+DQoZIyTVMYUA9eGz167z7ZMuS4SoZFHD1+MF9rsEmt0kMQ1qW80wPt4m0WB8QfS9Q0
	 Nn7KhbmMgGZgfEZ20BxN5S/Tq1CvUZ10ebUkK/LpimMC3liGndtALSdTbD3WOkAyZIkHe
	 dnKdvyhS5nTBrTju6IfhS+22qLVcJKT9ubSo5BYHuiG4FOnvGm6e7XIP9CNxowNvzUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
	b=WB5W5gd24G3xO0R35hiTG+qez//w4Q2mQf5PcTUr7p7o4RZGBuHQv0FAz0HvaXp3807H
	 rQTYHKvABxqK1cgo8kowgAhlY0vf8tlls4RUpKDgUVm5zdLHh5+Pzkvve8MY8dQ5wOwB1
	 bX84TtdAj2639PbgcS7gpZzPMmL67IMpzoaawRY+crt+Rc3vxT1MH7foRSlujHV1B2AKq
	 9hwZyFXc6VW+93oSTGMum2apbe2E3FvDyRkAmS8RKS0r3eJnvIMh+eMcLgu0fGRX1ggGm
	 EtSiLmJSQ21ymf+YK4byoX2L7TZb67mHomC7P3Gqc58WEGT/qOqGGmILg49WdhUY6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ftzBLd/G";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA58606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA58606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftzBLd/G
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b904d10882so305823b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366878; x=1796971678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
        b=ftzBLd/Gq3WcnQpjx2+RCesVgb3v3QUyctN6/Q+996PWqCBNJdcMsBOywEztanhKUK
         6VnbeJwvkUfvByw2K2F9LePwS8FiCFhPU0+JDyAGKVMRLO+rUVoy9++l0riYD77eQDPk
         w9UyqeMgXzi4xoFJZ4f/1axaCOsVaqC+lBUn1Q8B8bo35bwWhkTfmh2BKisO99tkYgkb
         ANvixyfK/t1yR6NWNW341oPouwBnDbx0LIZki5RpLbBhtIJBA4XOLh3aeBSkAuxB95X5
         avvvWssl1TuVNWiUywchSVOEY9+7KIrSPeRAWOeTfahwnQrlBpT0YkrZg0bTEjzREYi1
         YAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366878; x=1796971678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
        b=h9PbzyQwfRuundRsXOvXx8ONwFT6QcsyzSUIc62scHDU/EUB1/Negl2iyY0/lcXrsb
         zxnE7uZAQ9+UCHYqLf7UaZwxxM4fcUNtzimmQ1kYsb0O90Btp77cNl2aJWKPSW+0p0Oy
         LEp4/vVHsJRbgmWrkkcwcVQi84BVn8UbM/hTrvlVD2oB7nsNDZD8mpwN+PorE8HkxdQ8
         8t+Jd/GuQZ/6BCcDqgUg4ry1O/g5J8uj3v7C8wYPZx0nWj91MrOTS0u5hcFtBhwKhPQ4
         iFEdcDM7xI3w61OuBuaKnlZC/7kX6TFHelIMX0iTR+Fiuwhct0JPON6pNct9qKXgvoSc
         JKhA==
X-Forwarded-Encrypted: i=1; AL+hErGDSHF045SH4Jgh1qGMooCoDsc4ku7wR0GByB4yY+Fd+EkYY0TXr5eKcRn1FcfmrDN+0VH+tbU5hePOJd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LVsMgwBFDSbAnUqwd7WVolXZwP++hSRvxDe+VzxC6hK/wSD8U
	BkAUI1kYmeOZ7INC3LWccEfKUwPWj/3gcl9zZP3AJzaEPW0Yb6BV6EYK
X-Gm-Gg: AZFdTZduoNVJOCFhumrGVSKrowTdPkW2bXNeJcqvWjmOSejJJ7xMO+boulvLB37Qp9y
	B+BI0nfjOz5uIa/wVEgLbGyOKYzTU35BRBlxmPrzT1ya6k2Du0QRGxL6/yhJVBHwbgjVtxt17nx
	5gIUcuSrSZsblF8S+6EODi+r5xA5RbbFzYRFXiv9ZxJnFdH1s36Up+p3cT0qA2eAH2s/nCayFsY
	61k2diuF3gMgfwiuyHbG26NUv1/Kj5UfSSFjaC6uGudO7lImWtC9XVLx4KyBGf2T/HxdfxO+gSf
	rQwHkRMJMrLoDemSyx9Do71hp+pYTs3kR5aEvPVuyH7YVmwxLVqJx/oPrwBQlvVzu5Cu5whR4iF
	zqljEBJCBWrcOvUqMlAiWAmYYNprJh/ApJw6a1FS5UG586zEMMhyqtiNIl8t/uHYQfL5VEHRscM
	ZZqAWg5+7bs5EpndG6MhW7hWfXaYknJAT4jquB4eeNZA94kMMw+paPIvIPVOAGSgB2LpG8iKcwb
	of22Q0+Zu6EF1CWyFii6vifOfxbOls4bxj0Zal/BzlaavfWjs2dgqELMcS+R6MssfNo9G8ORK36
	PFjD3nLa86XxJuE=
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr903332a91.38.1796366878079;
        Thu, 03 Dec 2026 22:47:58 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm727078a12.7.2026.12.03.22.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:47:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm: fix double put of memptrs_bo on msm_gpu_init() failure
Date: Fri,  4 Dec 2026 14:47:42 +0800
Message-ID: <20261204064742.851564-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In msm_gpu_init(), gpu->memptrs_bo is allocated with
msm_gem_kernel_new(), which maps vaddr, pins the IOVA, and returns a GEM
object with a single reference (refcount == 1).

If creating a ringbuffer (msm_ringbuffer_new()) or initializing
performance counters (msm_perfcntr_init()) subsequently fails and jumps
to `fail:`, msm_gpu_init() destroys gpu->rb[i] and clears each slot to
NULL, then calls msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) -- dropping
the sole reference and freeing the GEM object -- without clearing
gpu->memptrs_bo to NULL.

All Adreno callers (a2xx_gpu_init(), a3xx_gpu_init(), a4xx_gpu_init(),
a5xx_gpu_init(), and a6xx_gpu_init()) respond to a non-zero return from
msm_gpu_init() by calling <gen>_destroy() -> adreno_gpu_cleanup() ->
msm_gpu_cleanup(), which unconditionally calls
msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) a second time on the
already-freed object.

Exercising msm_gpu_init() followed by msm_gpu_cleanup() in an x86_64
KASAN QEMU guest when msm_ringbuffer_new() fails with -ENOSPC triggers a
use-after-free in msm_gem_kernel_put():

  [drm:msm_gpu_init] *ERROR* could not create ringbuffer 0: -28
  BUG: KASAN: slab-use-after-free in msm_gem_kernel_put
  Call Trace:
   msm_gem_kernel_put
   msm_gpu_cleanup

Set gpu->memptrs_bo = NULL after msm_gem_kernel_put() in msm_gpu_init()'s
`fail:` path so the subsequent msm_gem_kernel_put(gpu->memptrs_bo, ...)
in msm_gpu_cleanup() returns early on IS_ERR_OR_NULL(bo).

Fixes: cd414f3d9316 ("drm/msm: Move memptrs to msm_gpu")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Testing:
- Compiled drivers/gpu/drm/msm/msm_gpu.o with W=1 on x86_64
  (CONFIG_DRM_MSM=y, CONFIG_COMPILE_TEST=y, CONFIG_KASAN=y) with 0
  warnings and 0 errors.
- Verified in an x86_64 KASAN QEMU guest using a reproducer module that
  triggers msm_ringbuffer_new() failure (-ENOSPC) in msm_gpu_init()
  followed by msm_gpu_cleanup(): before this fix it reliably triggered
  KASAN slab-use-after-free in msm_gem_kernel_put() and a fatal wild
  memory access panic; with this fix, 10 consecutive iterations returned
  -ENOSPC cleanly with gpu->memptrs_bo == NULL and 0 KASAN, BUG, or
  WARNING messages on unload.

 drivers/gpu/drm/msm/msm_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 831911904..6d95d8cfd 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -1034,6 +1034,7 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	}
 
 	msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm);
+	gpu->memptrs_bo = NULL;
 
 	platform_set_drvdata(pdev, NULL);
 	return ret;
-- 
2.53.0
