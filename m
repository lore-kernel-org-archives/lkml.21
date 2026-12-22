Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970000;
	b=xT8UbjFgVZ39MUWoXsJP9dRkpIbuSdw+U6KuZdkNcdU6f9UrkenR20JA5I6WrTJhkk4U
	 7Lct0jOtOOELzMjtpF1LTZiSderubzbrB+VcyXEzrguqH77+GCL9s5wM+aSd7Eij3k7WG
	 zS0ZDJ6vO7taIWVQcMbAWco0Vay5P4n+6SRctTrVXPWe84xZK5u5sU+/Pp6Vxi6wmWs7B
	 k9Ck1n7128SOhPb6asQvq/+z+S+1x+aYVB4FsSSLxcpvk8BWTrKiGtgfC+klB4+g6Ew95
	 W6sic7jmmsD+3focCeHAtEsm13kF/KIrsL2i2Nh71TmKw5TZr7oc7zTaOGlEKzVXmjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
	b=lZK6JtdVZexT08/e18IG4ESJ7G4GXYrsJ8Ui39f25yHMxK74BBpwA66xzz0mP0YBwSTE
	 ExLMaSB/zV+5/Ncs8rsKJI2aZFZKVnmcTwhhTEsq3k/XGznMpTcaAsyK/2GiLnHxSNRrj
	 83USaO6K31ZmUJrBBq3lIPVa0kUtgj6MaRsL846IBqwakRQCC4BB+0ejC5BYNxG0z4Sb8
	 W4PQRVMtXW/ENfw47xL+dwEZmze4063PHB7HagMPOqvOpPww/BQCfkXjYmC64it4VHJUE
	 4yeNbmyn58XNMZrjOsFRJLABN4ybI8apwzbv1/n4mh7rEE5OyYPJm5yhoiyb12mQh0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=o0AU+0K0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70359606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70359606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=o0AU+0K0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so451986f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797969999; x=1798574799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
        b=o0AU+0K0V+32946YVgRLZYThm4i8VQM+53tw57U3HgTfEwhDZArf0OTfjCtIcebzfT
         g3t52CKzSfyeEi28LzMxIOcjM4KEoEb0JtXuqtq4ml5Qlx+Yh49LBsDV9MUQ3pUmPg0Q
         NJZ2c3CDiF4WY0gkzX9dycckiVkTW+BPyC0xQGksaEh6uWergFstR7+Pr8oiBIhBtMm9
         Hpgbo66AosUSoF3mF4ieCIL8wVDFGrzah3wYBYIDxfNszbFs4TkONRGwvj9LodMiAQBK
         R6hYlsNrqEzrm0wY4XkrtWl5in7FIc+tOBOyrtigwqCdXqbaDWt5qYL+yvhxBtYvV8H8
         ojOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969999; x=1798574799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cp6kH0XhNb6yxAzBM/LQ/xYpxiHMWeA0D3u3j+J0aTM=;
        b=ZuK0kBfNFBGAHCHqfeI14U0j8JztKVrxa03pq1tCM5qkSrAoASgYOx2QiQ8HohqGO5
         J7BlxgB4fo9LpjtXG9E9S6elzAkV4luwAwByv3DBGZnRkDJbS1+IGzViu7G6J550B/52
         ttRdwIHbJ7O/tyla+zlfL9R8fasaEQg2+aggH8WeFD+LBeA9AW6Ftcst2gLF3P335Q6A
         4JfAOvvdl8WKQl4as1ZcrIlAfDYqdY15KbLMt5rNljwQaQY4r3gyJ+l0WRFGzDEa5yA/
         jsnZm/htaji61BXvyoDF3C7oJIQwU6xObCPvfj/bxAuhbWYzjYtghe5DqYCVxFtFrbOF
         +70g==
X-Forwarded-Encrypted: i=1; AL+hErGAoVVx7VZXSMUrU9sBo9KNhynRdBAFuRCYz66r4QBqRSDWsvqWvRFHFfHWf8m4LN7jIuoVkwsT62gKark=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrtairKsnZjbiN8fJV0FT1h1t/LBRtF8VllmfbVEownMgb4lrU
	Jk9GIkchN4cHtcuQvopikAs/GkB7MdKOJtzuxaNOtuFyKF55m2dQmW0xvjJjpa091Mg=
