Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241395;
	b=rexGXqeFwp0MIoOJFqdfyQpPSaTlTmcyLQBlTWM+5fNzICgnseinCJN/Q6m47tufRTTw
	 miQGeVVkdANDk2z06A/ol7R9ZSN9J5SZBVMy0ZhaHOwQVM5F/TbGbtm8CpOjVaDMOP+eM
	 +Hh9aCys/mDDxj14jgBkX4TmeNSMMd4yoYnqHq9QGZIH/v8ncQRgeUEuL/hteH5UtOc4L
	 B6XjR09VuksBhCnPGywN3+IymjEDXmHNte6srvLpM023DWHqrZPH5BYeUtCvcVtmAvOSu
	 HjA0uh4ukhu504Lwjr+paSPFv0uVnJpcRDjIIORgACm2VWjAe0GNOJE4p2AnF4/ojAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
	b=hGQWAhLjXYJ097z5nZYwParyirzGHQejYbRwX/7ZxrU4VSLqYmpfH7ws0ioFlbOqFgbM
	 LAidGJXb0tVHV0mSCyLwe6tg0punBL3D9VfFz7kYnPttQ8307U0zVTOvw1T8VE6xD4vyO
	 xUHMZ1qhuu9bqfzjuHPFcNXzajX//a5o3NhjuLLG1/+MmwMD+e4Jh4zNwQ1iK4xwh3J9z
	 ZHCgTflTsaBrxG0X3sxuj3ox1RDNTIPpAEhYFB6FDHNYZjqyNfImnnTZvUWYiHPNnhrpD
	 XegokA/EttfZIaM8SdUCVY06AFyRCXMWlNFzSZPwyIpM3YvqkEu6UqolmbClXMbA7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkYPQdma;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616BE606A333
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkYPQdma
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso26221245e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241394; x=1798846194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
        b=BkYPQdmacvEJzruAi5SYZWzrR5kv/YPcqX0tKo3BD8Tv4gyopnHT385LseYApWi6I6
         0YUNoNuK324+Z175YQ4kzVYBa0IByqJIM3ERs1znELc8r/DJ9ivTGF05BSqpiDH9qAKM
         DOWNwansyRW7jiRP1ze9DjDrCVOld8VAoVTHHOt6js20oUaL6W9A3Ma6/iFXCX5CPPVm
         ynXkdGSbfDSmpAiNXdwTZ160qRJdc43HfN/+e7wHqagEyfpBfumZ7boJ1O8Kojh+b2yF
         ziVeosoOswBI/b3v5MH4JxEskr6iymzbgXGXkzxqku/SVgHa2cPm0ZLx2oDlWcceSskC
         mzjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241394; x=1798846194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6i3SwkLTT0thJEGgfzEOQcYv3AGDYIMFOcknYFYMrU=;
        b=MgZQA3yf9COvg7zZOHM//en6v/zoblzcrcWpV/gzNhlIt7BR2NtV8wnWgd7L39y8MS
         0OXOp3vpirywKXTRAv28xd0qn2EPzlSF8syYAgH3de3Neod0bb6EuHNb+etcxKfrHvk+
         N1w6p6JYVbiEn1jrsDIOLqaH2aquCklCFzyfbi5z/Ay8EWK5+DyEKQvZTAjq5fv+/sly
         axsDMo2FSgQD1rZ57ngfRiQs5oAnErDZFkbb/RQ5XVyr4wLitD6mPIBRfi/LUVihdc/p
         nMHJr0p6RfSNZDyeCcsM10qaSmrsJurbhn5V5doDkLz7vSliWq1V9cR//Izd1ydIM9Ml
         TOSg==
X-Forwarded-Encrypted: i=1; AL+hErEscp//9WN6Ftw6GkLo96vBfP80I9A2YRCMUp4BgZnyybS6PO3ian/s2CrtTQsZEvHbKbcmR+o0uppM5Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ymWmw6fWkp6gmCcka3o2LAB5qGOJb4ZHdqyzNTXFjfr/4sfx
	3Upjz5budV+w1teU/5IGtFndSvDSikTC81FWBf1Op0gHaaBAummBHlw=
X-Gm-Gg: AZFdTZfI4WQVORJNisalTRaYBsMaa2cKMRfqcRsYmS/YqhjFrFNEdRHrZG4jd3uTjn2
	LAFPsD8Eb5vWzMr9oGkbyVCb1l3w7f79D2jK/c1MuPo0M7LzZIXAwF7e4jR0G+9wUgAEov5JjX5
	85bCJx1W4tCAt8557fZRqt2uElSKcKVP/KYv0LB56x3fVnoDOZHTVHL1Ohrrxaqc9pNu7VH4CVl
	6SBL8Hko/BeTDJtzdvW8xTG49TlGL9czMomszKfApdl+YqPVhlH3UHeQ5YknSZxSXsvJYnwNDk5
	7tYBf113mByTTjPtWsx9Y8o5pjbDx0kBZQxxwSCvSw5J7D6LzJ1uf2RrhjFcbki8qeqc9EgYehR
	2PcpBggt8V+W3NluyF1A4trZTcIGtkHbJtn0Crx/IyAMvTv5Pm7eG79LEFBcJn4IVFgmjNccxBr
	q4z6TObhl3ZA7OPJ3VM0fqcywZhQkCAnZ2zAYMFDTQHlLajJrDD01rdCG5JcVXmtpLICs7iUlpi
	E/ZW1GRnaGCg5nh8NG7X5FNiImBjF8o4WVUsPIzI5HvFmYHQkUp26KncplUEBVxH88C9J+cPZWg
	Wj2Nn4K2O8mpPpDZsk9lfUYOGAlI35r4e3XQhbH5DKb/VPWSjFt+P8F++hOufScfD8GVSbloQDJ
	8MmJxIdwG05LeXhGhtg==
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr215874105e9.12.1798241393679;
        Fri, 25 Dec 2026 15:29:53 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:53 -0800 (PST)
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
Subject: [PATCH v4 4/6] drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
Date: Sat, 26 Dec 2026 00:29:34 +0100
Message-ID: <20261225232936.23323-5-gianfranco.mariotti94@gmail.com>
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
index fdaf91bcfbc9..3f8fca1bb274 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	drm_edid_connector_update(connector, drm_edid);
 
 	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
+		if (connector->force != DRM_FORCE_OFF)
+			DRM_ERROR("panel edid read failed\n");
 		/* check edid read fail is due to unplug */
 		if (!msm_dp_aux_is_link_connected(dp->aux)) {
 			rc = -ETIMEDOUT;
@@ -929,6 +930,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 int msm_dp_display_get_modes(struct msm_dp *dp)
 {
 	struct msm_dp_display_private *msm_dp_display;
+	struct drm_connector *connector;
 
 	if (!dp) {
 		DRM_ERROR("invalid params\n");
@@ -936,8 +938,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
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
2.50.1

