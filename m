Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425864;
	b=sTNlEMoHhIZqxGCexb9bhRO3xwWB6D88dvir4wkgcYdFUGP6EcoJp81HPUH0Y7kkN05y
	 gZNh7jg805/3/AawYmH/GDloQdtVrA5Yur04ICZgAhudLvq0JbvgJbYwyUvqXM8sMgeEZ
	 XLjJbmOFZsunaaj4RPC6bma9dhP1Y5hT2+o79WZKyeiEQGZ+QShxUrgSF6V9LuLqgJ9vL
	 a7ja35IS6X/mCEcyyJb02diWmmGTuDAOp9Lkc6lTFiMI3J79ncU0b/5GvigqeLgG+vL/F
	 EglabDrCMgo3hDUN+Yc9FY4RKCAJ7LGk/hElGmoVV5Rf7928tuCWZoJqSX08AoXem0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
	b=5YA7YX251aVUjgyUKhEqmsDr9qi9fn2x1aPFeWF1tJ4HtdXRJBNWDJ4VcXRy8LK9jyS2
	 zHu3YQUNiDjTZlGFXfuIZ7cSbQgRMrt8NMZ9lX99x7D4MCM8ikcaUDAvSDrUqBOlcqMvy
	 0vnHYV9wc7B/dT1zVmj7x9pn9IE+YuSfrfmgW084TSgxl1tr7gI76LgAlwual1im7QdG+
	 Qw1W72RBRS3CZSffCyRz1bDxiUt/qUrjoT3GUtUBNrASB3845tXHd2MYptCNdTQV7c3Lg
	 z/H0DFRaFNbJATp4mkb//7iqXWgoMwhskugzkIg1L6HbzYRDBUu5RxuhMQ6EKCGavIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAVGWFdR;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07877606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07877606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAVGWFdR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso1089600f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425862; x=1797030662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
        b=jAVGWFdRRqYNZvA3EI3/3PCji+8CNydXCM++YCzrluol+ww9GgOvBHAblQ8G3YUZJM
         HQuVin12KYlnObUHn6Tb1a8NelHvLrGAKiTStf8QzuoipdKDjfFaF83k2LYxQtBUCUc9
         xRXWUXLTkY6Fn8nVD5tUCW3xryBaSoMnYi+RmQIoriwmQNZNOKMnEND4lLas/rcta9GJ
         bqFvSXldnvrG6RKQQLWbWLXcpu4I/CrLICvwBmdflWabeWGNrCdymFXLPUs0DzCgiVa1
         CDjBoDuZ+tCFY95TwVIZjx9rY7Gs1SZ2MLHqM/+uK/66Q9RR0wMLqSdKGMiA6oF5mzjJ
         oItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425862; x=1797030662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib9K51/2qrxf7Q4yv7l8DJayg6DdXjkDFPpX4w4dvb8=;
        b=hDFGye3hBI1xfW9kVpv7ufEznANHBZTOte+vsJj/8vAoRCj+230NB9aqMVGXElxojT
         NdCOjoRa+87X75VnCzqf6/Ved2Jh1FmOnYXqn3IZqZi19mnn+zrLj2h1xzY/RiVgBx+F
         jAgxi0VL2DAPbN9gqMjl4MebeY6Ms8j/UOAm+PEchTQoy4Ek84y+r3f260Q9L6UmVDcZ
         FMrFl8cx+lg4Lppr8VhuF4lGbN9Ub2pcdg+ujCgmoedVci8C8W2aCC4v8Y7UdFuqQjVo
         xC5JHptlBtjOazI2Jrb9CkWWiBK5Yt5JqqzrIPWe7AtFtSqtot/jbSMxN9sG37biQ4Co
         5MEA==
