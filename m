Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256234;
	b=q3W/uRcGwmIkW7VqFvY5grZL9KbHY8JW0XN9NlLul5Kxc/CE50p7qjdvqXSpDVHbBxvP
	 s52EsZntzs0IqSSfbXzgdl54WyqM+IadXkuZkCXi95GvQVHxorZFFFz5jZjwT/0GB/I2i
	 EVI1sACsWQKelZ0OLyKcKOutlR6LjRjUMairMiFeAgDenzH2WkKUu/vqYuPBsuZ/LnUZn
	 vqO89NyaQvqcY7zqF0SVojFjILfkg9UV+hPrJjdLH+lkJFYYWKvdj/1mJC2meMSYQ+Sqs
	 w311fhfsfdu/zmvUQrRLqdegBp3zd5fACPYfRlAeHE00p3DMu+7frLZ0s1NoZTxQZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rp0UX41FukwX+dMPNmck/3WjT3n743++MyyV5cQ1xQg=;
	b=MIr2LKYqmezgLnDttGoA4Wi9hCrKAVgNtZoImtxd5Ar9RnSe92WsLpu46UHFmzdXyfI/
	 m+NyopyvzQl/LJgQfVs6A7doe/e+85lNJKad1fkhi1+eihb91ErQcFUZfqkbIzU2S2RAR
	 7jbwg/kLt0NeQsfMfxhTxPiuZpMuP6n31nu3lw7CTS+0XvTRBg/EXs9gijA7VyQrnqcDG
	 +bxVxPQXSC2p0uS5KP8tfH4ZyxolOae3PTK/e2K6E2agJ+7TQqduqiMBXwsMo5nkxuUm6
	 BgmmtNEZYgdI368X2oEkYsyHRXoTEjcj1GEjqN8q6VUEdoaEf7TFv9DsGSMxafJHEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgC+rdXZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65303606A69C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65303606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgC+rdXZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so124675765e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796256230; x=1796861030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rp0UX41FukwX+dMPNmck/3WjT3n743++MyyV5cQ1xQg=;
        b=kgC+rdXZtEzl/ILcl+a2H8IFSTttI9YQMouSiZIbsXgApH/0RzoPulOcsqf8EtFICw
         /z+JrA75FLvHTb4Wg0JjUPpI0idDbKEGkY2xfbAJ2OILxU5BVnxVewdboEKvJWcxCmWQ
         YNLOFLRKiEWMrf7nZYqJwo+fu+cKlQv8WPkmQElEFvuxOfWH3GEui9xhrMaIM5f3SsRG
         Ql/9Xrs+jZs6oeCVx4Ii0fmy+CkcUSJSfPgtJJTqPizwlH8lVcmjq/uXfvHgWI6HeoSB
         a8atmlJuGXG7D1ZM+ylalLAC4mHJFUjuW1x3JLpltxqVHzgoH9uNIaX1SfTq1Lz1RHZC
         xkng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256230; x=1796861030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rp0UX41FukwX+dMPNmck/3WjT3n743++MyyV5cQ1xQg=;
        b=Lm0fIAAMmFAx57sihn0nWg95kUANCAi1W7pWvfVn9MD0cOIGRT6uCkbuNSSaTdimFY
         ASASF5T+9qdTi3cWwA+GXnLt9vgP7qpHdMYtGzybhAtzik76g9inYEO9dQl0ok/+M/o7
         QscPgSuXrLdgiysZawa4FefU/9KA/KRelELoatuDGH+51BT+4AXDGDh851F/r5OucE8E
         h+uFienmgJltareLpFKc2AKJpIxj6IOhYbM3bBAbI+69JEu6YZAVPczYrE5YnAk85R8Q
         u3y639bxhjKTGNQAhwdpPwm8n7hMD7iL9tDxeok2nBzxwy+dHv7+b9nt8doq0Srhebsk
         Vwng==
X-Forwarded-Encrypted: i=1; AL+hErGsO6Mf2NFSD4o4Zkh5XMu8jKuS/WMvfx31T7uOtMA6UrUz640dhurUoI2IKZ26WDFXC03Q0Zyth9Z8900=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y3x4VH3RSvQlCI5mhZeJqZTim7N0LHGEYDEwBlW6CX41UDFYk
	S6IKpVsVIGhfqI/R+KVjD3JpnK7quqxAfgcEKPumy4EUBjVmX1sb46U=
