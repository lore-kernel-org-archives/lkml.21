Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255234;
	b=kH/9KSHZi7Q6Luv9CvrK8J9WYKFhvIERDGGXWQrGsYXY+5hWYzHzMMgbD25Crj5G0xh5
	 dGqScVM7cnbq/qND7wM3CdHAN8tJ+Ly0XIcdpjK6qpcnc5k2FkSkpPXPJSazfSYC2jfT3
	 mBxe4sGToA6iTs2pUs1Ag0en5aJjl+GbQSta91ovCwk0GC0Add43L9IK4VhV/oAsXHoGS
	 stTaPOq8N969FThybVQFST9BFoEfB4Y9Urur+rmsugeqnW0+RPlWrza/rECCPGwijH+3d
	 skslufIiyuDVtOlPMgyDxM/BobhQseK2Ml1CpZm2rddpnQejquWYb1/m1KsW4CSq3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
	b=2vqsSE8AxVjomerk2i9fcAfuRH3+W5nIEIAdHlJyrz7MLL2OiaCx+yaGMsTy6X3ORIfA
	 z3pcXZ/0K26xvUI+bZV+2ronjbKAnJqpkNblVFhBW3prNM/a6ocMi66NniQ3kQU+8rZNp
	 /0aArgXL4Z77KAZPJr0HRVYcOJO6w67wRhsRQti76ROeBEdtWZlkpoivuKzzKhFDczD7k
	 ojqKaeRKLyf8RnVEu6ez+6X22JEnAxkKe8LOD8pc9m+08n1cQHCauHdqodY5J6pCE+8k9
	 DZ7YAteEZCS9sE2OlJoN2LRas8jEs6/xd0X/v4phXx1h/yYmrEDz8QBmMmHf88svAGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLGbkRxT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6BF606A684
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6BF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLGbkRxT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso106750875e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255232; x=1796860032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
        b=LLGbkRxT6UuSonyVoyMQ8HUcS/S9jiwpS4U9rtA4J23Mrk3n3BeF8wqPVn8jhUaYth
         sDJmKGCxqgXnsbzSzeeC14Aa6HAKYkmvHNUVkcLD8Wxg6isyR3SujDEAdENsrjuywlrc
         /Whfj8TJd3hr36RJ56qi7uqHp8CdLUGD5DFFfMkyeJbzgOqZnUCwvcLdrTudR4L28tdo
         cY3VcORd30BWBJRyixoM3oCWytFEDaz7/Q0ghS6cy+a4EtuGiWhXH9JAXVJMqjYv5hl3
         ZR3EhciGccPakBEPSUrpB9AC1yqp34mGplNOarbyPMUtcAiuJgN1/UgCn9Vl0lS1buro
         LGSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255232; x=1796860032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOgSbD+dFN6xcHxXmJJkcd0KZa64tUf9+g3CC8r/0iE=;
        b=qFsLlAxWBAChfLZauwTYxoNDDN7Z1lB77OyxNSABaS9Pu5WXJpppeAaE0qvE+zu0er
         IngR3JotePOxVDj5IxtrBKUBWUx7FhSnTsHS1kUWJzVS40qcwauk6P+A/2/4Ixjukxj2
         bruTif92ZC7ZHWuwkz8ZowLB4D6j7gVRtEDOqX1FHz0YspuCJvcUfdpgvncDdtFiJj+W
         RG65SliyUHv3KJ3RdNg0LZ7pwHB++sIQaHIl6Vn1a8MIp4tNI/7YlyJuSouJd5r+yjbo
         ZI/AFdZdY9XnI2OVqrQKtSlo2TKscHocZmNQuiJgu5KifM0b+FurBXAU20JSX9ceA7j5
         3oHg==
X-Forwarded-Encrypted: i=1; AL+hErE0TmKqhNLmgeTHfWCK+5GsAlOvRe+GgxtLm0FVxWHSA6rvRIatxOhlIZNDVTunVJBahanSWGpFgsJG3D0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NvmDq93h2WFz3hznKuhOWX0xhHupNfp1+p63vCuSB8uug3xqw
	UvV4hobDBQb8hRWz+Z08YxD5y1TJl1Sk4lr6m4+s0kd8/+Gk1dU4T/U=
