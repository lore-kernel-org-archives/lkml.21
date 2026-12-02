Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255216;
	b=Xky9qkSXATKw+N8HicKOFQbhHTWYYEB8zin/xzFGkWgRrToCYNKp4XrCHe+cM215IaW/
	 /stbW9IV+ch04qiSW9OLWQlh+j2zHZH+ocS1awfw4EIHP8Yzf5FnBvOwgJftnEmfsq3ix
	 Xd+JTkxpibU3lzEdfFG7iG4EgVuaNz9VD1qTDq9/YqGLB4zCPgh/fMogHdiEYuqV7pkO1
	 phqdoOQI/mQvunh4rIkCtEpBs75T1H/llXW+w7nQdByVcuSTdAWxlBKXiGvwfYt1BE1Rf
	 gauK4i0DDzrwJrnoCgxU6CefS8YRGGkmwObv4yAlAm74o0zY1hIG2Rr4oAPfqe44ajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
	b=PWvjr5WcOERgZw8ndAJMhrUpGhR/Vd7fTU+N6zuK0c9WThWXdp6hQiPOzUEx+FF3h9XZ
	 x+AyindTQGM00+jJ8ob6uAmAo2xsX0Q00yDDKYGv000UJ5++E7APER1eCJTPSG4TlCcaX
	 vOAyZAsvp3wY6heYfHmzoTEVhfC7uxK5BKpfoDbTp4fueFPZt4ul8t8kHYm59fzLx3Fuu
	 dgtJArzIkMaKaColqdlTXJs8IK+mmZh3Qz5sGios1aXcF2t1WbbO24mhwntlL6ej5Msyb
	 MBBCTbGY9OyrnduD0mvvm6/Yf/ija7hUyaedu5ZvC84RawUZeuhGEG0Qvt4CtsNnNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHCxs8o5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2F8606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2F8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHCxs8o5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so9183585f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255214; x=1796860014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
        b=tHCxs8o5SmjjuEzszIN0lZFmQ5QCxDTDStyd5aXMW3fRGmljaxoROmIyHH9PFpuWaa
         DNXOYBo8xU/SefPC89eiXGIEvgxmBVnx7WnRY1sFKOuShYPZrdxB1NJivVwK9GdwnDtk
         BJps8T6+ztlPzjk8F7mAMk5f51sPrGPPNraiNd4zFPueQcV9315Ghv3SGW9Jl3vjPwS7
         9u38Rjr09yAsO3ilW6/dJPH9+jjMHpK7ZN21DSywi5PSUP8CKkedJ3lVHY3eOmAV/+QO
         cobthWX1ZXjmQpZVaH8NgtFQC8MBJdMaOD3ZEDXOrwxb2CpR50hUTqJHOaBflU6nKgsQ
         n9AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255214; x=1796860014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tA+J6mGbIT9WLOmGI7WGSCcbG+FEuLz9DTzxi1U99nI=;
        b=Em2Oca40ewC4rrQfZjDn9XYUGyiS544DB6mkMkoz26oL/ZeK6mpGFfMt/6lC7zTyPT
         mYwnc/712H2v0PZljKCNnutb95MrLqB5dVikNAod98oRA6+orKsbbeB5Cnvx4lj4g27D
         LEZ8w62HtFzfy/O9/3g3vJPjj8bcmyUovOHQkpKIzgPwYob2J0YoCeDn8ed69tIozESq
         gRm7RFRfz8DKE9T8Y63aV8jtgaHVFn9h5pPdpRp/UcQIt72p9r1r9C4uOSuSMnTwN18A
         8ybQHKKDFGQw8pQHWFOiF4DtduEafCdNsXgPgx1ZwjSXRM9btyVMpoTpqAVjhjNlJufn
         ymow==
X-Forwarded-Encrypted: i=1; AL+hErEypfh/HltEVooxPNYcYnuLsgZ/v2WkRPG8kQAGeNGKOKqaQ7KtRrGO2qK3TSbXtps/v9KD9anX4rdgD1E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/bXJ+egI9yKvwjpWOtbDpbDYpugET+mFbmGVq27jqGo+MgGN3
	wrZ8cfTaZjOqzuOTkTJbHNlMOT6p5BcR4J9at4cP600hAQOp4aVP2Mo=
