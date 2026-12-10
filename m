Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916159;
	b=gClZDMYXXl7RsrQyQriKg9B9YN6amMJRmlfx5230WcLKmT8zoF383zg3zBm9rCxeDlzh
	 5/y7GDfShxIrhYOc2K9tgi+Bku6JqUSpRZ17gA5Jl4pQfmI78z37ecmMKY26+x1glOBav
	 AlACb+csIwL0S6+yM2RYoGcd3MMWDnId/twWotXTuuhM2x7LvO5QsPsaf97VkYhpJPw5I
	 jKucMYUXhP6sw9F1SrrSE0VGPChAnetm6L7xmGDZt1mNSfdjqodNyXgu94VlH9yhuto2W
	 CPTyWJjnbMKbvYr+gIoeGWrHPTRArlk4s6RC+PHCiC7AwClklBSftHy/l+USm1WlUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916159;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=m6/QJ6Ws+lbRYApYAl2EKvUWQAyMDmQfFYgUnZTGrDs=;
	b=xJbnKvAySOTNdnyCUgPxlSwytRZ1skFwndZCzkhFJvhtVcMbhx5eUz7Az6gAixSgG0CO
	 NWJynJ3RA6xz4TntaC/HliqotOVsf79L3yjdpioTo4NqhFm60zaJ0LSm+fQfdKg4jL9t6
	 1B0iCeSr0mG25XsNcMHwzPcoGY46YgoRhXiva7ZbJltU+uP7jCfN4rs5ii8fRcnm1Dfes
	 uP7CtqrRpjO32OdtJisjgbeKkGH9A+l8G97CIBgS2jVs6pgxX2A/v/4sH/paB+HY5fBtt
	 C5flrtWTiP8x8cNGfahU5iPmTvTMl5mVjpyVqG4Bcarc3/MtSsvr2KTcILYkw9p4m1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PYfqO4rI;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B586606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B586606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PYfqO4rI
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079c3698;
	Thu, 10 Dec 2026 23:22:33 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: kenneth.feng@amd.com
Cc: alexander.deucher@amd.com,
	christian.koenig@amd.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	rex.zhu@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amd/pm: Fix potential power state leak on init failure
Date: Thu, 10 Dec 2026 23:22:29 +0800
Message-ID: <20261210152230.444717-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2608c8d9a03a2kunmc7c2d43a88fbd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGEhOVktIGk4ZHx9CGBkeH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PYfqO4rIm2kMXo7EXLN+6g+GBNXgKbU9PW9ENmhP+UeoOytpHWTynBNrpzavl6xE6WXnRwvMIjwt+tTeyfIs0tRlq3GkPcRp1V5+AQ5A36I9RE4ewMk9jMIYTkobY7IVoRE9EB7M7rnN7PzDof0XOwn6M7+Enq/hiX+yKoVccA0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=m6/QJ6Ws+lbRYApYAl2EKvUWQAyMDmQfFYgUnZTGrDs=;
	h=date:mime-version:subject:message-id:from;

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Hardware initialization creates the power state table before ASIC setup
and dynamic power management. Later failures unwind the backend and
firmware table but leave the new power state allocations behind.

Destroy the power state table before unwinding the backend.

This issue was found by our static analysis tool under development.

Fixes: df1e63942063 ("drm/amd/powerplay: delete eventmgr layer in poweprlay")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
index 4d553be56396..8b5066df8300 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
@@ -265,19 +265,21 @@ int hwmgr_hw_init(struct pp_hwmgr *hwmgr)
 
 	ret = phm_setup_asic(hwmgr);
 	if (ret)
-		goto err2;
+		goto err_psm;
 
 	ret = phm_enable_dynamic_state_management(hwmgr);
 	if (ret)
-		goto err2;
+		goto err_psm;
 	ret = phm_start_thermal_controller(hwmgr);
 	ret |= psm_set_performance_states(hwmgr);
 	if (ret)
-		goto err2;
+		goto err_psm;
 
 	((struct amdgpu_device *)hwmgr->adev)->pm.dpm_enabled = true;
 
 	return 0;
+err_psm:
+	psm_fini_power_state_table(hwmgr);
 err2:
 	if (hwmgr->hwmgr_func->backend_fini)
 		hwmgr->hwmgr_func->backend_fini(hwmgr);
