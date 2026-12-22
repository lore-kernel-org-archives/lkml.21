Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970867;
	b=gEVpjKVbM95omhZrYP/Tl0ub9LjqhSb1MOIYpNxChO2JfCRXA0DRtyGLefT6nx9DhETw
	 HsYMbbmkeKegCdwLzNOAW3TtOD3fuwFV5DGGCIGO3vkN88UYvHGq5wMSurchqqS3VH9Cp
	 zIWK4wCkVo7zhscBDy4ct6BhK8wE/fVVpqfzX4lg3MgPxgIPKNaA6xWq9yIdlJMbhUA8P
	 lHLAWU3+YwcYZjJ8RCDLEgb2ZmukXp0syHdF+t+oVorYWhjgTNBJEZlj0X3R82FixWlB8
	 UYIlVwdkto9ySLakdaW7Yf2YV9qsuo6sHIC7T3F+3qGdIzvCWLFaK2FjJ1+E9IYLRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cV+vpQKXOgHWXE6z3oYPhAUEffddY/69eAoTbzThS7M=;
	b=nmjxqqOC455Ad2b6RiA4ar9fr1ro2sqvaYGJbWtp7w+STb7KJkCMPbP5ZpBNe2FnjGlC
	 RmANWX50rW2BP5Ar2kuA+gp7KQa4eCAeGX2syCpriVni4DeIsp8FAhtC6d70RDq+6fny/
	 chSN++WRq1tlw14/OH06+i3gu9kW1pTehNOISsSU8XtNXtyTSspRPpPD3/UZatXz2/AHq
	 RQdkfu3dXSuOxjB/44Bw6d8P3dUgfu6mIs2TY54IWnMmOo0l+6XYbaJfoGkmhNEbiWNg/
	 RESnBZJVIFqBU3SFTQTK4Xv4jTbgKWvC8gGeU1JVATNGY8Yw+HdQMn1quq/cbUXGt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slXhagge;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA0860A261B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA0860A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slXhagge
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681d7999c8aso1003364d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970866; x=1798575666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cV+vpQKXOgHWXE6z3oYPhAUEffddY/69eAoTbzThS7M=;
        b=slXhagge4tZNDaQszFYJRgm4MfUCC5U67YYalv+TkxDTF8Azu0jmoYUuu+3GDCi6ic
         VpKcxDDVfvhWvUz+TqxaTs1eY+hQgP79Ws/mEwqg6MMAnHiLtq9ZrP5wHziOb8B/8sMj
         KuwjIFigOmg3REnDCp6hP0br9tAbgL5v8RipSxlSJPkg83fQ6yXDp3pOd+WS1kGdWBRO
         mU3mLKhaMVsIdNVPKfUofA2d+C3iHPzr9+Ip+mpO36uQWRKI5FOosLZp+WhfT7kYWSWB
         1WolS6nRkDFxxNNJFBlrXeHjh267srgkkOZleShHF48rMGMjlp5hxe7yVhkDVI97OTX6
         h+vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970866; x=1798575666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cV+vpQKXOgHWXE6z3oYPhAUEffddY/69eAoTbzThS7M=;
        b=W8L3UDfhMpO4PzwRFNfTSOnzyudz488gS9NqXnl+MVJ94O00aggirUAi78EOMDaQfu
         heTv4EksvpU5ltA4iK9rMHVdIUU7rUFTaqHUeGT9Hq1FYMGI29I7e/jj1yv7aMEqoehr
         /KSwOtg7B/Hbyt4lcDbVXMRtkANxU2Bv9SpgH/2hnGWjbvq1OBfMV3A/Aw/pb22FMVS3
         kz0JBf9k17xUT1AoL61G75kfeZWxNKXDR5+mQSjLOYzb6JRaTUu7leE6THf9Qet0IgZ+
         /NpG9CDF0DLtQ6hujf2hsTJGRJLerC6BcKkqJoi5pWyGLt2SIFzkm1EaJEElSmnTTIFt
         uN9A==
