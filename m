Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611161;
	b=pC7Q2cNRU9m3rYhDbQhEi10fY928FEVJtojAV5PaFudKQm+2B/gndNhcJ0bFTCc5BlFi
	 fROj1xKIu0N36C38Vh1TgqCpIVCHd2lvCWs5UAXx4Dc9CPuW45gGHIfkiQShgWNxSNy6s
	 Co2nL8ptwkcCMXGPnHZug9nO2yP2Jl2dXGQIzUQGGW47SrRNPIGgJGVBar2I+mTvzB/eq
	 ieK0LEg3U2R237uY9j6ejJB3tHnGfNi33e/WmARlu0OtDN7AeML17A6GMmhdv+vwSnhKY
	 6MfF1UdPTbGUUX63g50+7aI2XppTppJfzOEsZKHe7ec/QZvypZf17BsZ0V8tds5RVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
	b=SuRwIHDU55k0IOBXA0fFzwMFBUd8Dfq9ECbqkgnyH3PEawLGZ2ODqCyA3c1VhJp/I27I
	 0djzgDWFlegxLsmvaO/niM/ErEMWur+IYjrgRdmSkiJMu3mn8qy8JTKGE1X5EDRvm3B5i
	 NyLRHhWnk0LP2VUgn8oJxJbB0V9o0UhCAHcwB1p2oAWAvaA1e2gg1GUr5IT5R1m9wVxFS
	 h6QBR6QBSUcXDGlIUX4wkfCZcRUN35b2pbSr+UcJ2lqkyI7a4quI9i9g2ZZrVsG+1no9w
	 VrWv7F6tYGacs+nCIEanuNACuXszNyXup+8eh+yejiCUWn3QK1V4IMy3U1UcDh4pS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhZVzxYQ;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B103C606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B103C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhZVzxYQ
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b471f641e1so21939481fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611158; x=1798215958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
        b=HhZVzxYQJK3hk6jjAIoyGjDXZjUHPUv95IqEFzZqJRmb7RsFEQ8QHkYgE49rCZqFcA
         mf8N1baMIQN6NjaeqrJ5PHrPlym/WTOU9xkWM4oK+cjMjR21IPNfVYcJiXPCk27BBs07
         R+t6HwfKaGEabix8t5VSbOPnNuw9r3SV+fx9fmXRRnxb0h8ObuiL/tpwnNXw5/kqmsiK
         CfYTim9gRy9atoBKEqzeffFhuiz9jzdvcnUxJBoqWf9Z72ig6e0+WAfp8e0qso/+THb8
         BZf2SBsnm8/4eaDMr0rd34/lYCRles5+8TCIh7yCEU/+xMV/qBlBo50TGrroG1QLFO3D
         BRiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611158; x=1798215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
        b=DGpw00o69fRiAfMGTy/coAGrf8CQxq/HsGDeWGKEwF8x04wBX0zmQcHmB3SvKR5iBh
         xihcuc1w3MOLyWZ+336eEgXqU3fpRaemFOwXUOxQGUO6d85wQGMqeyrnepoG0dFamAsZ
         Mws6wB6g/KvV+ExzCtZj6GQywOKcurSfsWSkMTszdcK5qAybEEg4q0wv2QCoXh3RxNTu
         GaAYIz2EJjwc6oE1U3lDF8yWqwRXhSb/P93Z51h7QMICysYbUNebeRZ5mnQRhxUFCSer
         D+EwcCLHTErF8rxMnP9QPtTEKG8aVm91QLR18sM0Nco3aKJ8jSUeSmTdm0d9ygu8HnK+
         BibQ==
X-Forwarded-Encrypted: i=1; AL+hErEDRhqrVOoXfzLhJMHbg6e2ZW1jWIey3aleAS3q+rTQ6mvqz52QJ+2yT1koLSdbJhpM50vMgE7FtKMir84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy24Zvxz35tyHh9HBPBWXC7cIPWFDq33pNHjgHRAO94pGW2RkV
	TxzJH0GDFyKA87376NH1JVvoyt6wgJWahX4rqRlpox3f9T2EnvJMuNao
X-Gm-Gg: AZFdTZc1J2M1s6SaqFuv4Syhacv0IaYE5uc+5NYE274dMj0BDbl1hwM/gQipHeGo3v+
	pslkFYCd3FQiy/n++9OhpJ99HW5pFxUOuQbDPoCQABha0sfVXFzvRYBQ3eD/HEbntOUNV1thEaq
	cFsPkDV8IQgCBN/BsGQ/Iz+0XUXkI4BoEjCLvQDNo4B9/iaSpBZZO/KXxuU8zq2+tAxeR2Uh9iJ
	IL9rHebqV7BuhrjzgwIbGa5xA9/zZSBXlMF3/ePWDUcXK6k5LyyAy0b/cL/L+4aDe/DLp0wP1CJ
	D5ykHGNKzG+i0BqDfSfR/CHbeSzAt+64Fv0zdfq22ZTdwkb377ZOynNX1yXvKgXCm5QQrJYvNcs
	m1pv1R/qearhBDRmucbZ6hrwpDjmU7+LTy1hJD0xTyM0ro74eqGkhgOD+UT81VaKdgAbiTBSwIn
	peWIhaWeXCXkEUG97arXh9UALvmOhyPrfloXXTKwwA+6bZ12c8gJQfY8q5vkYLAOYhnpzCBYJxa
	Za9kRDMaSlPlj3CflmmW09d3u+rroB9+FymWWdt2DIfN8VpDE75pYvLLhVU3YfETtsjsKR7jyHK
	+jR9CArkQAexgWmHrKZkt896j7w92GlUT1udRnNbSIeVZjq8+4D0MAatJDecIbfjv05JyeY9qCk
	f0CAv/QRs74pfma0cAvka1I8yRTk4X6g=
