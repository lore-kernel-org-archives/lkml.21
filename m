Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042930;
	b=ii95LaMR019scLRcgm2TWOBM2BYv4BChlwFjPFQvbjoieJTuvUWkXLWMx9/plmJFLEz3
	 bRQPTEjTJAGKppw6ENtSHE6lIjkbvgtNRCmM/Wait7C4AcUbNz2vIVFSKOuBloMCVKlOJ
	 aH+kEPV8aaKrR7w3RJntkjroL90YQ5lKdofZBzZSFUVW3vATn1JZYMhRC7CQkB5mLZNvs
	 y6Soa05dVocRd4NmFv0hZxDqMYDrTSonxxSEAwMptuaK/XwC5oxeuq04PvEtPBpYiZZEW
	 EaNva6jIxGG56RJ1PCe6xXgpaYxSaPAuoSGhAWerVn4cUwRnB4NoUg85H8k3cmmI8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042930;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bgGmwDnDQRCCTEKmwGIFQODo2yqAodNgCQQAy1GL0ZU=;
	b=HS7vbXIEts95FCk+3C1GtDbFtUUg8NN1tXoN4innpl5iAEPjSWg7zxz+4R4r1ckyHigp
	 8EhyjLN/b4RrldsWD8YhcQq0S/RpSsu6mvI/C33CU8w3taLL91cdfQ0Puc8G1yHaUhcev
	 QF3QcDreFtVIaExzg+H2k65Sjv03yU3awA4Ot4k3j/sm7T2Y/mdiVoYXdudBr2r5ffb4s
	 tzf+RWF/Ay3oyKSuZtdw9hmPPfwrTVE6ppsBqlKznowbLtN80bssGWPXBMT7oB48C6ycW
	 nKnOFlrtpw8yta+uKrlRYK2sYf2uMMDcTw/YYdtWRfpVtE3+payWzoY0snYybygsjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n+KNC+Z9;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D91606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D91606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n+KNC+Z9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bg
	GmwDnDQRCCTEKmwGIFQODo2yqAodNgCQQAy1GL0ZU=; b=n+KNC+Z9TBj29l6MTd
	IuIwlnIJGgzFW9o5mErISSqeq1EDEXxD+9bzQ40sPIqy/kO/ULPaooi232h6+Cqs
	/iczH2Qcm/dkx/Rhuja8nvlgDBcnvVa1opEs1TPXF5/D71B+UwqRD8jsyhmAvZ3T
	Hay5BmlOfVxc7fHaJyLzGAAII=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXf9FRcA1rPXTrMA--.6923S2;
	Mon, 30 Nov 2026 20:47:14 +0800 (CST)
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
	dianders@chromium.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] drm/bridge: parade-ps8640: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:47:11 +0800
Message-ID: <20261130124711.75164-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDXf9FRcA1rPXTrMA--.6923S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW3XFyUtw17AF47Arb_yoW8Jr4fpw
	4IgFy5Cr1xJa15tw4jva4xXFy5A3Z2qFWfCr1kJwsY9ryDZF95C3savay3tryDJrn7Grya
	q34kGr97tF4jyrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRm2NAUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RJOF2sNcFK2nwAA3L

parade-ps8640.c initializes an I2C regmap using
devm_regmap_init_i2c(), but DRM_PARADE_PS8640 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 692d8db0a5ca ("drm/bridge: parade-ps8640: Use regmap APIs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b0..43f4e0c 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -291,6 +291,7 @@ config DRM_PARADE_PS8640
 	select DRM_KMS_HELPER
 	select DRM_MIPI_DSI
 	select DRM_PANEL_BRIDGE
+	select REGMAP_I2C
 	help
 	  Choose this option if you have PS8640 for display
 	  The PS8640 is a high-performance and low-power

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

