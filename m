Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584525;
	b=vNse4Z7KgzVUquMIhx46KtYFOCJrs5UOODpPP+v9a8QSF/B9QMEu/5r9KLfK1dgi+0Ac
	 euRZ+WxO0UxOEdCuXAfYWe1sH3VHlicZdqBd9WFwoL4vUaST7FXSY17jrXNO5BtvM9sr3
	 vEhYaqJLjBCCEquYBrwZAeuL7+griGqoUsrNfmBEaBaAmDs8ImUAbactVS7pyHpoz7Gef
	 tZHQopn3MErmBcxTXwIDxU1Lc4XCKIE3ZO0MlqBr7o76/0ZboQ+N0IAaERAWq1zmGZn5h
	 MPwIBX0MXYg1U/OcPzYEykZXbFLA6ti8me0ULcx0CzffqT4lFdojC35wQcliFix3PcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584525;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=smujn7xb5YBPn8n2srzutRXTVMvQ2GeBe+/NL91/Q24=;
	b=PdLwUAI4oUmsEjox9/DV6mfDrY+XkSBhy+C8+WcIlDV15qkUJ16wmp+Q6dt20flQtodk
	 jhwuG1QV4Uk/ZGXDolzzopD8Yq23mETd5y9BG+kVwqQrPzWsrD462DrdrIsL4ea4mRFEC
	 xWY/Sa6AuEpBnZV53EqhzmWuH8fSWXEqrxPmi3Q6whVZYPRC97xI1a4YMyk/pwK19bPT7
	 PKWqRTTzR10dGWSe0FmNatNLwiEcVf22Qfqnq2aPb/2Hm2xdlETlQx6+c7J1wksTEQkwK
	 JAH47DdChealOUE0LFyyYRWD3ZJVRUOq4EdDlOzibsj6BqQwOxxjqhMZAOv3p1B1HIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fe59O8yG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6198E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fe59O8yG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6F31F000DA;
	Fri, 18 Dec 2026 09:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584525;
	bh=smujn7xb5YBPn8n2srzutRXTVMvQ2GeBe+/NL91/Q24=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Fe59O8yGLtsDL0oFF/TejcmBFxrkU/mJOtKAj9s9+6pfh8jISUCTiYmdx8ceb5d1F
	 dRqbpP0XhBA11duqzXVvEjkDm87j4Lt1qMyAJaQ80CLEs/iA1pL4ygxgZx26rPjS7j
	 Owhy/ZUnq1V2LgDv/szEZI4gHrkZu+wangB/UiZIepJBGdNfFcPw8bPCOHqzC96qqR
	 QLcipc+HpBnynolp295L05SIVt7/95VLCPfGdBK8Mfze3dH53pygOMx+v5judTzQiq
	 trxsyeby/FkJr2wDYXWhyrCmqx3P/8dvt6CnBiEXzju58rUKIeUFsaiYrhDSBdc1Vf
	 M9INNUN4CGqoA==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 10:01:39 +0100
Subject: [PATCH v15 7/9] drm/msm/dpu1: Carry the mixers over to created
 CRTC states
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
Message-Id: <20261218-drm-reset-state-flag-v15-7-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
In-Reply-To: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Jocelyn Falempe <jfalempe@redhat.com>, 
 =?utf-8?q?Jonas_=C3=85dahl?= <jadahl@redhat.com>, 
 =?utf-8?q?Michel_D=C3=A4nzer?= <mdaenzer@redhat.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Sebastian Wick <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, 
 Victoria Brekenfeld <victoria@system76.com>, 
 Xaver Hugl <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, freedreno@lists.freedesktop.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5457; i=mripard@kernel.org;
 h=from:subject:message-id; bh=D7xaEpmQUUDeRHkOS8PfEvxyrTClRtLzKze0x+NEGyA=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkq34pSryi9ld96YY3kDtvvB674bW/Xd569dPqV+kmcz
 juPTl54sWMqC4MwJ4OsmCLLE5mw08vbF1c52K/8ATOHlQlkCAMXpwBM5GMwY8M55jIG7WCzo+G/
 VTmjfFe+YPDx6TmpvMs5PmQRS5dSnNGRD06/Pwm92LHyeNSOkAlXWBnrq3fOqhaNmq/Lf2D64QW
 /Yx8kTfTSUb/QbLptCu9iGbWgl37n3VbmPAz8GVFQfOl27t0zAA==
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D

drm_atomic_commit_fill_with_defaults() builds its commits out of
states created through atomic_create_state() instead of duplicating
the current state. A created CRTC state comes with no mixers, while a
duplicated state carries the ones currently assigned, since the
duplication copies the whole state.

dpu_crtc_atomic_check() only goes through dpu_crtc_assign_resources()
when the mode, the connectors or the color management properties
changed, so a CRTC that keeps its configuration with a created state
runs with no mixers at all.