X-Received: by 2002:a05:651c:a20f:20b0:3ae:25c8:dc78 with SMTP id 38308e7fff4ca-3bba63cbc31mr9788981fa.22.1797611157623;
        Fri, 18 Dec 2026 08:25:57 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:57 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 09/13] drm/tegra: output: Make panel parsing configurable
Date: Fri, 18 Dec 2026 18:25:03 +0200
Message-ID: <20261218162507.144870-10-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

The tegra_output_probe() function performs panel parsing unconditionally,
even for devices that do not require it or that handle panel parsing on
their own (like DSI).

This causes devices with dual DSI panels to fail, because they rely on the
OF graph to find the secondary DSI controller, whereas
tegra_output_probe() treats this port as a direct connection to the panel.
An example of such a device is the Xiaomi Mi Pad. Make panel parsing
configurable.

Fixes: f00b9dd579d0 ("drm/tegra: output: Support DRM bridges")
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/drm.h    |  2 +-
 drivers/gpu/drm/tegra/dsi.c    |  2 +-
 drivers/gpu/drm/tegra/hdmi.c   |  2 +-
 drivers/gpu/drm/tegra/output.c | 52 ++++++++++++++++++----------------
 drivers/gpu/drm/tegra/rgb.c    |  2 +-
 drivers/gpu/drm/tegra/sor.c    |  2 +-
 6 files changed, 32 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/tegra/drm.h b/drivers/gpu/drm/tegra/drm.h
index bc720ae8d95e1..e53fe68161cb8 100644
--- a/drivers/gpu/drm/tegra/drm.h
+++ b/drivers/gpu/drm/tegra/drm.h
@@ -156,7 +156,7 @@ static inline struct tegra_output *connector_to_output(struct drm_connector *c)
 }
 
 /* from output.c */
-int tegra_output_probe(struct tegra_output *output);
+int tegra_output_probe(struct tegra_output *output, bool get_panel);
 void tegra_output_remove(struct tegra_output *output);
 int tegra_output_init(struct drm_device *drm, struct tegra_output *output);
 void tegra_output_exit(struct tegra_output *output);
diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b5806a53e75ac..6d6adc485e51e 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -1617,7 +1617,7 @@ static int tegra_dsi_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
-	err = tegra_output_probe(&dsi->output);
+	err = tegra_output_probe(&dsi->output, false);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index e6620a14c39da..28262526584e3 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1855,7 +1855,7 @@ static int tegra_hdmi_probe(struct platform_device *pdev)
 
 	hdmi->output.dev = &pdev->dev;
 
-	err = tegra_output_probe(&hdmi->output);
+	err = tegra_output_probe(&hdmi->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/output.c b/drivers/gpu/drm/tegra/output.c
index eebf0ec0eea0a..d7d7f6ce0a8c3 100644
--- a/drivers/gpu/drm/tegra/output.c
+++ b/drivers/gpu/drm/tegra/output.c
@@ -93,7 +93,7 @@ static irqreturn_t hpd_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-int tegra_output_probe(struct tegra_output *output)
+int tegra_output_probe(struct tegra_output *output, bool get_panel)
 {
 	struct device_node *ddc, *panel;
 	const void *edid;
@@ -103,31 +103,33 @@ int tegra_output_probe(struct tegra_output *output)
 	if (!output->of_node)
 		output->of_node = output->dev->of_node;
 
-	err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
-					  &output->panel, &output->bridge);
-	if (err && err != -ENODEV)
-		return err;
-
-	panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
-	if (panel) {
-		/*
-		 * Don't mix nvidia,panel phandle with the graph in a
-		 * device-tree.
-		 */
-		WARN_ON(output->panel || output->bridge);
-
-		if (output->panel) {
-			drm_panel_put(output->panel);
-			output->panel = NULL;
-		}
-
-		output->panel = of_drm_find_panel(panel);
-		of_node_put(panel);
-
-		if (IS_ERR(output->panel)) {
-			err = PTR_ERR(output->panel);
-			output->panel = NULL;
+	if (get_panel) {
+		err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
+						  &output->panel, &output->bridge);
+		if (err && err != -ENODEV)
 			return err;
+
+		panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
+		if (panel) {
+			/*
+			 * Don't mix nvidia,panel phandle with the graph in a
+			 * device-tree.
+			 */
+			WARN_ON(output->panel || output->bridge);
+
+			if (output->panel) {
+				drm_panel_put(output->panel);
+				output->panel = NULL;
+			}
+
+			output->panel = of_drm_find_panel(panel);
+			of_node_put(panel);
+
+			if (IS_ERR(output->panel)) {
+				err = PTR_ERR(output->panel);
+				output->panel = NULL;
+				return err;
+			}
 		}
 	}
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 40a02cf5939aa..227a178f761bd 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -236,7 +236,7 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
-	err = tegra_output_probe(&rgb->output);
+	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index 061c5dbb738be..ebac9068b670f 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -3803,7 +3803,7 @@ static int tegra_sor_probe(struct platform_device *pdev)
 	if (err < 0)
 		goto put_aux;
 
-	err = tegra_output_probe(&sor->output);
+	err = tegra_output_probe(&sor->output, true);
 	if (err < 0) {
 		dev_err_probe(&pdev->dev, err, "failed to probe output\n");
 		goto put_aux;
-- 
2.53.0

