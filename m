Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999754;
	b=OOT+YEPDlgGAiXDuLU9nn0hwHkARLObr6ws/gQQIyqsyugEMFc+Wz2sdZ8FZ8mFE6SQp
	 cTIH/oVG2Snz0cMENYl+AwT6RSM4QY/Lf8jyG6q4scz6hJ1OmmzDWasF3+FfoL2xKU6kB
	 psB6OylNHxbpd7yO9YCAVHj5a7aFY58oy5FMYLM8ODXIUCmu1uZ0qEyINXypH8W/rfziT
	 Kf1kz3xUmcozPvuORA8jbsBnT03T8ApucvUxiAkHgU71+mvMbDXSDzn4BixmCHnUoIpXg
	 HwblFLA13EHu+fgy8wInULGSxqvPE/gjrX07BBWN3mGZrk8CJIlVS7M+VymZ5jmYkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uS7CJf+DUvfYJfXVAqRXz+P3LjuRN0L2H0o2z4XGoSY=;
	b=NQ3sgJ+nJzipz/n3l+TZXG400dKE/x/2xZRVDm3pkyPXK/F6ddJ8xFnEh+V3QBWf7y/i
	 NpN5g8ijKPbR2Mk6lElrC8PfbG34mMuHDTQhGbPFWh46Yhfcjh+DGJ9EwSFpne+NZkoqh
	 1Abo2NJcvfCpVoQMifeyCEgGOGD9Gr7oXlnAHuW2fAp4/wLt7fhMm6nXOW8b2aUQP7IOV
	 vAg5CwMG/niOYmZfy3glZ97iooHJu+MFfu7EzPpqgZF1iXCA0Cq5zjJ3Hnf9o2u9vP0LY
	 yQwa+Epf133GjjXOuYtUElI95HpvPjXaT5m5W1QpFtaU4CjOtgPJdscvDVU9EUSCCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=B5fACtD2;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A01E606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A01E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=B5fACtD2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso774711f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999750; x=1797604550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uS7CJf+DUvfYJfXVAqRXz+P3LjuRN0L2H0o2z4XGoSY=;
        b=B5fACtD2iiHIk0119+2VSMcIs56BZxMhz1gOObsCJPsetJgQpcGLEBMK83fdje6VwA
         sjtpZYg5RqHMEiEMcG8aicHX/H8sM6p58SoQRWKQsL7gIMhw/DD3CFKMjC2obiENqbUc
         lesWEilh4+4Jt4bM1PgWCM3D/5eT4ZcwZ3cXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999750; x=1797604550;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uS7CJf+DUvfYJfXVAqRXz+P3LjuRN0L2H0o2z4XGoSY=;
        b=bB0CI09KgVXE//OLjh/ZUm3Kvutn0RPmKZGKxAn+U1LiGJ0AyApq9dXTP2CqJUiv3w
         zYsnremlHUad5notT5XeH4D0T91AOa7F+3Y3p7EOM2JqNYMxWVF+GOWrGhhk5qEKZ51B
         nCm2tLGGYO34AFB/t7tBEZSCDRF+7tO32vgSvaTsQjIYjVBxuAx69XG0ySUzZyPT5tzv
         Qd+vDVNp0e89J0Z3PwdSIaiX5ckE6SyN/OFpFG/XIdrQPkTwXddz3Du1ITxrD1MTlpBY
         h+cadgxeMtLcpBIZnCQiaxkyHjjPC3p9JwTd2Iq+91jxbXd/ah5yEX+sWcUFEN9js76w
         9USg==
X-Forwarded-Encrypted: i=1; AL+hErHR5YLCG7jYnUDGQMFt8758GVa0qDm92kAmOL5nWbsOIdvga3BnWflBwuafg14O4Hc+LXeyWq1yYCwYgNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB7SCmB1NzvrVaSd11m3IzeL86gdcrK6x7305YgmuOiB0GYgFf
	fnb3nbgQ4jXie99HeTFw5j4BPGf8IugFi0Oj4vH7yvaDUMXaTCnRUKin+FEQuwwitUw=
X-Gm-Gg: AZFdTZeDcXVE0ZUPt5NRIWnsP0HQpw3OeAtvf1/YiOiE+PJG6YYqi2wQx6INxS/oYiM
	sSKgDiBW8m0Wgdg87GTsYQ9BTtzq1axCnwrND/oEQJAC7unWuiZrD4LelPOC01pSUpACp6Oe8D2
	jXhJfUIpM4CiqyxLN/erx/ooki/0Ekiv3n//Lq4ppAn9qXnqYajen3A0TATMYnhjhugo46DBmOz
	m0WEdiott6p0NWxY2nS/jbwKIXL4Zw5iA3YWOpQsQo0OWZhzWEHsiItaQxNYcNTI/1H/FAwRN+v
	UHalpvGKDJYnx/FLtIXaE0mLQWoHvDaiMoNiupKOhOP4qnEfuzcAzm5PNu5PeDgXkoXggNAw4BC
	bAorv8A2kyznuB55i362FHt3CDzYFhMAnPFv0bz5ATHNQUI1xZAm/rbXAcn1VUvFj93ih0nnnyn
	dxdXe7o7Y04IGorwNjjWCYTmeqrC85d1N4uCYBs6Q+pFn7ow1XVi7rRWp6+4dNDXjd9jz+HNsXE
	+Aw+WrZ6AX/Z/ht9BoLpABZmjZ7sTgVTsez5PYmip3wNHMEjwnsJ8j4AacgZMO9ZmUVDIiA7A1b
	IM+sTyHO3JipxaFrIutKd6+e0dt7R6h3w3v8nZNhJeabqIuxztga3s2v4b1sao4RvEbq5dNwEU6
	3/kUZaJh9nYkbBBUyEfxBlgWOdX+obrkDZgUfpKD3PngCu1cBglMz8fb5d40LwXkjC/yHPiMygh
	1CXfuUcqXKEBZ5kJrGNLGn6ssFZR2eZXy1c5o2mQloMo5+JaoX7qM=
X-Received: by 2002:a05:6000:18a9:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e33ed51a51mr5551104f8f.31.1796999749993;
        Fri, 11 Dec 2026 06:35:49 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:49 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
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
Subject: [RFC PATCH v3 6/6] drm/panel: synaptics-r63353: Support hw state readout
Date: Fri, 11 Dec 2026 15:35:11 +0100
Message-ID: <20261211143522.1625424-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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

