Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909908;
	b=t1oFvY+N1/yVlgEjuVks1V0o1AQvFcXON7wjnpKuBCnBOGYqv8P2lqGBZrNN+EZ7PRiV
	 Mt4pYfD69nXOANWWMni150eClKSULcIPKHCah2h/WiN0fXB7sg5HDBqowXiT3lhn1vs+I
	 1tB9O0woqpUuxKG5la99A7ua9/rO7Ualv6ke8ZaNQOMWJf+8xXjuKVbYaAxhzIBrO4bS+
	 CyI//TPu+KX2gme/L/ywODa72FI9MIpoNdLtrpn7+Ou14qU1Xp5Qyfcy+UD0loAwXzfWn
	 g4pA/89KFbPmo4rPEwSuiT0LUdoY6edajIY0UUsZx5i9Bw5ARVtESJHRxmxnnMg3X7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eg7VBH25fJr0Zi6hpRGj3VdKJI8JFpqsMfVxW6woTA0=;
	b=q3F2KDvpQzXRrpM9lHEffthllmyn0Cb37nNR3+lSt/+piKGn9bWKGl5wdO71qPUaFG5G
	 wlBZ9dX6K7ekyWWuWPVekPCdbKmdbBt+sV5tH3deajhy4VckCYBkyJOe5t23CFnPazggX
	 9OLHAi9PuzwEO3zR7XhNpo1a7tdoYDbujCoMd521T0TLT0NfilY0y8fouPaE0fFS35PqW
	 x7s5wsIqThkr8kWREt98Bqh14wimtbf3umneAn3Pz/kSqhti4xuz3gGszEjp/7uKa+tkx
	 Ig7LzuiB2LsUqKrUiEjx6JJ8MJouQVpRO7cOPsIIDOjZ2Uy1fBXUWtZ87AuyXtrVe+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvTkhhf5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D43D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D43D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvTkhhf5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so4646345e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909906; x=1797514706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg7VBH25fJr0Zi6hpRGj3VdKJI8JFpqsMfVxW6woTA0=;
        b=fvTkhhf5naxM+dVTRJlxtBgXT0akVVEKVqXJe1iSHw2HTXR3Fp3YUNijBcP5YNzalB
         F850AOwFwJQm1rY3/EgclaUBCCguxl+Bj8+nzMcpupLnrHww6ajqHbO8vErfiajr8nXr
         ggX8/OFi2txLjxCq5rZYB6xeNlB6lz2ocGwAWXQ3qZHz3+2vcVdBtdIH84x6WlmTWJv+
         grJaUUGyGEpR+8g1ynv7ttJaz6YglMWXAxfBlhRt2gxfNAAdl/HCxeg4IS2P/nVbEV1+
         FRWacxhpKpby77i0eDmCH1n/LNByZapjfIFsODpEx5w8uoZpfXmrQe8vYl2EEjiQu7V1
         u7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909906; x=1797514706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eg7VBH25fJr0Zi6hpRGj3VdKJI8JFpqsMfVxW6woTA0=;
        b=RfFBAdM3X/ew3jIlk7sKBqlZHY/2XE/LHgtpZilUon2Aw7v0MO2E403nqO7FYczlVa
         mLwzBX7F/87s9ZdQg97a95jber2HTM7YZk2KJUgnVnfx/xbhDKZdqnv0MQm/GPxKqPvL
         8hTDZkSirby5T3G5J/s34QvEtKb19mZ/Aro2CzZM/zTAwL3W7ygfArwH9pdTVZrDkLiR
         vusEjy2QJbNvQxl2GOFBn7koVuzj6ou1hNpr9Y7pOyCcaGDYs0UxhvQuPww1MQ3XIDxS
         EP1PYF5/91rcmf6pVo8ADHAE8RC1OJJdwf8zkBbE/ycUuaeBWfGWYiOF8e9ubcAzxeFE
         WY+A==
