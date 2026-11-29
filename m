Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959847;
	b=JV6NKvxXriVn15+wAPNUBz8r3wrjz7AVqxeY5O3nsp24qV9rEps0l2xKDQNZlmhFIdYI
	 aUWyGJEs5q2iXAzKWX4TtHukXliwGSq/A8QiSsLAuLllOwN4rTZqYNFhk6+lB3+8qdnes
	 xV+1shsiuWKsu2XKivx5K0/Q6ZgdQUcUqSa11oKliXocMdeSFH+nVYWweZpvNTIgEVhz4
	 E0NvECNVqKFFiAK744f1DFElSEyvu3wG7snQYGYjLbQF8YDl0s3JgkuGfgbJXh8L4iG6n
	 b++aaX8uQjGgj1s69ESX2BxEiFVH3rwC7LRY/l3rkm6FcqMyvgmHm8jxCOa+r1J7XhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959847;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=luTaipiEi2on/GBjMlc0O9UG8I9ADYf9VGnykrnX4kw=;
	b=vSt3nL2F57x/EI3MRxSAfCfdHR54ZyBoH92S7OEhjVcBE9Vpoo2G/n0mkGMxhRwYWkTc
	 SMVKmES6sIH681NrfNUB7sJmjdH3QOAPKhWwotXwrMiD7Bz0VboEkjQDFGkgaw+2cfwCg
	 76kFwm98SB9ejY0TCZXiKV/ceWULbuGc/Pdb8cXGGoC7l44fAfHxalLjVcWlQsy2X4AQy
	 dr2OXZucqX78ekjOmoKXiWAl5ccP73rKiVXTlh4mqniHMwn+wuQ/zrBSnakk3YqI5oZg4
	 CxrukaJIxC8H5tp6M4TmccNBqj+SKwfntFE9smA2QgbyUirZ2haqwDN2uQJH3nC7iJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JtV6vtwN;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B11606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B11606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JtV6vtwN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959842; bh=luTaipiEi2on/GBjMlc0O9UG8I9ADYf9VGnykrnX4kw=;
	h=From:To:Cc:Subject:Date;
	b=JtV6vtwNUqjFrMWP+t/1oHV3BcEhaIKT5ORrgu9tuNlcnvswCAbQRZElUqhRRniBg
	 8Bzj6DzY91Wrc22XDK/+xgGWgCPl5Y5wVA5HkCht2e/U253yghrXNMxgmkP3EdjWi2
	 2kT0NeTgsIEaB798BFUT9jj4p2snRF4cguNJcxt4=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id AF89DA8D; Sun, 29 Nov 2026 21:43:56 +0800
X-QQ-mid: xmsmtpt1795959836td1xfgzwc
Message-ID: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
X-QQ-XMAILINFO: NiQsMKA35P6wYrN75ytmen3AHrF3AKuvgxeZcSF2/1hOrPnNmQc7ErquzYNEGo
	 xxA7kLOKmo+r6bxW8eNFpmRxLpuVK5q9GsIhEppyZ/nqCjXoz0YbtHvOklZyXKrRKm7WLhIMEXLe
	 FfeoP1WPahAKM7Bb9PeIvHPDQDU5GskiMdPiAad+z2zLGhwqA4X95YfAaAsuFgYZclQycGExP3aM
	 0YXMFNuJ553+vMrcVGWPWHRDYrVmNB1KQbgat6yBVDJNwmGH0145+OVjXnGC4CHC2Obgol8+s3BA
	 l1kbGA2+MZqxQhtliqsfKYeQdzOfQ6V7eVGpCmfCHc9Xvhq8GQssQKS0XhBeyitJdjupDlMqB5FK
	 1Taly1ZTpyzU4zUyEQC4RbQm4dGUlrRCH+MtNOTYGfi2iKYpNqMNCs87xyn1e8883vV8pXGblTpl
	 xbFqo+ix0Uusg8FlegvTATNV+RpJqfu7B34R7k7fc2LgLDgna5BuMTL4FdjHvbnLB9N+DKaKTSRG
	 XPpeuz16HBJhgu2kQprzpETkBHpeWZBo2h5qW7p54T5L1PjwZOU7wT+fIyyoDX4w4f4Pk8Gkm96J
	 CSbu9n+XQkKCReCuWzhQ5a14auvdlQap5wNOC3vUFP+zbZEMqLjdrZL1dAiQrn0CyDDd5QKQifqi
	 qOwqNaEtLCYus1Zgjqvaezuo7gLX5w3JhM5QWI0y8C0sElfws/xSYrfDi7z6mLB5udG1A1d53bA3
	 +0/bL/6DmWj5eWdrhA2gFeFNjvMHIzMSrLI0xpkuukB+3kemSglJDvBRJ3RQeCPWV1+SBrvwiq3O
	 +F/uNi+94i/JaUGMKNpW7KGWkckUgXYnjVuaCtCnE1dAuC6lqPMISepgsRow5YbvzFEYQ0nj0toB
	 IOq4NTk0NhGbZWR02T0pr3ZQCfNb6tpSdfC90/Az+4WVr/rzpZgKrTeEVPegSvyETNtZf2faq61c
	 6lQSh2Dg+9gYgC+Ulr/LqXS+0zSfflcALgtouWbYmi4ij2b0JRnpe7QQTWSmeySiOykGcQFP+ktS
	 KqWygvOI0CMvGZvcr2mpuz3qivwStCFwiEPX3EN/c3ByYemCbxJu+Y1DRCDBDHfLbSvISDb/Ciet
	 m1wj99NqnAqRjCo67cRJyng1Qhdg==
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
Cc: Douglas Anderson <dianders@chromium.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM setup fails
Date: Sun, 29 Nov 2026 17:43:56 +0400
X-OQ-MSGID: <20261129134356.1531347-1-1298662399@qq.com>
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

ti_sn_pwm_probe() ignored a failure from devm_pm_runtime_enable(). The
helper rolls runtime PM back when action registration fails, but the
probe could then successfully register the PWM chip. A later PWM apply
operation would be unable to resume the auxiliary device.

Propagate the runtime PM setup error before registering the PWM chip.

Fixes: eb3f7cbee294 ("drm/bridge: ti-sn65dsi86: Associate PWM device to auxiliary device")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/bridge/ti-sn65dsi86.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi86.c b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
index 48b83df9aed61..bbf9491059375 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi86.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
@@ -1721,6 +1721,7 @@ static int ti_sn_pwm_probe(struct auxiliary_device *adev,
 {
 	struct pwm_chip *chip;
 	struct ti_sn65dsi86 *pdata = dev_get_drvdata(adev->dev.parent);
+	int ret;
 
 	pdata->pchip = chip = devm_pwmchip_alloc(&adev->dev, 1, 0);
 	if (IS_ERR(chip))
@@ -1731,7 +1732,9 @@ static int ti_sn_pwm_probe(struct auxiliary_device *adev,
 	chip->ops = &ti_sn_pwm_ops;
 	chip->of_xlate = of_pwm_single_xlate;
 
-	devm_pm_runtime_enable(&adev->dev);
+	ret = devm_pm_runtime_enable(&adev->dev);
+	if (ret)
+		return ret;
 
 	return pwmchip_add(chip);
 }
-- 
2.34.1

