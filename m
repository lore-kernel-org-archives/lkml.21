Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327919;
	b=1TbAICdXUs5F5REJwneexim6tm40ZbAvq/sGUZ4QVKcB+Q50htUf4bRHngWfRGQ7A4Da
	 XYsq0npsPmI65VZ3R3aclDH/uAfIuyg32JvYGPeAH08jV0JS6XF8bO9V3omHmxuJWNvqZ
	 E+CnPJ+iRSH+afE2kjzl/HPoMAfzcJnIuVwnFyZ2k3BM5j80iK2lt4ESGYembgGNeXIjB
	 ChHh0nfOOZkmK2yL241qXawlsceFX3Yxv4RHlQNiU5irfMQ33KI9U1rY4/VXM4q/SfV5x
	 4nAQz6iP6kPC1emcZn7oycPsa62N20gXW1vtdex1Q3AWJMPk0elTIdABXfFBej6h6Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
	b=rY7x3VaCP325eyoloeH9qg4MOVhuw6qXwAEX6a1WzT8XFWT5PR7QbUf1kh5FD3NGrR2M
	 ufUmr6twR6bVSe52mw/W3Qo607U1G4nYm96zmo1KTcaPxN4fuv1tq5mTSxDwEVxAa67RK
	 HwlGs/GehiUaZYXL/7OAWR+H9PVo/skQnED24deh0/YJqZL/rlHFWFA5zaYwWVrYuFAMX
	 MHTp0bGdpy9jbC3xZbXcVq6PPBpEGFL8n1s5UsBsfUPXRH/fpio6JG+WdhUkdzK+5RL1j
	 GKXix3X2fLZ7CRc6Ua9c69nn5Is64RLLlHTKjYxrjWp/s9markQSM3qvTtq4E5BqB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p176wsd9;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF9D606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF9D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p176wsd9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1814f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327917; x=1796932717; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
        b=p176wsd9BxCADpYEEGRGksDgMkAPxB7HRbzm/DlgVBloHXGPbLh4a5E/7NVtcj4voM
         QbPEFUzXS+UwY7/JZEFDR6JOszKA8//ReaeFbd+OGuxHTXmvCP+II02Bwz2kdSfW07M6
         tq6nSoFZJWGvZepvmrufPR01Wn8loXBZbLzA0LHc0PVv6beduojqhk0lBMAKjX2loSQI
         tP2Hl7sgiyY9GEMWbEi9TI9p50ibLnLTALaFJZ2Q78B08fcuMZ8imDmB2F+twmcD3DAo
         clOzqR7CyJ6De1DQFHpfYtHh49kt9ccvVySJ/+wybN9RysY/JxbJDigBO38qkIxFQxRL
         IWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327917; x=1796932717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
        b=FXWXQr+XNELjCR0f1K1Vr76ALe2BCOZP3gq/NJLxmSdpIIBM3wHf9HYtOzmw7HJc6T
         uoY1bQNEsxCblC3cYppXUT6V5vn+v90TOyoMTUKa4LfZb5S/zhiNQjXUq+6z1wd8hBRT
         uZ+AnRRYTUsispicPUOuXiR9qvNeOEtVCWnMK1twB/XGMQCqO7M5OMNJrT5yWJvJspoj
         2OqHk/UAmiPrR53Gaz7GMVbcdIU2F6hrSn3d/21o85s+9aJukavLBivYFIu8MQ1VHtK5
         iL5+SRaKuPa9oRlTnxVW0pi2VblhwpekpGjv+TE6Dm1N7THbIgwQX4JdZzHrCfZ7VwPR
         AgWg==
X-Forwarded-Encrypted: i=1; AL+hErF3sduw11BaijM6KDYUzA/6sX75SY0tRdNx4xH56BafsCeDVzJa4kDnBAVEH1UQdLX3+YMTLvRClxbB/HQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g3lfqWJOBq4Fxt3nfMo7gjS/hniv6dNINQlBl/C/OhMubaNep
	6aG1MoMwB0HBVznv2Ojkeq6U600j8oyqZ03a1JHTFZV9KSNvTuq+j8FFKp6I/e1s55E=
X-Gm-Gg: AZFdTZelxx1JUiOBovZlQQhZzK5Td/zIBcE7rTui4HI19wBD22LcbOjjK7stXtr6vTB
	x06JvapLT2dTzKDWAj2L0Eyyub8b7kzKGMNA/hh/GPvGEV03bc/f5XGX1bGCaRUffkjxAL5h28H
	WJVSE3me2SNBG3yg/g3GaxTobrLH0K3ZdVLTH29B7uEdxC0/+DuX5PWjDCOVy1Ad2dhv8OON6Bd
	89RroIEPTLitx7+35JwUZZm7ZS8mfibKREsHQKY/lvqmEe3t9yb80Fg0oTrwyGqxjapPl4Qwaqz
	vAYPaP7Rb6MBhNzTF1H7JTTRqI0r4qTJwSP3LrF7KBAm/3ooNFN77OWCigSt0LbevtMkqZY6IjX
	crd2ckk0qP23KjlOajGccA1VmBVhziYyKwTq516aaiemohpghRIHGL1Fj0LdrHOlJOKh1AHkWAg
	VaDhWW9GdDMhG9xk02XgtR1jWElwu7bSq+P34AHnXnh50wr+CfOWR6fiUxU5DO9QaEbHvn8m5y6
	FW4NjX5NElJw8BQrctlmDReN6Sakp/brS8NqMnnYhSs5ww5xroCEcJIcry4ekqJ+tDSLXc/y42r
	1KMDWgx6x167P5RlcQ7c1wFcdtaCrU6vp1Yq8Gvt4lHQuMkpkzY=
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr835833205e9.31.1796327917040;
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:36 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:53 +0100
Subject: [PATCH v3 5/9] drm/meson: handle primary plane zpos allocation
 failure
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-5-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JAb33H75b6b+z2zFEbe1VqdbVRYbU+PBnxiKF8aXqcE=;
 b=k+fVRvg0Wcqr+v4SYgsiOsWJeQshJ9l/QYmp1Tlm2HJ14zBjoLQ+w3uhLWZ0qjg/aVW6vUzlx
 I/zIP0WoN3kDQYvB57hJ5EbhWfho9MLiCV384wCXYtRoa/aTXaNYW3v
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 1698aaecee88..f52eefdd19cc 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -571,7 +571,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)

-- 
2.34.1