X-Forwarded-Encrypted: i=1; AL+hErGWop+oSIMxNsktr3ZD5OJvG9Vm/aeggeIeBeFqad9qMsX8dhxohjQ52fESH8iHfC8QLeemz1nfaOeGr+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uERYuADiXHGppoyFBSfq28H+21elsjI0CmggmWYmgyopu3aXBb9
	dYK01Uo1dFqyZyRo5DqF8rLhye4tZvZPMhhtt46TKy1MCZGWsVLKkt1A
X-Gm-Gg: AZFdTZfj+M/08uyrZI32NmtLZSwWSbWa0N70zyZxyV4/++zHhOnTAMkIizMrm3b1s6G
	5+qALU9TXu1bQwqa+xpk7lR/KVHuIWHtCJXRH4ZmhuL00hcoig0zkud4wEkymK12rCf7BB9O+YC
	/a1h4Q83DVHGMSmiYMRUy9rvjNWzPshYJgzA5z1PlIK8PqowlkQCPgv+N6YMO564XXEmsVPGDkL
	rCfbojvS3bXD/2OSFhW2DEm7hRgQ+H/wH99wKPFLG15ORxX49veZ97zco2585e8/x14mw+MjuS7
	cVmg/ghERxr37Y/DEvg742t35A9sbg+y7WMf8djfhI68xC1bkPcbYVdvl7/73gm9RCH2087IO14
	zG79nY8kQYYmTOM3E2n699/ETKTSLai5IHGBtg6ilQGPZq2GfZRsTyEUQDTLRiPDr+qaybjIqD5
	LoMypNbu2vavFdJMJaFs1+709dgZR42Gj3jO92U1IhqmdsqyIMfhJ2kuGVh3wzFceH1QuDyN8tz
	j6s2a4fM+NMLhLnNuwMRyt4XWd/MSZA4q1TkMPPOavUIouBtTYwyNKijAKVoP3vHIRhkYN28+LG
	obrEcLN/Wd/mN6e9YXpS2Ghi0oT+oiugWrCDFA4bwaUkdtBZGooEv0HGEUF0m9vwXkNQ4SvgBdD
	QN0Szy3EE6Pb6aR1KvrmZCuCIDHGIdSkEkZjpUlhNoUXREHro5jtO2++gMG2R8G+el6Yuqga4vG
	XZ1dklByR+
X-Received: by 2002:a05:690e:1202:b0:67c:295b:a0a2 with SMTP id 956f58d0204a3-6820ebdf884mr946515d50.127.1797970866320;
        Tue, 22 Dec 2026 12:21:06 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm3677767d50.19.2026.12.22.12.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:21:05 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:21:04 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:21:02 -0500
Subject: [PATCH RFC 2/2] drm/radeon: optionally clear new VRAM buffers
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
Message-Id: <20261222-b4-radeon-vramclear-v1-2-542c2476ef3a@gmail.com>
References: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
In-Reply-To: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4726; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tP8AKCx3z2DAinvnCzGQwcbPch46xk86X2iVtWY/wI8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bq9VNd8aPVc5NH82/+8tb5VKuV0TJrVbVeRpVqrv/
 S7H+uZ0x0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqlXMGP7nyV3ZK1LtaG9tntTGx2WUo9ZyMWTXU6/+NYydTpekr5Qx/LOUevnjfve
 NgMvH/b/MbVgQm5BTHXnjtszes4XCT20mSnIBAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

A buffer that is placed in VRAM when it is created gets that VRAM
without a copy from anywhere, so it holds whatever an earlier user,
possibly another process, left there. TTM already zeroes the pages of
a new system or GTT buffer; VRAM is the only placement that is not
cleared. piglit's security initialized-fbo, initialized-texmemory and
initialized-vbo tests read such buffers back and warn.

Add a vramclear module parameter. When it is set, fill VRAM with
zeroes using the asic's DMA fill before a user buffer gets it without a
move. The fill's fence goes into the buffer's reservation object as a
kernel fence, which CPU mappings, waits and command submission already
sync to, so the allocation does not stall on it. Only rv7xx implements
the fill, because an RV730 is the only hardware I could test;
evergreen's CS checker accepts the same packet. If the DMA ring is not
running, buffers are not cleared.

It is off by default because of its cost: on an RV730, creating a VRAM
buffer takes 115 to 137 us instead of about 101 us, and the GPU then
spends 5.6 ms on a 64 MB buffer.

