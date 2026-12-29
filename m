Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561105;
	b=PTzM1Cpnzl8dG2xVXvtW1bN3PaqJUjNrYBjJn/LnAKgNxUcLiiLXy4s7deNveI6nxtT+
	 vQJM6daa4uAbASZ2NIx8o81z1PoKWA5LExRFwG54RPJpitXp08z/3I2qfRYc8ujYEDJh/
	 O8XQJVUPUmZ0OVr/pgguopYj0uUL4bQ0PndktprZbRz91EE/rHoi4dAK/7UBRyNfgkeEH
	 k1EMXIT9jgqT7ivRTq9T/U+X/AyMH8fJLIjqxTPBaupeoqN2x4/uE7LU2fibBhrLKbE42
	 Y0jzKvhibGxG/V1xeWSi8sDC/awOAX5oY6XQP8J09jKk6UxQpxMZgzCuucarPov/OgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3UpdOLg2TQI4th3bBo1Ug7PRW6dGuiF+UbyOuImk87c=;
	b=ocMCUa6+EIYA2RhsWVXadGNU4A+Pw5X4O9qEOxJh2TPKNCN8DHpPoXgywG5IZJXRdRGl
	 f88BgqKYcEhO6RoWUWTWufx01j0ou70KZKDapWSUasR9krZUvj9OtrGSbwVOjvauz8lyk
	 rDyBPrKqSGWDjFxt5Haf4j+nGP9GDDDhs2O2tjIlIzxrJIEPSvuhb+bUrqgPRotWCH9Hv
	 td+HbXVFzpD3W51BW1TatKC9qp/rH7DPmLd4Em4HP/n0Mh395nMNuQPgA6iI0rIJpXKJz
	 v1upB4A5x0NTgF1c0rOtDbTLKT13YnuUyoYdtmv4ZwnPMcVirpRJdgqDTj+75vC1uoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bJ0RgGgM;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38595606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38595606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bJ0RgGgM
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b711e33so1375335f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561104; x=1799165904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UpdOLg2TQI4th3bBo1Ug7PRW6dGuiF+UbyOuImk87c=;
        b=bJ0RgGgMb5Wz6dG70YNdKrq7hmlKw0S2sCGzhSRjTMHK752+qJ/RUrrFmBcvR/2V/+
         le0TO/vUSrLJNg67Y4XrKJNfrvbxDjkzN+sQBe6krHpViOS9wv+jECFG/mZAh6aeg/qH
         L3GQR2/bAzX2iQ8C+etTviLIIbt38RWXyA2/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561104; x=1799165904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UpdOLg2TQI4th3bBo1Ug7PRW6dGuiF+UbyOuImk87c=;
        b=GkRgBrezAQ+gE+a9OeUb+Svw+36bcSr+WMrhv9Inhdj9iL+CqHKZDI0RAhvu3T3uRY
         qSDTelOp1EG9ZWaALBqLgzoC8Fn/O9ai8m4vlM+Y5uP3lQdnEXZirSI7MpcMoeRFJ9Un
         B9iIrD+BA6/ed8gvd9MhaVCzwqnT96YZnZzyhYMmBcGs6czJNfkU+Ft2tZLdil/kk9HB
         yqt3tB8HRSa0j2N20fJjtNovVZGT2dOpHRWS9B3JWdbUgHThl3y5bgJ0hw5r7ct8AlCA
         xjZsxeJXmhJIdDZncKV1sBUlPaApdTq/Uvtb80oxxXpHexs/S0HBPZMupN/dnYFw5cQO
         8lXg==
X-Forwarded-Encrypted: i=1; AL+hErGNyT52oGudmf0FVCYOmbfYyRqqVswA8x0UvxXMlWwAT2CzQ2ftksLr1d+c2ONSBgkLntRB5k2rPCAcszg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQHJKzZKsXXLPDGo4xyGpvgbzHLDMX4qSAzOTPms5t//eyzSXm
	A/5jnXpM0V7MnNOMQrE6fRcD1vglXYblR7cgVon56LbLzIyZVEvXFmPT44G+nzMtc3o=
