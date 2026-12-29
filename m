Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562076;
	b=kk9Te+/wzDWasioJ1hwsrWVv3+M2IEU57DYEgmpAESipV9apHQBdpoTQ66uwi/TN9Lti
	 3ubuBGPJtcvH/PHxU1tz24XNpbDvynH3sG3SJ48T7Ro8ysZEYB+y3K0nFvgVFlcmUF45l
	 NuAjHfWKxjno77kpg+xQcjjqWZ6fAGpCW4o4CIgwZ8Fn+YVCTYtEgM/u3x368yqtEOCpb
	 3IpSZfpu3dF99ALQtCMgrFkCYgyCcIdVohy4GkXnpoJs1LLWBFdUoxpur6yIxq8kbwZsE
	 ddzCif+0dVng7B8xk5mLgnKuETQymy2nz2n2aad6urfvqchbXLVFA4feIwqg0Zo7/fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
	b=wVsXUO70+xb5eQk9I3Ok4iSb2KrIWfcZYLrCl/YYRkSmykIf8UX4hlg8Ct/Ko8b6rhpf
	 mOk6w7gxqHKFUf70nQ+tHskzlXjhYx5/e8CUSxj7H6I+W8gVcjbglQM828gqgqU0WS6Zl
	 zPx7e2kNMysp5rXjchXKRhnn8tnckM+fSaC82IDMC9aCQqwn2vsGUBopLgFenX0pOGuMN
	 L5w7HrZjZVaje5V0D+i+MQH3ktFy6S8VWqMybuTq4EyQ9cuGrCjdSU7cDbJpzrL711Dil
	 huRRgTc1uMJSZe3J0MceFsvZhGGlkKSAwTtTd2bcT8c2ooaWqRXvEf9OeU+n/wGRNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ERRiTN8z;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6E0606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6E0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ERRiTN8z
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so14373765e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562075; x=1799166875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
        b=ERRiTN8zx8jQFAlxaXoD1mTYJb87lSMkC5ya9FPtFkzoaV3MP0zV8sPxh0oAWc2IVP
         vSAtQ87FQKTq9n7RG/Qq0lvQMPezp2towIvvYFHcEHWdJAsDcH4a1ccwgSpx7dMQ0X03
         hW+q6hYbn6mq9OIpoe52av5XXuyw6F6Q16PNY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562075; x=1799166875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
        b=mZko80bGRGeb4M2L+uqOHEbxxrPHg9NnKogxhiL+lrjl7QrIUkQpx9nhC4nREGuEst
         Z2ub3iS3C8kS1NP4dlnfkN+NARRWYCKsuhdPMktQj9XJN29LFc0sN7EARgv3Ldw1aT5e
         QtNBRX0IYndBu+h7+l/d5PFCb0rlBUOk0vDl0ATBpBJ4c7HGsikC5eBjEbwQigPTrPxC
         rMiGFWoqj2oEEdSnN3Np9WwLSYISVW/ysS7RFPzQ3VSOV/8MexGoPdeYk6oxDAt3y2u4
         8uqIR0lQXnEcymT4Ja0n5Fdy7/+zkGdzzg8IWw08egw3fsELd1cac8wcBq5WSG8UJ3t9
         drOg==
X-Forwarded-Encrypted: i=1; AL+hErEwmEPPKewi99NxFyaoSBZKT7/v3VBSGRuo0xR+0hv/2S6RLzBe/R2m82jppRnZ9yFPnsNZU9ICKMwGID8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtn3RMiYR41C70fd6xqUn0PJiQQWqhCg1+YefpLskQatJNdaP5
	hqgCh9dDvSG3eXsKkqRwC+nge7dyadJLiXwGzTzm7AyOAg+dB6onpU+CbL6UNS6lwcY=
