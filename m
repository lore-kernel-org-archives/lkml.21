Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241398;
	b=uhW0eeTPTpuyJHPHcmPsWanLHJ9wi1HiSIX3MJBa+2gJmg+vqJlhwGXmPbcMRD7g+w6b
	 Z12RIAMWWNQWWH3F3D9P8t+fZ3NvLqenPdEYcuIioNjnp6m7JCSufJHMNYtowG5DkYWEz
	 6A8oDNC61lMxQwkITbgubKcqq86u8k0W+86x+C1Hf8cKJyY/v6Co5Bzho0yjFb3bpvwho
	 1T+cNhnq0Gm9uT37PDaNoSRvV/TogLZL6/LVvzIZmr5MhE0KTVXvFP2Dct2HGXRc7GBal
	 CYByzYg8f0cIIM7RIVfzIsv9dUNMGFuH/gYhqIx3WvjxpFD/gVfIRhPPmGfI43Kv40g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=317m+G8cbtG1rrDfrT5U2VDzokxRF1uYXfsvfQzyIuo=;
	b=fj+mmT5psN1eRRAiYAWQYVXMYeP6uQbhxD0D1GdUVDgH79NcbRwsbjuCDC1tZ/nZ+4Hs
	 e4W244Y0NmOyQQYoIUnq4wMjiIpgJeSsx+o8cPzchvdD4rMMINB+IEXcovUo7aVQi80Hy
	 xE/vn2dAbge+OGb8gUTUtZqUUOIfDGk+w1Ua5IMVrP+gKHszVH0SK4RVphSpUW1UTOpmu
	 lNABK/T7Su77QwS1y8jehDQ1WgTF78A1gDvyYUvitKNFv7giSH7mLttXy85xuNiYOpOqH
	 lbs7iYqV1HsCjLdLwbHu+suOGPBMEKIrKRGW4nkPbE9zBrUFmf3yM6eqC0azylAzJHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRvfq5aT;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC69A606A32A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC69A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRvfq5aT
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so35011285e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241396; x=1798846196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=317m+G8cbtG1rrDfrT5U2VDzokxRF1uYXfsvfQzyIuo=;
        b=mRvfq5aTadkZgyRNVyS2JQj3XD2tUr0ruaAvqWaPrUzb/lMbBloCmVdiEbK3RoM+8d
         kOf1d4CXlVQWLPIDF0P9gfmdHw7mLpzavXliBixaZFruyNzunxHP1aC8MS4uU+S0B/Uq
         AShUYicIEF03HzDoaKU0dPMDLeca15BqHqZc7rKslBrEGNQB2IjhsLxujLZhA3IhWnaU
         wXsOuHF99ZBKVKOnX9PHrfW+cJFEc9bxdglrPfcuM6BeHcaiHz73uIY4fok1cbI+iZsy
         E+7IydIFXQ1LYbSqyBW6xuYlRa5O7jsPLTFNUUgoMdiYlYf6VjNtrrdgexqnQcL4Kf5V
         c47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241396; x=1798846196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=317m+G8cbtG1rrDfrT5U2VDzokxRF1uYXfsvfQzyIuo=;
        b=0XHsXXjKQlSh8qX+L7wmlOkwHyhaAvLqP7qgt+m3wHcO6c5UnN9lh95u92IrQXf2tl
         kRU6L+fFfsomyFIvj2uE5GhQbqYXpqD5MDKD/iF6YXKgB+GyVy8588wRyc6DEXWTIsdX
         TmfrEp1PulLq+FYJPI/fRt1RxeHzB0TbDfuPGM/ZA4tnTnuq1h3V2RSGHnaJob6iGEKB
         VqZb+SLAXQzzqv+1OhaRUaFO+0XDZXA05GsdMF5LPZBXjbcYPPrqcGFXZ5GIV42lKoNA
         Et2+Zvc3mPTnsKw9Bxo/m8Z5Z9yccWtMh1A7FD7Mwn5v6Ud6/2JdtdLSJNQ0o8m4iZzr
         Pepg==
X-Forwarded-Encrypted: i=1; AL+hErHqpKWH7Z79YjCQdRCIk99LyJIWOrhSSKzCC9BbOHHjv3dK0GKjDJH9MTRYW5Zmhl1KyrRXVrlkdYVQt9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYZg1uIz/kCm2hJm/F8T/1KRYvUnzeLyhHT0udzLaf73ENv/Iv
	WfHc7P8B6EKkBBEYjIAK1e6tQ74lUc3uiNGINOfTTQrAcv+AQB/Lafs=
X-Gm-Gg: AZFdTZcEPiKJNyQbsRDAidAj2hBK86HRzej+vCK+CTNr13xseh4i0RsrzjDZpJXabVn
	zjPouozujmzzlecH40QRlUpVjePJYgSLDznotW3OkbpAQpFVy9C8DsQpJ93mC+O+3dADRh3oJcI
	9Ceb4SzfTYIDmCmJz3DQqClj5fIn+uzYC/i5EmNRt2O1UyPxb9uTZNB8NUAcllI3B5XDdzTFBj8
	W19cPg0Tt92aiw0TBF2pRwd5FbbolFzN3r+QW8Sl2ERA3gPgpbOuap1IdMxaIdc5oK0HfsTl8qA
	V+ak6+XB9bG74BXu9GKwz/ilTRC9Vi7OGg/6utLJYLw4zZaC+CnHLS43QGO+UpmY6a96FQ3jYvH
	NGYpjB5DXdmfQAJ+BXrgMuxNL6mB/m73aywRHbotCT1u3/YB0y/BSDtNsZ3qf2nxrhuFS5k2n6d
	jtHIG0FmkZhe7fMyKreviUT/1pEUevgIB0pG4hXVh42p8cOlmfZpiCDqP+2pBjnetSWQ3nolSjR
	U/hKYbtD5EqpvwbVC02RvwVnEe+bvO9ZGRJrk+NDPfjfbP0ZuJ1IV712FnkSwM/q4sWG6uBFL6U
	/7TM9i1bn4J0+rJNOAEEmP2n+KPrSJiMDtxR2078IrTH3trLOENm+fuDChMtvFW6f6gXC7lodkw
	OhUzR9NaMYQ4Xjpm2CQ==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr199954985e9.33.1798241396435;
        Fri, 25 Dec 2026 15:29:56 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:56 -0800 (PST)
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
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 5/6] drm/msm/dp: guard internal HPD state checks when external HPD is used
Date: Sat, 26 Dec 2026 00:29:35 +0100
Message-ID: <20261225232936.23323-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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

