Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627554;
	b=V8MIcqZ3j1pTLuUmVgoB+RYA92TrnsCHXr5e2LC+N13aRwmiMewOZiLJWK8+Hzslom+e
	 i2njMyG3mh0XO+YzW+iru04kTh6S4KPQq75PfMTFxEGga9TOslQKlxFHKK0vqnwsJRog2
	 yotWYqd0wMTovwx/Xw4/LFxwMazpSbPiO0f5FAUW5jwnottlW8vwGLUNwZA94gnLqnr52
	 6nnWtvzmpO1atk589WAAYsmbNYtxDtVufBt2uCu+rmeTZA/JHTMEUYuO2tHLObef03bDX
	 +/szvoEctnv46BLvUUkMwPA9bXKPg0vBeG7hBu92cRYdYvFx5ft32/T9DkghdUb5+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=opnA31L4ZjYYnNfUrvnYPxksnCTiTkGbT88t8DnBiaU=;
	b=JGl7F0Rb5capUToLT7jRbsXtpVfDY9nWL2KE2RSO43izjiFPFzDcZ8dZW0qUVr2UBrIi
	 aj0pwKIWmjzL62SVxm1hFhzn/pIDZejwnaaeOlLMG04M5nENUj8HjpVNsFMj9fDbtNST3
	 f2Q128sJoa1dMb6t5U5uHjRTMvKr5KhxMpEl9yzIJ4hMmUPffFovTmqPYIYBKfY5o3ozj
	 agVEzLLuPW3a7aNYhn1PSo76FoZNq4EW2ljx5wN6m4JiEVlVXDU5+VRCHeSSMeY1gbeCV
	 lDMgx1Agl9/YsJDPul7I9vya5DTfjzIblLCHkBuSMEveZ7xpTnSo08fyfFCyOYBqmWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIW4GkLg;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF02606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIW4GkLg
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6831652c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627553; x=1799232353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=opnA31L4ZjYYnNfUrvnYPxksnCTiTkGbT88t8DnBiaU=;
        b=FIW4GkLgjpn6AdIQ6eb3j8QPq8r5BcfkMNTsD60aJJONewWHpoE6BQ4rwaHCXm/715
         Av+NMT+FMDLaQn9WTIazRNlaahpDsyMioM9pdOmo0qwD37wuRZkeO6uKfHSimmjkBBSz
         e0Xq+xBX5OzfGVOzUyqxSpcPhw7QY75qUpPLPM1z69/l8dYvgMwh2JkYp8fRWqQSfxsY
         oiju/eAeKpXprpijSHqOm15osK3ZDkHTo/e59t2G/8iVZ7/wwpRTyhCBU3e7TfdaRq1j
         ey0IHwtcWQtYJOHnaQwIN6CGIfXV6rPEAtXIyl9VNvmUj+hNNG8jRzPUcbx1jmB0MgdR
         pkzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627553; x=1799232353;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=opnA31L4ZjYYnNfUrvnYPxksnCTiTkGbT88t8DnBiaU=;
        b=0xAZfhaqRkBhkYLqmBoQQ3E5Ul/3FOake9JYynuvX8yqWcOXqCG0gvtyFov3lE0B9h
         HevMTWmX4Nu8sQyabu9kRdO/SMxsTnBTJrc/e2q4kc07YHeLVNuutfYYIQUNw4hicPoB
         hnyzla8gix60YkOGgHNLDtcLnmv+1Auez3ZgCFArJY61frZfJKD/Z9tPOksy72kyzWG/
         GfxazMFKxtWzCTz4b106fUBhnVmFiV9yizY3AEXwTiFHFm1LNa2RtRllU9gt2ZeYv8v3
         qvzk53Q0sNHWGhclvRt5spQz1wsIl3ZvT8DbpgIIJUP3MPoah474Zgx63KkCv5zmKjTM
         bdPA==
X-Forwarded-Encrypted: i=1; AL+hErEfC721S2a0FKEKEWH2Q2+26y0g3VeILfvNRU7X2ymtD9J5vi2qXaVwtjfnMLXhjmQpaBg/5Ckku+LAmO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEENGy06izK3XBOzLK/XzDHcgrP0DwZjpojazJOjeufpmqqiuge
	eO2azB3rkD8nJsTJka7VhQlz0q4nfFI5YsYW/EE9e1OyhmlcGtC1rztC
