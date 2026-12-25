Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241500;
	b=umxI6qw2TOpTwxl0eYvZs55buBNMck6gZRf2Fuzk7GuMF4n34L6efyZGrR3KG6gLUmBv
	 46kZY+T3XBQSHu1QB2RxBEnWOEJlPRFVQsYu4CtiWUMgKIc7hU6EyLfvatn+HhuRdpOdb
	 6F0GOok5tooXy7HhXobNR4yIFEouznfO6YS8v5OrJhbl49IPA7J+CNBHyZLC6yDiy3PGT
	 yNP3VDm51kkRBMBhkQT8PN/o15mY3FTbgTJfXGOr5nw9QskOd7rxf9MxXaonxTZSdOIYd
	 sopg5o/kf8+8+YgMgiOse2KREckhSBEwOKEnHpjAtKZglK8iobPH4tj8fcfk1KM1i4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
	b=2QpBFEwW9OzKIiUxCEBMc4QuUZZGxGfSOZrPYW1nQZ3XE1XOC6Q4xWbld21oLw0yYfN4
	 U2EDQZIHymkOj8Nhspei6Ovh0TssM7qs/TxTx84q0zXnVLxIIDKbRD6Kg00TDjQzov08+
	 narOKVjhv3roesOyjriNAcgQEFHbWVnX7cIbwmMlM+dyY3E1v6oq7roz73uAS4mZmiHq6
	 RssxyWF9iCgGeR/GiQsWEfOAYgNULo1BFd72w+5TEcA8glmm8YmqNVHi6z9H7M9R3FyAR
	 LusC8gCejnpc43NPaSHpXdzxkVE8QyBlox0+CbSH3tS/I3q2BcTgnkGlO7+3YKovyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0kAGbi+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1A6606A329
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0kAGbi+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so20177425e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241498; x=1798846298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
        b=X0kAGbi+SB+CFv7uXBRqJaDUNntRatMx4kz4F7rWw5BQ9jkkajPuPCusn/nHTMD8MJ
         0mnng+lVO2p/DktaU3UW9gjdh2jQ6p12ZC4qwMEk8Jl73sOG2rlUHOUS/aRS863uHVIA
         f3RnAFKIz9RAidGiSgFcPko0C4O7WTO9ErqRHwUuzfEO/xhaGw5E6aZIQXodQpZ2UDfs
         VxCFKjmoybqXBE8XalBAyJJYWVostUXjjB+vJpijtKTGLlnFYptTdyZ6lluq1AdI+WKH
         MgHRCsGJF1//r/xGz9tigCSpRwC5O7kW4ztkwRE2BYSLoWW3IC+5SLXYzmhQuhFAAbXO
         QOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241498; x=1798846298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FNkR5c9m08wx6IsmZ/oxRCvdKSKb+FvhbiPpjs2wz00=;
        b=Hzys8Y8hgczw1jGmxrvraQTJFfo7r0ON2tpqYwDikWXLw6W1ZIUYCJkqKeGiz6Jm3Z
         Jh3iwgD0LWmgrJjksvrzQitvAojGCDPTO2mW4Ik1+P1NvkmnmjDoQkSMHuTaDw1iYpQi
         +GV6Hud6aMdnQmMDGdWoPFSvUMP14ze1DRipU1fmrBlAdFTHqejolnqchlJTlYBG3bjI
         94xXyQDxGJ1vAHQ3jfRnuteoa+Txv64D7lltn5K+mmqOIacgZeELVRPDshNcNMMfjOK1
         zMaC7lPeMyhZdq+C4V7tJRPdxXAg10ffjebZ0EomckuiUPuo3944+YtKpfTXlCacxePH
         ATgQ==
X-Forwarded-Encrypted: i=1; AL+hErGF9ReSRt0XJn/ZzRJwowsndbrBa5O5OXdsSnHrCZ/TKcvAhtc5KkRkKTgq0o8TpukTZaoOHy2gBbGci3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Wo9PkTi5puyKUn+79iU/IgpRWQpII5LnOGod5Fs9htILIZTD
	4FzOeNIDOy0OFlB+oBug2nolFqymmtIQ7E5zGz7LmdVJXKKxvNV7fco=
