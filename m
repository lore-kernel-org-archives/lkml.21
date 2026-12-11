Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997428;
	b=tWALJj1XT3Z0mPE/vdzTWNT/+kbKsgI77orgV5RGC/RPRL6y6yhA/b8pTiNcM0flhivX
	 PeCZ4VQJ/rutgOkl/wh+d5/KXOfseu2B4VAZw1LxBr0Ic/OO2RecprSNPCHiwEb8Eib9A
	 psvPMP+VkBM7wnf3/ufg8AbyRDjlUK6h7X66I68N1O6ln8k2SfNI/U6y6AxSiyFjnIgpg
	 MRkpZhxZJ6dNgF9YyIJOZU9fkd2cDRESkcOqsvI6PT1ukwuVKurrrbhIobaVQutELUP0o
	 0xIP/N4V9JDj7m8rtHRW1W1S5mGzd/70uj4panTWAwi3xkFKQTGIPl5mWnZrp5aS1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
	b=BGjrLmHg7Uts3NJkiZGPp0LrSfkCjJd+wKKGkXXQct/xRF3eeK9GeRnkPXrfN0meQFou
	 OTVkNOQibvVuOCz/Ct2C/InUfl36Rt034O2y3MiGHv8NhipDyHH+6hxw79H0J4uU50+8C
	 09adKbk2WJse6j8Ux06Xg77qNWl8lppS9r0UI+zKbQqzmt6CgxGpdjZsTMLj8hBHseeht
	 7BIg71SGUXpt2hscCd7xKaTI4DLnyUjbKFb83EVawWMyljUSUmKjcVHTSWRi8YeFTflzF
	 3g5C0pN0+WIa7nB8ToG1nbNNJ9uMpaplgK1QNAvRXGA9nmgHDheD9dZDQLvOACKk5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qCgwkd8Q;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E8F606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E8F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qCgwkd8Q
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso470740f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997426; x=1797602226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
        b=qCgwkd8QCY58KruB924gPc7lBw6Z2kTkYJB1g/3zxX+e4s8MkBsv86Br9sEuyzaaQA
         eRrA3nMNxe4wueS1JCQd9+G2lRex4pNmSHpcsT2VW3jEeCTC9fivZimbyrhqHZFHJtbZ
         AnvvCpmGWW1j4FeKHsK0J+uvvJXWBIE5pMyfI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997426; x=1797602226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXDSqjgvm0RgNR5WjoLOJ7JaoglpeBMulPaWFX4qTxM=;
        b=e9nq+YvdndeQQ2GUggB5y4oaoDP6P1KocST9ayaU/enp3x1UgpEWJZnagbZpqTvr3e
         Wxz7TgeE1WQisP6RXTrlhyVwAqAglgAElzR6U95ahoXYi9AiH3EEjBNKYb2aoW/hf6tw
         LaRWuZJ45JMa8NhlD6USRorQ5dpucYRJkNEEWG2UncBix/JfUuSS5CWqCrU/HBaEN3IT
         q5UMr0fdWOB1PsqB2GAziDmPhpYtNtmGRxr72KFaLgogQodiF70pBWgaHAbmJ6bMsg5a
         hSEKjQ17T47F1lQO9zRr7B7H+I3OdWrSYX1YQqDd7TpK0jnv/yHAvaGI+VZU6Tmn+dXY
         5wAQ==
X-Forwarded-Encrypted: i=1; AL+hErEjQ6U4+jt6FT6TkJShDgb/KYxxDFf1YONQGfOyTU6bdfhsfQJPfVjbblS4up8HWlWrfciuFo2xu/jWI1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFor8AJXAS98VgVHut7mmI1txkNigd5HaOnRq+486vEYIEKIlKw
	9w6yHAkadbK4vs877eP/jkRXvL/8NiBWtoqFRPlTeTKGmjUny9lh9AzkonTURe45/Tc=