X-Gm-Gg: AZFdTZew746d4Z+PbfrDkDZtIquDrrw1bDBIjOcDkKOYld6gh1ib1rYOjIn4qc7QjSc
	6BLBcuwZqMx8yfsfZw94W8BvKVf9H7oGoXMogEz/6hwOMcnvkPvhQ1O9m79Jc30wA+FzjU2CJ4p
	/uXVK39Eg2PRFEkaLp1wZuu8oFIz61PttJNc9L/LSXyOD55qNcrmGHEAzyvMKQ5W8asEW0UEHf1
	yZ04KbD2m65seL1clXp6497zgycUW21OtULKDANNBT/3WKx/4bnIHbQRo4afoFhOkejWOEG4HX5
	LY+/OYcRD+RrhC0BYiSFRE3B5rzo+Ncnwr78cfW1zwhkhB0BtU9aKDqFvKJAfxfSyqwcQH7XbNd
	C6KaMVs1fTGGH75kiR/eaht4OVp0xlvrOMNj/ksBZwVNGo57ri8tb0wFkQM/OcKN8L47kNX+YPW
	XIOpkdNbWEq51Dv7I0ukTIeYdVegWmLzxbnve8jzzO4Eo5il25kJzBVXDdCN4/AWvizIAohbwna
	YmSVhvYpaAbG2HWqTJcq4tPJYBbgja/kg7hH81IR/MZOPPxPL7ZTIGCNE/5otz8iiRKHhAn8hM8
	KX/NlJWzdRAj0zcvIp+OK29YQ9zgEY1q93hiLYkKWM2mxkhxMh1aR9q7jsZinDFcbDIKhNRE
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id ffacd0b85a97d-4f13c7a5b4bmr1658635f8f.41.1797969998768;
        Tue, 22 Dec 2026 12:06:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:45 +0100
Subject: [PATCH 1/8] drm/meson: only unbind components after a successful
 bind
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
Message-Id: <20261222-meson-flip-fixes-v1-1-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1938;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4Sc04oI+GNC989CGilIoVpA/vSz2cex1q1pz/omoXq0=;
 b=l6BY2M+GuMXLco+lb27j+36/UqBUhZn3KxsK3Hj/raeFuontjt9NCVxN21w4heWPZWwt5doPv
 HviBpHBSwDyCTLDoAvFeKndfqW+pAoYSr+6d2X+13O4qdmNj8WFrmoJ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

A failure before component_bind_all() leads to a WARN_ON() in
component_unbind(). If allocating priv fails, the encoder cleanup
code dereferences NULL before we even get there.

Return early in that case and only unbind components we bound.

Fixes: 6a044642988b ("drm/meson: fix unbind path if HDMI fails to bind")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index d6742e857644..ed6e45d02231 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -278,6 +278,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	const struct meson_drm_match_data *match;
 	struct meson_drm *priv;
 	struct drm_device *drm;
+	bool components_bound = false;
 	struct resource *res;
 	void __iomem *regs;
 	int ret, i;
@@ -298,8 +299,8 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv) {
-		ret = -ENOMEM;
-		goto free_drm;
+		drm_dev_put(drm);
+		return -ENOMEM;
 	}
 	drm->dev_private = priv;
 	priv->drm = drm;
@@ -411,10 +412,9 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		ret = component_bind_all(dev, drm);
 		if (ret) {
 			dev_err(drm->dev, "Couldn't bind all components\n");
-			/* Do not try to unbind */
-			has_components = false;
 			goto exit_afbcd;
 		}
+		components_bound = true;
 	}
 
 	ret = meson_encoder_hdmi_probe(priv);
@@ -487,7 +487,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	meson_encoder_hdmi_remove(priv);
 	meson_encoder_cvbs_remove(priv);
 
-	if (has_components)
+	if (components_bound)
 		component_unbind_all(dev, drm);
 
 	return ret;

-- 
2.34.1