X-Forwarded-Encrypted: i=1; AL+hErE/lvLJy8vtT23uzstIkzpWiL0Vm0c8jTi3KxquZ+MynY4X8ko2CsQw7XzMX9rUydN+3Slc4q3ZZi7meq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BsLKKLRP6gIIBGl++jHcWb8aoohHUERO7FD7Wa4c5bbbFfNNa
	HcN7Fr7pz1CwnCzRKKIkoHNFqeVz8JqkpUp6+CcRJhdJfw/TalrqbnmM
X-Gm-Gg: AZFdTZeqHa5gxLCjG1BM1RPgu/XOBOsyAY+2I7bzRyLUINqyjVZMT2Dl2xbBpTXJ5B3
	LDmnlkz1vz/ppax1XVrpQQ1r0r/YgFLzyZT2tCwa0VVf3huA8OMC4NP2MeDMJ89oRMfShpkHM2z
	9uowPmP8fDoZG3axJkxjRdWVAIVr0kAElvKd8MzsmWaxS9bDmCgkSywmOda+36pcO7jUaekJEfA
	nBJJoO9+E3Xnd93tAbyopZbE2nxT2pqtiV5QLtlp19T7L+Ay2/596dd2zFflPOP3SRWNtv1PVPV
	+adFrJA1ia4IR8LpQMSxMsvmPh3irofKk21KPqqhswlr99NBq32x2CrN+F46DZe23yPdLub8uZl
	XR4siOLA9LFtA9FHWUQ9RJ45LbxC4L+y8Zq13Lb56jIX+TAiQtr8wCFb5xxK4Dk6h/FlgcfPd6I
	hZzXMfu0IJ11QoyCgcuZOrWmP/GxieUcheLh9xaU20ysS+21sVjGI4LT7m07aN+2ca2Nh9KX8g8
	frjhQfRXb5O6kcq3REyfE3DVYYzNTtgaKBRYcjDimmJIylay1iHq/QYtqWaOI5WZXT+ue38Hgfv
	2rBZIl3u6/LQ/gRN+wJaiiFnXlJE5yDKBZFjWIOTRytX9p+tiY2r9zOO/i1u6Ov8KjJVSvbsDd5
	34SBGfkhLr0fFoh0=
X-Received: by 2002:a05:600c:a00d:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc0ed28b87mr119388605e9.31.1796909906206;
        Thu, 10 Dec 2026 05:38:26 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6d5asm79974535e9.7.2026.12.10.05.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:38:25 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: harry.wentland@amd.com,
	sunpeng.li@amd.com,
	alexander.deucher@amd.com,
	christian.koenig@amd.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	austin.zheng@amd.com
Cc: siqueira@igalia.com,
	ivan.lipski@amd.com,
	gaghik.khachatrian@amd.com,
	dillon.varone@amd.com,
	chuanyu.tseng@amd.com,
	linux-kernel@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
Date: Thu, 10 Dec 2026 13:38:22 +0000
Message-ID: <20261210133822.555802-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

dcn10_dwb.c has been dead code since it was introduced in
commit 345429a67c48 ("drm/amd/display: Add DCN2 DWB") and it may have been
checked in with the commit accidentally.

No Makefile builds it, and no C file includes it.
Let's remove this dead file.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c  | 131 ------------------
 1 file changed, 131 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c

