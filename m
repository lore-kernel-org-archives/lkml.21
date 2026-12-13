Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198044;
	b=dYaYVvKRAx0WzVBMbzxmDTJMu3Nx2d8DiFPpgj+GzHae+/b99KP775rn5y9e+3+1zAnZ
	 42c5IPtJJnP4D6KE4jIPv4eD+NV1OVm+YdYSXW6IBN7zy/vid71zRO6p3DCyS2EYhPgi8
	 i8qOvgHZvHSGdMfMklSSl3Cg0pnEmSfcS9v0wJ6vJ2u+CwIFKcoMaszlhzdaSPbNbRhir
	 Pevo89Kx7BWLSrLgAHRJFHugvLOAID3mqCRYCeFEa9LuBuuHB55qzOlwtXPAUKS9XZa1n
	 sNiEfrlshbE3irbtTQpxCbBwTVtbv44qQqyXpmKJyKYqEPTl6Ly/1LIhyKbb4NXwBTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h9wIs96U/9dwdepQWQUCvxUv28SQ7xRDdjm643q7kOA=;
	b=U+OgCoI7Lr0WMvDg+oJOK+ogg6oRnj+7nHC3S0q1+Hm43asqkkXZDCSurRha0tCLpWJU
	 9QOYg2Zm7XEFcn+vqNyZxs4+AKokMmA0Jm6iJuWoLqE8t2Y+hlDl3H0YnjMm7W2MEvwUB
	 y0udsvTGTYgLIkwMcqt0nGExqkWdZWUXIn4mchcA2FvFtTwHpK6hKVzkr0LxLWniyvzos
	 ObxVXYb0l9h0AUOdyQcy32MO9Lp6bz9Hiht6EQe2LXWxIBwNO1T3w7wqOHUtGwd1EtRac
	 XIgrxQMtDTerONaBrL1yfqwg//aVZRaXFkWsaR7u2eev0wA44XJG7fUHY8tA3h+2cFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5CZBPD1;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD920606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD920606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5CZBPD1
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f03eeda984so14499625ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198042; x=1797802842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9wIs96U/9dwdepQWQUCvxUv28SQ7xRDdjm643q7kOA=;
        b=I5CZBPD1dHAB/GtX301MyPNuculETHOqFOQuRKCv18lj36Ge6NIr2dx9PEMTs+JKxE
         OsADYzoIAZ6DWXRDKG5TCQO9pmQ+F8ty05ya96WEAvDx1weywnsJEBuYg8WMPowXYC2g
         7Ez8vhAVOnGoGXqBepuVR/N7IW09zKRAZgztqOMBAVhrKNMgihiRaKYRGee+63hEBNLZ
         tEney9I8jkoIop691b0+GpM6Ts1Nc9wzuJnv15tKtP5SshD0UMtEcYzKKL04ePyLgRes
         UyYejDS0ZUb5tb1LJd1dD9Udx/YwdOb5oAGVf+YqVu0IZ+in0kC8Wg6siYoN6/t2gBs8
         UKzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198042; x=1797802842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9wIs96U/9dwdepQWQUCvxUv28SQ7xRDdjm643q7kOA=;
        b=jBwtrXN1JWiWZZR+ubbwTE88VAy0Niw8zJ7vwQvUuqjYxHUr+SOTAiyQOOEpHaQGri
         lSxU71h1PGZPrcduPf3v8jCqjNBtajGfEyZ8qdmdZKCMt6q5K9KeE7g91R855KL2Eqpq
         lVHNMnqwB4X+XK8xkDKIkq7RX8H4sBwor7h/XfHr1Q3fpYKcqgcCQonEdoBfY4r3rs6X
         nJTGLcT1Q1XoU89EGUewxBOrtUoGf6yuzmi6R4sGvTNnhjsLPDLX6UNeikbUogvK8A2X
         r/Ghuq1ObBkWmYNeg84L0tuu6j8uweDN8nhPdzYVRSDPhVy1iyeR0iR6fd580pPDYEwx
         /20g==
X-Forwarded-Encrypted: i=1; AL+hErH6NmyHRU+Ux09j2H7vNavNRl0nAQoth1oFrPVSfVz9lpFFpkDpUn5dHo9scSyfrDvuN3E9/dZYY8X6lUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Y3ZwEwGwgOtQz5qFFjgHS+mbNhdXrOz2nvAXIZyY5L2mVeHm
	BFG1KoeK+JK4aNlBRLMazvkUha3NtILKV6aEy9Mq/+Ok95+ezk5MBOc=
