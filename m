Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454051;
	b=QLFMlpHTwpAgTPFEGGQ7TTg6rWV6N29beVvk+QckJVJJ+6o/nXeN/aqVmrl/A4IEimzP
	 7c7aKtEsDXssKW6GhkpvJ1XWnTklpOxXKPMwTAxqBCqBcS8+iY9XYT+C1M6ZSw+YjY8F3
	 Blx31dgjpZcPgiYQz0jsjfKfMYNiqevydgT6ZRS4UtE2BIxXH35G/HboQZ9VKQOlGxEmm
	 M5pSq9LGPu6y7owft0C+wOdz/6bMgHI6vPDEdG8K/MfpTz3uD1qYfqOu+0zj9fb8ZKa1S
	 ObgKkEo3u98bGCTZufGtGaSAMAEXnu7hsgJMXTYPm62PV+Tw93AJXKklQ4Y0xiR62Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
	b=tX1rI3uD7FpY2+GH8yPnPTnj+ZrUOkohGbpkt+5vYVWSxaFuooxuQfZUbdVuKbF3eehc
	 9YZHmDtPDpsFpmArarVXf2QkD4GPMND5oL66mZoefA+5V2ZUkmEUtCOTtS2adstQ1mIrK
	 4n3GFFEjLxFhxJYz4oo3gEO7D1NZjlUSwkHriNSsS/R4god00uw5hGsD+4bv8OCJSerbv
	 vOWOKKXoWctrTq+iYkMauCUgIFKEzr1GRaHvKnzAPRbVQk8P6LdpSPWdd6uBwCdn1D/fD
	 aVQDUjn1F5Mtd9VhN0zjnpaxV1KUThqYCDeYXDzFKhE8qakgsY8WefZtif8oFDWS0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wfPW/rsM";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E5C606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E5C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfPW/rsM
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f4f5bf835dso253865ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454050; x=1798058850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
        b=wfPW/rsM36DfFnvE6GP720oO7QRanLKNGy1dDe8pZnpZdoLOWtN0nzsGuKeoLc8mGU
         JFgZMcRDvLHSoLQ7q5FTOtu7Viviczhf+jFHjnciLwkCpgT3l7cgwyjPBOvqhFRt6Rqy
         u48PKH3gav7dxO0sAXVZpdpkzs4p9kImUAklnn2PgyCvvlXtNReTaasmB5Tkl6GevyRG
         mCDkeilmW/1mPwtchWVq3PVx7LHLd/q5R6NBCyv6+vS+VhGEI+q/3Bi+pnk8OF2Xl+7a
         scdRO+MqIf1kSmGA07dO6fMssyYGS9zalBeQNlg7y/RJeG6FOh0K+MZ/HKrz4bQEh6Jf
         wYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454050; x=1798058850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RveetzB49nLEqV3EJD+MysLS5oTjvP0wVU3vhK8KVE4=;
        b=aISf4RDv/PbezpaS7xrZ1WTUVCEZeR8BSwBkrGE4HYPSo/BInJmqXYyGm3AFwRUMvJ
         tDlgb5u/OjmxpovGX4IaPOs7gYCLcQf2CTscrhOCH8dCCFs25NCrYMbQf9bvvf+pbVtF
         CG4sE2Baf0RE2r5k0z/W9VR8EBJmjA3w9JIMlMPuuVbOsk5FMvmkafh9hOxHBe81pTrb
         WADctAj773AGiCq8IoAF+c3buztcnyXaoLDq+1WGRaJhaI8PWJbyH6Tpxe1mUyABj62K
         kPBd3rBO3w0+G/B8isUaITFlU51zeKeVZY+uOnGwva5U51qdlqSXHBFxeQ7FnDvHJYzb
         fgcQ==
