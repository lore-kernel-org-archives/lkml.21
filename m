Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688672;
	b=qdgA1cGZrRjkQKZtPbOT2tnhvPC3pzRA35uAJXaDkZnLP2tO80RkcRLv1K1qbCDp3f5I
	 Su0+CFpBCLjlT8DkRc4A8ms1gmAAdrnh7ttZWABtZZIXUvN7L7wlJ3PXSW5SxKEuGJVmr
	 xjLIShvpOYNKpKrkmv6oV2BoiWC1/cfb4gLlwj35KvXHSq6o4cO6VldbGEe4yEbTE/hGx
	 g46nUemnl3d0iZq12Y6rUewXsqSd1UE1r+9CTKAh+NLo12oaUKZQkG5LQGd/DYCuLTY6r
	 jY4cMeAvlkFwobIlEZYziPdokcpa974Hf9SM5XM+VeUDWG+IHQvdgxQflRgxao6h5Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FfPgydQE4+XgBwDb4PGlPNw47egRHpQbE2AJ8X4jrH8=;
	b=oBMlcTwXl76s74jCk+CQk1Z7vRaptMLDCxRMXWIUezCLcLRfX3d3rW2+kaUIEzyHeKBZ
	 p1+zyuOAUkUj1ATXSm54uEAhBcfbkD9uTdzyGeSgGiNQwlbS5FpJEYuUIZ4WaHvhnWZdP
	 O1C3zNI0VjNLvLn+4YBA2ab7zeRj+Izp/jbiA8WAMZLjscPiZ8Qo0vJt/8AaVfmWj3qHV
	 unkavEUiELQre8n9j+ZhLhxTtAOlQa/fLAD3Amr6QkGBz0F/R+bKFLzA1H7ve0lF82mKs
	 xEmdkAe9GYW0AawPBadJy/0s+rpCBcZcdNE3wBUgl0tlERnRoY5dfZZtt4pdnRw46gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnoIDkGe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D3A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnoIDkGe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so39087695e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688670; x=1797293470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfPgydQE4+XgBwDb4PGlPNw47egRHpQbE2AJ8X4jrH8=;
        b=nnoIDkGeuxBRx8Vf+4pDfVGQwCuP3KJHAV6R4eC3ztd3ccu6HCbgLw/O5D89xxNpWW
         IoaBr33DJQuam4B9k/7/9FFgZI7v1KFOosmQ/1lMIpRpCo4ZxQI5rKIJMGOQP7w9nOmB
         Yf8WOZM/GOI4zVFRc1z08AWsGF/20guWl9kO7v7pe5uWIHCXhSFTq7VMy5gqO8sM7Ays
         jXm8iAxsOPiLeDpRprcdkelwv/1rLXs6uS/hOnylKKtM/agdpd+v4485a6hSocP2dcBL
         JFmOOWQaaophwj9+2pnaMQdTPOPa0QRZyJE6KTarvrI6U26m+JD43TlAkaP7B1KgVJJ/
         BqPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688670; x=1797293470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FfPgydQE4+XgBwDb4PGlPNw47egRHpQbE2AJ8X4jrH8=;
        b=Qt9QSUubkdKr4AVkLW7fKPFg91GvRPckSUo6rDS/xfkVgmA9CuMW+vDllErpQgYrGW
         H4A/cy9VvuOZJBNBc1IW3QvmfPxnHEyzEdgske+iBIofMAjsN98SlfPCW5BgfTLyKhzb
         ajBNdyuxZWe1swOJ5wumWqvjLzSF6lxlqlbxQxQdPpFMDOnb5y+hGfHjAx4xDIZeIy6l
         lM8stn5izhGGjoGATONAi3n3wr2bXRsCxYDaQsF8dGK+oMPeOtYkP9SlohL2dr35Z/vt
         MqmxdG0fqZoxe324b16XKoZhYI2V9u1ZI4qRMRAVRpmXckj7cBruY2wSfIuzYDQKGrqL
         jvuw==
X-Forwarded-Encrypted: i=1; AL+hErEjOfe/nuEwftR0UUopTwBUCo5g4sIDc4mfGLRsFKve/KzFl5oBrw1PGrKndOLAh0Bhvux065FRksOwb+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JDXuJzCVXTVT0X5/iFGV+Qn3mSWsrlm9Pz/SBe8BxwgFeT/oH
	hd73TIPVHBdlWT/E5TH93nzh065dc9HeQY7DaNb39/Xcs+ECNnS4Vat5
