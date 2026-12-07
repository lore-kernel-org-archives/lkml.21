Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659911;
	b=mwkpnb60k22CRWW8k4DGj+nMYhySUxxTf5kYblf1sS4XGaF/B00cJzQqzMdDGi2L7ni+
	 2tCVGQO7/Yn2w+4C0RSsutq1Pk61UIPO7N9WJJDqpqqvMQhA/XBlkt4qmvfKNmM7H8UXQ
	 Z3XLyVTC6GOKZRwAgEMffxd4RT4+18TsBcfKBZ50DfGpRcCoHwiJlEV5+KA03o0rNB5ep
	 FILUusbhH0z+bnkQ1mGVEj+UTvwF/n9GxvvNj7smIcHnphKsPw7HwCR7uGem0B2vmYw79
	 smnIvaC70KTXs07OZmZ87FVAX83Wi5235Xc5nTD+xGA9wG/ak99DF+v0JH5Pi1lYxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
	b=u+563urn9LX5LlD5NDyxUDdzpdh2rCIY9fYkSuD6ZJsAya20LW4pRWEeQpQX4Pjb5sl4
	 Qk8dGpkBGuku5W02G/FxmIhHsS0DTjN/WizMmOX0i92P+qnPMjWe2j/jZcwi4q2NDVVCr
	 B/t9hd7va2RScj3LIKOskOdPPLYdUg0nGC0hYRFaMudYuz6qNA5Fkc7RAOJV6raLjjVeZ
	 9bwCFjb1iONwm1y+m26yVBufVQmPUjSQjCWcTkPbZplvompvfCvp4IoeWXWckxpGtF33Q
	 iKV1+k9Go73hF3Q/uBNLH/kTMSQ+OkqB0E41Sx6N6dWs0ztZi71yXK75L9UGUsPInKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="fRNd/uJh";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E03606E485
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E03606E485
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fRNd/uJh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2081273f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659909; x=1797264709; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
        b=fRNd/uJhGv2fB/hKayyaPIjTgSZ2v4zC4yq4ms2kPLY0QsbpSGeDvFeQD16gcH2oWZ
         WlEwHwmRKOVK40fv/SwL1uuUpCIP5JJgQ/ME0tBNbN8uH8wj1+nnZyWmcCX7gYeyOK6s
         a3R98LUUdPm0onnX1drAA0raXzMUxNKuFOqNKAkM54gXYpXG+tYG+DqpQrFBXPIGxpqz
         lhsi04uWse12jYxbbwgJ3/P592gir7uv0avo/6GJDtlY208PEF3GQEPjvyP3n4kdU8w4
         X9Tq2+JTXj42FLBI6YtkwxLwp1LvSf26CacQQhD9hwcy2tX1kYGN9SytbYz4PJkCBSHd
         kr2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659909; x=1797264709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
        b=KjamYPRuL3DxHL1yt5Yq4iGRmBhKY3xujjBlUireA56N3B1xnlMNbv6f4YdvULDbwF
         xhSf8ixWXeyPCrFAXyUILwrRuFgWd/ZaN5abHFi7/NDFtVn0ODcODmC1R5qXTZDgg3bu
         3yTvefl8sjyC2GjAl0wLGbUeVcdBx6xbPxLxB8N48ssTrY+VOkENoxCnUXVSLKPUbO+4
         d7TT9lfgXp8nx+6NMc4a+6Xpu2CzEMepSZ7w6BREAvfbPUIWnEDAZ+u1VGP4cj4KRbVY
         a0vBbnp28jRCI6YXAe0J9um5vWro/UY0cGUoQr8p0X73AIQBchCt51NDrWN6fDIR5mvL
         d8Bw==
X-Forwarded-Encrypted: i=1; AL+hErEUajp0V1fNlsD1TBCgw0Cz0CuICqiNn77ckFaqpREPZIPUAD2m4btWqy6BXRSryO505mW3QF8JvL/boOk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GH/92/Pap6gPtz1iSK1udr+nTFU2MdSRizuKT1rq8FqCkhp82
	547xMDXSszByI0yOh2/brtDpoheY/Ys6bUF3E26aubbFuLiluvaQ8PNCCuQrUevH/ZI=
X-Gm-Gg: AZFdTZfnbVpr08VRYSVtz66hcqVMjDwwawOx+Jxmb1cHjA0S9bs79iOQvVMMm1uBt1w
	8EzuZtpIjFg1Nxv5+Hwjaak+G6BRmBDEnWigmO5AUNeMHnngBhloH/N+V1BMECEKjNwdoT7uFdD
	ef55SsZiJcrj/aZJADcL/WbINX1y5WDN3RiuJTgrPRtojNeL18OUyoVrxNJHGzeXZFhVMaIhRzm
	Xt1Alwbw3vIuSo4A+tP1/63c/3Bqw70qWvlD3nH1PcU2JL04ecgc3Mf6v7cHTOEgLOwG9p1SjaG
	WCKbkJ6+f4zlZ+ksaniqbNx55ZtZiyXuHg9rWTQOjaWQ9fzblkBm5dN8F2sQv+C1tHLSnOyZVCN
	7kPEV+HF6YX9FIHDlIFlYlKNtbu7NXyJBiqeld0h49MX3768XaD7jl5CLJZrv8r9EG68M1j3BKH
	m0bwzz5+4tZtbVuvzYyyEMZyg+n9RRSpEuow8iQdOjzVclZ0afG632QQHEKt5hqJQ6CBSMFIjyF
	8nvqzxxzaa1eKaGthijbwTKgL8+iFTH3iGidCG22nqPq94/KxB+KGccfX24im6Pk6kbnxqMciA0
	+rW+QA3aFZ2ndqiMW8Lk2RJmUGKS6c9g1IKrcuhimghaD1rapfA=
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr228153665e9.16.1796659909535;
        Mon, 07 Dec 2026 08:11:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:49 +0100
Subject: [PATCH v5 05/11] drm/meson: handle primary plane zpos allocation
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
Message-Id: <20261207-meson-g12a-osd2-v5-5-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=gND3t8pfaHVfpUuWaJgIkCLNv/60/yjZBR1qvIynMH4=;
 b=vCnZFCUUH5Ka0ax3qKn+c9O6jVnGI82mYg1jQCus91fns0eAivaHpz5g63eJMn8ys1NIe1EQ+
 PGjn1A5a35yDKywJbu4vy94OwKCb9BzhBqi7IMyuRfzgzLCQXtvOzWC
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
index f4bb94927409..224b8936135a 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -590,7 +590,11 @@ int meson_plane_create(struct meson_drm *priv)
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

