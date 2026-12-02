Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207958;
	b=QnlQTDjShqW3zMQxM91hVQP6Emu0g40zAC8j86APZlKf/1oWm5i54LdrWwHyAIDM251a
	 p4cJeD0etNrXC6nCbdKPHXjjdmJvbHFi8zZqaIzA7/BE5fMgjm+QBl7G7oeYWf/dodx+L
	 EOuhsjXQaoJOLoIGu3gDAMge4VkqqSQNEo1XNbdlZJ4Jh0BT1KXzSqjShIA4eV96MRf+n
	 X38US0QErs0xj0311LijmmN9Y9/VQ27H0KeWEv0o5mkj4ZflWcQ/Ux7g8yU2yeltR4nnP
	 tFUByhsb9N65DO5vbsuwyCtMYlcDCD7uDjCr4ZdwErpaWqXLdDfid38/qR8UdwVuPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5L4KSupTnbsZF58/S7ZTK7y6vtw9PX1HAhxTuhRHZH0=;
	b=p2gRSCEPZVPHN7idl1G4+Q8D/6p/BBm90awtkJrz7l1gTAz8bC6TfV+LgrGOwFawmemI
	 lz5YLRlNDO4J/ay4Ef777UeM/I8PhVFqNdPWTwWj9XMXEWk6ok8CojP5mx6wf602ydtfU
	 RpQm6e2jYbL9uTqUATEudyMceB60ozRIqEu1xc5pYm1ob8eH+hDEkFl0+ViPQePu5zuuV
	 o61ppaw6MLXzxuZcnhuvI06hu6kobfEoCiCxL8KbHjnPHpS0XtZ8OAii6pT1QvdBGCS49
	 vod4sSY0hZK2L7gyp7HrEZ6kkaY+gifYbTnnfMHipeoo+5G1DlU3AUapn4QOetBRqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=V0gROjM+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41467606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41467606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=V0gROjM+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so103310245e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207957; x=1796812757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5L4KSupTnbsZF58/S7ZTK7y6vtw9PX1HAhxTuhRHZH0=;
        b=V0gROjM+Ai0oAb9gnv1P0s0rGZkV0hZkywcfWH4lk+IMtb94T6U4806gcilUBAL4y1
         TKKwd/jdj2M+3K+1VjRGkdyVdwD2QeSxiI9gpJiZ2i6Z/jklQz1pGqQ8TD5FNoNNhd5a
         qFNsVf73SXOXs5eJvET4iS0otT7tQNChZeuKo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207957; x=1796812757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5L4KSupTnbsZF58/S7ZTK7y6vtw9PX1HAhxTuhRHZH0=;
        b=J0Xwy7yGto4N0LUOs80szsZk+aKHtklUMBcYMWLRZAz7bOeivaXY0Jgf8QIbEzlXrI
         tcaDBEPX8o82A+k0jgY+2/DiBdgkd60uZY974Ie9NV+D7Ae1yY/2CYCXd9Rf/1yj0X94
         Tc1cu1/O12w3e2Xq4SP8ieBp35lgtpzpqgVuIh5ESEMchR3Lsy5NVQD9v+ezKfLVAfWq
         7ETBhVJ0nWyZOqVmdBC9QLHh92S1JU2m8jfhXEDDu0xQuSMp1kz0UQAnqwSKiTqyeLxq
         BV3J9oEQkWRteugIukVZWBGnkO+Jh+NkwdcrMX/67fO3bHumnnlPlI4ECN4hwyDdCztl
         Z2Pw==
X-Forwarded-Encrypted: i=1; AL+hErFiLg+U1vKSOG5fdrxWYRi1Lyx9TlH56W/MKTRxEGEIUQ5E5OdLFBmPwTMyFhnqNcE1WQYM2VY7aoS9Uh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wvBf+ndRBiFwEmmwrBdPMW3DS8aLH7aCRlYorLP1O747F3Oxz
	qemO8djiBaI9uM/37x4dLDRx23biVSI2Cm7adE2rcvwZyfhpgUiMNFl4K/u93bUkKuI=
