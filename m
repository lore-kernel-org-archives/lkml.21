Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255237;
	b=RTvw57Kh+mD2HAKEr1w945LmmP9XRjgZMik1FmGhtyrZUdOtdEANJYFNGFmUtUzvbFEb
	 5rzOIF4S5krWSbhlx6VmWFFmTfLDpKms4OwhxM7X3I76fgc03Olac+OXBTacGzsBFQc7Z
	 lXZoL6NbdBnWIKcO8GDXdGT/2ODuKhmE8c1nJ5YU7C/GY25vnGktawloygZF3AIBg5yix
	 iWRZD8BmGwDvH9gfbgiwndKUhcR/wknbfGZDVafZ6uLTjmxq7mCkwVyMXTnb+hJVWV6JL
	 X+Q7DzBR5pGdBM/25NbfW+DPmnRwt1D1W9qPlr4fYytnjBFUAEPoRTy/3MQiwhk+2rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
	b=JgKDMIEYuBhwBrrnU9hBwF/erMslInMP684BErep5b8NpqPAfCJdlXDQRKQivv1z6jiI
	 Dba0pwS+225zRGdG5LN9PCteGi/SdKYKIpdDfGZjSHy7TsBTRoXQHmb53vCHA0jgat8Y5
	 Rhq2Vt4oWhMHzUv19aaFjX/h+mEm6XXRiU7r5PsFbXxTSe6otV1zBNFWmfRpLmcJ08kZs
	 EgMM5DNzBhZwe+v/AY80fP7oUMNiDBWSdYtXCbJtX7IK7BtlPnMZX1SEjz8Wm1pFh/899
	 /xitHVNV6NVsBEhIJhpqOM/PnlkSc7GJoXACJf/LIY9ppxfJ9JibNF0x1XjJkM6M3KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fu8CEOQN;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2BE606A682
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2BE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fu8CEOQN
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so8150402f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255235; x=1796860035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
        b=Fu8CEOQNllErTwg3ql9SiJfGsDLXtn5Be76gPl9t6X8XKKXVbx/cwpqmObOQX0D2jd
         SeAIaRuNhfdtXjxAxZiMR/gbLBgfp6F/Tzb9DWoW0C3Xd51wOrchDjCXvvoUAiCt/Yae
         OIR+05FUZdR3R6UFHynUaxpkSgBwxhVHJZ1aoZN/VJhoxT1Nubqr2u/zC+q/EVwTstRa
         +wL+C9AG/nv0wo5bA0CfFqk1nmhNYjaP4MPG3h2rwL8XhoaSATV/IUUjEV7ivxGOinPP
         aCL8qMSUbO4RW1JhJB2fI5O5TG4hH9M7QlF79A4ZsYlkbxSrSBMrjZCR+YLSTMu9E123
         d4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255235; x=1796860035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ji3oyCPGCNFZ0yHw6p7Jifcv0mvnQ0jAERigxBLoXPI=;
        b=Bi+1pZccv2ub9BLcMQoXhHb72fabz15rlN3AgnnG/qpIvEtPPhcUwZfbzvwWm+2C0x
         H2rYNVIcHyXBN4dmjvleEXqXM4zNKsCD9kvqRHvQPC6evuKyuakRs03L0FMEfElgpc90
         6+jBQZsAQtJ+ly8r7cZrb0ZRIblJd18APrso5A6eaAhHQGTzQp/R4F2UaYMhTKxadwaM
         JdBeVQU0V3hhIIDF17gcxz0b1XTJHtfpHfM58hMIkdgLmpb8e4iwofuIVKisgqGMw9Nk
         j+hi/Z9toFkY11XQqoXOws/lqsetWnOaBwWIQFLDkdtO0xDPPJrqxLXDw+6BEiTxx/Rg
         /imA==