X-Forwarded-Encrypted: i=1; AL+hErFtQSV7hGGq4iamWHb2MGZRBZz7iP0RwB1oxsPOJ5RFwlVmdBD/WmLiNjpAjuoL0w5Ln9pOcb1qikCCzak=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDrFvcAVpvWodlJKFxbgHd3nCY45D+AFeu/Ir1+C0DYzWb5mPa
	xTGxPp7Yy/xm2ha6vlMez1LDX7mz+eQosy6pLd1d3wrWLS4uDbla8bLq
X-Gm-Gg: AZFdTZdwhXEHBV+9MMWQ6zKuIaI8UT+8cXG3l6ofu6zdiQdZHMmAUdFS77MEu680r7S
	sYpxmg4ycdblbsiE2xlj+oN30trIyS9QIqwAc3EM5MqwGvIbaWmCZGMT1eumtu3AoTWf/zjcXoW
	ysw/8r97JmIjZDv2vqPxQUpBBQTA/074spyg/Ry8qkAa6t3LSlkFvOpEATuoWBbSq/nNmuHpqdF
	J87bEk9r81L/v5qWS2EJWWpKt56Wbij07lN19TkEK4dpp91AIlKe6D4jG428demNyugRo7VA7E5
	Oo4QWwgQUVUckIjsyUDoY5KRGpIW/E2FVJP7RI+B8N0yYvpPEIEyvCb7mVKzWiqfvkG7RghpDtz
	+Vdv00e0uWBoEllymAuFOynFKkoHzfm/w51JJ06jFab/GXl7Zca4YYg/eMSckBT5FarQ3jGxNUN
	c1YytZrKp97drjxXdIZPHT0Enn7GOaRfBaL3AMeSDsgtSTJQniSL3Sc64J65n7JQam+4QUIyeAq
	vQZjmfTwrZHevh+rA/jLeS6RpP5tqt+zftaooIQcwo3Z3qU8sWoHEZczfKaQ7XkLis5F/pAvik4
	i4iuxlcNGrgtR6AaCNTDY+WytHYmvWyxUq/w8mtbe9ZvtPO0HpLUrJCJvEuSLQiw1OVHnAaEtqY
	r
X-Received: by 2002:a5d:5888:0:b0:4ad:d65:aaf9 with SMTP id ffacd0b85a97d-4d1ecde3293mr6458783f8f.56.1796425862407;
        Fri, 04 Dec 2026 15:11:02 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sat,  5 Dec 2026 02:10:56 +0300
Message-ID: <20261204231058.699120-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On GPUs without per-process pagetables (a2xx-a5xx), all contexts share
priv->gpu->vm, so tearing down the GPU VMA in msm_gem_close() breaks
other users of a shared/imported buffer.

Patch 1 defers the shared priv->gpu->vm teardown to msm_gem_vma_put()
using explicit msm_gem_lock()/msm_gem_unlock() so it backports cleanly
to stable kernels.  Patch 2 converts has_vma() to guard(gem_lock) on
msm-next.

Changes in v4 (addressing Rob Clark's review):
- Patch 1: use drm_gpuvm_bo_find()/drm_gpuvm_bo_put() in has_vma()
  instead of open-coding the drm_gem_for_each_gpuvm_bo() loop.
- Patch 2: add follow-up patch converting has_vma() to guard(gem_lock)
  so Patch 1 stays easy to backport to stable trees.

Changes in v3:
- Use msm_gem_lock()/msm_gem_unlock() in has_vma() instead of
  guard(gem_lock) so the fix builds on v7.4/stable trees as well.
- Fix the commit subject in the Fixes: trailer.

Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and
  priv->kms->vm.
- Re-check dma_resv_test_signaled() under the lock and loop on an ABA
  vma_get/submit/vma_put cycle.

Link: https://lore.kernel.org/linux-arm-msm/20261129090012.183245-1-vlwwwwww@gmail.com/ [v3]

Vladimir Bely (2):
  drm/msm/gem: defer shared GPU VM teardown until last VMA user
  drm/msm/gem: use guard(gem_lock) in has_vma()

 drivers/gpu/drm/msm/msm_gem.c | 58 ++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)


base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