When HPD is driven by a downstream bridge (such as USB Type-C AltMode or
display-connector with hpd-gpios), msm_dp_bridge_hpd_enable() is not
called and REG_DP_DP_HPD_CTRL stays disabled. Reading
msm_dp_aux_is_link_connected() then always returns 0 (disconnected) even
while a sink is connected.

Commit 1356a1657bf6 ("drm/msm/dp: don't gate link-training fallback on
the controller's HPD block") fixed msm_dp_ctrl_on_link(), but the
remaining internal HPD checks still fail on external-HPD boards:
- msm_dp_display_process_hpd_high() treats a failed EDID read as an
  unplug and aborts with -ETIMEDOUT.
- msm_dp_aux_transfer() skips msm_dp_aux_reset() on AUX timeouts.

Track whether the internal HPD block is enabled under aux->mutex and add
msm_dp_aux_get_hpd_status() to read both the enabled flag and live HPD
status atomically. Gate those internal HPD checks (as well as the
internal-HPD fast path in msm_dp_display_is_dongle_plugged()) on it,
while keeping msm_dp_bridge_detect()'s !priv->plugged && !ret check
unconditional so Type-C ports stay disconnected until AltMode notifies
HPD.

Fixes: a8e981ac2d0e ("drm/msm/dp: enable HDP plugin/unplugged interrupts at hpd_enable/disable")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 25 ++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 +
 drivers/gpu/drm/msm/dp/dp_display.c | 14 ++++++++++----
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 0fde8bbef381..193fa3cb4538 100644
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
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	mutex_lock(&aux->mutex);
 	/* Configure REFTIMER and enable it */
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg |= DP_DP_HPD_REFTIMER_ENABLE;
@@ -613,6 +615,8 @@ void msm_dp_aux_hpd_enable(struct drm_dp_aux *msm_dp_aux)
 
 	/* Enable HPD */
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, DP_DP_HPD_CTRL_HPD_EN);
+	aux->hpd_enabled = true;
+	mutex_unlock(&aux->mutex);
 }
 
 void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
@@ -621,11 +625,14 @@ void msm_dp_aux_hpd_disable(struct drm_dp_aux *msm_dp_aux)
 		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
 	u32 reg;
 
+	mutex_lock(&aux->mutex);
 	reg = msm_dp_read_aux(aux, REG_DP_DP_HPD_REFTIMER);
 	reg &= ~DP_DP_HPD_REFTIMER_ENABLE;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reg);
 
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_CTRL, 0);
+	aux->hpd_enabled = false;
+	mutex_unlock(&aux->mutex);
 }
 
 void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux)
@@ -688,6 +695,22 @@ u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux)
 	return status;
 }
 
+bool msm_dp_aux_get_hpd_status(struct drm_dp_aux *msm_dp_aux, u32 *status)
+{
+	struct msm_dp_aux_private *aux =
+		container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
+
+	mutex_lock(&aux->mutex);
+	if (!aux->hpd_enabled) {
+		mutex_unlock(&aux->mutex);
+		return false;
+	}
+	*status = msm_dp_aux_is_link_connected(msm_dp_aux);
+	mutex_unlock(&aux->mutex);
+
+	return true;
+}
+
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..7a8aba8358bf 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -22,6 +22,7 @@ void msm_dp_aux_hpd_intr_enable(struct drm_dp_aux *msm_dp_aux);
 void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux);
 u32 msm_dp_aux_is_link_connected(struct drm_dp_aux *msm_dp_aux);
+bool msm_dp_aux_get_hpd_status(struct drm_dp_aux *msm_dp_aux, u32 *status);
 
 struct phy;
 struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3f8fca1bb274..db43777eaad9 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,10 +290,13 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
+		u32 hpd_status;
+
 		if (connector->force != DRM_FORCE_OFF)
 			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux)) {
+		if (msm_dp_aux_get_hpd_status(dp->aux, &hpd_status) &&
+		    !hpd_status) {
 			rc = -ETIMEDOUT;
 			goto end;
 		}
@@ -1826,9 +1829,12 @@ static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_private *dp)
 	if (!dp->plugged || !dp->link->has_sink_count)
 		return false;
 
-	hpd_link_status = msm_dp_aux_is_link_connected(dp->aux);
-	if (!dp->link->sink_count && hpd_link_status != ISR_DISCONNECTED)
-		return true;
+	if (msm_dp_aux_get_hpd_status(dp->aux, &hpd_link_status)) {
+		if (hpd_link_status == ISR_DISCONNECTED)
+			return false;
+		if (!dp->link->sink_count)
+			return true;
+	}
 
 	phy_deinit = msm_dp_display_host_phy_init(dp);
 	sink_count = drm_dp_read_sink_count(dp->aux);
-- 
2.50.1