X-Gm-Gg: AZFdTZdAWGjftuQigMnLJq0WBlYNR4/z1qXxT55FUB1i/aEWk7vRdwZ8K+5FK9O0W2a
	2y6uxMfNQYt6CYoryH9wsDHLZij6NCcVmUgtVIf2IlAt5cF5WMeIP7Lu/9tre0YaoRAfYChtnVY
	h31HUByZ4Vx/aigMsuS5yR6SC4yvWFj7MdWuf8xwlb134XIylBmasPmrTUyyiyl5kBkbRdWSBPj
	6XmTORP0U+8A8eGLK3nYDBihia1h9P8nqd1vOz2cwUP+P+IaemB0jnN7lFXTuvXkIZ3A/BO/WPo
	YIQrUj94m9h9wBnjHZ2NFzfR1O75Dj8+YUKJvnoIXGnjdWl8F+Ea/kS7/Ja5YpBuhkWfu71cBKm
	nDgcjdUgMRtmdZ78sQs1uOuNmjXXEe7gY60jeFvKljxlarQYevGlKNwI3yrHPmjdaX/AYEV6aFp
	tKekOIht+gPYe10xOBeaSJ3NdHd069GaWxvo2vhoiFnEOYGOnjnjMaC1wCoEMNgOYSyZ5MTsdI9
	7NOdVZHv761Ua5SFLetBSbft7JlAT+DgP2ZwoN7wRn6LSiFVGz1G07qixxDncd2x6IH1V1d3nIm
	uCCifOMKKCCP2j5BQX3mpPhrdjMsyXuwE4/l3sAurRvmjy4tflTLHcWTDRMzBlfGhETdTgiZCaB
	vewvcjFY02eIaWtY2kwqA6r7UW6wBK0j7lM/ScS9Qap9AjCoBuAcHdsma8D8K8T1UwKOGVxjlZN
	AE8dbUHgBt7Y1GsLoklbsCrtlzhf3hWnqzroFyx9tlwVgcVxb7P3nXOIFqp6C+Trk7oQ==
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr414984835e9.17.1798562074706;
        Tue, 29 Dec 2026 08:34:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Robert Foss <rfoss@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/6] drm: State readout for the i.MX8MP LVDS display pipeline
Date: Tue, 29 Dec 2026 17:34:07 +0100
Message-ID: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

This series implements the hardware state readout [1] for the LVDS
display pipeline of the i.MX8MP (LCDIF, LDB, simple panel), so that
the splash screen shown by the bootloader stays on, without a modeset,
until a client draws.

It does for the i.MX8MP what [2] does for the i.MX8MN, and is based on
it. The panel patch uses the atomic_sro_enable_resources hook added
there.

The last patch is the open point. The clock of the mode read out is
the one of the exact 60 Hz refresh rate (72403 kHz), the mode of the
panel says 72400 kHz, and the video PLL cannot generate the exact
LVDS clock, 7 times the pixel clock, for the former. Without the
patch the first commit of a client is a full modeset.

The series needs [3] to keep the power domains of the display on.

Tested on i.MX8MP (Engicam i.Core MX8M Plus FE C.TOUCH 2.0).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261229161806.384921-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261229161234.381463-1-dario.binacchi@amarulasolutions.com


Dario Binacchi (6):
  drm/lcdif: Enable runtime PM before creating the initial state
  drm/lcdif: Stop the controller in hw_reset
  drm/lcdif: Implement hw state readout
  drm/bridge: fsl-ldb: Implement hw state readout
  drm/panel: simple: Support hw state readout
  drm/lcdif: Skip the modeset for an equivalent mode

 drivers/gpu/drm/bridge/fsl-ldb.c     |  69 ++++++
 drivers/gpu/drm/mxsfb/lcdif_drv.c    |  36 ++-
 drivers/gpu/drm/mxsfb/lcdif_kms.c    | 347 +++++++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-simple.c |   6 +
 4 files changed, 452 insertions(+), 6 deletions(-)

---
base-commit: 77169582385d98c10c4504f725f3761242dbd202
branch: ctouch2-sro-rfc

-- 
2.43.0

