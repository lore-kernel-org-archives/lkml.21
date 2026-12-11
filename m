Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972219;
	b=gVzQrhub9hUmSSCy22GfUKRcUuI6bbam3z/BDpThhB5xbT1CyBDZMwlSG5cxAO1bmod/
	 LxnWD2QCe6MYlyUMO8TkLz3QijAbWcNlFG1tALDwEH4kBVIuTj2QN51DeUdO+XONknFr0
	 1tg5irHCbiBQ4iTybCXgYBwn7XkEusIc9lZ0WmuCED9g5le+wwvM3esDECsKLae7VLYDG
	 ighU7PMbuQJ8esEv3yLLBlV9EQBzrr6z3FrmABaGOavSdb00r/8CVHmDAa8jVwZ6TYsz7
	 6JQvZBY/3HKwQH7sumE6XQFv6jIOwyvKB+SyNojCy7V4sPvhrq/Q72uG2lAF8YJTgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972219;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dD5ndxPq50bRmllA0eZqUdA7rHDRIQfjEe2c2VdiHLM=;
	b=krr+1jpH/QTPFQakKlIZsPLUwG6rWcBQgpskcrnaeYafrv2A3VvOwq4StWDQFB8jlL/F
	 YcH1acaZTQhOIMvRiy2wIoFqCUTYhF5tnx6+HeTkB/ppI4N0lCVLVtSP8H9c4gTaiFF6Y
	 NfN/HE12yAUEXL6Bwe6sgBFNp0eFUvBpvB78xx3tOdPenS8Ci3XK6I2xRLk/ybLaJ8WGb
	 5DqjZNi1F9YThBu6w0YqW9dM2sNRr7Hz8Su1DEzMyIuG+U+TA8IjIlPnzQ3uVkg7JaruD
	 WeTV2q7Ej7Xyq9cl8qUHKma5vgJii2fyVAB864pv5ZxAs4y5FnKZJ6UeSq4F+VVLHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=ih0Ynti2;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0321B606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0321B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=ih0Ynti2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1796972217; x=1797231417;
	bh=dD5ndxPq50bRmllA0eZqUdA7rHDRIQfjEe2c2VdiHLM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ih0Ynti2LdMmpyNyK5fj03HXXoiHlEOHLFS2IVeC9MdXbaDgSAIIs2hSvXd3MiOjn
	 Y0+1zDjg6Ng5rkA1hCQk4huv2/K5esy+FB7TWYUJGd/tal64LS+hs+GFEHjEbQSRL4
	 q767ibnWmhbaBG00tjjWEOv3yPT6Ses8/tYFASlXOC8Uwdh/SR7knuQRod1K9CdbpE
	 zIdHjv7qzuuGObk4U43+KbYFzrTU4iMRaTQHKouudMTx4TgcviXlbd5jDvhWJI7hD1
	 mJKKANeoMiaHK0v70d/737lLyp0oF1cfHLu78tuwbTdQLucxnkjwIms+sJZdhwEAFN
	 ANexQ8n9OMebA==
X-Pm-Submission-Id: 4jm0jy4L3nz1DDqv
From: "Beat M. Liechti" <beat@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	"Beat M. Liechti" <beat@softbase.tech>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 2/2] drm/msm: drop the CTM modeset hack from msm_atomic_check()
Date: Fri, 11 Dec 2026 07:56:32 +0100
Message-ID: <20261211065643.14520-3-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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
without CTM or GAMMA_LUT and without DRM_MODE_ATOMIC_ALLOW_MODESET now
fail with -EINVAL instead of silently becoming a modeset.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DP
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