X-Forwarded-Encrypted: i=1; AL+hErEgF9fwWAjQ0QdRHC2bAFW8miV1ms8Z+30f4+LBK18e9w1elFrGWayILKVm4uYQBvVmb1iItc7Qfohaf9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6AlTk4oJw0obVpWD9yS5ap3xLOhR+lkedC6q0WFV3SF24+0Zo
	YTvxHohcMuS/H0GBPnuMB18XGNJ1tr74dd6aMo3ZhXqkONVNheCwpQk=
X-Gm-Gg: AZFdTZcwV47B4s1A6/Iv/XMCKBEZDgjj6mb6aJ6n+TdmB3e76hnWcsXxmpZrZAa5wXy
	xLAOo001dP9xQkDj9TKX7V+m9pI7gPmpHl3YkGFHTSq8aTqgBEqq0rk6AgbaYwPCRviAWlCh9W9
	7sEMX67Tf08Qv65FrkQmu3QLCyxMkQpGRga4M4Ql64wXNxvIARVNRBdGuvKevbItaY9G8zK8MYn
	HaXUF5xTY2a2vUAOeEQKiRGfbeKweq00hjQEsdw29q3rSCX1xwl02ynjl6D5gmeO2fv6DvfBp9F
	qyuzgkKNdmXx5bgoJIBLFacq7QPH8U2ql+7788HjrShdLz+fJkd0D8H0P1Uxt2aKY5U5CuNVdpk
	g4BmBdsNiUb5W1G2vLSY7Ld/2PWfDeVKSpsiBi4DhAqPZK3ORz0obBSO1/EhAyvopRM4BIfa4wu
	ABJF5zyWBJ8OUL6ru43FH1c2usxa6mP4y43Vep6mY0UBReNtXpyx8seybWDNxJDASPOkpDOdfRQ
	wbPH+qjuvLqSbul1tYWwntMTcf+TYMDcHIeXryQjhpVz4LiCeEMHpduOsnvevAOA4Fb2LXXqo7r
	Q4o9T9IFShQtGbUmghZ01xkQFULIaYknxQg+UkCGr2ogmG/z1Sspyu4XbaOR3DNnm4qtgYzk9KK
	2VvZVK8TiOoovng==
X-Received: by 2002:a17:903:110f:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f51f26ab5bmr37047585ad.11.1797454050361;
        Wed, 16 Dec 2026 12:47:30 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f516ea1829sm44061855ad.1.2026.12.16.12.47.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:47:29 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: clear MMU context pointer on GPU unbind
Date: Thu, 17 Dec 2026 04:47:24 +0800
Message-ID: <rc-900-20261201-vc-377-eecf4e877f7d@gmail.com>
X-Mailer: git-send-email 2.50.1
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

etnaviv_gpu_unbind() puts gpu->mmu_context but leaves the pointer set.
struct etnaviv_gpu is devm-allocated on the GPU platform device and
survives an unbind and bind of the etnaviv master, so on the next bind
etnaviv_gpu_init() calls etnaviv_hw_reset(), which puts the same
context again. If the GPU has run a job and no DRM file is open at
unbind time, the put in unbind drops the last reference and frees the
context, and the second put is a use-after-free. Root can trigger this
by unbinding and rebinding the driver through sysfs.

Clear gpu->mmu_context after the put, as etnaviv_hw_reset() already
does.

Fixes: 8f3eea9d01d7 ("drm/etnaviv: keep MMU context across runtime suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
This is independent of the companion etnaviv patch about the MMU
global reference. This change concerns the per-GPU context pointer
and can be applied on its own.

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM_ETNAVIV=m CONFIG_DRM_ETNAVIV_THERMAL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds and rebinds the etnaviv driver through sysfs after the GPU has run at least one job and all DRM files are closed.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 1ae31fdb2071..18f5864bfead 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1869,6 +1869,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
+	gpu->mmu_context = NULL;
 
 	etnaviv_cmdbuf_free(&gpu->buffer);
 	etnaviv_iommu_global_fini(gpu);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