Copy the mixers of the current state over when the new state has
none, like a duplicated state would have carried them. This is a
no-op for duplicated states, which already have them.

Only do so for a CRTC that stays enabled. dpu_crtc_assign_resources()
returns right after dpu_rm_release() for a disabled one, leaving the
mixers it just released behind in the state it was given, and those
must not be handed over to a new state where the consumers that don't
check the CRTC enablement could reach hardware reassigned since.

Signed-off-by: Maxime Ripard <mripard@kernel.org>
---

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>
Cc: Jessica Zhang <jesszhan0024@gmail.com>
Cc: freedreno@lists.freedesktop.org
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 77a2d1f6700d..121581a19458 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1524,24 +1524,64 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
 {
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state,
 									  crtc);
 	struct dpu_crtc *dpu_crtc = to_dpu_crtc(crtc);
 	struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc_state);
+	struct dpu_crtc_state *old_cstate =
+		to_dpu_crtc_state(drm_atomic_get_old_crtc_state(state, crtc));
 
 	const struct drm_plane_state *pstate;
 	struct drm_plane *plane;
 
 	int rc = 0;
+	int i;
 
 	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
 
+	/*
+	 * The CRC source is set on the current state by
+	 * dpu_crtc_set_crc_source(), and a duplicated state carries it
+	 * over, along with the vblank reference taken for it. A state
+	 * created through atomic_create_state() comes with
+	 * DPU_CRTC_CRC_SOURCE_NONE, which would stall an ongoing capture
+	 * and leak that reference when the capture gets closed, so carry
+	 * them over too.
+	 */
+	cstate->crc_source = old_cstate->crc_source;
+	cstate->crc_frame_skip_count = old_cstate->crc_frame_skip_count;
+
 	/* don't reallocate resources if only ACTIVE has beeen changed */
 	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
 	    crtc_state->color_mgmt_changed) {
 		rc = dpu_crtc_assign_resources(crtc, crtc_state);
 		if (rc < 0)
 			return rc;
+	} else if (crtc_state->enable && !cstate->num_mixers) {
+		/*
+		 * A CRTC that keeps its configuration keeps its mixers.
+		 * A duplicated state carries them over, but a state
+		 * created through atomic_create_state() comes with
+		 * none, so copy them from the current state like a
+		 * duplicated state would, to make sure the checks and
+		 * the commit see the mixers in use.
+		 *
+		 * Only do so for a CRTC that stays enabled:
+		 * dpu_crtc_assign_resources() returns right after
+		 * dpu_rm_release() for a disabled one, leaving the mixers
+		 * it just released behind in the state it was given.
+		 *
+		 * mixer_op_mode isn't copied: _dpu_crtc_blend_setup()
+		 * zeroes it before use, and it can be doing so on the
+		 * current state from the commit tail of a previous
+		 * nonblocking commit while we get here.
+		 */
+		for (i = 0; i < old_cstate->num_mixers; i++) {
+			cstate->mixers[i].hw_lm = old_cstate->mixers[i].hw_lm;
+			cstate->mixers[i].lm_ctl = old_cstate->mixers[i].lm_ctl;
+			cstate->mixers[i].hw_dspp = old_cstate->mixers[i].hw_dspp;
+		}
+		cstate->num_mixers = old_cstate->num_mixers;
 	}
 
 	if (crtc_state->planes_changed || crtc_state->zpos_changed) {
 		if (dpu_use_virtual_planes)
 			rc = dpu_crtc_reassign_planes(crtc, crtc_state);
@@ -1580,10 +1620,27 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
 
 		if (!pstate->visible)
 			continue;
 
 		dpu_pstate->needs_dirtyfb = needs_dirtyfb;
+
+		/*
+		 * The bandwidth and clock of a plane are only computed
+		 * when it is committed, so the performance check below
+		 * relies on a duplicated state carrying the ones of the
+		 * current state. A created plane state comes with none,
+		 * which would make the check see a CRTC that needs no
+		 * bandwidth and lower the interconnect vote at the end of
+		 * the commit while the planes keep being scanned out.
+		 */
+		if (!dpu_pstate->plane_fetch_bw && !dpu_pstate->plane_clk) {
+			struct dpu_plane_state *dpu_old_pstate =
+				to_dpu_plane_state(drm_atomic_get_old_plane_state(state, plane));
+
+			dpu_pstate->plane_fetch_bw = dpu_old_pstate->plane_fetch_bw;
+			dpu_pstate->plane_clk = dpu_old_pstate->plane_clk;
+		}
 	}
 
 	atomic_inc(&_dpu_crtc_get_kms(crtc)->bandwidth_ref);
 
 	rc = dpu_core_perf_crtc_check(crtc, crtc_state);

-- 
2.56.1

