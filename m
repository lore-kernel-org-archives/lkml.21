Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391084;
	b=vECPZHPf7U7B2JhcuM7wbAD0zyWwOJVhiVERpB76HGFEv2nF6k4vQjyzL8pOJz86Y9kK
	 xH2azWE9EpXnHE/sdJ6U0UUpmcEVVw9BrLUMkXfGBz3jDbtsqKe9ALnRom1alI+Q4QPmL
	 wGS6QwdlQWAS3fMSnspxAu7qmzLTXsF3uWHZmZHT/xgK51sLv9RdUjKOIT1x1x2FDaE8m
	 5k/53CyL+9oTcI4EbQlfX0s34zaWybCYK+2FPQiwSMKqZWN3UIoGj1UnJ1xxeOYaPYoo0
	 jGSRuHEXJZCuNWmuWdIJ5H91nzY9qJc0764uNZ4nD4aW3YT81NsqBnDYbKlUtWL8AcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391084;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Iro+cHiR5Hw3QehDySF58L7wYOdS4zGoQrT5c80rlV0=;
	b=yfB8i3Ijz+rQyqAH85cHXemkuU4PVO19eKDlN/K7c78qgTpxMcxUyFf376rWwI24dlR3
	 ljwdHBN0QwHDg0Ws1qIgRWdFqcbE83JRQrRpP0pdoHmU7bfhx9/nE5NG7pN9FtzquR+y8
	 91xjJ2X8i03tNVkUlZHNlCW8F7aTZpdT2WLfQuiY5Zf6IS8tO3fSYGfi14iHCKROOU88A
	 9u2TRAg39mFOWdOCKfWvnn8ysngSG/sFWH8S3Z4Da5orgZWG3bP0c1FrMCJ6bfA/9zspt
	 84Awei20v98wmoKS2rcmnKi0tG1ptkQuA+wvT1E5syKLt8VDNR6Dy3yLYWRhUNXAGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hi5WvSsB;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944AB606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hi5WvSsB
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e4c3f;
	Fri, 4 Dec 2026 21:31:18 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: zhenyuw.linux@gmail.com
Cc: zhi.wang.linux@gmail.com,
	jani.nikula@linux.intel.com,
	joonas.lahtinen@linux.intel.com,
	rodrigo.vivi@intel.com,
	tursulin@ursulin.net,
	airlied@gmail.com,
	simona@ffwll.ch,
	ping.a.gao@intel.com,
	intel-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.auld@intel.com,
	thomas.hellstrom@linux.intel.com
Subject: [PATCH 1/2] drm/i915/gvt: Fix potential GGTT leak on scratch tree failure
Date: Fri,  4 Dec 2026 21:31:11 +0800
Message-Id: <20261204133112.1953285-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
References: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2414089cd03a2kunm2a13d2ba44874
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSBpKVkJKGR0eTUxLSx4eTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=hi5WvSsBjMNggMP9ieXcCh6YvO+L0dod+pVpzrUG5Ai8jMmNTlLsH441eVySuIf0DpgD0ghKj5mIa/eksE2UY+hUAtnblTmZKHsGmIGupzzPLVXSy+dARnC4iAd/k/fa+bVf8Z+V5LDJ9G7NSZlXLSRGqDA1Vw+gGWqghsBPPGo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Iro+cHiR5Hw3QehDySF58L7wYOdS4zGoQrT5c80rlV0=;
	h=date:mime-version:subject:message-id:from;

GGTT allocation precedes scratch page-tree creation. If the latter fails,
its local unwind releases only scratch pages, and the outer vGPU unwind
skips GTT cleanup because initialization did not succeed.

Drop the newly created GGTT and clear its pointer on this failure.

This issue was found by our static analysis tool under development.

Fixes: 3b6411c2c205 ("drm/i915/gvt: implement scratch page table tree for shadow PPGTT")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/gpu/drm/i915/gvt/gtt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gvt/gtt.c b/drivers/gpu/drm/i915/gvt/gtt.c
index 5056a5887b31..17d61548ec05 100644
--- a/drivers/gpu/drm/i915/gvt/gtt.c
+++ b/drivers/gpu/drm/i915/gvt/gtt.c
@@ -2403,6 +2403,7 @@ static int create_scratch_page_tree(struct intel_vgpu *vgpu)
 int intel_vgpu_init_gtt(struct intel_vgpu *vgpu)
 {
 	struct intel_vgpu_gtt *gtt = &vgpu->gtt;
+	int ret;
 
 	INIT_RADIX_TREE(&gtt->spt_tree, GFP_KERNEL);
 
@@ -2420,7 +2421,13 @@ int intel_vgpu_init_gtt(struct intel_vgpu *vgpu)
 
 	INIT_LIST_HEAD(&gtt->ggtt_mm->ggtt_mm.partial_pte_list);
 
-	return create_scratch_page_tree(vgpu);
+	ret = create_scratch_page_tree(vgpu);
+	if (ret) {
+		intel_vgpu_destroy_mm(gtt->ggtt_mm);
+		gtt->ggtt_mm = NULL;
+	}
+
+	return ret;
 }
 
 void intel_vgpu_destroy_all_ppgtt_mm(struct intel_vgpu *vgpu)
-- 
2.34.1

