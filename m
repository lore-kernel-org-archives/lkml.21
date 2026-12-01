Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116241;
	b=KFrQKsR3C7niNwDPrwT3yEy4tMTf7wSlCSeEFFZ4TIWGA0yDnMzAuEPkeD6JZ0U0ZwB/
	 rfb/GiidRXFEo4sK/U0p3mv+Ma+lZVoHi54+OblUEYHWL1uNmg5CfOaZy1p24R+Q6yUgu
	 duWICZz2BpntxQRZW7E9Y7Ev4k7IX+LkRXwSJLROMtP8vPsgwPV1GPOYfE/r4JRgyJSRC
	 Fv+Tq+T4f2rjNSeBe/a1TdurcIzwBL5BdZ1/vCbfc/iixrt/KZ4+X3zYqb/szpzIImmpk
	 2Eemlc5A8USx0tLkgXo0PhKUH6CFBIwuwJd/JbjObBJGqJLlYhdJq8z1VTyGuMmv1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
	b=Svs8XRH+DCJHH5u0eaXaww1RFOrHJaQD5s7nrh0tP6NLox2TxSq7juBSEnIJNLwYC4eh
	 xf8r06g5Z+4Ktw+X1uaYRHTVN3zI0M0sstrfE98ZtLUDMBOBVq6kH0AW10U/fasLMA6a/
	 RCe3J4s1Fo5nkUtS8PW0Zs7FkU4MIX8kuFAcUDmcz1BKplLBW0M/QBbFpuViv/jL3XTGG
	 Yx2bs/dUEBc5IQWY3mZfwMBGuhED9xX4vU5TkWiq/p+8NMmgKfzrk17gOWEA4RRhyfVH4
	 gArinjfdoQDzbIdkNeXVBrkExhEjX1y6k3CfcEzqj4DtxC+gdlk9u4OVluW3PsqKMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlYC2XLZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED337606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED337606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlYC2XLZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so55123505e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116239; x=1796721039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
        b=vlYC2XLZqp3GR+ABRV42XcHXM9Nu7xEcSrFrDArMlOAq8FbVlJLk0JR2mpkHZeh14m
         lbKZFk206lFG5OEQlOiO94gqUgZNOsgJqhDa9vNqT8loBFiVm3v6eijCDoxlp4c6B1fH
         kdQFoZT28BjwwXGsQU7TonkET5MPsb9VX2DZDF3b5AsJURBqIvx0Tl1tRjnhtqbvmATN
         1BUkkMLGLKntPAv99pTJwnf+ATFjfHC5g5CFu/uk/9KlVZr48svrqqkYj7TaQr3Wltts
         oZmxitkZ8TRQbySvySystLcrrYKiNq4KWzw30VyhtdfyZssGjrYCeseArmYuV2trhecN
         cF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116239; x=1796721039;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
        b=Nzzc9HZT/sKq70g+205OpK+VwczwWy+VYsWNZfZYANSgj6Y9+06eUSv6HV92SQrKie
         T4t/qUO81Is6A7yrZd6hvszdaIJu6dchdyXBFhaBt9qUuAe+KpwboW4C65eQFX3SYAaJ
         Jk1y/8a1exE3EUf1UbZZjSr0r6ikBxH+LwL69J2D/jnGlZrzWl1FUdBaX8S/PIsbNvFT
         f44CGBcXha4XbPwEY321JsaNij2ILXrUDDSyY/ZIpD2p5lwQHj3aF4fCm/kuOqoKnQPy
         lrCqiXV0GA3aocCRcC0UC1x+IzhQI9q+cTd1U4SD2S+wa1exdCqHtJP7c8eIghm+Tp0J
         pxsw==
X-Forwarded-Encrypted: i=1; AL+hErE75bVFGGxFjvawuZX+LqYcO4VMcZxLk4d1uCYAyqqfxi9u8O9Nv9C/kBZ6vNgFGQWkQSop3J5xWcPNnFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jsQ0+jkHrkszdz0MeNWokTV1IDgTgRHKEWTsHACozlLmYJM96
	bvhhG5RZT8JGgrj9ICBpn00owY8VA0EDj+9dThwE/o4jq0ag8YCRPOgc
X-Gm-Gg: AZFdTZc9aphKjK3Ht+TDaIOKD/kuKT4DZuDXCB44pJtGWlFC4IRhRVp7bLUqvla+M8V
	6ODdE+ODssaY41n9LaNhipNR4VIytHI3LRz5Tobl+b4re9Bx45Fdikugsw/cNCI4TP9UEVIEGvW
	pzBYB7l+I/rBxizRR5+W1G0tRCaPoSBpjEXClYc0AWgNPb9Wkd2EHq452ZTrh6uktp5mezeTKPV
	Mu4G80/Q1Ai3na8ZX3tcW0uqwjlX5yjA+cj6wrvFXwDO39uCu/i22OUeB/u0FBqc672jNKgnn9M
	JSPcP6q7z0UoTfPXnS++JBRpaUsFXIwVWo9cqenZJRLy/ERkFiQ1XsxZZEVAll2sPGXgEiBmnYO
	8rtTQ1zVnBPavKdPEspcHMeXFrmeeAOUswKeV+C/pEe65pP2+v/vgL0GbqRYrAJw/4uuVHXlJqH
	Yo7cp3bGhIRCFgED3UZh6jZ1BOGGtKiwdAn7uGQekauHcg3upgv90Fz1vuISrTuU56Hz/I0ZXKn
	Z3vVUT9dZn+cbEvBO3ZSNUwhcLj93g8MeRhtyQmb+ObbAIMMKokG01CtVsqwdwdrYpKZ6V2KyBF
	8G+2LquoBgGRPylkKyrdMbQHvMA9uC03T5dg3BsWhh7OWSfVEjIy8e1M
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr756341205e9.35.1796116238612;
        Tue, 01 Dec 2026 01:10:38 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm846922165e9.2.2026.12.01.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:10:38 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
Date: Tue,  1 Dec 2026 10:10:36 +0100
Message-Id: <20261201091036.230021-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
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

The probe stores the driver private structure as driver data, but the
suspend and resume callbacks read it back as a struct drm_device. Since
the DRM device is embedded in the private structure, but not at its
start, they pass a wrong pointer to drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume(), and suspend oopses:

  Unable to handle kernel paging request at virtual address 3bd8be0c

Get the private structure and use the DRM device embedded in it.

Fixes: 3301302060da ("drm/tilcdc: Modernize driver initialization and cleanup paths")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/tilcdc/tilcdc_drv.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tilcdc/tilcdc_drv.c b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
index 1d6c9a423a41..e82cb2686c5f 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
@@ -235,7 +235,8 @@ static const struct drm_driver tilcdc_driver = {
 
 static int tilcdc_pm_suspend(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 	int ret = 0;
 
 	ret = drm_mode_config_helper_suspend(ddev);
@@ -248,7 +249,8 @@ static int tilcdc_pm_suspend(struct device *dev)
 
 static int tilcdc_pm_resume(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 
 	/* Select default pin state */
 	pinctrl_pm_select_default_state(dev);

base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.39.5

