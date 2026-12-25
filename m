Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241119;
	b=wXf0HACbPptldzf4qE7jVS3NrDZPw5jNYygW0tEe8XBH/Jlkap2gwLu25+bjFztTLi0B
	 d8HY0aQ5nVjoDDASTt8kiiWGxPUMAwDTLjit9lrWzBfInMEeU4FpdS+ofegK7KI37KN+f
	 t+FKx4JXvjpsrxB+1AxUpJlhRtBI0aZRtfM1MV/cDiGd0tKN5cd5N3pDnxhjfpky0ghWp
	 QgN+dSrRSUFwhJGV7BfZDPMcCsSA9l6vSSSr7QWJi0IhLKurf/47qdWjSKURJvTvgsAIA
	 bELfQ3ktF1l2OSd18DR4VFOnW1kVTNdiIR8KNc/iuHtW8Xp+4gtatYLS3ejif22yJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
	b=AU3YZuUkU/0oQeBoo7PEpsrGJYuXL84KYchEy8TnKifeB3V6q2E7EXzs0/ynpOBRiJ4h
	 Nv//55GP0fU4on28soaf9uYfEFmuIjiSrINJnONfM6d+XhW4ACmbXg/RsqaQeIWPxx/4F
	 6MX3nvMrqSBnNL/kF1IJ/fzd1SIbzbd0W4FicFo/ULprMFuNWX78WyI3MEhVqv0+AUHT7
	 czqcQBnUnwHTI7TlkwjC2S/7/dPghV4pjRBgUu9a5r5eHf020GapAwApl93fxdvqvXbgh
	 sDeLzrtVaLU+MxI130RY2XZWJkZoGMzJvtP4q1PsHO2ZITnT3xdJ87UDKL/yCtCgdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQ+aLyCc;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2EB606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F2EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQ+aLyCc
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2418011f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241118; x=1798845918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
        b=kQ+aLyCcfwvViZ7T8/BTAxHqiv422upD9k2dcq0wrbGJOpV/VpjkJjbqCgmCtrF/2g
         TiSDBNYxSkoFKON7C/q/EnMGt1EbBPafxTgOkeEHRZ03jfCP+vzKz/0ngaHJOutUUYTi
         SV9WPCKfydlQ6Yk9Nqz+ak0XgHM3CU6sok43yFxl98BTDmNHeUQNRLMjuHzHXyNVMGsR
         QyxY5YW1buNrlSPW2ZfwzkJeIXtGfCVQxJWjp4uvXi060MXRs+kfe4koyD9j78jdePZ4
         i2q3fzMPzKeU2B828bpsSWtvwm4I3bt9cNd4uqePx1f8v/Ch5XBnfO8qXntBr+zlEZEe
         7xOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241118; x=1798845918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7gVVIfZ6iYJRloldjI1FVZNzU+U2+vBk2gUS/xT4ao=;
        b=yt+11z+ISN9bL9+WxoKkZcvvqyNlCYOIxVohqOs+JRJMdGJ16T8qwFXr5PvDGxwyOR
         WNlFB7o5O0UnR8HcDbqyXAPgDpxOKJDLQTNdytPw9FiMGk0i5QssUnzSBlewWXeY5kHi
         LmRukRyXa5IbKtHuq8gca7ruqqzQi6YCePB4pzSonkFgEFqrHonx6zU42hLK9GtSTWeG
         lSv3PAZa+NEPgItu52p0RJikax7gchx0B05WMPtyu8JcBeLcssu+toxQ08mI/C6cTs5v
         UC59qolgXr2KvPcJWnuWcOPp/AI98BZCGB8xA0BEIGcTFQ1efu/vJEsEQhZ2kjk489Pk
         7KHQ==
X-Forwarded-Encrypted: i=1; AL+hErFQd/AWUDzY4zyWrVLUEloe5wXQe/C1Cyzu3L7hsmXEr68gpE5MjNJ/vQN1djSaLtVgcFx5Pfv+dtbtn4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Ujiq6homvMTqoVIOBsNyvFE1aE+H1ejU/8DIub9gWzw7Bq16
	aPHrTLjGHwroW5T7sKhfpO+I52zc+f3K4yhzHJDkIwillFwUuZETvNk=
X-Gm-Gg: AZFdTZfeuzHXHOAj7VmNIuK961YgPE+xNOxjhAEuexX8cMFqP9q7F4sGdidUyLLu2bd
	RoIZHqz1csSSWMnrAHlAP+R0Ijto8iuLH5QUSsg2Dchvtd1HKtnb+OhJMjCf87+xOnqVCDGT/bK
	1aRqB2dayp13St33LGqiMaHT+a6ByNkS40cuQkCDLACXdbRu8ur/8oYoiKk2unwcsJv98bPTqWt
	NWJcFeMct7kQMF7AxT7S4cnSKsr7kb6P3LM6KzRhQyk93isKMM0ZEPJz0SIcNMf94IMp95KptEg
	Pu4DxASyVyvX4zfhEG3A9onthGLS4kgjJ3WFVjKx8PDJJ07zJnF/F7eGsb5FXWeC5OtoCAovFdz
	rbER8b/gbVNoK6ZEwJa5y/O0fJqtBQOScV7tlb0TtBTt3kRVNZLGo+Jfj91Wzrpwe6pM9jfYs7F
	6/Wa7XnD/gjG5hvNHPpr8F5KbQLwz6OwsK84/eiAoHEv1UjvCid1ZsYfuMI1C6smVVS6DkOik/w
	YR6U0jsO81uaE+xFbo1K9l019FB1M+WKlg1mjuyQEdNpx8ee6z/hfTgHt1b8DfIViJkFvTJXFQ4
	xW0HUmzXpizcuEyCs0NDqXiTAjRPcBthtsJBr7FRuEv8GtCAfvcZ3t0/r+R9+bViCdlITkMmjZJ
	blXkmNj03WzM04QWpxTENEQDN9gTVXi+9KoDgel0=
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4effbcca405mr21697842f8f.43.1798241117842;
        Fri, 25 Dec 2026 15:25:17 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:16 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 3/5] drm/msm/dp: keep training pattern active until stream video is ready
