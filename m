Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939338;
	b=diB+At+6q6JEN/ix3P7CDJtl1UoTggaG6DxnPJ1IBGT3ek0liePPcf9HEneI2RBChPZ5
	 Kpf4Uu72I7WRYwIBVqLhwdtCY/+CE82WZcKm1NiurqyLb9omt6IODQ0jJN72VBiUwlipb
	 guHpe/V0MxjpeDkJap8mTc/wbv+li0J7sA5KpfSkJmVZELDxwVXiZF5OledQl+jVBpkfQ
	 hWVAcmwQ9EmwILUpbORimHlEzwqTtCTMjZ2Y8XNatHOqE2yNrzwBwTZ4LQ0vpiXWQQmwq
	 K8hEt3eDcuUK4jS9iEoqP4DodHPmE9MEPUJM95s/xGxHYByjaT9yuj7zu/VEPzQ6SyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939338;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=qBGbKc4fnNkfv8+27SRvki1Gt1PnYzmZW1iaIPQ9gmQ=;
	b=oWwtFtaBR/T3/o9gITuTjZLQrnJLb3KtUNCoWHT/H7jERvUP4SyMGNF08p55SANUPfgx
	 kFj0LZDBF+nE8/nHaygFlzTHAlf6lwTA6BHIh9mrwOkbgRzuDzDsSr/OgPiMifDG+JurK
	 GgVd3BBs63+0aY8ho8j2/4lPkvH/4DMG5s9kbFw4JIdQ9JiEncjrf3mUhA7LvF2k05HSl
	 wC4njZJ9VgTosl1uXmh0jxkaSQuxjDW21jfQ5ztESIVEMNnD5o6fg4yc25nO8b5lgKAae
	 VZBwTnsC7TLkQeqGoumfjwXOq+mhhGdzTC13LRetcoR+JGT7ca2J76mgf+JwWsaUHRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fUx7DIBb;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530F5606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530F5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fUx7DIBb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AE2C81A1A27;
	Thu, 10 Dec 2026 21:48:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 697F260861;
	Thu, 10 Dec 2026 21:48:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA0A211ED1317;
	Thu, 10 Dec 2026 22:48:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796939329; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=qBGbKc4fnNkfv8+27SRvki1Gt1PnYzmZW1iaIPQ9gmQ=;
	b=fUx7DIBbJqT1BRAKv/uCi7WHan11AIvX6KSUh6Aw3VwU370eif/v/ne95OpzR2SEwqz2BU
	yuW0SbFVqHk6ktDOl9unedDYWwhO1Wm5iOjvPTJcloFRjaGC/LSFBJ+fsrri0ZsOYNun/R
	bBux9EU5TerGeBlkjkdy2VXdrVJtWTFMfHCgJTbH3Freb4LMC9U46pciLhR3UI0MlV2G10
	uFbK2L7qiBPbEl77MotpLvtup2L5EkD40rwIScaDeZm8W/Y4+1Yg/nDnWtEqZmCRu9grUO
	F3Mgx9j9N4E5ECUQ4KY4mxXswbxfVx6gLoYoH/HWMML0sy9+UBeR8/WdsMj3Ew==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Subject: [PATCH v3 0/4] drm/bridge: ite-it66121: use bulk read, improve
 probe logging
Date: Thu, 10 Dec 2026 22:48:30 +0100
Message-Id: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOQQ6CMBBFr2K6dkxbBMSV9zAuaDvFGqBkWomGc
 HcLLow7Xb7Jz3szsYDkMLDjZmKEowvO9wmy7Ybpa903CM4kZpLLQnCRg6EOXEznWBRCCmh9AwN
 5hYBEngJU+qAt2kNd2pIlzUBo3WNNnC9vDnd1Qx0X77K4uhA9PdcfRrHs/siNAjiU1hRVtUeuk
 J+U97F1/U77ji3BUX6UQpY/KGVSGoWVyutM58Z+K+d5fgErXOLvNwEAAA==
X-Change-ID: 20261015-drm-ite-it66121-log-probe-errors-9c8cfef8a7f7
To: Phong LE <ple@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Julien Chauveau <chauveau.julien@gmail.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

This small series improves it66121_probe() in various ways:

 * use a bulk read for reading the vendor and device ID registers
 * log errors in ID reading and matching instead of failing silently
 * on successful probe be quiet on !DEBUG, more informative on DEBUG

Note there is a separate series fixing probing on the BeagleBone Black
rev.D [0]. That is orthogonal and they overall improve probing of this
chip.

[0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com/

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
Changes in v3:
- Fix various small issues
- Link to v2: https://patch.msgid.link/20261127-drm-ite-it66121-log-probe-errors-v2-0-dbe9b5a3c5df@bootlin.com

Changes in v2:
- Split patch 1 in two parts
- Use just a u8[4] array for the bulk read
- Link to v1: https://patch.msgid.link/20261015-drm-ite-it66121-log-probe-errors-v1-0-7fd6994e0be0@bootlin.com

---
Luca Ceresoli (4):
      drm/bridge: ite-it66121: check for read errors reading IDs
      drm/bridge: ite-it66121: simplify getting the chip IDs
      drm/bridge: ite-it66121: log an error if the IDs do not match
      drm/bridge: ite-it66121: make successful probe quiet

 drivers/gpu/drm/bridge/ite-it66121.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)
---
base-commit: 4265ca8f2638b4bfc6868ad49677089382d2df9a
change-id: 20261015-drm-ite-it66121-log-probe-errors-9c8cfef8a7f7

Best regards,
--  
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