X-Gm-Gg: AZFdTZcHZP7SDvop79ukocQ3YaRETc72iij/S2Jt4VWYdjZUIziVIdyVZwFWRxWyqFS
	nIbhBVZeqt3L1jkzRVfRAR8+nteMh1G52DriOhCfvpW7IP+jymyFjh7DZ5Uc/wiX2XpuR29pRds
	GtT6sCzkVS9+9XNp+/AatBCmWK+Uz9OSOgpRp2Gujr6HaLBdfNElvbvHDBagkYE5Jy2FWUrgx22
	5RL+r701FsLwbMM6i/hG3Y8+HITCoGwy16H6jGpz4OrJ3xVN/It6TjpSWZbA0XnQ+xyFldRhYRj
	3Xib6jh2JdMAwebtYC8a5Z54KMNu3zMuGcEgXSxR/N2WjcIjh8x3tQQEwr7DFMPXTCt7LwyNQQp
	XRlN7TwW0DPZEc2t+DcBMp91QoAwuVn3PWClbAye0pVsgwugj3upyHqMS/MkQZD2f3FzL2qO1ca
	it/6pEEC3FomTlp94sbF79bo7KqicA8sxg97xZ8iFcfuQ8u/yY2IGl1CmKu+pCIUCLiIqPQE8kF
	07tzwq5nDSZv+k95q9FgZEjl0ROQLDBMnncg/RhYNGg0PM1QRiU7JTUZxpTauLMEdMubFQOX6nV
	M9PVikRpAxYoejB0KB3LNPhtu53aibs24cdI4yrxUNYX8M52RjfmfdFvuSenydZW2+Ouz7paxBZ
	bsEax2S1t06HRTM6qM/9a
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr779290265e9.35.1796207956576;
        Wed, 02 Dec 2026 02:39:16 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 6/6] drm/panel: synaptics-r63353: Support hw state readout
Date: Wed,  2 Dec 2026 11:38:54 +0100
Message-ID: <20261202103901.577431-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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

Changes in v2:
- Rename the hook to sro_enable_resources

 .../gpu/drm/panel/panel-synaptics-r63353.c    | 33 ++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index d7f2499c961e..7db770dee73d 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -72,6 +72,13 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 	struct device *dev = &dsi->dev;
 	int ret;
 
+	/* The bootloader may have left the panel out of reset */
+	ret = gpiod_direction_output(rpanel->reset_gpio, 0);
+	if (ret) {
+		dev_err(dev, "Failed to assert RESET GPIO (%d)\n", ret);
+		return ret;
+	}
+
 	ret = regulator_enable(rpanel->avdd);
 	if (ret) {
 		dev_err(dev, "Failed to enable avdd regulator (%d)\n", ret);
@@ -188,6 +195,28 @@ static int r63353_panel_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
+static int r63353_panel_sro_enable_resources(struct drm_panel *panel)
+{
+	struct r63353_panel *rpanel = to_r63353_panel(panel);
+	int ret;
+
+	/* A panel held in reset can't be displaying anything */
+	if (!gpiod_get_value_cansleep(rpanel->reset_gpio))
+		return -ENODEV;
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
@@ -228,6 +257,7 @@ static const struct drm_panel_funcs r63353_panel_funcs = {
 	.prepare = r63353_panel_prepare,
 	.unprepare = r63353_panel_unprepare,
 	.get_modes = r63353_panel_get_modes,
+	.sro_enable_resources = r63353_panel_sro_enable_resources,
 };
 
 static int r63353_panel_probe(struct mipi_dsi_device *dsi)
@@ -261,7 +291,8 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(panel->avdd))
 		return PTR_ERR(panel->avdd);
 
-	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	/* The line is driven when the panel is powered on */
+	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(panel->reset_gpio)) {
 		dev_err(dev, "failed to get RESET GPIO\n");
 		return PTR_ERR(panel->reset_gpio);
-- 
2.43.0