Tested on an RV730 (HD 4650 AGP) in an HP C8000 with vramclear=1: the
three initialized-* tests pass, also after other tests have used VRAM.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon.h     |  1 +
 drivers/gpu/drm/radeon/radeon_drv.c |  4 ++++
 drivers/gpu/drm/radeon/radeon_ttm.c | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index 1fe04b829ebc..babe5c674607 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -119,6 +119,7 @@ extern int radeon_bapm;
 extern int radeon_backlight;
 extern int radeon_auxch;
 extern int radeon_uvd;
+extern int radeon_vram_clear;
 extern int radeon_vce;
 extern int radeon_si_support;
 extern int radeon_cik_support;
diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index ad5dc88fd9bb..9dcf8d87c8ae 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -145,6 +145,7 @@ int radeon_bapm = -1;
 int radeon_backlight = -1;
 int radeon_auxch = -1;
 int radeon_uvd = 1;
+int radeon_vram_clear;
 int radeon_vce = 1;
 
 MODULE_PARM_DESC(no_wb, "Disable AGP writeback for scratch registers");
@@ -237,6 +238,9 @@ module_param_named(auxch, radeon_auxch, int, 0444);
 MODULE_PARM_DESC(uvd, "uvd enable/disable uvd support (1 = enable, 0 = disable)");
 module_param_named(uvd, radeon_uvd, int, 0444);
 
+MODULE_PARM_DESC(vramclear, "Clear VRAM given to new buffers, rv7xx only (1 = enable, 0 = disable (default))");
+module_param_named(vramclear, radeon_vram_clear, int, 0444);
+
 MODULE_PARM_DESC(vce, "vce enable/disable vce support (1 = enable, 0 = disable)");
 module_param_named(vce, radeon_vce, int, 0444);
 
diff --git a/drivers/gpu/drm/radeon/radeon_ttm.c b/drivers/gpu/drm/radeon/radeon_ttm.c
index e7ab8162ac69..c41e2caf2119 100644
--- a/drivers/gpu/drm/radeon/radeon_ttm.c
+++ b/drivers/gpu/drm/radeon/radeon_ttm.c
@@ -185,6 +185,34 @@ static int radeon_move_blit(struct ttm_buffer_object *bo,
 	return r;
 }
 
+/*
+ * A buffer that gets VRAM without a move from elsewhere would otherwise show
+ * whatever an earlier user left there. With radeon.vramclear=1, zero it
+ * if the DMA ring is running.
+ */
+static int radeon_clear_new_vram(struct radeon_device *rdev,
+				 struct ttm_buffer_object *bo,
+				 struct ttm_resource *new_mem)
+{
+	struct radeon_fence *fence;
+	u64 addr;
+
+	if (!radeon_vram_clear || bo->type != ttm_bo_type_device ||
+	    !rdev->asic->copy.fill ||
+	    !rdev->ring[radeon_copy_dma_ring_index(rdev)].ready)
+		return 0;
+
+	addr = rdev->mc.vram_start + ((u64)new_mem->start << PAGE_SHIFT);
+	fence = rdev->asic->copy.fill(rdev, addr,
+				      new_mem->size / RADEON_GPU_PAGE_SIZE, 0);
+	if (IS_ERR(fence))
+		return PTR_ERR(fence);
+
+	dma_resv_add_fence(bo->base.resv, &fence->base, DMA_RESV_USAGE_KERNEL);
+	radeon_fence_unref(&fence);
+	return 0;
+}
+
 static int radeon_bo_move(struct ttm_buffer_object *bo, bool evict,
 			  struct ttm_operation_ctx *ctx,
 			  struct ttm_resource *new_mem,
@@ -207,6 +235,11 @@ static int radeon_bo_move(struct ttm_buffer_object *bo, bool evict,
 	rdev = radeon_get_rdev(bo->bdev);
 	if (!old_mem || (old_mem->mem_type == TTM_PL_SYSTEM &&
 			 bo->ttm == NULL)) {
+		if (new_mem->mem_type == TTM_PL_VRAM) {
+			r = radeon_clear_new_vram(rdev, bo, new_mem);
+			if (r)
+				return r;
+		}
 		ttm_bo_move_null(bo, new_mem);
 		goto out;
 	}

-- 
2.56.1