X-Gm-Gg: AZFdTZdE0E3mYmLupxO/jZOUxT+ra2va3vaMpE5X2ITHyr4DWCcDg1TJ8xJsxyEsodF
	TIjT/AYxqA09754EyboquJjYnK6Jbo7nWQAWmNFcTawuV1vzBdftb+d6XAB37Gv77FoK6r68hDu
	X2xU8xnvxnzg5R4oIRJIIe9jddqkVlDIwNebB7rRgGDoCciJJ7X35HBDOkEud5hMvWrGTI5oAGk
	KvKdAI373j1BkRhZpLoPvnKNPtCK7o6pexCOD3NaL299QesnC/JFLA+zwoS1UpUZAjAQmNJPdD7
	s8zS63IKN51wL+K1xYK4ja+rUbHswvPJrWE3iW4W6fHKVRo3sMfTpT6GVpqFEWTFPQ0HQGOVd7G
	Tvrymqwc48zE/sovjnSkhHS7bR/75AotQnktmBKCCnoGLGQn0TIOa08QjooEqamLD7/b3/kUClX
	O7PvQ5C3xJzkZdlU0MEAk3EfWctQPLLnM0o+rfAHQjSjqSHQXvwlchWr/u68qY+idY0h2v7Ig/7
	nTYrK40eXZVl3dy2vI29UCEdQ6IsuGJjLJqfCh09s6wcZQSiqleaTGN3ZHg/kcF1XVIWkK7Qhbl
	d1IxzQv1SK+iQWClAqCxhp8HA3xrLTS8Bt4uyDy/ZN6ffARTMrA3C5C2DcUORgsNmS07iX/a8yK
	P7JAEsbZpNsqT88WQ
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id a92af1059eb24-1c9b581540fmr20368936c88.2.1798627553174;
        Wed, 30 Dec 2026 02:45:53 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm98868292c88.6.2026.12.30.02.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:45:52 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Weihong Guan <weihong.guan@gmail.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] media: rkvdec: Fix the HEVC reference picture set handling
Date: Wed, 30 Dec 2026 16:15:45 +0530
Message-ID: <20261230104539.7ba549ebbc8e-utsavbalar1231@gmail.com>
In-Reply-To: <cover.1795217229.git.daniel@makrotopia.org>
References: <cover.1795217229.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Daniel,

I use this series on an RK3576 board (v7.4). It fixes what it says, but
there is one more way past the array.

rkvdec_hevc_prepare_hw_st_rps() reads num_short_term_ref_pic_sets twice,
once for the allocation and once for the loop, without the control lock.
If another thread sets a bigger SPS with VIDIOC_S_EXT_CTRLS in between,
the loop writes past the end. Growing the RPS array at the wrong moment
is a use after free for the same reason.

With v7.4, your v2 and KASAN I get this on the board:

  BUG: KASAN: slab-out-of-bounds in rkvdec_hevc_assemble_hw_rps
  Write of size 1 by task replay
   rkvdec_hevc_run
   rkvdec_device_run
   v4l2_m2m_try_run

The patch below holds the lock while the job is prepared. With the same
change for H.264 and VP9 in my tree, 43606 jobs ran clean. I could not
try RK3588 or RK3399.

It applies on top of v2. Feel free to fold it into v3, or I can send it
separately. I can share the reproducer in private.

Thanks,
Utsav

---8<---
Subject: [PATCH] media: rkvdec: hevc: Hold the control lock while the controls
 are in use

The HEVC backends prepare a job from the current values of the controls.
Another thread can change these at any time with VIDIOC_S_EXT_CTRLS:

- rkvdec_hevc_prepare_hw_st_rps() allocates an array for as many
  short-term reference picture sets as the SPS has, and then reads that
  number again to fill the array. If it grew in between, the driver writes
  past the end of the array.

- The reference picture sets and the slice parameters are dynamic arrays.
  When userspace sets more elements than before, the control framework
  moves the array and frees the old one, which the driver may still read.

Take the lock of the control handler before the first value is read, and
release it when the job is prepared. The control framework checks and
stores all values under this lock.

