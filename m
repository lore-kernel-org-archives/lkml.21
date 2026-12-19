Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693280;
	b=3k09vxYPfwHgoCkN5IDoQht/MeR6nPpg0nvmI/vLPUpGrti+TUa2Xb3e1cXHc5NspiPd
	 k19zhsL9SJ2LcUL9Ig0XxRwCjgSQLn2kyP/VTOF3Jhfl+kBUaef2wITbk+K81qIcM6hOi
	 +ID3uQqqqjKOQnwaFESNDd+Ce6Kj5ncZLnB9JZL6bDVHdlDgJbc2IsbeIlaLSKhOYFlBg
	 XUJ4nhrcNRQyDaZMw/LdcbOAV1+pNOPKGzNyzbVIQnbFc2XV87v+QPyIrM59yRy1R5o5l
	 tPMRIhj/ZmEqkbaweriC9+RO9zJ9G5ODzEiAfF+qumVFd8vuqrhtlYDTR9Uct28+6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693280;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LYRwPwSNxkgTCLFp564ER4TElk+lS948BC5XlACHZ7g=;
	b=QZdXaFEpVLZ2jUGYmxyElJ5zNkKRR02oIRPkZh+xwOkmVQlGL2rH4ezbWMT2fAm8lw2W
	 dOD1B1TJKVGrhArOd7qC2XPTTTIUAIljj+j/OJeqkir1mEtBGqQqZJciprSbv1C6uvoyO
	 qst65zbMClricqU+N02bya2McWs4iXQ1ym7kU9qevL1S7HwuSOXS2ZEKR8t0stg07dBu4
	 4jZdwzx8i61CxM+ZtEKk8GL0ZK/p1eseoHtF8nsW+tYOzre1J09DQg41lTItHln5ic9XR
	 8eou4PqkBxWO/Hf6iV6sgInL3FlrlDSkWfd0M3U1B/fUkebBq3N+rfehNQ5K+F7eqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=EM3X1uEO;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94069606A332;
	Sat, 19 Dec 2026 15:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94069606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=EM3X1uEO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693277; x=1797952477;
	bh=LYRwPwSNxkgTCLFp564ER4TElk+lS948BC5XlACHZ7g=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=EM3X1uEO/nwK5XhbZzSWqdJufgrbzMIQdA/cGYU1OGMfAk1XULS70C5DcuUFgYAOz
	 N8As1brPI7LSbxYhFpJluWClQSZoVyIIjjUjbvnPgZ7GbRhPW7Ckdx6VePj8LNL4w0
	 8GXpsD/0IRzEJvHWsVczmyHdMPp2/97HJa71Bbu/U4OjBB/ddWFiUk6d93QQvOJxi+
	 o3S1zlR+SSrUOY6NNR+HafE2BDN6bfCWbyFa5xZRSWe08IJZHI+4CMxgDS//BizJvV
	 Lrcqp4DZ6tj0YYNFVHQ2nZCrg3VOhLwqcxNxL+X6mQweAdTNT/8FbFPwkajy5olnL8
	 n8jIw+1ZHmuAw==
X-Pm-Submission-Id: 4js7NR5bFZz2ScNw
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Sat, 19 Dec 2026 16:14:21 +0100
Subject: [PATCH v4 3/3] drm/msm: drop the CTM modeset hack from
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
Message-Id: <20261219-dpu-no-resource-swap-v3-v4-3-bc2ca86ca387@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
In-Reply-To: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 "Beat M. Liechti" <beat@softbase.tech>, 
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

