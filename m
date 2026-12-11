Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984195;
	b=tZ9gWk7xkAlTDTl2COjSD68Yhmp5eOouPrXDGyOip0p9fEBK8d0+5Ua0yG3dBVmteo53
	 4+UTcDJKbJB9AOBxjBDOuTRHxx2/oYAG/kwkBWq4euW3E0iSuJZbAzg327EtGepe0zCrG
	 q3vhXa6Tsq+4mIyI7tL0krrYBynCSc+pGZv3W2eBVLPoKBQizx1NHicE2VSgMvgffiv65
	 oHhoCs6p3cNrBzlSHdQrJiAShbJYGZoHQEKTM+Ir6TeBY0+9dov+6mTq5W71E5IwC19Pt
	 4Td5ffWvYU7GIaHizGXhXYfaZLcwvO+okb2byLVQvuAg8eaRgCFmkUY3hHcSjFWaYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LN1RjoZs/YMjhzE7qZ5F90G1UuNdQ6ABBBp0S0rBWZc=;
	b=Ct3ZaVXNRJewoEf7wDuxrPtnTnacoY6cxZtmefKgJ1r/DtGhDCT1EEf7F7b+TlXMZB8w
	 TbFeaFlCP19vPbXCku3qqXPbr6lyqWfunLoBb+eyn+a+ulDcvulB0Taq4EnjDFj9+mP2V
	 u/3UHQwbm3XPr7RojGCMxUTikrIHUAGa3QXaba24A10XFIGtdEZlnNfHboouc9xzuUMxB
	 I0yDxMHcq9gCmPUDOn6ZoTb0LaJdDcCHtdRN2OnzN+QqJ0Ih10qS5fDMaDvwaxXOuXoip
	 yGjTs4FfNfeuxsJGA/NLTD5mCMB2CHA7lKCCoGTVChtrhGvrpIoFJWAY2Sbpa0WZ0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LqmBkKOz;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AED606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LqmBkKOz
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5998115e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984194; x=1797588994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN1RjoZs/YMjhzE7qZ5F90G1UuNdQ6ABBBp0S0rBWZc=;
        b=LqmBkKOzjpZFkQCBANrhLcwFu4ITMRtpcm0iAYIgWB6svKy9nAhfcv7z90EySm6H5Q
         T5gJ+ypkpFQmbgK9Dx4pRBPistzCwRBrE9IxzgwIWyMpvPDKjek+wfUJFP7XqQV8LESR
         3F1CzKHJWd9EcJhEYsO0v+oXdvf/Q8UiPertg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984194; x=1797588994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN1RjoZs/YMjhzE7qZ5F90G1UuNdQ6ABBBp0S0rBWZc=;
        b=NmvJm3NL84X5f7VQ0FuCm2lRMoszo7rBsigF8vhYR6xqY+nissENSDGXTbjMOFnlNe
         hiZIhNv+BrIcPa7hXcZZu4nQk9CCcRIRm9ifCm01DwoUbrgXFZdhVHC31AKe2SgZPNkU
         kGBJc24DvJw+70F8kNzCc+t2sFnF4Eop66TPDsMT1tNau3m5MYwIGR4LZMqa/PEDMSK1
         TMWHzdOJcGit51+1A4FEwgJxg4r2t/f2yHdtojpswgcAsuqfjszaBWi9KicjE2Mzs1ZL
         J8sQeSOboM6N+MNZII5zj/7XaGQyDOrnHjEsgcr+X9dazmwuXs2myC5bgybkT389an3V
         gYiA==
X-Forwarded-Encrypted: i=1; AL+hErGE08FeNhx5+b3ascGGf9g2T1jJ3z7lMkCbE8Zui/ZmRp3s/Cc07JeyesIgqe79VZ+zVGsEf6GeXNmGjEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z86F0CiyUrAMYP8iGBvz99KtdnXNMPOE+AwV2lss87j8d5Yx9rg
	AagD1HEM9WTRTfnnZiStZ03Ty4oxP7+UTSdiQQGcv6gIDg4R3TAQMZXSEDVLDOK5sl2zfgoRUWH
	chrHd
X-Gm-Gg: AZFdTZcWmUV8krnv6xzAyrvd/fXQoV6kBHChk8CJw93hF+IF21xVogqPSCTYSAhqgOt
	FCX3/JPmDm9ecIS7r5DRXqDdtPnksaf1/l6At7sqEfIGFvHMNaM5MMksaDmnaLqK+PEyh5aAuO6
	yaWQ/IowcN7/OXkL5ruL9cL0B4egA8iiCz1lIE2UQnBPqW1EGWJEpTfO1i3NP13Ebv+ug7m9/WX
	1rhIJm51p74SYrLLr6FfAw+wqv9s9UwOtItrRWkyfolHrurXBMgWpwwLm5dc4asNd3l5kO065n9
	0NcUwhsgX7YsClB7YpImQzArDewtqba1r/bMRRoEF9Z0P+pqfCWbUo4NgswaDdbgj2cusuz5Gcl
	HvxVByneKF7Wj4B5eWcpjG/qnvyaHI2kG//lRqvsu3D0vkRGngyqRLtb70e2hF03y6xca+wapK4
	PDoqOTz2FJJ90Gd3wxGW5MHe1vM4azAwYQZqF6IQWIK9drWQxVVsKmraIEbv380/TxlE14jrZ+w
	JUkvVjP3NVQANozmDpDMs8YiHRmP765d2MKHveK2rXWO7iT+jHwWk5PQvkFENxXKOy4C2grNlRW
	mkwtRObHzZkIUXKUXq6giCy0tg58quIxVG/B3MOJ6vmy3awL14sN/aRokkLwDnEGhPQx8MQWv10
	XsUrw36dPzN6R7o+lJ4WEBWAr+vy1TY/3gsToNi7zVTEzaWZa4YL0VPb19Hl+zVGh5/GI2RB8kg
	==
X-Received: by 2002:a05:600c:6995:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc27a450d9mr39668365e9.6.1796984194033;
        Fri, 11 Dec 2026 02:16:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:33 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO polarity
Date: Fri, 11 Dec 2026 11:16:14 +0100
Message-ID: <20261211101618.1473593-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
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

Invert the values, so that 1 asserts the reset.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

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

