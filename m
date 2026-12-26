Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272298;
	b=g0zARj9wAHaTk2CSLkNSJidYl3wUwctpBPx9CZptUIYof0+i53DzzQfxWUKZFlkqBVz7
	 ylICoY2pM0OmREByhFhvW5x6TindhWGaZWUcUkeJOeTt+O7c6+d3RBe+Bk/1H0qAKQNib
	 dIOkr48zyYa8iLIsjWdrS16h8ep6VhZjX8hqsMJwGgpV8TjlhW7ynzcg2cj7xz1j6RvpH
	 UdqcpQ+ynIDhgaEaSeQ7LmzncvlAHbuD+UnzP/p3vbEC65TwZc41BnuiPy1mvfUdE9YrE
	 i5wHgPuC2Xs+6296MN7xo+aQwJ6pQaC0Injay443/kBjwtkB+2UWyr9T8UH+4/eURMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
	b=NzDxSHlSPaJE+50SOXOG5t1BPgBxugYXLb1caU80mIiiO3UPRFGiPBZvQyjacbMsxWUq
	 HB56a6Iqd0rmOmbQNjiMRMVW99xjRj3n2x8MlWvYToEuGmmXrHn77sieZMP23xL6xUbIy
	 mOueru5pcf5PBM/2Ft0WHkGa911PmBp+N9v0CPtu3F6qdUtDk/Evf/1bIHoiztjJDeB4+
	 i/uDPTvIG3aXMhDIFWI/YqYGVyeCrLjEXNJS1510zF/r6v7mwnpn1ovJBw2nkZiTcK3jU
	 fepHypX7r8d/TFAZJr7SwtiQAyefP7Ezyybq922idQzITKXjwdWjpv9OaOzGtcNbVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUcIaatI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59359606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59359606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUcIaatI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso36640805e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272296; x=1798877096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=FUcIaatIg325MdVnZIvTql/AXQ0H0/iVI6qmWDr8AJIb7KUqUVdu+ikcCBf1LxUU4D
         w/mY3/5ZkVoa8/guFA7aQlWcuUSwUJVS58Ew5ld/Ea0R6LvLk8AnsIS5Nr+5VTFB3yGO
         bs9JRN5TFDG1HhokHuWQazIyk+hN2JLw4iar6Zd5VSf9kztGJe3K2E6OV9294ndF68Pp
         qWMGYS9OoPi9vJrSvLT75oBCTvekeEpRlN84Q5VEVtV2+L9XGn5ufqG5txVlVdF0/BZ3
         oiOCT40sVxM1tXcwpYAacrq7rjyO/obPhhymw2LtweR0gyGPxQiP+E+rLGj36ydXQvJV
         6Rxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272296; x=1798877096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=Y2AuiqKLf0GlPDOfYdJmpUTgvcwv4DVttoYRY45rzL0vRZa0MfPMpFUupf3KrBq31E
         WKB+IMZ+Qm7l2/iBFAJ6fExYWjLWerQdByjb8msJn40rKS1j2kOv63zcEknnEOirwncp
         OdrrTUHJBUmDba4aXylRyKaHwGeta7zWKBo7tWcEeuqtJO43QgcFqfnIyFHeW/Jn1Ja8
         VCQN+45FNl141ckWKBtKHXjs7q44qt8UFlw5m5TRSQ1tH2mUpb6UUcyhG2cSqKWRmZLV
         ywLEze3q1iYNp4vprF1MHNrLzyCJsoitfJ66FtbIU/TdOG5y0CKcx1mcylH9NXjt6mYY
         O0SQ==
X-Forwarded-Encrypted: i=1; AL+hErFL+rtSmKlX8yex3/v65tG0/Nw/+BAM15EAQbDYd2OiS2ms62kVNEcPwcSDpWXWwHkRDKSsuzA7tOqGEFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+wNcXwryBnSrStjUF8cyeKG1HiOKBYIDFvvyEOhRU6hsGGasQ
	t0venmGiYrDkOXgHNf/3+a1dhcY6AP41IYSUJaeVgvrKxnIqlCBDDi4=
X-Gm-Gg: AZFdTZdSYEHi9jYjU5vbrUNx9vbGCZVWQCmTBJNQYcVJW/KCdaI6Psdk0YRFwMgOzTA
	/rz62ar7ITM/QeAiIZpKBwS0cNFAwMnEjp1buppqoJKm1XHFEd1ViUIHjVgjpTi0Hp6/lN52WCH
	CyA6E2GBDJonD3vwsfsrL5fXPy3UZPJALYYsmS9VbZ7pks7fd3l0vWJLCgg1F/7a1vBXwZRZOwJ
	DWALsvHhAt13BGDDNaGd/rLoXkSiEcHF0s75g93O7T200BALGl3Y7hzB8Worrne2mnzush7EVqk
	WaAm6zap4t5GTx3fNHMpgJ5rbfTY9MOZfplowDgTUWNiMw3qIOnmXy9Pryr5LjsCqLA3lKwmloa
	sEAml43XleEV3NOntf8VMBr+jTXHm9YlpcV00GSvo46XEanD/6BHnMQhJfHf4W+9D0H+CQ8/U7z
	kLlMHr1kYQJnx6VuuLvFDifyeOi8JXAlA+SHuxDagjQ6j37sQz1vKJ8vDe2i8NPfD1JBnbNiEgA
	uAU4VGepXgLxOumtNmn9hPQ1cpH52IDPoNzF4qAHQW4a2y98bITcE5/5zVkcY2nKvm0MqETbAu9
	ynDoNpdl8WlVd3/oFooOAz4PW8IRw1B7bqt59QlQsuHmGPLSI2ge/PIOZ76gh6hoHp84P0Hcdqr
	DskLfxe3/020aDcG5ndqnAf5eth/3WQ==
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr230080135e9.1.1798272296392;
        Sat, 26 Dec 2026 00:04:56 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm537674155e9.3.2026.12.26.00.04.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:55 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1 FRL mode validation
Date: Sat, 26 Dec 2026 09:04:43 +0100
Message-ID: <20261226080445.59967-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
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

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
> +					      &conn_state->hdmi.frl_rate_per_lane,
> +					      &conn_state->hdmi.frl_lanes);

These two can change while the mode, the bpc and the format stay the
same, for example when a new EDID moves a mode from TMDS to FRL.
drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
is no modeset and the link keeps its old setup. sashiko reported this as
well [1][2].

I carry this on top of your branch. Feel free to fold it in:

@@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
 	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
 	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
-	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
+	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
+	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
+	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {

This comes from reading the code. I run with the change, but I haven't
tested that EDID switch by itself.

I worked on this with the help of an LLM (Claude).

[1] https://lore.kernel.org/all/sashiko-outbox-286157@kernel.org/
[2] https://lore.kernel.org/all/sashiko-outbox-286165@kernel.org/

Regards,
Francesco