Reproduced on a PC with the code of the driver, a second thread and the
address sanitizer: a write past the array and a use after free. Both are
gone with this patch.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Fixes: c9a59dc2acc7 ("media: rkvdec: Add HEVC support for the VDPU381 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../rockchip/rkvdec/rkvdec-hevc-common.c      | 68 +++++++++++--------
 .../rockchip/rkvdec/rkvdec-hevc-common.h      |  1 +
 .../platform/rockchip/rkvdec/rkvdec-hevc.c    |  6 +-
 .../rockchip/rkvdec/rkvdec-vdpu381-hevc.c     |  6 +-
 .../rockchip/rkvdec/rkvdec-vdpu383-hevc.c     |  6 +-
 5 files changed, 49 insertions(+), 38 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c
index 80df05bacaeb..8026d1ac2444 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.c
@@ -442,42 +442,52 @@ enum rkvdec_image_fmt rkvdec_hevc_get_image_fmt(struct rkvdec_ctx *ctx,
 	return RKVDEC_IMG_FMT_ANY;
 }
 
+/*
+ * Returns with the lock of the control handler held. Without it, userspace can
+ * change a control or have the array of a dynamic one freed while the job is
+ * prepared. Ends with rkvdec_hevc_run_postamble().
+ */
 void rkvdec_hevc_run_preamble(struct rkvdec_ctx *ctx,
 			      struct rkvdec_hevc_run *run)
 {
-	struct v4l2_ctrl *ctrl;
+	struct v4l2_ctrl *decode_params, *slice_params, *sps, *pps, *scaling_matrix;
+	struct v4l2_ctrl_handler *hdl = &ctx->ctrl_hdl;
+	struct v4l2_ctrl *st_rps, *lt_rps;
 
 	rkvdec_run_preamble(ctx, &run->base);
 
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
-	run->decode_params = ctrl ? ctrl->p_cur.p : NULL;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
-	run->slices_params = ctrl ? ctrl->p_cur.p : NULL;
-	run->num_slices = ctrl ? ctrl->new_elems : 0;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_SPS);
-	run->sps = ctrl ? ctrl->p_cur.p : NULL;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_PPS);
-	run->pps = ctrl ? ctrl->p_cur.p : NULL;
-	ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-			      V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
-	run->scaling_matrix = ctrl ? ctrl->p_cur.p : NULL;
+	/* v4l2_ctrl_find() takes the lock, too. */
+	decode_params = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
+	slice_params = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
+	sps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_SPS);
+	pps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_PPS);
+	scaling_matrix = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
+	st_rps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS);
+	lt_rps = v4l2_ctrl_find(hdl, V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS);
+
+	mutex_lock(hdl->lock);
+
+	run->decode_params = decode_params ? decode_params->p_cur.p : NULL;
+	run->slices_params = slice_params ? slice_params->p_cur.p : NULL;
+	run->num_slices = slice_params ? slice_params->new_elems : 0;
+	run->sps = sps ? sps->p_cur.p : NULL;
+	run->pps = pps ? pps->p_cur.p : NULL;
+	run->scaling_matrix = scaling_matrix ? scaling_matrix->p_cur.p : NULL;
 
 	run->ext_sps_st_rps = NULL;
-	if (ctx->has_sps_st_rps) {
-		ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-				      V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS);
-		if (ctrl && ctrl->elems >= run->sps->num_short_term_ref_pic_sets)
-			run->ext_sps_st_rps = ctrl->p_cur.p;
-	}
+	if (ctx->has_sps_st_rps && st_rps &&
+	    st_rps->elems >= run->sps->num_short_term_ref_pic_sets)
+		run->ext_sps_st_rps = st_rps->p_cur.p;
 	run->ext_sps_lt_rps = NULL;
