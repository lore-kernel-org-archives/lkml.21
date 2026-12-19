Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693276;
	b=SnclZquC75y7U+MVZe+M/8B8wbleHJKifvr8HPqMDIjNugYXnyIZe9VOEIHQg8zUJuUR
	 uAyyKOI5FThlkzdgTdyr2iVNJer+Mk/vdgQ7RiGvu/Ln6n6lYhsgxOFnSywX/Klyf+Qgw
	 dXUCHF5qit+mBAd4nnWlJ4HU6sW+IfxZdSMA1EcgDVSOVaoFn7Nx4q4/3uYnT9mUBV/cH
	 MGeZM61uuB3EmolatA7zAqAZzXBu1RCP5ny0eyanXqgtc3rFIaekcbg/4XW2GYHdLNPqa
	 HMfy1hN04nHNoSQAh5w1tbFLAk64uXtCT3Kd/bBUiDFAC7EilKPs2s+N8lior5YjfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693276;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=xLFclkZCovpH1mqx9j9rLLNCfur7/X3DhNv712i2gMw=;
	b=x0CIOpBTSa3typugKYAQXlYcn2AtgJ3TcFpbpVyhveW+Le/47bdcu/JnXoIQdE1dPAfl
	 HpHasOiH6uwV+WMJGzqNSsrA08KMDjloEP/UgTF/STuPIp0P7/T92A1TmVan6dCADtyo5
	 PK6hvu6LMsBgUPJFMwBI69nua3y2VV4NqTiRJPV6inq331JMz6PSSDf3LjmVIGfHWDwVw
	 azbZyipGbvlrcxkUPRF1YhNkCVpTgdZttbLNGIimmAijBoM4sZUGtjSDB5IPbB2DmHQYH
	 ViCklbtGxF/Yqz1C1gT0SjYFgiswV6+bQs9dDf0PnZPzEfTmcTb3UhjTwMtOn7fu7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=P9piTXS+;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59155606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59155606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=P9piTXS+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693272; x=1797952472;
	bh=xLFclkZCovpH1mqx9j9rLLNCfur7/X3DhNv712i2gMw=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=P9piTXS+timuZh+OMtUtLVdfjTSzmUdjbojurXHad3DIReVPAJkZ+rsy+JdSdu3qA
	 9g0lwgvx9dsI6B6TWonwtI6H4NnhYTP6cJ7Kyj1duWv5GLUZ3UhTuslNiC3f1Y0dC7
	 t9arlqLCytILwvIdTRRoFVx3WCpwPCrly5hQ82ipmxljEo9UiQ1U2WogO5rIhmHcsY
	 kO2zs5UKxWoQWOauWaQ2KBOraufgsxkLFjoZPGwJUjVh7tDtAQcTj8+7tAoi2QK0Mf
	 ENvMDrZjijyd8SRA0vuy+OWoAuAYAaDmSOdVvkaWK2ia84OAWbuTRUGuxZm+0fGL7o
	 /rWd/v51LMIfA==
X-Pm-Submission-Id: 4js7NN3qrrz2ScdJ
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Sat, 19 Dec 2026 16:14:20 +0100
Subject: [PATCH v4 2/3] drm/msm/dpu: don't reassign resources on color
 management changes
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
Message-Id: <20261219-dpu-no-resource-swap-v3-v4-2-bc2ca86ca387@softbase.tech>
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
 "Beat M. Liechti" <beat@softbase.tech>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Since commit 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide
GAMMA_LUT DRM property"), dpu_crtc_atomic_check() releases and reserves
the hardware blocks of a CRTC whenever color_mgmt_changed is set, not
only on a modeset. A commit that merely replaces the GAMMA_LUT or CTM
blob of an active CRTC can therefore move that CRTC to a different
CTL/LM pair without disabling and re-enabling the pipeline, and the
hardware keeps scanning out through blocks the driver no longer
considers in use.

This is easy to hit with GNOME/mutter on a laptop driving an external
display: closing the lid disables the eDP CRTC, and in the same atomic
commit mutter sets new color blobs on the still active HDMI CRTC. With
drm.debug enabled, dpu_rm_reserve() moves the HDMI CRTC from CTL_1 to
the just released CTL_0 while its encoder is neither disabled nor
re-enabled. A few seconds later the display SMMU reports context faults
at the refresh rate and the external screen fills with garbage. Opening
the lid again leads to a stream of "vblank timeout" and "frame done
timeout" errors and the machine has to be power cycled.

Color management affects the topology in only one way: DSPP blocks are
requested when either CTM or GAMMA_LUT is set. Stop reallocating
resources on a bare color_mgmt_changed, and instead require a full
modeset in dpu_crtc_check_mode_changed() when CTM or GAMMA_LUT is set
on a CRTC that has no DSPPs reserved. Clearing them needs no modeset:
the CRTC keeps its DSPPs until the next modeset, which is harmless, and
setting them again before that needs no modeset either. This relies on
mixers[].hw_dspp being cleared when DSPPs are released, see the
previous patch.

Don't set allow_modeset here: if userspace did not allow a modeset, the
atomic core rejects the commit instead of the CRTC being silently moved
to other blocks.

Fixes: 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide GAMMA_LUT DRM property")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 0860f7bd8..620cf2fb0 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1517,6 +1517,12 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_state *old_crtc_state,
 	    (!clone_mode_requested && clone_mode_enabled))
 		new_crtc_state->mode_changed = true;
 
+	/* CTM and GAMMA_LUT need DSPPs, which are only reserved on modeset */
+	if (new_crtc_state->enable &&
+	    (new_crtc_state->ctm || new_crtc_state->gamma_lut) &&
+	    !to_dpu_crtc_state(old_crtc_state)->mixers[0].hw_dspp)
+		new_crtc_state->mode_changed = true;
+
 	return 0;
 }
 
@@ -1536,8 +1542,7 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
 	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
 
 	/* don't reallocate resources if only ACTIVE has beeen changed */
-	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
-	    crtc_state->color_mgmt_changed) {
+	if (crtc_state->mode_changed || crtc_state->connectors_changed) {
 		rc = dpu_crtc_assign_resources(crtc, crtc_state);
 		if (rc < 0)
 			return rc;

-- 
2.53.0

