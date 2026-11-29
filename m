Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959837;
	b=oG2p5lgkp3gJLe8k/YCblJqoOg42pjj5o8wNcVe2vamQoo/M9S78q/WVZf4TvgpxMqix
	 k+1JVQLGQHgLY1N2d6tZaj19yDfZ6rHcj1HEzWKKrW5kt0jkn+mbkGoXJhKPAMb/O6af5
	 s8PyuFZCcB5zsJNCYDQ1SVte4n/rjqhZOSVeNR0shXsLjw0o97S+jimYok17em8RJEmQJ
	 nO/ETAnJeSsU0RRiwbl/zr+gnYzuyV6JmeNTfWl1PM0d7XhVq2Ianyml1GhfLt4lMMm5w
	 9aSG7hUGn9e3GkaCHzkvTE/7TU0jIQNsxCvsAdlrNsCTWaethdOml/Li36DxoeIKr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959837;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GD1Tz9Scopje72YpEL1QUQn7q+fhVpT5yYRflfoVLKQ=;
	b=RXDtknFySTdCXkZjq4OxfvNMUhB0puz6cfopWDLEeww81o/8bN+MbTLretR+ODeX4oCi
	 7vr3o/2iOPy1LKWLUCmcFtKAbT7JyeHxHpGDkTKgc6Rkeaekg7qgnLGurgHC4GiodZIaX
	 U9vEVTmmDmA/EKDp3ZiaBkqTaJGiFYqR+8H5qZx8FEogOOCK5+vg41sXY0rFGS3i2SI/A
	 vgmwwNBfGpR0ROmHuCO1SU+zG1ULnWejdv22D78kKu5MsYL8cQMRKgwQiCPIC+KsoPsCj
	 T0bMWQUg/yFiC6TiTrrbLQBXGcgGLG3KPERzcS5y6L6tmgqCS3mPA5UtoQtETe8kvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=C+mZbFMv;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97CD606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=C+mZbFMv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959832; bh=GD1Tz9Scopje72YpEL1QUQn7q+fhVpT5yYRflfoVLKQ=;
	h=From:To:Cc:Subject:Date;
	b=C+mZbFMvWeQhE2KwgYPK8kuMvbvElN1TMq0GGC5k1H4VIBxLgExb+4fC5sq/7Tchz
	 cSz3g7BccZxinYPddr0IPTiQS+8AUAQaoYBhaahH9MlYg/FmnV6Mh06zN+JJxyv+t5
	 yhubaAS66XKUl+WUN4JDbYxSjTaNg7xkMtmZ0xQs=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id AEF1648D; Sun, 29 Nov 2026 21:43:47 +0800
X-QQ-mid: xmsmtpt1795959827t7uf8q7eq
Message-ID: <tencent_F4BEB14804925057C0890410EDF7B152AD05@qq.com>
X-QQ-XMAILINFO: N0fQvfW76Vv16oHbqOrtNMcNbWq6lycLd91CIcaMmWVgtwERqniDrKNYH1hBMR
	 Bc+/GDDjmsjlsyTR780Jt6Nk9fm1lUDgnIPDjw8Zjp7nOvCCij+YaJmBKsAWRU+Db07e+fZCqXLf
	 IC20bvQSLFDwLcsrrtTDVgKzSmvWXexqyrUqtq2uKC7tnAIkRrvEw66CuugJ2rst6vS+qEmgQDSM
	 BDY12nuLNO0XZvflH6KiMj1g6rpctytb34Na5TItg4WhTmjrYbANJGAjrKfa2jV6EmUvAfHHchYV
	 KucguHGPrIHimW2C88GRWB9G1OTzunoxpIaTCKmCxw6kS0IRi7xcmffy287ZAUKydRiNAWFnIEFu
	 TVKKXmfjkMedxU8X0OQ4T5WhY4BGYTgKmycM+FZn/mm2KLAaQOeJn2xa/xFxQ9aZtjVjKdbLpGFF
	 IrGhlsCXPHPQ064Os4rS3NxPcWxmbeu7bzjv7P3fxjKwaLLAbfZu86+oVsHNx2MNwaMNtDe1pSqV
	 6fNyHHi4JYj1YnQwlfmG+gV4HNyJ3PwdpXJGsTOgQWH4e8wY3Z/rOL9S6dXQsm7qHjx4Il8VQzk5
	 AJOV5AWCbe9clZJTMHV5DodL/CbSaBOlL9xOf48zm195kCHy1cED2uAhXmGST3Ur7uBNnxLq7+ld
	 TV5aHDSnPYcbaXcAMChsMU01gwhgpcGfk/qysjky1mKF+zGC26PBBC9y1fUcP8h0Qqa21Y/fLvsE
	 ytnvPE7QlLhhqKliwMVJfdb1crd+QpGi6DGF0x0DDQADa99wimnLZQkr9i/BhfmKhUj97cgrdTmK
	 WMjf+Il/CTY0vI4fRuJHQWOT2zT6nVSIvyoA5qEkJhUfHM57g7/rh8GU8o0WLKGvAbduYR0CLSAN
	 g0emW8XY770N2qJ/J5Jw5lXmHu05h18M9696cOResp5XTR/nXXZKtFu2xWZ9ULVEvqF036MRW5+Z
	 Mpv7xsm+qGRSe7kDbstoan+Yl6aIdfwnkfalpOD396ghzEiLtUEfYVoykRLka0vkyCVjf8y6UgDx
	 RkjZFaKs3QSAZhp/RVy+NiSoLky1vcJ89nEMqW6d1vR0BKdBXkVfOxoXb+AJY=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jiawen Liu <1298662399@qq.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: dw-mipi-dsi2: fail probe when runtime PM setup fails
Date: Sun, 29 Nov 2026 17:43:46 +0400
X-OQ-MSGID: <20261129134346.1516325-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

devm_pm_runtime_enable() can fail after it has already rolled runtime PM
back to the disabled state. __dw_mipi_dsi2_probe() ignored that error and
could publish a MIPI DSI host whose mode-setting path then issues
pm_runtime_get_sync() calls against a runtime-PM-disabled device.

Propagate the setup error before registering the host.
Leave runtime PM cleanup to devres if host registration then fails, so
runtime PM is not disabled twice.

Fixes: 0d6d86253fef ("drm/bridge/synopsys: Add MIPI DSI2 host controller bridge")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c b/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c
index eb7d5713bd285..6ac2ed9378580 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c
@@ -973,14 +973,16 @@ __dw_mipi_dsi2_probe(struct platform_device *pdev,
 		clk_disable_unprepare(dsi2->pclk);
 	}
 
-	devm_pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return dev_err_ptr_probe(dev, ret,
+					 "Failed to enable runtime PM\n");
 
 	dsi2->dsi_host.ops = &dw_mipi_dsi2_host_ops;
 	dsi2->dsi_host.dev = dev;
 	ret = mipi_dsi_host_register(&dsi2->dsi_host);
 	if (ret) {
 		dev_err(dev, "Failed to register MIPI host: %d\n", ret);
-		pm_runtime_disable(dev);
 		return ERR_PTR(ret);
 	}
 
-- 
2.34.1

