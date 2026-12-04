Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371867;
	b=KjXH3MMa73Y4jeV8JnX109upFlq+zcbXxX3Zo0vn1+Vsm+Rr79BUgqx8GFwxburkTmQY
	 cMgoWHlSCYjtexS7UCAfcWY+WPnVds4tBNMiGPlGd+OJgS9Q90Yw0PtJO4d1SiFZIZIp4
	 1WcWHe4Yl+nhZ01ykQ/m+RmVjreQ/cnWqTYZ29WxWrsKdxspzR71IEfzvqhNvkwVxXHIQ
	 EPkRYnGVaFWemWUjhrHkNOr2lxmfEtJ+rH8WUkSTNA/gZUrMt2JhH650ji/MoY6Rom43K
	 UhmGCAN4DIGSLL+HM7QoV1Rb7I33atIMz7rPDS/v3CCVNHPZ0ExWI9jDYe3eOH80qxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
	b=PoyK+zCmDhe0nQUyUBp2raefBLxr6fHNbUUKvKp9DybQOdpovkipu0Cz3qNpBcpA/E0+
	 NBgcg3/nOCNIL7Rfvq9HKngHBMjSa/RYyfTua212NHCQxaSyA93niYAMx1hIrq4zSUAD1
	 umD+DSWwmC+jfc7dquYqti+GBX32WkRfn2Nx2IYmqlqkK4vl94p152/DM/AH2OBirlxTo
	 pck6HfY2E3iiK33dreIKsx67mG5L5GQ04eXtqvaKOEuSVna0p42Y9iRAJOChg09FxXHnz
	 d3crATlv8TcPf0HEDJnS9qV5ZoTT8vYDvxo0QSImzk3W7z8/ebxvl26RFt0uJ2nzyNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CdAE9XMt;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA55606A697
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA55606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CdAE9XMt
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so722082a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371866; x=1796976666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
        b=CdAE9XMtm7gpvDLgKzhFQiyWqJGNd4zgfKIe4sOn2PJm5WsIp6wcfqWSAb2NrJIIoL
         JRWQfKyT/ZEeOtkHeZKCeXk16HMRlnrZ7pfXCIWY+ZV5ps482SWpHoPQmeDwuH8bXCII
         G2JKAegDREsmANzoRRj+4xSrTwtSamkaWzPn6oS5CaL/T5m/jMRUFQcIInnBYYaWCkxm
         nwprV3BZ6Uak1GRb0qR8Uk7myyPu8ef3PbPZHHz88MYt4JiDd2PLZWCJr+Eon8mGrB8O
         /IYkqZ6TuMh9df/xSUvIRz6+qr6jr8ehzzlsUkbnu7OHiSF+t5nywUnBBoofnrzCvHXw
         C3Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371866; x=1796976666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
        b=EHwPhfYdHMGBlzNS2hPtsvKYCryEkAwJ4pRuzY5OWXOzpaLQKdf8UIwStCN6FZ8D5N
         DCDM/hikufzFrBGfZcpFtHEGgI0SP+D0/93Cf4SzmRdDlGxM8xuoIi3pGi7rzI9ID0/D
         2u0Uv1hJcW20wCrHhhdkHqsy8NO6CKg0wwy4B0903Gymu8IHCPDDjXJqz5LF3xZcOZfG
         WVwubxFnezWOuP3nB+zCBUH79V2nrc530GVKrdgkyUP9wvgVEt338Zd4AFcwCv5KH7OG
         00qTBmQsBlwbh9CQ7ki946syW7BBvX+cBq5dhoOf7wdqgYXX4bcvpDfuch4HmcfYY2GZ
         oB1A==
X-Forwarded-Encrypted: i=1; AL+hErHQ+8UeUj1GZ7v5f4FFExpcZMdSEApP7013XJBfo6cUF10TepGsC4fIc58uC7rNGdgvMJqQ4fnwj6+drX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5c1Vr0pKyLoHoggtsPLGDwSNlNEybmNuBvabqpDlORw/PzuWE
	FnoDe+txihWReHIMFUcyHBRbO8SSbfZ9SFd9DnfdLm0AWDqjbUMI5BAlLgwVn7GwWY4=
X-Gm-Gg: AZFdTZe5gmMfJKjXK6k9fOZnlOlmL11luhsVxqWiyLbhZp4NSVXBJfL9m+flLS7oXf7
	0fRgrz6jW30n93YQ1nEgveyV2EXLksTbQiJtFIdBxzVu+GXliFjTJYL8z6nRmyXHX6ndpVA6oNY
	q+qBD6BYgZKpuIJdyhPyZ0wh4dYwPjHU7oP03qgJq9am2TXKYUPMyLzpqoJVhzfmaCWDrQcih4j
	FeP8eXaz+IabHb1GlcWyaZC5YjgqszvIc/L7aVHUExsdTUKTQzuQi7owMCbtSg+BLZqphnksa5r
	oc9uWXMXo9EwXawndkVwSBidqpDAtL6ZUs5zbX31kADiWDolT0UTTGo0/Z0Kc7HiB+E2N4jw+fS
	B7mcR3CxQ6QcGUlmT+N5KPiWpP5nWG01OTR+6477v3/kh+KKF5esF5dX7CaGPxuYy/vQFQa/gq0
	pyx3O61lc9YoxBYoFxKWdUpjABF63+6UYd7M4JObR9ZnOg5XxiSTO/ezLLcSFkKaHd/BAl/fwfT
	SKgZ/1TkEJhSSpjpRlYiE4giXehMCHZ8Qn0j2RWl0xsArz9qiqheNKF5IEVQZMJZk+mRJgQ83uo
	c8vv9PEXm7kMFuYI8OUswA/MjzodjOUZjOUs7swis3uLSZx7fcM=
X-Received: by 2002:a05:6402:eaa:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6bcc164155fmr732145a12.16.1796371865661;
        Fri, 04 Dec 2026 00:11:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:05 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:06 +0100
Subject: [PATCH v4 5/9] drm/meson: handle primary plane zpos allocation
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
Message-Id: <20261204-meson-g12a-osd2-v4-5-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=21NZInHuXqWsn/Rvw0qxha9Q2FarZ7bKoTIV30vMhHg=;
 b=1Dj2uQeg0DyXJJelppJpzAHyWd7ZTY8tK5aeVGJ8a4GSGpc7K7Whpk5lgcilZ947DvH2gjpdD
 vzI7tkjL5pYDBFvq4vJEhlDXpzom/h4dsm20sxUCTg/JRI/UnRklfzZ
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
index 06b326bfd007..466be9b2d169 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -588,7 +588,11 @@ int meson_plane_create(struct meson_drm *priv)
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