X-Gm-Gg: AZFdTZc5r3kqyXiH6u51eQwSSxVFWNeKBGBNBo248Z0VTuoBaLOi47UpuHTgztMUGI2
	cWkFeLF0HbrDqAOCl3gpSd5nv2/C3gIe0xkRBWHaLoBx6NWAcAwPkFMErAcfTfoNZedMj4s7VxI
	RtwaPWLlErLEd8FdF4iVbe5rNfkGDZ9rUpB/1YRl/78iF84HYe561ECJCHljszJKCPJX0Ypd2Qh
	XMPDGAwXXr2r0qKcryVVY+p2aNHTZ6oom47snXsC1zPGIe+GdWXX3AtdSIj3aHys/XphB+jC2e5
	V+JCkXvIYa5miQNhR8QnIG25CadBsnIqEoI0rTVZmN0FhDPQQZ6tcYNxx4kwb1ahwF1kke358IR
	OIpi2jTs1ovDusCCbHnif4lnmd6/jXL85i8lln0F9SCnhQIkfV8RToMw6ul/tKpqLZDiZ+tm5Cp
	9GdgUdf2IyFvKAVOj+oV1Ck6nX/crjF7lqrks0JSTxPgxGH5jsZswh4bANEuZ/GsKvIIcTS4WbK
	ncNqyC5TM/yHVO1G9RRLjWzI8XXbrOF05XAKdftiQFwH7ZBLyuE3hMemiJBYRzspr37XFIY5ann
	H8rJl7CkRxX7K5deo7QGp9BbMkldMiRbV0pru1CqFtDtBdw2WsOz4wKKd+QS+Wb5VveoBt2N2nw
	iI8ADj6YCNsx8D3mq7JXtuAjFvQC6cSP8wWv/BoSf1N76e6q3zVFPalr5rwb30xnJa1XlAKZFmR
	5rOtynBHJopF8IPFt9Cj0t37R9+Q==
X-Received: by 2002:a05:6000:2912:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4e3967353d5mr3352735f8f.3.1796997426294;
        Fri, 11 Dec 2026 05:57:06 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:05 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO polarity
Date: Fri, 11 Dec 2026 14:56:53 +0100
Message-ID: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the panel is active low, but the driver sets the
GPIO to 0 to hold the panel in reset and to 1 to release it, so it
only works with a device tree that declares the line as active high.

Invert the values, so that 1 asserts the reset, and add a polarity
quirk to gpiolib-of for the existing device trees.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Add the polarity quirk for the existing device trees

 drivers/gpio/gpiolib-of.c                      | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index f36e4b171fa7..77d0bb08ddea 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -248,6 +248,14 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
 		 * compatible.
 		 */
 		{ "sdw10217201000",	"powerdown-gpios", false },
+#endif
+#if IS_ENABLED(CONFIG_DRM_PANEL_SYNAPTICS_R63353)
+		/*
+		 * The reset line of the Sharp LS068B3SX02 panel is active
+		 * low, but the DTS of the BSH SMM S2 boards incorrectly
+		 * specified it as active high.
+		 */
+		{ "sharp,ls068b3sx02",	"reset-gpios",	false },
 #endif
 	};
 	unsigned int i;
diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index d7f2499c961e..4992bffb923c 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -88,7 +88,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	}
 
 	usleep_range(300000, 350000);
-	gpiod_set_value(rpanel->reset_gpio, 1);
+	gpiod_set_value(rpanel->reset_gpio, 0);
 	usleep_range(15000, 25000);
 
 	return 0;
@@ -96,7 +96,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 
 static int r63353_panel_power_off(struct r63353_panel *rpanel)
 {
-	gpiod_set_value(rpanel->reset_gpio, 0);
+	gpiod_set_value(rpanel->reset_gpio, 1);
 
 	/*
 	 * Sharp requires 300 ms after the reset and 300 ms more
@@ -138,7 +138,7 @@ static int r63353_panel_activate(struct r63353_panel *rpanel)
 	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	if (dsi_ctx.accum_err)
-		gpiod_set_value(rpanel->reset_gpio, 0);
+		gpiod_set_value(rpanel->reset_gpio, 1);
 
 	return dsi_ctx.accum_err;
 }
@@ -261,7 +261,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