Date: Sat, 26 Dec 2026 00:24:43 +0100
Message-ID: <20261225232445.23102-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

1. msm_dp_display_prepare_link() always passed force_link_train = true
   after msm_dp_ctrl_on_link(), causing msm_dp_ctrl_prepare_stream_on()
   to immediately train the link a second time. Drop force_link_train so
   msm_dp_ctrl_prepare_stream_on() only retrains when channel
   equalization is lost. Also check the return value of
   drm_dp_dpcd_read_link_status() in msm_dp_ctrl_channel_eq_ok() and
   unwind the link if msm_dp_ctrl_prepare_stream_on() fails.

2. msm_dp_ctrl_prepare_stream_on() cleared DP_TRAINING_PATTERN_SET
   ~45 ms before msm_dp_ctrl_on_stream() enabled the pixel clock and
   switched REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO. During that
   gap the sink descrambler is re-enabled while the controller still
   transmits unscrambled training symbols, causing SST monitors to lose
   symbol lock.

Track active DPRX training-pattern state in ctrl->dprx_train_active and
clear DP_TRAINING_PATTERN_SET in msm_dp_ctrl_on_stream() right before
switching to DP_STATE_CTRL_SEND_VIDEO on the first active stream, or in
msm_dp_ctrl_off_link() on early teardown.

Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 30 +++++++++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  3 +--
 drivers/gpu/drm/msm/dp/dp_display.c | 11 +++++++----
 3 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c67c174e66a5..dd28a26300b9 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -153,6 +153,7 @@ struct msm_dp_ctrl_private {
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
 	bool mst_mode;
+	bool dprx_train_active;
 };
 
 static inline u32 msm_dp_read_ahb(const struct msm_dp_ctrl_private *ctrl, u32 offset)
@@ -1617,10 +1618,12 @@ static bool msm_dp_ctrl_train_pattern_set(struct msm_dp_ctrl_private *ctrl,
 	if (pattern && pattern != DP_TRAINING_PATTERN_4)
 		buf |= DP_LINK_SCRAMBLING_DISABLE;
 
-	if (dp_phy == DP_PHY_DPRX)
+	if (dp_phy == DP_PHY_DPRX) {
 		reg = DP_TRAINING_PATTERN_SET;
-	else
+		ctrl->dprx_train_active = (pattern != DP_TRAINING_PATTERN_DISABLE);
+	} else {
 		reg = DP_TRAINING_PATTERN_SET_PHY_REPEATER(dp_phy);
+	}
 
 	ret = drm_dp_dpcd_writeb(ctrl->aux, reg, buf);
 	return ret == 1;
@@ -2548,7 +2551,8 @@ static bool msm_dp_ctrl_channel_eq_ok(struct msm_dp_ctrl_private *ctrl)
 	u8 link_status[DP_LINK_STATUS_SIZE];
 	int num_lanes = ctrl->link->link_params.num_lanes;
 
-	drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+	if (drm_dp_dpcd_read_link_status(ctrl->aux, link_status) < 0)
+		return false;
 
 	return drm_dp_channel_eq_ok(link_status, num_lanes);
 }
@@ -2867,8 +2871,7 @@ static void msm_dp_ctrl_mst_stream_setup(struct msm_dp_ctrl_private *ctrl,
 }
 
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
-				  struct msm_dp_panel *panel,
-				  bool force_link_train)
+				  struct msm_dp_panel *panel)
 {
 	int ret = 0;
 	struct msm_dp_ctrl_private *ctrl;
@@ -2893,11 +2896,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
-	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
-		msm_dp_ctrl_link_retrain(ctrl, panel);
-
-	/* stop txing train pattern to end link training */
-	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+	if (!msm_dp_ctrl_channel_eq_ok(ctrl)) {
+		ret = msm_dp_ctrl_link_retrain(ctrl, panel);
+		if (ret && ctrl->dprx_train_active)
+			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+	}
 
 	return ret;
 }
@@ -2951,6 +2954,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_mst_stream_setup(ctrl, panel, slots);
 
+	/* stop txing train pattern to end link training */
+	if (ctrl->dprx_train_active)
+		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
 	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
@@ -2994,6 +3001,9 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
+	if (ctrl->dprx_train_active)
+		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
+
 	msm_dp_ctrl_mainlink_disable(ctrl);
 	msm_dp_ctrl_mst_config(ctrl, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 9478f127c6d3..c3d09c18ebfd 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -21,8 +21,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
 			  bool mst_active, const struct msm_dp_mst_slot_info *slots);
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
-				  struct msm_dp_panel *panel,
-				  bool force_link_train);
+				  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stream_id stream_id);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 503808940aba..c04672e61dbf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -648,7 +648,6 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
 	struct msm_dp_display_private *dp;
 	int rc = 0;
-	bool force_link_train = false;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
@@ -669,7 +668,6 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 
 	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
-		force_link_train = true;
 
 		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
@@ -679,9 +677,14 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		}
 	}
 
-	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
-	if (rc)
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel);
+	if (rc) {
+		if (!msm_dp_display->active_stream_mask) {
+			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
+			msm_dp_ctrl_reinit_phy(dp->ctrl);
+		}
 		goto err_pm_put;
+	}
 
 	msm_dp_display->link_ready = true;
 
-- 
2.50.1

