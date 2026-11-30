Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042846;
	b=TN5TkHVDJtxWwHuJABsSCrshbl2U/g0DL94+lMgyIVBDgwqV9R43m/KNEoYr5kY1Zmbx
	 XTouGUj+t4UJrDtG8I1h7pUvv9F13K2pmFG8iZWAmNe77zs3Y6Zt3Speod+ayoDZ15Aw9
	 F16OJetN6Myjwf0Azai1rG0OqzXsUV3yzCTd0tQ27GHrjB2qJRRHHnEEolQFpoiXR11EO
	 UVQUUpWc8U8z8tGJcVnw8+wf42sctVMzPsyxdfWaV7hlBD/43dFXKAqmsgZjbh3KVgcfY
	 Wb1HXrEMBYBfH5wyAX2HPxjaAx6rxjQU+7VSSM2wUNfAohzgV/Hh96BwUx76Vyb0e0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042846;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jvFjoD6cgtieynY/fasLOalEkVr0Yte86vD9Bu9FMF0=;
	b=auTXWMGU3gMLIGroRfZuBtQeSftYD84tvfUKS9VBTGwtWRRnjhSlaUqiG1+54Gulqzyg
	 a23tsg0xx7a0M9DExvqkJIEBn5YPz42PJfUsHihr7SJP1RTy1VbsQDOE16vQJTI+LJEiJ
	 Aexsx6lDiiP2IeVZK8hCJrLMLcGVgT322ZdyLYZpBX5k7Ik9OgQpaLn2w6o06cHfILycy
	 Ffz34snayJVk0hPJZS7iTh2JafRZBN1hkzpYRRLahyeWRs5Y/f6DYEbIfW8TrbzWsrhfc
	 PAsCCOGX+Zjyp7Ko7pz64K/wNF+8xE3io2C+LNm+RMp6NS/3BV+N+FQPQWt0EGX7rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="OYgm6f/q";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A05C606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A05C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OYgm6f/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jv
	FjoD6cgtieynY/fasLOalEkVr0Yte86vD9Bu9FMF0=; b=OYgm6f/q0WbfVlP/cn
	K0Ve6To1oZ6GiuhILORimjHvHVhGAL1jQDO8dEluMWtF9CfuD9JoIv5Bml/GU4nj
	QQz+JA1CRWgJwSUGSyZrD2MSNqz9Yceiu3F+h2gAZIF2k8T22rvYfm9qjDdmvnOG
	EBa4/89gcDsr9Yat+7nXwHDmY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDHaqIHcA1r290iJA--.9160S2;
	Mon, 30 Nov 2026 20:46:00 +0800 (CST)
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
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] drm/bridge: chrontel-ch7033: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:45:57 +0800
Message-ID: <20261130124557.74914-1-hppiscas@163.com>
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
X-CM-TRANSID:QCgvCgDHaqIHcA1r290iJA--.9160S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW7uw1DKrWDXw1DZFb_yoW8JrWfpF
	s7Ka4Yyrn7tayYyF4UAF18WFyrAanrXFWSkr1DKwsI9as8ZF9rC34qvay3t34DArs7Grya
	q34kWryxJF4UAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRm2NAUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gg8BWsNcAh3SQAA3-

chrontel-ch7033.c initializes an I2C regmap using
devm_regmap_init_i2c(), but DRM_CHRONTEL_CH7033 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e7f12054a1b9 ("drm/bridge: chrontel-ch7033: Add a new driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b0..e009cc8 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -52,6 +52,7 @@ config DRM_CHRONTEL_CH7033
 	tristate "Chrontel CH7033 Video Encoder"
 	depends on OF
 	select DRM_KMS_HELPER
+	select REGMAP_I2C
 	help
 	  Enable support for the Chrontel CH7033 VGA/DVI/HDMI Encoder, as
 	  found in the Dell Wyse 3020 thin client.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