X-Gm-Gg: AZFdTZctCpt+aShEd8Yt50hrx9iurDw3pHB5b9f+DEaZ+PnuT3N94ghjMQo4VjeKBjx
	lYCQNA+Hw6CB2DxvZYRvOErUcKjZG5lKuQrFL9c6Mzodva30X4eFRuBGy9se8/iLJ+97b+xNmAn
	zOpbTeEJWaA7PIim51MPLElzoPh1n2Ne5xF8TtRACj4M2okZ3GjgiyNkl7RVLqVs6ssVI7yOHIl
	hT75KztSOYUiEjwvOx7VO5d2MB9Jpj6uiN8Xnz0YuP7AZ71zpsWj0mEt5q+73EmXiClQa3IX5ss
	okYz9w+nzaSNiUrfN+xfvEaAdPQ5VMFqk7bax0pxziZDNyAaeomQ+3OX4lLQ6LHJAj8rO6Nyoqg
	WI38mjbovPZdTArviNQmtbrE9H0uh6ZeGTlhV9Bjx19d7QmWHuO/G/QsXxjaCdJZnUoW1T1+rml
	F7dK1R+BuvX7Diang5xWIn5Q/Rn2IRD3LxIn95nGgWEsf1VrZe0pHE0Bws/a+Z3CIcQAHi4nmcy
	k0gZSb3f+0NCcgSTMRazB6kjqJJwR9uUO10QKx6ucB43a7/f1aLOg190ZWfdtVQMj2A2jpDyhmx
	/mKARof7QmTULz8ktNVc7qLYxObe1rlVBMT0nMxvZcqDBodAlqtk98fNKFnNYnwDV6/fAwaNEsA
	BT+a1gBR3JxScwg4=
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id ffacd0b85a97d-4aba58de987mr84546771f8f.0.1796255214501;
        Wed, 02 Dec 2026 15:46:54 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:54 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 03/11] drm/msm/dp: keep training pattern active until stream video is ready
Date: Thu,  3 Dec 2026 00:46:32 +0100
Message-Id: <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
parts") introduced two regressions on DisplayPort re-plug:

1. msm_dp_display_prepare_link() called msm_dp_ctrl_on_link() on every
   prepare (even when power_on was already true) and unconditionally set
   force_link_train = true when !power_on, causing
   msm_dp_ctrl_prepare_stream_on() to immediately re-run link training a
   second time right after msm_dp_ctrl_on_link() succeeded. Only call
   msm_dp_ctrl_on_link() when !power_on, and pass force_link_train =
   false to msm_dp_ctrl_prepare_stream_on() so it only retrains if
   channel equalization was lost.

2. Splitting msm_dp_ctrl_on_stream() left
   msm_dp_ctrl_clear_training_pattern() in
   msm_dp_ctrl_prepare_stream_on(), clearing DP_TRAINING_PATTERN_SET
   (DPCD 0x102 = 0x00, which re-enables the sink descrambler) ~45 ms
   before msm_dp_ctrl_on_stream() enables the pixel clock, programs the
   TU, and switches REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO.
   During that window the DPTX remains in MR_LINK_TRAINING2 transmitting
   unscrambled TPS symbols, causing SST monitors to lose symbol lock.

Move msm_dp_ctrl_clear_training_pattern() back into
msm_dp_ctrl_on_stream() immediately before DP_STATE_CTRL_SEND_VIDEO.

Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  6 +++---
 drivers/gpu/drm/msm/dp/dp_display.c | 16 +++++++---------
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index b896196cf244..779f743f9418 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2616,9 +2616,6 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
 		msm_dp_ctrl_link_retrain(ctrl, panel);
 
-	/* stop txing train pattern to end link training */
-	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
-
 	return ret;
 }
 
@@ -2663,6 +2660,9 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_setup_tr_unit(ctrl, panel);
 
+	/* stop txing train pattern to end link training */
+	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bce641d7d893..b8373740275b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -632,7 +632,6 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 	int rc = 0;
-	bool force_link_train = false;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
@@ -650,17 +649,16 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	if (!msm_dp_display->power_on) {
 		msm_dp_display_host_phy_init(dp);
-		force_link_train = true;
-	}
 
-	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
-	if (rc) {
-		DRM_ERROR("Failed link training (rc=%d)\n", rc);
-		// TODO: schedule drm_connector_set_link_status_property()
-		return rc;
+		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		if (rc) {
+			DRM_ERROR("Failed link training (rc=%d)\n", rc);
+			/* TODO: schedule drm_connector_set_link_status_property() */
+			return rc;
+		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, false);
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
-- 
2.25.1