X-Gm-Gg: AZFdTZeBgY5oR41gWLE0thsaTWWFMVjMwdqD20r+j4eJ0bKUxWNvuCAQP0OGg28TbZX
	vHILgLfW/1IjCYExtsc3thuGh2o7nl78LFi+dquRCq1ToGe9gsmF/DUakB4/FCokPBOTDV/UkNf
	4R6FmKa8FIgw23toyLpTktXOfiIOZ3a0EYyYlFhSdRwRwp4m3+jCTc/mzNeRGMM0HnRIyd7A/nl
	HlgtyDG8sWVVLRJ+zIsUq/BNO21QURRcgzHNyFd3YEwIsDpimOEzfj0tBdagS3GwAzkG+ByMN2E
	8/FPLWugJYwigCvdDY8GkIDBFIAgAMZhZd/FaSjuYxUIONtBpeF+wPXWesXCzWoke2iWGFKlp0U
	UswELCRoxtGG+XDsPeIyGIC+tyPFCXLWjwDdWb2JCWWr1ws2x4K2lRHKhxHxooJfoLPtZ2j0gbb
	rTrK396fz1uCnTysVLPdS/ugPV/4+WEI957j/jJkKcSCrfNcGxA3nxeJRTh1Yb0aBQwDlA5NqXG
	ig5sYKZRMqjB4g4n7t0h31KrrTDFgDRJdVjzv7Ro0vIdHZqtHCR8EOfMrvdmXreXQ1w1fhCC6FW
	HNw/jsTaxY/c8Mz4iL8BHL8Go/a0+8puwMIWXynFggPPLyq4/P1t9DVGgVl9S+xnZbecVoPE5yu
	yzK+3o/Q918EqwMLBu+E6IOxeVSMzsa1ivYyeZ6U=
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdcf895cacmr213496855e9.9.1798241497993;
        Fri, 25 Dec 2026 15:31:37 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:31:37 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] drm/msm/dp: skip DDC EDID read in HPD path for eDP
Date: Sat, 26 Dec 2026 00:31:26 +0100
Message-ID: <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

For eDP outputs (is_edp == true), msm_dp_bridge does not set
DRM_BRIDGE_OP_EDID or DRM_BRIDGE_OP_MODES; panel modes and
connector->display_info (bpc, bus formats, and panel quirks) come from
the downstream panel or bridge driver.

Since commit 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid"),
msm_dp_display_process_hpd_high() unconditionally calls
drm_edid_read_ddc() and drm_edid_connector_update(). On eDP-to-LVDS
bridges without an EDID ROM (or with a generic fallback ROM) this
clobbers connector->display_info right before msm_dp_display_set_mode()
reads display_info.bpc, and on aux-bus eDP panels it performs a
redundant AUX EDID read on every modeset.

Skip the HPD DDC EDID read, connector update, and EDID-based sink
request handling when is_edp is set.

Fixes: 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 503808940aba..0fa1bdfc6c59 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -286,14 +286,16 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (rc)
 		goto end;
 
-	drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
-	drm_edid_connector_update(connector, drm_edid);
-
-	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
-		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+	if (!dp->msm_dp_display.is_edp) {
+		drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+
+		if (!drm_edid) {
+			DRM_ERROR("panel edid read failed\n");
+			/* check edid read fail is due to unplug */
+			if (!msm_dp_aux_is_link_connected(dp->aux))
+				return -ETIMEDOUT;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -307,7 +309,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	dp->msm_dp_display.psr_supported = dp->panel->psr_cap.version && psr_enabled;
 
 	dp->audio_supported = info->has_audio;
-	msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
+	if (!dp->msm_dp_display.is_edp)
+		msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
 
 	/*
 	 * set sink to normal operation mode -- D0
-- 
2.50.1