X-Gm-Gg: AZFdTZeCUIuoTiFhAQvYIKhyY5DeM6p8U3J3XEjX+L0wKQUPc25F10Er17u8eknl+Pf
	uJGhbsEuwZOsogXFwaYUt/DEl/SZMgnJib0Cc5l5fOVPH1helFKQS7h1Fr+D3wTvluyxF0lL0Jl
	LvqarbQwemo2xkY3taZ7JEWNHDDjDoQyGftPS0RrUNiEG0Y9PFztGQKgfrrE74asqYk3hbs+kzx
	kIIrblo/jv0Ly4mnSmpSwIi9v44VX7/Adb9Mb93DdLevUAqdMGeqlWbI0Td04ecTWzKEx2uyLBN
	vJTJsDlbYOdOYAD6Le76F2OkbF2tPXhU0Bs9zLpU1apvPn5Nlmk8ZXf9OxvfvahKLNwJF3tJh8t
	+kE9fW/NdCSrTgp/8dOHc2wFL04mth87mLTTVTCOnoDRzehOka3IlnqCZk9YOTs7ZU7h2F2lQHc
	j1lt3nuA94qDLtY7mxasE/2MK00z7ZIVrgz+XLvGQNr8dO56r7V1FaDxQxWjZtLY90trh7bx+pD
	sIT2Ia/+DFVZ0hj5IofsQlPcEGWncOYkceI21OeQ1kSaqgyhcUPWlKdAhI8tzogHW2aCO+n/dni
	Q083gS8Y7iWYBwBb4aze7k384MNuTkO3NwJrHQOyOu0x1y54MExtrcvFKekmj4tIK4pIho0cbH5
	wAdkG+rc/G1/wHkClNEwJZ7Msj0ouZuggU6aiUFvZAnXYhew13AaCsbKytvBhOCg2jOhPXhcOld
	+a3Aq2kwue27qGk3necXPE0WDpppD/MAV+CSQy4Pt6U284
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr391508205e9.13.1798561103550;
        Tue, 29 Dec 2026 08:18:23 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 6/6] drm/panel: synaptics-r63353: Support hw state readout
Date: Tue, 29 Dec 2026 17:18:02 +0100
Message-ID: <20261229161806.384921-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take over a panel left enabled by the bootloader without turning it
off. The reset line is no longer asserted at probe, since that would
turn the panel off, but when the panel is powered on.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v3)

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Rebase on the fix of the reset GPIO polarity
- Request the reset GPIO deasserted at probe instead of as is
- Drop the check of the reset line from the hook

Changes in v2:
- Rename the hook to sro_enable_resources

 .../gpu/drm/panel/panel-synaptics-r63353.c    | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 4992bffb923c..2f5f0355053e 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -72,6 +72,8 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	struct device *dev = &dsi->dev;
 	int ret;
 
+	gpiod_set_value(rpanel->reset_gpio, 1);
+
 	ret = regulator_enable(rpanel->avdd);
 	if (ret) {
 		dev_err(dev, "Failed to enable avdd regulator (%d)\n", ret);
@@ -188,6 +190,24 @@ static int r63353_panel_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
+static int r63353_panel_atomic_sro_enable_resources(struct drm_panel *panel)
+{
+	struct r63353_panel *rpanel = to_r63353_panel(panel);
+	int ret;
+
+	ret = regulator_enable(rpanel->avdd);
+	if (ret)
+		return ret;
+
+	ret = regulator_enable(rpanel->dvdd);
+	if (ret) {
+		regulator_disable(rpanel->avdd);
+		return ret;
+	}
+
+	return 0;
+}
+
 static const struct drm_display_mode sharp_ls068b3sx02_timing = {
 	.clock = 63861,
 	.hdisplay = 640,
@@ -228,6 +248,7 @@ static const struct drm_panel_funcs r63353_panel_funcs = {
 	.prepare = r63353_panel_prepare,
 	.unprepare = r63353_panel_unprepare,
 	.get_modes = r63353_panel_get_modes,
+	.atomic_sro_enable_resources = r63353_panel_atomic_sro_enable_resources,
 };
 
 static int r63353_panel_probe(struct mipi_dsi_device *dsi)
@@ -261,7 +282,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

