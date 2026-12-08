Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720504;
	b=aqb/5IDlcCOtDNNLRSRf6NBhPWxeubWgUkenbA2eKBnH20vYNSGRBDO+UDnRLVhrz5Ox
	 HMlVkErP2U/D+qsJ91EXGCGNP698djtEoM7wBiiMQiNxr8a6sWTZRQYe+p4jpuSsMieth
	 4qN+tRwXQ3AFl2/zefag34KwV6BzPok6wxbtP1AIBq4Y9VQ1ZedVzyAf/TGG13FmAUq7I
	 4U9SnnVOjGbM0z3+wl3anakDvY+q8Pzwur5lDBLmcU85G9LWk9MMzk5aIjNjfgMuvno+0
	 c1pl1mwDIP9ehtd2pQbGVq9noB7uaRU9gCXhqu7iBtg52x9ja/dH3SO+Cxo4Xdk5fFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720504;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/EZxq/HopVJuL27LUYy8jNCRHpZg9km23+R5tAwtCgA=;
	b=1ItB/m3e9uiB/8v36WzzX1Fi7kV7xVqyW8i+g/iF3qivceBkDkkaTAjCf2D6RzXlo1Rv
	 /CbwhHOR76YHEJ6uR5X8qHo5dpCVdcYLE/q1K1x51Yjlft6ugIJPpdWLSvtl39Ax4BT3Y
	 hznIBJsd1j3wH/89J8DMfOD9RZddShDC1hjCQQ0DT7LlcH4JD48azhd26ELes0PtHlTzq
	 ZECxLRjCzgmzFkFMlRzhnueh80j8QLCOMVwkkvA54O+OP4kdGSLnin/yYeDqtOsiq7oWD
	 LEKQXpujAx+5iP7isT5PcN4OMLQBVtTEBeCl+S0l8QyLzD6aHu/eyoPE6HZ965Fk6dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F1yjr2zy;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232AC606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F1yjr2zy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/E
	Zxq/HopVJuL27LUYy8jNCRHpZg9km23+R5tAwtCgA=; b=F1yjr2zyx9PwdW+Htp
	ePkzWtDVnU8EE5Ss+QKd44PUkDbXS2deq2KE837itIDkUACnSoPO+CQS90owSOTe
	KmK0qZ3mraRh848WnU4evRB4dp0usABFYDK9bK8yib+oYLPptq8jJbGDEjZvkRSQ
	g0dT632f7jimB2SxZUQ/c9OiU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P5JDxxdrj6fdNQ--.32499S2;
	Tue, 08 Dec 2026 17:00:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Liviu Dudau <liviu.dudau@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/arm: malidp: free sg_table in malidp_check_pages_threshold()
Date: Tue,  8 Dec 2026 17:00:48 +0800
Message-ID: <20261208090048.2144311-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3P5JDxxdrj6fdNQ--.32499S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur15AF4xCw45GFyrtw1UKFg_yoW8Wr4rpF
	43GF90vr40qa48tFWUZ3W0v3W3GayfuF4xKrySkanI9a1rAry7Ca4jka43Kas0yrWfGFWS
	vFnrtrnrWrWqyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jBD73UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QSj82sXx0TUjwAA3d

When dma_obj->sgt is NULL, malidp_check_pages_threshold() obtains a
fresh scatter-gather table via obj->funcs->get_sg_table()
(drm_gem_dma_get_sg_table()), which allocates both the struct sg_table
and its internal scatterlist entries via dma_get_sgtable().

However, malidp_check_pages_threshold() only calls kfree(sgt) on both
its early-return and normal paths, leaking the underlying scatterlist
table whenever this helper obtains a fresh table for a non-imported DMA
GEM buffer.

Call sg_free_table(sgt) before kfree(sgt) on both cleanup paths.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 1f23a56a46b8 ("drm/malidp: Enable MMU prefetch on Mali-DP650")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/arm/malidp_planes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d192..197ed9b60 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -343,15 +343,19 @@ static bool malidp_check_pages_threshold(struct malidp_plane_state *ms,
 
 		while (sgl) {
 			if (sgl->length < pgsize) {
-				if (!dma_obj->sgt)
+				if (!dma_obj->sgt) {
+					sg_free_table(sgt);
 					kfree(sgt);
+				}
 				return false;
 			}
 
 			sgl = sg_next(sgl);
 		}
-		if (!dma_obj->sgt)
+		if (!dma_obj->sgt) {
+			sg_free_table(sgt);
 			kfree(sgt);
+		}
 	}
 
 	return true;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