X-Gm-Gg: AZFdTZffgIOsxZTJ5sN/9VBZKKsPNw4UGQtSKGvuv9VDLhic2VAtwaD5njQqPAhHvCq
	TXmyN8SR5xoDBMzp2rrlFbhmaorqogkdO5rnyT5JLV0bvQlSzhs+Ce439LeV9WiGw0JiXhFeJhh
	sARlcMNdaMBTD1HF3vSxo1q5cjSR8sKtwxB0Z8ohZKwo4VqP0HU2TmJrEPJvuZZ86UwO0BtzP3F
	JpuvswlpoMgMSVEaR4FDT7YDum4VHq+oVSn/I/IRyE67uORzSeMWIp/AODt2F+Bl+VMRIBCSHCd
	o6OSBe9XHgR4v82MOyIwXaQNgERxVS2Pydr+ExTaJTwD4RvQuq5kVwMx+ShVWC5d5mQScnL6TjD
	U1wshGVpwU+vyxd6AzmPU4cLuByvTE99KnbGz1Dw9oqcA+NvF1EI9ypg2gL7UbIootpXH/1jC79
	F1aCiJkB1SVh0WirdijAk/UEVphUqsfy8fXTtle+2ToJBW3mMckV4UX8LrVlsZcSvSrStoWj93F
	mZGQqRCjg7lAJw2Et/VbzQxGrY0hvEGHZ9+bw1ENyqES+EB62ShNZYmjpfJyyEfVScwDx3Tgg2l
	KvYdhxWWBmJmvCsurM2Y2ar3ZaFMI9Xf+lMhGvrLFYV8sLCH2xpJthpvtf2SUEDebwxb9lKmkLC
	p3NQw7C9DXkwMXg==
X-Received: by 2002:a17:903:41d0:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f4a929a7f2mr33866385ad.19.1797198042102;
        Sun, 13 Dec 2026 13:40:42 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm23245255ad.25.2026.12.13.13.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:41 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/msm/dpu: wait for an SSPP released by another CRTC
Date: Sun, 13 Dec 2026 13:40:32 -0800
Message-ID: <20261213214033.1491655-2-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213214033.1491655-1-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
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

With virtual planes, SSPPs are assigned to planes on every atomic check.
Once a commit that releases an SSPP has swapped its state, the SSPP is
free in the global state, and the next commit, possibly for another CRTC,
can take and reprogram it. The first CRTC however scans it out until it
latches its own commit at its next vblank. Nothing orders the two: the
helpers only track dependencies per CRTC, plane and connector, and here
all of these differ.

On an ASUS Zenbook A16 (Glymur, 120 Hz eDP panel and 60 Hz DP monitor),
with a compositor that uses one nonblocking commit per output, the cursor
planes of both outputs mostly use the same SSPP. Moving the pointer from
one output to the other about 50 times each way gave 14 underruns on DP
and 13 on eDP, with visible corruption. There were none with
dpu_use_virtual_planes=0.

Remember in the global state which commit released an SSPP, and make the
commit that takes the SSPP wait for it before touching the hardware. The
reference is dropped once the SSPP has an owner again, so commits which
keep their SSPPs do not wait and the CRTCs stay independent: waiting on
every update would tie a 120 Hz output to a 60 Hz one.

Wait for hw_done, which msm signals after ->wait_flush(). This does not
hold for async (legacy cursor) updates, which signal it before the flush,
so do not use the async path for a commit that releases an SSPP. Waiting
for flip_done as well would add nothing, msm signals it no later.

At hw_done msm also lets go of the old framebuffers. The pending
"drm/msm: release scanout framebuffers only after a vblank" says that
the frame in flight can still be fetched then, so a short overlap may
remain.

A commit only waits for commits swapped in before it, and it holds no
lock that those need to finish, so this cannot deadlock.

An SSPP that moves between two CRTCs within a single commit has no
earlier commit to wait for. The next patch handles that.

With this patch, about 190 moves each way on the same machine gave no
underruns and no visible corruption, and with both outputs updating they
ran at 119 and 60 FPS, as without it. With another compositor, niri,
about 60 moves each way gave 13 underruns on eDP without this patch and
none with it. There were no underruns in over 100 moves each way with
the legacy cursor path either.

The atomic_commit_setup hook in msm is taken from Nabige Aala's patch for
the same problem, see the link.

Link: https://lore.kernel.org/all/20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com/
Fixes: 774bcfb73176 ("drm/msm/dpu: add support for virtual planes")
Signed-off-by: Burke Cates <burke.cates@gmail.com>
---