X-Gm-Gg: AZFdTZcIPbAzQTgG4qI/kQ4U8yE2a727v0n8Ff2m11shmr+wr9CAhzmhHNVxzH/1TEu
	lIPdVUm+lnejxdlbG0RhWk1KWz3rKV08vo4ZODMr3ISScQBfIu9MAL+wbzDR1Y1STFFc6Z2yqvO
	pvXJbdVoMWatVXfOrQ9pfyDLeS/rw8E61fYAnV1zJTu52WsIvxT59TwOxfTYJeI2+KMc8ThKI4F
	s8Wg+el+iOBUvY7yqRxq41Bsq+hNdebw9ULRjTZKkOWP8GVFoIagIo7TIK/QCafJdavOomNWApJ
	1kwnoovTYfjAKceIEpwQKBtrmFxvVpoyUptVvo+VPSeP25ZXnjwOcWcZhe36kriYRzaJZp+xUhM
	wBNe3VDf85bCUUgmCLWOVE3Y+TKtaEfOtcYmXUexWvXTor9GzR08cxZquUsfXqPYjMmkeUnI6ko
	zTnCRkP7JLtuHcykVVbcOPZMBpz1kggrLBXTm0SmR9xkPtzTpYnYFLzfHdVGu+euJXFA4qQS70b
	nusqGbTFfyDrAAthMb5BWWvA615jf9X9NGyl/xgyj9diK+XqTjwB4915wN/b/JsLRM5ctVSJ1nf
	GlnlLx4izisXixoGwKtJIRMbxZEdLBuS3d54vjfJcj3VmLeshRaGdcUNf0skvYRfa/1fpARR6+C
	dC+PWX72v8KB7MFE=
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr839547685e9.14.1796256229789;
        Wed, 02 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm49508025e9.4.2026.12.02.16.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:03:49 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Liu Ying <victor.liu@nxp.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] drm/bridge: dw-hdmi: enable HDMI mode for non-HDMI/DVI downstream connectors
Date: Thu,  3 Dec 2026 01:03:40 +0100
Message-Id: <20261203000340.10415-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
References: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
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

When dw-hdmi is chained to an active protocol-converting downstream
bridge (such as HDMI-to-LVDS or HDMI-to-eDP, e.g. Rockchip RK628 or
Lontium LT9721), the terminal DRM connector represents the downstream
panel/interface rather than an HDMI/DVI sink. Its display_info therefore
never contains an HDMI VSDB, leaving connector->display_info.is_hdmi
false even though the link between dw-hdmi and the downstream bridge is
HDMI.

HDMI receivers such as Rockchip RK628 require HDMI TMDS framing
(preambles and guard bands) to lock symbol alignment and color depth,
and cannot lock to raw DVI mode.

Enable HDMI framing when the terminal connector is not an HDMI or DVI
connector, while keeping rgb_limited_range restricted to HDMI/DVI
connectors with hdmi->sink_is_hdmi so downstream panel/bridge pipelines
continue to receive full-range RGB (and HDMI TVs preserve limited-range
RGB across transient RXSENSE power cycles). External HDMI/DVI connectors
and passive redrivers in front of them continue to derive HDMI vs. DVI
mode from connector->display_info.is_hdmi.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 29 +++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index e24fd67264ce1..dc1fe449d98e8 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -2251,6 +2251,20 @@ static void hdmi_disable_overflow_interrupts(struct dw_hdmi *hdmi)
 		    HDMI_IH_MUTE_FC_STAT2);
 }
 
+static bool dw_hdmi_connector_is_hdmi_or_dvi(const struct drm_connector *connector)
+{
+	switch (connector->connector_type) {
+	case DRM_MODE_CONNECTOR_HDMIA:
+	case DRM_MODE_CONNECTOR_HDMIB:
+	case DRM_MODE_CONNECTOR_DVII:
+	case DRM_MODE_CONNECTOR_DVID:
+	case DRM_MODE_CONNECTOR_DVIA:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int dw_hdmi_setup(struct dw_hdmi *hdmi,
 			 const struct drm_connector *connector,
 			 const struct drm_display_mode *mode)
@@ -2291,7 +2305,9 @@ static int dw_hdmi_setup(struct dw_hdmi *hdmi,
 	if (hdmi->hdmi_data.enc_out_bus_format == MEDIA_BUS_FMT_FIXED)
 		hdmi->hdmi_data.enc_out_bus_format = MEDIA_BUS_FMT_RGB888_1X24;
 
-	hdmi->hdmi_data.rgb_limited_range = hdmi->sink_is_hdmi &&
+	hdmi->hdmi_data.rgb_limited_range =
+		dw_hdmi_connector_is_hdmi_or_dvi(connector) &&
+		hdmi->sink_is_hdmi &&
 		drm_default_rgb_quant_range(mode) ==
 		HDMI_QUANTIZATION_RANGE_LIMITED;
 
@@ -2998,7 +3014,16 @@ static void dw_hdmi_bridge_atomic_enable(struct drm_bridge *bridge,
 	mutex_lock(&hdmi->mutex);
 	hdmi->disabled = false;
 	hdmi->curr_conn = connector;
-	hdmi->sink_is_hdmi = connector->display_info.is_hdmi;
+	/*
+	 * When the pipeline terminates in a non-HDMI/DVI connector (e.g. LVDS,
+	 * eDP, DisplayPort, or DSI behind a protocol-converting bridge), the
+	 * terminal connector has no HDMI VSDB in display_info, yet the
+	 * intermediate link out of dw-hdmi to the downstream bridge is HDMI.
+	 */
+	if (dw_hdmi_connector_is_hdmi_or_dvi(connector))
+		hdmi->sink_is_hdmi = connector->display_info.is_hdmi;
+	else
+		hdmi->sink_is_hdmi = true;
 	hdmi->sink_has_audio = connector->display_info.has_audio;
 	dw_hdmi_update_power(hdmi);
 	dw_hdmi_update_phy_mask(hdmi);
-- 
2.25.1