diff --git a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c b/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
deleted file mode 100644
index e9efbb49586e..000000000000
--- a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
+++ /dev/null
@@ -1,131 +0,0 @@
-/*
- * Copyright 2012-17 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- * Authors: AMD
- *
- */
-
-#include "reg_helper.h"
-#include "resource.h"
-#include "dwb.h"
-#include "dcn10_dwb.h"
-
-
-#define REG(reg)\
-	dwbc10->dwbc_regs->reg
-
-#define CTX \
-	dwbc10->base.ctx
-
-#undef FN
-#define FN(reg_name, field_name) \
-	dwbc10->dwbc_shift->field_name, dwbc10->dwbc_mask->field_name
-
-#define TO_DCN10_DWBC(dwbc_base) \
-	container_of(dwbc_base, struct dcn10_dwbc, base)
-
-static bool dwb1_get_caps(struct dwbc *dwbc, struct dwb_caps *caps)
-{
-	(void)dwbc;
-	if (caps) {
-		caps->adapter_id = 0;	/* we only support 1 adapter currently */
-		caps->hw_version = DCN_VERSION_1_0;
-		caps->num_pipes = 2;
-		memset(&caps->reserved, 0, sizeof(caps->reserved));
-		memset(&caps->reserved2, 0, sizeof(caps->reserved2));
-		caps->sw_version = dwb_ver_1_0;
-		caps->caps.support_dwb = true;
-		caps->caps.support_ogam = false;
-		caps->caps.support_wbscl = true;
-		caps->caps.support_ocsc = false;
-		return true;
-	} else {
-		return false;
-	}
-}
-
-static bool dwb1_enable(struct dwbc *dwbc, struct dc_dwb_params *params)
-{
-	(void)params;
-	struct dcn10_dwbc *dwbc10 = TO_DCN10_DWBC(dwbc);
-
-	/* disable first. */
-	dwbc->funcs->disable(dwbc);
-
-	/* disable power gating */
-	REG_UPDATE_5(WB_EC_CONFIG, DISPCLK_R_WB_GATE_DIS, 1,
-		 DISPCLK_G_WB_GATE_DIS, 1, DISPCLK_G_WBSCL_GATE_DIS, 1,
-		 WB_LB_LS_DIS, 1, WB_LUT_LS_DIS, 1);
-
-	REG_UPDATE(WB_ENABLE, WB_ENABLE, 1);
-
-	return true;
-}
-
-static bool dwb1_disable(struct dwbc *dwbc)
-{
-	struct dcn10_dwbc *dwbc10 = TO_DCN10_DWBC(dwbc);
-
-	/* disable CNV */
-	REG_UPDATE(CNV_MODE, CNV_FRAME_CAPTURE_EN, 0);
-
-	/* disable WB */
-	REG_UPDATE(WB_ENABLE, WB_ENABLE, 0);
-
-	/* soft reset */
-	REG_UPDATE(WB_SOFT_RESET, WB_SOFT_RESET, 1);
-	REG_UPDATE(WB_SOFT_RESET, WB_SOFT_RESET, 0);
-
-	/* enable power gating */
-	REG_UPDATE_5(WB_EC_CONFIG, DISPCLK_R_WB_GATE_DIS, 0,
-		 DISPCLK_G_WB_GATE_DIS, 0, DISPCLK_G_WBSCL_GATE_DIS, 0,
-		 WB_LB_LS_DIS, 0, WB_LUT_LS_DIS, 0);
-
-	return true;
-}
-
-const struct dwbc_funcs dcn10_dwbc_funcs = {
-	.get_caps			= dwb1_get_caps,
-	.enable				= dwb1_enable,
-	.disable			= dwb1_disable,
-	.update				= NULL,
-	.set_stereo			= NULL,
-	.set_new_content		= NULL,
-	.set_warmup			= NULL,
-	.dwb_set_scaler			= NULL,
-};
-
-void dcn10_dwbc_construct(struct dcn10_dwbc *dwbc10,
-		struct dc_context *ctx,
-		const struct dcn10_dwbc_registers *dwbc_regs,
-		const struct dcn10_dwbc_shift *dwbc_shift,
-		const struct dcn10_dwbc_mask *dwbc_mask,
-		int inst)
-{
-	dwbc10->base.ctx = ctx;
-
-	dwbc10->base.inst = inst;
-	dwbc10->base.funcs = &dcn10_dwbc_funcs;
-
-	dwbc10->dwbc_regs = dwbc_regs;
-	dwbc10->dwbc_shift = dwbc_shift;
-	dwbc10->dwbc_mask = dwbc_mask;
-}
-- 
2.56.1