X-Gm-Gg: AZFdTZcnwexWczG9B+GsSoshNzSkGEEK+CjR+E4yWIonz9TDE5nSqnQrRcHWbytCKHA
	r4txcDH+zsolxlleIgaKi0wEfKUD49EUkiwj+RQjd1mWLCCiJvrEiUYOVo09ayuDFwGP/oJo4jf
	x9YEA8Q+N40mWtKTzyTT9w2H69DfBWGmckStIkTdyZNWHa+4d1dj5N0dNVP3FjaDTIiruXn/e6q
	/4OuPA20gJmoESI/GklQaWTxTvgT3Qf1FiHxiWFXki6WChzvhd3XXqHElnBZ+yGi/4XesiLTAjh
	HRTXfHEM5mrxmS6eZK5fvsZ4Z08K5GkB4iOaEes7Ure6bGBqHyQxKxFIjg7qFo3CJvUATtZdHAZ
	DpfrBFDMlMPI7q/cWb14ygvzIURmovhNFAFV3yVbwt+slQvBjxVmzsVxdlm+ef2zq7DEMnfIkEr
	zmEeHO5FV3ILK85d5uktNhJE51fn1Rdjb198VqtBikMjaC4aMZzk+ejKNjr+pBC1Q4yOA76RYwu
	YyhI/z5yFWRWEqvsgRAHQoZGSefBklAWMvTtCS8AphG8PkCqiBzlqcw0zAJcXFJTn7HxUcFnFjb
	28OgbA6eVN+RMeUu0fwKEbrXF0bCWvadKA9wlLcxLG76OX7SaXslxL4Dlig=
X-Received: by 2002:a05:600c:1384:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bbeb8eed24mr258104305e9.30.1796688670074;
        Mon, 07 Dec 2026 16:11:10 -0800 (PST)
Received: from gandalf.magpie-herring.ts.net ([87.74.73.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf478bsm24686515e9.11.2026.12.07.16.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:11:09 -0800 (PST)
From: Zak Brighton Knight <zakbrightonknight@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Zak Brighton Knight <zakbrightonknight@gmail.com>
Subject: [PATCH v2] drm/i915/backlight: Keep ACPI backlight requests while the panel is off
Date: Tue,  8 Dec 2026 00:10:32 +0000
Message-ID: <20261208001032.2762766-1-zakbrightonknight@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261103140235.1032320-1-zakbrightonknight@gmail.com>
References: <20261103140235.1032320-1-zakbrightonknight@gmail.com>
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

intel_backlight_set_acpi() drops brightness requests from the ACPI
video driver when the connector has no crtc. Mutter detaches the
connector from its crtc when it turns the screen off, so a request
made then is lost. The ACPI video driver still reports the new level,
but the panel comes back on at the old one.

GNOME's login screen dims the screen and turns it off. On the next key
press it restores the brightness before the screen is back on. A
ThinkPad T520 came back dim this way.

Keep the level as intel_panel_set_backlight() does, so it is applied
at the next backlight enable. Skip only the hardware write when there
is no crtc. Some platforms need the crtc for that write. That is why
commit 260d8f98ef9d ("drm/i915: Remove most INVALID_PIPE checks from
the backlight code") kept the check for the driver init race.

Fixes: 752aa88a1e78 ("drm/i915: make backlight functions take a connector")
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
---
v2:
- Shorter commit message. No code change.
- The AI note moved below the cut.

v1: https://lore.kernel.org/all/20261103140235.1032320-1-zakbrightonknight@gmail.com/

Intel CI didn't run on v1 because my address isn't on its allowlist.
Could someone trigger it for this version please?

Tested on the T520 with v7.4-rc1 plus this patch and lockdep on. A level
set while the screen is off is now kept, also across a suspend. v1 has
the details, including one corner case that changes.

I couldn't test the case the check was kept for. That is a BIOS request
during driver init, before the modeset readout has set the crtc. The
driver used to ignore such a request. Now it saves the level and applies
it at the next backlight enable.

An AI coding assistant (Claude by Anthropic) helped find the cause and
draft this patch.

 drivers/gpu/drm/i915/display/intel_backlight.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_backlight.c b/drivers/gpu/drm/i915/display/intel_backlight.c
index b128896cb1c2..2310a9258b1b 100644
--- a/drivers/gpu/drm/i915/display/intel_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_backlight.c
@@ -310,13 +310,7 @@ void intel_backlight_set_acpi(const struct drm_connector_state *conn_state,
 	struct intel_panel *panel = &connector->panel;
 	u32 hw_level;
 
-	/*
-	 * Lack of crtc may occur during driver init because
-	 * connection_mutex isn't held across the entire backlight
-	 * setup + modeset readout, and the BIOS can issue the
-	 * requests at any time.
-	 */
-	if (!panel->backlight.present || !conn_state->crtc)
+	if (!panel->backlight.present)
 		return;
 
 	mutex_lock(&display->backlight.lock);
@@ -332,7 +326,15 @@ void intel_backlight_set_acpi(const struct drm_connector_state *conn_state,
 					 panel->backlight.level,
 					 panel->backlight.device->props.max_brightness);
 
-	if (panel->backlight.enabled)
+	/*
+	 * Lack of crtc may occur during driver init because
+	 * connection_mutex isn't held across the entire backlight
+	 * setup + modeset readout, and the BIOS can issue the
+	 * requests at any time. There's no crtc either while
+	 * userspace has the panel turned off. Keep the level
+	 * anyway, it's applied when the backlight is next enabled.
+	 */
+	if (panel->backlight.enabled && conn_state->crtc)
 		intel_panel_actually_set_backlight(conn_state, hw_level);
 
 	mutex_unlock(&display->backlight.lock);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

