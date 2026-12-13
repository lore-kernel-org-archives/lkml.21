Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198046;
	b=VF1o7W92AZj38a3WQfWvfJUT+NF1hVkPuH/DZ3cJg/dIUQQeGAGEyeEes/0yhHUdkAut
	 AMGfCaMeGjBCAkXZN0vQkm1z5q0BTmv6oHybc03nCTYg+HF45CzrwVA4EiaoLnhQAS/Kd
	 YdI5NeVaYUzMWEaZZys7jgk2xXwsVkfE/gLd0K4h87auuVotCYdla1o1NRwlLziLJAoDs
	 VjPF9UZOeK7KupmV9fEfvSJLXawwi2gGSq7u+9PKv9J/1kjAJsglA4nd0xixzkmcaueQQ
	 yI1+UEb40EkuUOILCpVLJdBcD5S3zSShsNqwORCmnO58uku4HMO2qvgzvhvU9e6Z43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
	b=QghZlrQle2u5Pt7B1v3zFr6c/wyO8Pi5T1PfPfDT48KxHkHDQ6t+SY5Y9rF7gjmCaZwx
	 3GyLYqWJ2ZVK9Mxtd9Nd6USMT805ysY+6pCcz296RS3Efvud9ldH3zqbQ9aUEH5sYhvsA
	 seFZ6Cf77MEMZaoqFVP6mKaB1VGJIjFZii8oFyKnYT62Az2zL5V8tsl8E3J1DD+kykx0E
	 2jD3MP9ikkiW6d3p1s/vKRgCgLUM60jlrsKGn1pb5jxqhxqajJ6AxA3B0azSBF4n8BQmr
	 pOjgIXohAcxbjsJYDvqx4568qQEVQWGAZG5hIjH7nevMFwxPSwPTaNlaiOY/lipY0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icXGHHhS;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F29F606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F29F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icXGHHhS
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49818eabfso16820225ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198045; x=1797802845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
        b=icXGHHhS5p7Xu85337WroSfbP/CPWlIHk1W+5+d8qYNkklRnpNIQTb9g5Y1rUFkbgZ
         EfOQ4AHjYj3waZF7n4Q3fK286/S0iwlYKvkA8V3bELou7NhPhJ4Vgmcm7mbACQHCwlAa
         po9m1ILmJfyP8XYrEg8JLxJxbNF1A3A0dydjbDRurnfOOrfw8MLCVKxbvIW0itoDy89L
         7/XxULesNyoblepmiKEqxtAqhH9OYDZTP1VH1mZnEkLRPZrsS3sQ7AffJd3otbyjXWfN
         h08lRyLGMccizLqpuyGAbDGMiIXoiP7VQo3xdEHAfCqndHA0Z7Dcb2TnQ3pVA1rH9MOY
         sjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198045; x=1797802845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
        b=O1DvKgdJ9jMLzZQSfNrmSJYHwJPmzhuFvg8JwnCBhbek2c0o9Q5J8Z/hXRU5gLZinS
         WI34n0ltkDgu2H9c9PYFRJwtb5m/AXsP9Be64aURpVrFZ5kt1JWEOI0ltofThqv+QZdx
         PRoqyMEirEBZmNQFxtT/S9MFgsE8dGe+LoNkPI+h6JbYFfVQ7J/cwY/aeVVx0RrMEQMG
         E9ByjhGeCF6n+UBPZvBKlooh4x5URA4yLrwMFLD/0U8gUPEFpQuUM9OkIt69TEi2s2zI
         sJ+AWJLL1E+HgO4Ah9dSCjCUabxIWnvgxjmPREl0IV7a9Y84gcg+fkM2dfaOBasibcDo
         kGdQ==
X-Forwarded-Encrypted: i=1; AL+hErHQR2OXtcYNAbkQKGR7f8n7hpDz/lrN+Xo8Y8HjKSTFz/HsnramKoqux8w69iJWXdrsJp9EasjsH4vl0k0=@vger.kernel.org
X-Gm-Message-State: AB4q+uECximy1Xl3Vce3Z3b1xx4XPMRDyFFFzW6EzUUpDxS7BduLzCA3
	c6aXt9Ow9BLkWuvMoqmy7IoHSI9XpOFJZt/cxhBQ9DvZqg/lcMM0eZo=