X-Gm-Gg: AZFdTZcv8QQKe2974K7L6+5dVpVyrTEyBlQ6UNIKhLr6IBSBwkflNAVlvtEQDfQiNZH
	EmJQQTvWlm10x1Fryf3eyWMVwKc0OrPPsg6Pykp7RS7peesylZiytLn6hBa11E9ktL0BsTdUH4N
	IY2coJXWlhH2qkMOLBnI4nZi+yiuAvv4v5I8HLblYY7lQjO4b22yZohOz+FoawMxKgL5/MMMyLa
	04YYdtivX3tvoKe5+qAWuaiVPQVDLG+CjNCSone5JhaTP9iD5po2beqTcd8Ty93T8MGgdyKtjCr
	9/v23vKj1ZPFLt48tn7ZiJpT0hRvOCDSmYxK1mTu4w94mIb1dRbgKC+QdaGZkb2zKQtgZfm/9yW
	kkMJcLS5G7nQl2gQaZO59Iw3TF81c2V62d1Rur+Be7cWO+vygBUCR5Yi4qOaOT/r+0tG+lkx5si
	23jBUn9dJnBUR8VhpCcCaLCJyNeYyrLUUT5svaKjeekI7H8vTd7yR58E7MPTJQXdO6F9Vs6SLhz
	DmGXLWpPjLgJSMyP3izb0ND3OuDCHnXYPV/J7tcBQnO5Z8BlFPjib/H9VbsUTDBc4q5DCgUcnGS
	gd+5lB9OCgqlTDMk/hGCaBCdYRIPeUAn2DoSJOAWeAaOX8Qo15DUczieGjxV8vA5u/ZaqwrtjRj
	yunX7ywGKzCHMp+c=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr945816635e9.29.1796255232131;
        Wed, 02 Dec 2026 15:47:12 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:11 -0800 (PST)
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
Subject: [PATCH v3 09/11] drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
Date: Thu,  3 Dec 2026 00:46:38 +0100
Message-Id: <20261202234640.9379-10-gianfranco.mariotti94@gmail.com>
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

When a DisplayPort connector is forced off (DRM_FORCE_OFF),
drm_helper_probe_single_connector_modes() clears
connector->edid_blob_ptr, and drm_edid_read_ddc() returns NULL if HPD
plug runs while the connector is forced off.

Since commit db6f98b9515f ("drm/msm/dp: remove cached drm_edid from
panel"), msm_dp_display_get_modes() only calls
drm_edid_connector_add_modes() on the existing edid_blob_ptr, so
re-enabling detection without physically replugging the cable falls back
to 640x480.

Re-read EDID via drm_edid_read_ddc() in msm_dp_display_get_modes() when
a sink is plugged in with a NULL edid_blob_ptr, and suppress the false
"panel edid read failed" error log when connector->force is
DRM_FORCE_OFF.

Fixes: db6f98b9515f ("drm/msm/dp: remove cached drm_edid from panel")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 9e3d81ffbe03..b83de4c3d234 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -291,7 +291,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
+		if (connector->force != DRM_FORCE_OFF)
+			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
 		if (!msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
@@ -864,6 +865,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 int msm_dp_display_get_modes(struct msm_dp *dp)
 {
 	struct msm_dp_display_private *msm_dp_display;
+	struct drm_connector *connector;
 
 	if (!dp) {
 		DRM_ERROR("invalid params\n");
@@ -871,8 +873,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	connector = msm_dp_display->panel->connector;
 
-	return drm_edid_connector_add_modes(msm_dp_display->panel->connector);
+	guard(mutex)(&msm_dp_display->plugged_lock);
+
+	if (msm_dp_display->plugged && msm_dp_display->link->sink_count &&
+	    !connector->edid_blob_ptr) {
+		const struct drm_edid *drm_edid;
+
+		drm_edid = drm_edid_read_ddc(connector, &msm_dp_display->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+		msm_dp_display->audio_supported = connector->display_info.has_audio;
+		drm_edid_free(drm_edid);
+	}
+
+	return drm_edid_connector_add_modes(connector);
 }
 
 bool msm_dp_display_check_video_test(struct msm_dp *dp)
-- 
2.25.1