X-Forwarded-Encrypted: i=1; AL+hErFtbcdHDh4A2LLlOWh0BzAHtCOfH31xlrk+Zo/cEiNIhP7lQTljHYtWsZYac8OkXyLkk7rPipaBOpB3rt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RrH0Lb/Q6oZmvl6af7JIP0jdz2lGi4BiJ7EMKWnhuwznN9UUW
	BjMTIlle82bOtX/LpWpzjbVLR+rXQYqC//CEpG/gSwK6CXUoCRIiDPs=
X-Gm-Gg: AZFdTZdm3i9qdfMdpm/0QST4hFjxkMVI1kLic090aw5IRUa/+w0WO4GT2pducM8mNqz
	4yeqWKD+wQUFAAA6gKj5Uxxi8I4Jgd2gzMX1GJAUNaA5C7eKGi5A/KpRgRy6jaCGLaK2cCuO0Ag
	kdF3O6nzYRuhVGzeftZ2qNwuWAp74PLv5fiGL69DLdO5C/BfjS/pv7Qcjha71qgHfFIqza6Qdgv
	7H5umca0RAnavnbOTbmBBEcyTBKFI12nYO3Hjbon6bRZdO/DDwaHAhL8GZXFvbK4/R0D1MLppL3
	bHCG7reqsDaq7L6SimIx52mT7yLCsNSKKxv2QQLT8RCxqjMVwJRmQo+pU6jE10vvSu9uJsQEvmp
	tmudz4OB+psi0V+weX77swLwNwqvo7Lb2kw/BxbF5BkjFsExvLE8y/2xbOkxS1czsGLFo9YfGDg
	SWV5y0gX1iIHxpN3qrf9kaB8kxZmybvSVulfBdeTvS26SAy/k+GutzpQXAPqv3/h7n/lO+grR5p
	s4rpYMLODnD24oM9XtlliD7NZH2UKSOrlxMgWzUtgmLNJPi26pq4NgVZYnihEZqNpxj8vMMvPqJ
	STbpqKIR6PTluQeR7TCewjF8BNdwm640bp67T42WLu67seaaoRlycyVMG2SmXl/jvkXjJUnZrWv
	NeoOCCAExBpiFpsY=
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr881165925e9.12.1796255235018;
        Wed, 02 Dec 2026 15:47:15 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:14 -0800 (PST)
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
Subject: [PATCH v3 10/11] drm/msm/dp: guard internal HPD state checks when external HPD is used
Date: Thu,  3 Dec 2026 00:46:39 +0100
Message-Id: <20261202234640.9379-11-gianfranco.mariotti94@gmail.com>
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

When DisplayPort HPD is handled by a downstream bridge (such as USB
Type-C AltMode or display-connector with hpd-gpios, including behind a
QMP combo PHY drm_aux_bridge), msm_dp_bridge_hpd_enable() is never
called and REG_DP_DP_HPD_CTRL remains disabled. As a result,
msm_dp_aux_is_link_connected() unconditionally reads 0
(ISR_DISCONNECTED) even while a sink is physically connected:

- In msm_dp_ctrl_on_link(), failing DP_TRAINING_1 or DP_TRAINING_2
  immediately breaks out of the training loop instead of downshifting
  the link rate or lane count; in addition, the return value of
  drm_dp_dpcd_read_link_status() was unchecked, leaving link_status
  uninitialized on AUX errors.
- In msm_dp_display_process_hpd_high(), a failed EDID read falsely
  treats the link as unplugged and aborts with -ETIMEDOUT.
- In msm_dp_aux_transfer(), AUX timeouts skip msm_dp_aux_reset().