X-Gm-Gg: AZFdTZen2uNz4L7CgDKGjLdJh/MBjdqB2eLDpdgmTYHQu9PDFKLNIeUSe58FIeR9Rmp
	yhDaV2yziuZtESf65cY6PHeuSXzo9YmK6NzVeaU9UeIc+2aspFHQzV0JOxv2NnhzhmMtCmSARCi
	FyobEcd5LN6TNU5OC7A0nho84ItDf9869v8HnasSZhSM25q2yhNxWQesy2MZPLgAupHQZmzMvSB
	fnPkdG3012qCq30mj+9avBy11nO9JIC98cqLAWTloIyG3eOZjT1NqttWHfw9HwaS29zKxVzDR0q
	ieNhSZ5P1IvS+YSHrJq7NG9ORraz7XMXpU8xDp6b6/Uc1gtyFfrX8R1H4toXu6Cbvd/7+7lBlnv
	y3RVZdwIE9vWG3/BrFwpk01GqS3+UWcZ+kLVjjTIi+IiQDYeIt9/ljUYCYXVkIbTjAMiYLaLLUf
	N4iXu2oAIseYf8eZyjXtuyR+p6OJXj1g6oNf8RB1jZCeKux7kGNS+wM5tsOK5FC82iVUbhSbFR/
	qe7g7plvAPNAPJONtXNySLZuBAAJw13GJiVTG9dHFrurWjd45qa84K/FNa6UtQpbWPwBiCFgH7c
	3GjcR6LdFo1esP6hto7Na2E2o4WrUdJnRGgQ5f9MuSzsJqMNg6Jy8TUQdXCQg3Ae7TKI
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f4a973bd5amr33368455ad.41.1797198044728;
        Sun, 13 Dec 2026 13:40:44 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm23245255ad.25.2026.12.13.13.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:43 -0800 (PST)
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
Subject: [PATCH 2/2] drm/msm/dpu: handle SSPPs handed over within one commit
Date: Sun, 13 Dec 2026 13:40:33 -0800
Message-ID: <20261213214033.1491655-3-burke.cates@gmail.com>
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

An atomic commit that updates two CRTCs can move an SSPP from one to the
other. The CRTCs are checked in index order. Each one releases all its
SSPPs and reserves them again, and dpu_rm_try_sspp() takes the first free
one, which can be one that an earlier CRTC has just given up. The commit
then programs it for the new CRTC and flushes both, while the old one
scans it out until its next vblank, so that both use it at once. There is
no earlier commit to wait for here.

Userspace does not have to move a plane for this, and could not: the core
rejects a plane that switches CRTCs directly. It is enough that the first
CRTC needs fewer SSPPs than before.

Avoid an SSPP that the old state assigns to another CRTC if there is
another free one of the same type. Do not go on to the next type for it.
That could use up the VIG SSPPs and fail the check for a plane that needs
one. SSPPs of one type only differ in features that the allocation does
not look at, so a commit that passed the check still does. The avoided
SSPP is now released by this commit, and later commits wait for that.

If only such SSPPs are left, order the flushes: let the old CRTC latch
its new configuration before flushing the new one. An SSPP only ever goes
to a CRTC with a higher index, and the CRTCs are flushed in index order,
so no CRTC waits for one that has not been flushed. The new CRTC gets its
update up to one frame of the old one later. Commits without such a
handover do not wait. A CRTC that is off is not waited for, its SSPPs are
idle by then.

In that last case the SSPP is programmed while the old CRTC still uses
it. That relies on the new settings taking effect with the flush. Those
that do not, like the VBIF limits, change up to one frame early.

Without virtual planes SSPPs are not assigned here and nothing changes.

On an ASUS Zenbook A16 (Glymur, 120 Hz eDP panel on the first CRTC, 60 Hz
DP monitor on the second), a test program turned off a cursor plane on
eDP and turned on another one on DP in one commit, 300 times. With only
the previous patch that gave 26 underruns on eDP. With enough planes in
use that no other DMA SSPP was free, it gave 34 on eDP and 11 on DP. With
this patch there were none in either case.

Link: https://lore.kernel.org/all/sashiko-outbox-243176@kernel.org/
Fixes: 774bcfb73176 ("drm/msm/dpu: add support for virtual planes")
Signed-off-by: Burke Cates <burke.cates@gmail.com>
---

This patch was written, changelog included, with an AI coding assistant
(Claude Code, Claude Opus 5.5).

Tested on v7.4-rc5 with out-of-tree Glymur patches, on one laptop and in
one boot.

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |  2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h |  3 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c  | 59 +++++++++++++++---------
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c   | 30 ++++++++++--
 4 files changed, 67 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 845b9472917..d5d35495352 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1181,6 +1181,8 @@ static struct drm_crtc_state *dpu_crtc_duplicate_state(struct drm_crtc *crtc)
 	/* duplicate base helper */
 	__drm_atomic_helper_crtc_duplicate_state(crtc, &cstate->base);
 