-	if (ctx->has_sps_lt_rps) {
-		ctrl = v4l2_ctrl_find(&ctx->ctrl_hdl,
-				      V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS);
-		if (ctrl && ctrl->elems >= run->sps->num_long_term_ref_pics_sps)
-			run->ext_sps_lt_rps = ctrl->p_cur.p;
-	}
+	if (ctx->has_sps_lt_rps && lt_rps &&
+	    lt_rps->elems >= run->sps->num_long_term_ref_pics_sps)
+		run->ext_sps_lt_rps = lt_rps->p_cur.p;
+}
+
+void rkvdec_hevc_run_postamble(struct rkvdec_ctx *ctx,
+			       struct rkvdec_hevc_run *run)
+{
+	mutex_unlock(ctx->ctrl_hdl.lock);
+
+	rkvdec_run_postamble(ctx, &run->base);
 }
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h
index 32f192743c8c..1c0627e7dcb3 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc-common.h
@@ -83,3 +83,4 @@ struct vb2_buffer *get_ref_buf(struct rkvdec_ctx *ctx,
 int rkvdec_hevc_adjust_fmt(struct rkvdec_ctx *ctx, struct v4l2_format *f);
 enum rkvdec_image_fmt rkvdec_hevc_get_image_fmt(struct rkvdec_ctx *ctx, struct v4l2_ctrl *ctrl);
 void rkvdec_hevc_run_preamble(struct rkvdec_ctx *ctx, struct rkvdec_hevc_run *run);
+void rkvdec_hevc_run_postamble(struct rkvdec_ctx *ctx, struct rkvdec_hevc_run *run);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438eb9..e11c7b1b7e1c 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -555,8 +555,10 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	assemble_hw_pps(ctx, &run);
 	assemble_sw_rps(ctx, &run);
 	config_registers(ctx, &run);
+	reg = (run.pps->flags & V4L2_HEVC_PPS_FLAG_TILES_ENABLED) ?
+		0 : RKVDEC_WR_DDR_ALIGN_EN;
 
-	rkvdec_run_postamble(ctx, &run.base);
+	rkvdec_hevc_run_postamble(ctx, &run);
 
 	schedule_delayed_work(&rkvdec->watchdog_work, msecs_to_jiffies(2000));
 
@@ -567,8 +569,6 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 		rkvdec_quirks_disable_qos(ctx);
 
 	/* Start decoding! */
-	reg = (run.pps->flags & V4L2_HEVC_PPS_FLAG_TILES_ENABLED) ?
-		0 : RKVDEC_WR_DDR_ALIGN_EN;
 	writel(RKVDEC_INTERRUPT_DEC_E | RKVDEC_CONFIG_DEC_CLK_GATE_E |
 	       RKVDEC_TIMEOUT_E | RKVDEC_BUF_EMPTY_E | reg,
 	       rkvdec->regs + RKVDEC_REG_INTERRUPT);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
index 2a239114759a..8327a70e248c 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
@@ -600,7 +600,7 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	if ((!run.ext_sps_lt_rps && run.sps->num_long_term_ref_pics_sps) ||
 	    (!run.ext_sps_st_rps && run.sps->num_short_term_ref_pic_sets)) {
 		dev_err_ratelimited(rkvdec->dev, "Long and short term RPS not set\n");
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return -EINVAL;
 	}
 
@@ -609,13 +609,13 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	assemble_hw_pps(ctx, &run);
 	ret = rkvdec_hevc_assemble_hw_rps(&run, &tbl->rps, &hevc_ctx->st_cache);
 	if (ret) {
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return ret;
 	}
 
 	config_registers(ctx, &run);
 
-	rkvdec_run_postamble(ctx, &run.base);
+	rkvdec_hevc_run_postamble(ctx, &run);
 
 	rkvdec_schedule_watchdog(rkvdec, hevc_ctx->regs.common.reg032_timeout_threshold);
 
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index e7ce73f94b48..d597bf61bec8 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -557,7 +557,7 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	if ((!run.ext_sps_lt_rps && run.sps->num_long_term_ref_pics_sps) ||
 	    (!run.ext_sps_st_rps && run.sps->num_short_term_ref_pic_sets)) {
 		dev_err_ratelimited(rkvdec->dev, "Long and short term RPS not set\n");
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return -EINVAL;
 	}
 
@@ -566,13 +566,13 @@ static int rkvdec_hevc_run(struct rkvdec_ctx *ctx)
 	assemble_hw_pps(ctx, &run);
 	ret = rkvdec_hevc_assemble_hw_rps(&run, &tbl->rps, &hevc_ctx->st_cache);
 	if (ret) {
-		rkvdec_run_postamble(ctx, &run.base);
+		rkvdec_hevc_run_postamble(ctx, &run);
 		return ret;
 	}
 
 	config_registers(ctx, &run);
 
-	rkvdec_run_postamble(ctx, &run.base);
+	rkvdec_hevc_run_postamble(ctx, &run);
 
 	timeout_threshold = hevc_ctx->regs.common.reg013_core_timeout_threshold;
 	rkvdec_schedule_watchdog(rkvdec, timeout_threshold);
-- 
2.98.0