The cause was analysed and this patch written, changelog included, with
an AI coding assistant (Claude Code, Claude Opus 5.5). It was asked for a
fix that waits only for SSPPs that another CRTC is still scanning out.

Tested on v7.4-rc5 with out-of-tree Glymur patches, on one laptop.

 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 110 ++++++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h |   4 +
 drivers/gpu/drm/msm/msm_atomic.c        |  11 +++
 drivers/gpu/drm/msm/msm_drv.h           |   1 +
 drivers/gpu/drm/msm/msm_kms.c           |   1 +
 drivers/gpu/drm/msm/msm_kms.h           |   9 ++
 6 files changed, 136 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 52945cabd3c..ed22b0a5bd0 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -350,6 +350,7 @@ static struct drm_private_state *
 dpu_kms_global_duplicate_state(struct drm_private_obj *obj)
 {
 	struct dpu_global_state *state;
+	int i;
 
 	state = kmemdup(obj->state, sizeof(*state), GFP_KERNEL);
 	if (!state)
@@ -357,6 +358,10 @@ dpu_kms_global_duplicate_state(struct drm_private_obj *obj)
 
 	__drm_atomic_helper_private_obj_duplicate_state(obj, &state->base);
 
+	for (i = 0; i < ARRAY_SIZE(state->sspp_release_commit); i++)
+		if (state->sspp_release_commit[i])
+			drm_crtc_commit_get(state->sspp_release_commit[i]);
+
 	return &state->base;
 }
 
@@ -364,6 +369,11 @@ static void dpu_kms_global_destroy_state(struct drm_private_obj *obj,
 				      struct drm_private_state *state)
 {
 	struct dpu_global_state *dpu_state = to_dpu_global_state(state);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dpu_state->sspp_release_commit); i++)
+		if (dpu_state->sspp_release_commit[i])
+			drm_crtc_commit_put(dpu_state->sspp_release_commit[i]);
 
 	kfree(dpu_state);
 }
@@ -463,6 +473,104 @@ static int dpu_kms_check_mode_changed(struct msm_kms *kms, struct drm_atomic_com
 	return 0;
 }
 
+/* Record which commit releases an SSPP, for dpu_kms_prepare_commit(). */
+static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	const struct dpu_global_state *old_global_state;
+	struct dpu_global_state *new_global_state;
+	struct drm_private_state *old_priv_state, *new_priv_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+	int i, j;
+
+	new_priv_state = drm_atomic_get_new_private_obj_state(state, &dpu_kms->global_state);
+	if (!new_priv_state)
+		return 0;
+
+	old_priv_state = drm_atomic_get_old_private_obj_state(state, &dpu_kms->global_state);
+	old_global_state = to_dpu_global_state(old_priv_state);
+	new_global_state = to_dpu_global_state(new_priv_state);
+
+	for (i = 0; i < ARRAY_SIZE(new_global_state->sspp_to_crtc_id); i++) {
+		u32 old_id = old_global_state->sspp_to_crtc_id[i];
+		u32 new_id = new_global_state->sspp_to_crtc_id[i];
+
+		if (old_id == new_id)
+			continue;
+
+		/* A commit that takes the SSPP finds this in its old state. */
+		if (new_global_state->sspp_release_commit[i]) {
+			drm_crtc_commit_put(new_global_state->sspp_release_commit[i]);
+			new_global_state->sspp_release_commit[i] = NULL;
+		}
+
+		if (!old_id)
+			continue;
+
+		/* Async commits signal hw_done too early, before the flush. */
+		state->legacy_cursor_update = false;
+
+		/* Handed over within this commit: no earlier one to wait for. */
+		if (new_id)
+			continue;
+
+		for_each_new_crtc_in_state(state, crtc, crtc_state, j)
+			if (crtc->base.id == old_id)
+				new_global_state->sspp_release_commit[i] =
+					drm_crtc_commit_get(crtc_state->commit);
+	}
+
+	return 0;
+}
+
+/*
+ * Wait until the SSPPs that this commit starts to use are no longer scanned out
+ * by another CRTC.
+ */
+static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomic_commit *state)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	const struct dpu_global_state *old_global_state;
+	struct drm_private_state *old_priv_state;
+	struct drm_plane_state *plane_state;
+	struct drm_plane *plane;
+	int i, j;
+
+	/* A later commit may already have freed the new global state. */
+	old_priv_state = drm_atomic_get_old_private_obj_state(state, &dpu_kms->global_state);
+	if (!old_priv_state)
+		return;
+
+	old_global_state = to_dpu_global_state(old_priv_state);
+
+	for_each_new_plane_in_state(state, plane, plane_state, i) {
+		const struct dpu_plane_state *pstate = to_dpu_plane_state(plane_state);
+
+		/* An invisible plane can have stale SSPP pointers. */
+		if (!plane_state->visible)
+			continue;
+
+		for (j = 0; j < PIPES_PER_PLANE; j++) {
+			const struct dpu_hw_sspp *sspp = pstate->pipe[j].sspp;
+			struct drm_crtc_commit *commit;
+
+			if (!sspp)
+				continue;
+
+			commit = old_global_state->sspp_release_commit[sspp->idx - SSPP_NONE];
+			if (!commit)
+				continue;
+
+			/* By hw_done, the other CRTC has latched its new state. */
+			if (!wait_for_completion_timeout(&commit->hw_done, 10 * HZ))
+				drm_err(dpu_kms->dev,
+					"[PLANE:%d:%s] timed out waiting for %s to be released\n",
+					plane->base.id, plane->name, sspp->cap->name);
+		}
+	}
+}
+
 static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -1098,6 +1206,8 @@ static const struct msm_kms_funcs kms_funcs = {
 	.enable_commit   = dpu_kms_enable_commit,
 	.disable_commit  = dpu_kms_disable_commit,
 	.check_mode_changed = dpu_kms_check_mode_changed,
+	.atomic_commit_setup = dpu_kms_atomic_commit_setup,
+	.prepare_commit  = dpu_kms_prepare_commit,
 	.flush_commit    = dpu_kms_flush_commit,
 	.wait_flush      = dpu_kms_wait_flush,
 	.complete_commit = dpu_kms_complete_commit,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
index 769b8ce6332..6687afc3939 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h
@@ -131,6 +131,10 @@ struct dpu_global_state {
 	uint32_t cdm_to_crtc_id;
 
 	uint32_t sspp_to_crtc_id[SSPP_MAX - SSPP_NONE];
+
+	/* Reference to the commit that released each unowned SSPP, or NULL */
+	struct drm_crtc_commit *sspp_release_commit[SSPP_MAX - SSPP_NONE];
+
 	uint32_t cwb_to_crtc_id[CWB_MAX - CWB_0];
 };
 
diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index c26b0c7acdf..c74c19d3818 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -211,6 +211,17 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 	return drm_atomic_helper_check(dev, state);
 }
 
