Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136908;
	b=EM5eOIERgEQLQOSeq5XdB/0Aq8Xqh78uvwbtxurY/UfmibBpXjz+RXfwlVodgk/Kwhxy
	 ltzfgmMLiiefjlr3XRJBOmJhLiByw2/oLER3JKwZQhA11dohMU9i95PXxFrH1Yzoh7+Is
	 MZHPzphELG+V6t4+Orq6vCo+gPScx0bOHD7X2TSNyEwpEPPSlygiTI7CtgOXn2o0wCg1M
	 XHno7InNmXkqfD28fYdHTNYyxZkCFnFoL1iQQCUaE39Zo1ATML10/QnL4tyWqvXy8fpsw
	 ByDKDFqSCEOF4At4qCnLRZAn55/VahVm7utQYrpvp9TMs5B0A8NVqPGNk6Osk1APYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136908;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LYRwPwSNxkgTCLFp564ER4TElk+lS948BC5XlACHZ7g=;
	b=cET47mLf9igJcelalgFb0bWRZdZVuU1xVYYDgIMFGC0x3Op6CJ1bb7/8V9EqUYMj9N4r
	 FrBEU4/ZAIxczmjGL51hBHjn9u6+Dv6Ksk+I0YuRbesUECKcdq4xXgrHsx/meK63Ol0Z3
	 rl+AWuM1xB/FzvnUZ2YrobdmmoKtukvqnXLTCWh0FNHBdP4W/Kuh7XZwOS5zZptMI4o7B
	 E+TYMi8vYpvcx0Y3r98jiVkUFQ0wVLgr3AxqIXDRIlCwDWCiJFh1BvJKh1wgQmM0U9I9b
	 oWGdvemxlSw8rJDOtnElExkBIsPQmitWAuzno4cniLBFzsUiMXwlFnEsAKx1G+JaDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=zeL6syiC;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3688A606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3688A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=zeL6syiC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1798136906; x=1798396106;
	bh=LYRwPwSNxkgTCLFp564ER4TElk+lS948BC5XlACHZ7g=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zeL6syiCBoN/323TRcpJ1CQMJ0SE12w3ww+SSVAYpG6GKB0BOfs5fr08ksc8XBX6x
	 slZkZtddeltE021cR1/4tlU3c6Nr3VCEUsAa2ZDW516tnnyESpVBkMafTYV1bY30J8
	 PB4NdZA1hlsk8CXOiby7+pfzsc1uBSGeKb8c9S0+OdMN8/u/dkAbELYjVUWXu7LkXx
	 eaUmyJENrWud0seUAciQIqLloQfideXrXJ/siON0OMMcFtLi2wG4LHt8S+EoDaaHYs
	 UfJxR0d/6TfCsX0HwFcgAAklJJPy99SqHYPKw4beRfcxhN09UAZtxWAQIPjSs0zb5/
	 2RhXMVi5h0jCg==
X-Pm-Submission-Id: 4jwHRr3QHsz1DFGF
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Thu, 24 Dec 2026 19:28:17 +0100
Subject: [PATCH v5 4/4] drm/msm: drop the CTM modeset hack from
 msm_atomic_check()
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
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-4-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0

msm_atomic_check() forces a modeset, and sets allow_modeset on behalf
of userspace, whenever the CTM property of a CRTC is set or cleared.
This was added so that DPU could reserve DSPP blocks for the CTM.

DPU is the only msm display driver that exposes color management, and
dpu_crtc_check_mode_changed() now requires a modeset whenever DSPPs
become necessary, for both CTM and GAMMA_LUT. The generic check is
therefore redundant. It also forces needless modesets when the CTM is
cleared, or toggled while a GAMMA_LUT keeps the DSPPs reserved, and it
overrides the userspace decision about modesets.

Remove it, as the FIXME suggested. Commits that set the CTM on a CRTC
without reserved DSPPs and without DRM_MODE_ATOMIC_ALLOW_MODESET now
fail with -EINVAL instead of silently becoming a modeset.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DP
Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # SM8250 (Xiaomi Pad 6), DSI + DP
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/msm_atomic.c | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index a8babf1db..7b480981b 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -185,22 +185,7 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 {
 	struct msm_drm_private *priv = dev->dev_private;
 	struct msm_kms *kms = priv->kms;
-	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
-	struct drm_crtc *crtc;
-	int i, ret = 0;
-
-	/*
-	 * FIXME: stop setting allow_modeset and move this check to the DPU
-	 * driver.
-	 */
-	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state,
-				      new_crtc_state, i) {
-		if ((old_crtc_state->ctm && !new_crtc_state->ctm) ||
-		    (!old_crtc_state->ctm && new_crtc_state->ctm)) {
-			new_crtc_state->mode_changed = true;
-			state->allow_modeset = true;
-		}
-	}
+	int ret = 0;
 
 	if (kms && kms->funcs && kms->funcs->check_mode_changed)
 		ret = kms->funcs->check_mode_changed(kms, state);

-- 
2.53.0

