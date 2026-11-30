Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043015;
	b=kb0R/3DIjWEVp3KNg3LrIYJau1tSLqC4rrww8Gs47uFepl+ECRH5ZWCEcSThC3vmfwIj
	 ddZJdXhbRnbq/Cg1Wc+11e0AeTIy+uRNyzew4zfAihj7hbpgUwCShSkpb0WSB9TF5RxFH
	 noUrkqSfPP/d3PXgSl9lbPPl51yQwE1GnQ2NeLM6WnS6w8lxveUmj7KM72hDVMlInqXtW
	 PQ4eCy5pUZyGoLcX7CIcSQFtIPPslmhd35G8yMfNrzJADxuP/U9u9HSjBD7WD/w8HpzMH
	 gJkEuXbtU27cKDzzWzuop+Cimh3iPwvqhJyppRjBtLHm3hM8vUL+evsfWbyauzQxOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043015;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=H1DsWpBqBzWvyI9p9wbJqeb/FMPe0dswf/6vv7wXNsY=;
	b=LzkMw53xOXk4EJ5V2xxmZTvt6wUibDEhR3wFE8kG9kFAxaX2JRyW/Yx30vx/o0yW4jtD
	 f7MWem9Nmr+xCWw6oiy2NFuMxxUnr2DXdZiowSS5kUSSR0CJwg2t8gJpU+m4wlWb8nEea
	 Y2VnBhC10J1SIfViSM9W8zExq48cySzAIUePpMo3jQhBgyyp1LTtql8C1+AO+BfhMvDxQ
	 MfZYXZJbyIKkztgnrAlM3/qbEQFt1wVZhqHP2BSdTrZtz2vwVLvcQSjNMcx40bXJ+77+o
	 6jVbkeunJJ0GhGauY0cVFlOdHV8jsjEvDtI13hinILymNhgitG4vhU8S4f9JXyetG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eFcGYBy8;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701F1606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701F1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eFcGYBy8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=H1
	DsWpBqBzWvyI9p9wbJqeb/FMPe0dswf/6vv7wXNsY=; b=eFcGYBy8MvYzBdtM7A
	nKs/R41/AXDBsI5RPA4k/DSzhlAHFzicwwYI9XwAAyKYJg/fxiPkoADaklm9kO2r
	4/+HZuoQt9cAmufiXKDvKDJhyQMspd7Ou6uis0vCDVKXOLq6Sf7qLMBLRQ4Y7wGi
	l9pPIFzUMnhtDIBfkgVYIp4Hc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_0KicA1rjb5LLA--.2689S2;
	Mon, 30 Nov 2026 20:48:35 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: lumag@kernel.org,
	rfoss@kernel.org,
	Laurent.pinchart@ideasonboard.com,
	jernej.skrabec@gmail.com,
	luca.ceresoli@bootlin.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	jagan@amarulasolutions.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] drm/bridge: ti-dlpc3433: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:48:32 +0800
Message-ID: <20261130124832.75426-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3_0KicA1rjb5LLA--.2689S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW7uw1DKrWDXw1DZFb_yoW8Jr4xpF
	sFga47Ar1xXay5tF42yFyxGFyrCa4qqFWfAFn7JwsI93s5ZFyDC3sYvay3tryUJrs7Crya
	q3s7Gr1xAF4UArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRm2NAUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QNiK2sNcKPDUQAA3A

ti-dlpc3433.c initializes an I2C regmap using
devm_regmap_init_i2c(), but DRM_TI_DLPC3433 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 6352cd451ddb ("drm: bridge: Add TI DLPC3433 DSI to DMD bridge")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b0..c9bdc94 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -429,6 +429,7 @@ config DRM_TI_DLPC3433
 	depends on OF
 	select DRM_MIPI_DSI
 	select DRM_PANEL_BRIDGE
+	select REGMAP_I2C
 	help
 	  TI DLPC3433 is a MIPI DSI based display controller bridge
 	  for processing high resolution DMD based projectors.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