+	cstate->sspp_donor_mask = 0;
+
 	return &cstate->base;
 }
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
index 6eaba5696e8..6cf6e1792f5 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
@@ -204,6 +204,7 @@ struct dpu_crtc {
  * @hw_ctls       : List of active ctl paths
  * @crc_source    : CRC source
  * @crc_frame_skip_count: Number of frames skipped before getting CRC
+ * @sspp_donor_mask: CRTCs that hand over an SSPP to this one in the same commit
  */
 struct dpu_crtc_state {
 	struct drm_crtc_state base;
@@ -225,6 +226,8 @@ struct dpu_crtc_state {
 
 	enum dpu_crtc_crc_source crc_source;
 	int crc_frame_skip_count;
+
+	u32 sspp_donor_mask;
 };
 
 #define to_dpu_crtc_state(x) \
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index ed22b0a5bd0..1cc33e72039 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -473,7 +473,10 @@ static int dpu_kms_check_mode_changed(struct msm_kms *kms, struct drm_atomic_com
 	return 0;
 }
 
-/* Record which commit releases an SSPP, for dpu_kms_prepare_commit(). */
+/*
+ * Record which commit releases an SSPP, and which CRTC hands one over to another
+ * within this commit.
+ */
 static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_commit *state)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -495,6 +498,7 @@ static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_co
 	for (i = 0; i < ARRAY_SIZE(new_global_state->sspp_to_crtc_id); i++) {
 		u32 old_id = old_global_state->sspp_to_crtc_id[i];
 		u32 new_id = new_global_state->sspp_to_crtc_id[i];
+		u32 donor_mask = 0;
 
 		if (old_id == new_id)
 			continue;
@@ -511,14 +515,17 @@ static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_co
 		/* Async commits signal hw_done too early, before the flush. */
 		state->legacy_cursor_update = false;
 
-		/* Handed over within this commit: no earlier one to wait for. */
-		if (new_id)
-			continue;
-
-		for_each_new_crtc_in_state(state, crtc, crtc_state, j)
-			if (crtc->base.id == old_id)
-				new_global_state->sspp_release_commit[i] =
-					drm_crtc_commit_get(crtc_state->commit);
+		/* CRTCs are checked in order, so the old owner comes first. */
+		for_each_new_crtc_in_state(state, crtc, crtc_state, j) {
+			if (crtc->base.id == old_id) {
+				donor_mask = drm_crtc_mask(crtc);
+				if (!new_id)
+					new_global_state->sspp_release_commit[i] =
+						drm_crtc_commit_get(crtc_state->commit);
+			} else if (crtc->base.id == new_id) {
+				to_dpu_crtc_state(crtc_state)->sspp_donor_mask |= donor_mask;
+			}
+		}
 	}
 
 	return 0;
@@ -571,20 +578,6 @@ static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomic_commit
 	}
 }
 
-static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
-{
-	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
-	struct drm_crtc *crtc;
-
-	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
-		if (!crtc->state->active)
-			continue;
-
-		trace_dpu_kms_commit(DRMID(crtc));
-		dpu_crtc_commit_kickoff(crtc);
-	}
-}
-
 static void dpu_kms_complete_commit(struct msm_kms *kms, unsigned crtc_mask)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -648,6 +641,26 @@ static void dpu_kms_wait_flush(struct msm_kms *kms, unsigned crtc_mask)
 		dpu_kms_wait_for_commit_done(kms, crtc);
 }
 
+static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_crtc *crtc;
+
+	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
+		if (!crtc->state->active)
+			continue;
+
+		/*
+		 * Let CRTCs that hand over an SSPP to this one latch first. They
+		 * have a lower index, so they have been flushed already.
+		 */
+		dpu_kms_wait_flush(kms, to_dpu_crtc_state(crtc->state)->sspp_donor_mask);
+
+		trace_dpu_kms_commit(DRMID(crtc));
+		dpu_crtc_commit_kickoff(crtc);
+	}
+}
+
 static const char *dpu_vsync_sources[] = {
 	[DPU_VSYNC_SOURCE_GPIO_0] = "mdp_vsync_p",
 	[DPU_VSYNC_SOURCE_GPIO_1] = "mdp_vsync_s",
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
index 7e77d88f895..07a788b2073 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
@@ -791,9 +791,16 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct dpu_rm *rm,
 					   struct dpu_rm_sspp_requirements *reqs,
 					   unsigned int type)
 {
+	const struct dpu_global_state *old_global_state;
+	struct drm_private_state *old_priv_state;
 	uint32_t crtc_id = crtc->base.id;
 	struct dpu_hw_sspp *hw_sspp;
-	int i;
+	u32 old_crtc_id;
+	int i, found = -1;
+
+	old_priv_state = drm_atomic_get_old_private_obj_state(global_state->base.state,
+							      global_state->base.obj);
+	old_global_state = to_dpu_global_state(old_priv_state);
 
 	for (i = 0; i < ARRAY_SIZE(rm->hw_sspp); i++) {
 		if (!rm->hw_sspp[i])
@@ -820,12 +827,27 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct dpu_rm *rm,
 		if (reqs->rot90 && !(hw_sspp->cap->features & DPU_SSPP_INLINE_ROTATION))
 			continue;
 
-		global_state->sspp_to_crtc_id[i] = crtc_id;
+		/*
+		 * Another CRTC gives this up in the same commit, but still scans
+		 * it out. Take it only if no other SSPP of this type is free.
+		 */
+		old_crtc_id = old_global_state->sspp_to_crtc_id[i];
+		if (old_crtc_id && old_crtc_id != crtc_id) {
+			if (found < 0)
+				found = i;
+			continue;
+		}
 
-		return rm->hw_sspp[i];
+		found = i;
+		break;
 	}
 
-	return NULL;
+	if (found < 0)
+		return NULL;
+
+	global_state->sspp_to_crtc_id[found] = crtc_id;
+
+	return rm->hw_sspp[found];
 }
 
 /**
-- 
2.56.1