Track whether the controller's internal HPD block is enabled via
msm_dp_aux_is_hpd_enabled(), gate those internal HPD state checks on it
(also returning false immediately in msm_dp_display_is_dongle_plugged()
when internal HPD is enabled and reports ISR_DISCONNECTED), and check
drm_dp_dpcd_read_link_status() <= 0 in msm_dp_ctrl_on_link(). Keep the
!priv->plugged && !ret guard in msm_dp_bridge_detect() unconditional so
USB Type-C connectors using drm_aux_hpd_bridge stay disconnected until
AltMode mux and orientation setup notify HPD.

Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 13 ++++++++++++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 14 ++++++++++----
 drivers/gpu/drm/msm/dp/dp_display.c |  7 ++++++-
 4 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 3825a2fb48e2..74a90d8de167 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -40,6 +40,7 @@ struct msm_dp_aux_private {
 	bool initted;
 	bool is_edp;
 	bool enable_xfers;
+	bool hpd_enabled;
 	u32 offset;
 	u32 segment;
 
@@ -412,7 +413,7 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 				phy_calibrate(aux->phy);
 		}
 		/* reset aux if link is in connected state */
-		if (msm_dp_aux_is_link_connected(msm_dp_aux))
+		if (!aux->hpd_enabled || msm_dp_aux_is_link_connected(msm_dp_aux))
 			msm_dp_aux_reset(aux);
 	} else {
 		aux->retry_cnt = 0;
@@ -606,6 +607,7 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
+	aux->hpd_enabled = true;
 }
 
 void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
@@ -614,6 +616,7 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	aux->hpd_enabled = false;
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
@@ -679,6 +682,14 @@ u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux)
 	return status;
 }
 
+bool msm_dp_aux_is_hpd_enabled(struct drm_dp_aux *msm_dp_aux)
+{
+	struct msm_dp_aux_private *aux =
+		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
+
+	return aux->hpd_enabled;
+}
+
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..d3cf281f159a 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -22,6 +22,7 @@ void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux);
 void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux);
+bool msm_dp_aux_is_hpd_enabled(struct drm_dp_aux *msm_dp_aux);
 
 struct phy;
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index ceff9a99147f..36fc9c6bd9f4 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2435,10 +2435,13 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			break;
 		} else if (training_step == DP_TRAINING_1) {
 			/* link train_1 failed */
-			if (!msm_dp_aux_is_link_connected(ctrl->aux))
+			if (msm_dp_aux_is_hpd_enabled(ctrl->aux) &&
+			    !msm_dp_aux_is_link_connected(ctrl->aux))
 				break;
 
-			drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+			if (drm_dp_dpcd_read_link_status(ctrl->aux,
+							 link_status) <= 0)
+				break;
 
 			rc = msm_dp_ctrl_link_rate_down_shift(ctrl);
 			if (rc < 0) { /* already in RBR = 1.6G */
@@ -2460,10 +2463,13 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			}
 		} else if (training_step == DP_TRAINING_2) {
 			/* link train_2 failed */
-			if (!msm_dp_aux_is_link_connected(ctrl->aux))
+			if (msm_dp_aux_is_hpd_enabled(ctrl->aux) &&
+			    !msm_dp_aux_is_link_connected(ctrl->aux))
 				break;
 
-			drm_dp_dpcd_read_link_status(ctrl->aux, link_status);
+			if (drm_dp_dpcd_read_link_status(ctrl->aux,
+							 link_status) <= 0)
+				break;
 
 			if (!drm_dp_clock_recovery_ok(link_status,
 					ctrl->link->link_params.num_lanes))
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b83de4c3d234..b4ea61a88d68 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -294,7 +294,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 		if (connector->force != DRM_FORCE_OFF)
 			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+		if (msm_dp_aux_is_hpd_enabled(dp->aux) &&
+		    !msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
 			goto end;
 		}
@@ -1693,6 +1694,10 @@ static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp,
 	if (!dp->plugged || !dp->link->has_sink_count)
 		return false;
 
+	if (msm_dp_aux_is_hpd_enabled(dp->aux) &&
+	    hpd_link_status == ISR_DISCONNECTED)
+		return false;
+
 	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
 		return true;
 
-- 
2.25.1