+int msm_atomic_commit_setup(struct drm_atomic_commit *state)
+{
+	struct msm_drm_private *priv = state->dev->dev_private;
+	struct msm_kms *kms = priv->kms;
+
+	if (kms->funcs->atomic_commit_setup)
+		return kms->funcs->atomic_commit_setup(kms, state);
+
+	return 0;
+}
+
 void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd2..7e7c3725599 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -215,6 +215,7 @@ int msm_atomic_init_pending_timer(struct msm_pending_timer *timer,
 void msm_atomic_destroy_pending_timer(struct msm_pending_timer *timer);
 void msm_atomic_commit_tail(struct drm_atomic_commit *state);
 int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state);
+int msm_atomic_commit_setup(struct drm_atomic_commit *state);
 struct drm_atomic_commit *msm_atomic_state_alloc(struct drm_device *dev);
 
 int msm_crtc_enable_vblank(struct drm_crtc *crtc);
diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 4c6877de3eb..0530398831c 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -29,6 +29,7 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 
 static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
 	.atomic_commit_tail = msm_atomic_commit_tail,
+	.atomic_commit_setup = msm_atomic_commit_setup,
 };
 
 static irqreturn_t msm_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/msm/msm_kms.h b/drivers/gpu/drm/msm/msm_kms.h
index b5e1cd38cd8..51c7d1fa0e5 100644
--- a/drivers/gpu/drm/msm/msm_kms.h
+++ b/drivers/gpu/drm/msm/msm_kms.h
@@ -66,6 +66,15 @@ struct msm_kms_funcs {
 	 */
 	int (*check_mode_changed)(struct msm_kms *kms, struct drm_atomic_commit *state);
 
+	/**
+	 * @atomic_commit_setup:
+	 *
+	 * Track dependencies on resources shared between CRTCs.  Called before
+	 * the state is swapped, with the locks held and the CRTC commits
+	 * allocated.  Optional.
+	 */
+	int (*atomic_commit_setup)(struct msm_kms *kms, struct drm_atomic_commit *state);
+
 	/**
 	 * Prepare for atomic commit.  This is called after any previous
 	 * (async or otherwise) commit has completed.
-- 
2.56.1

