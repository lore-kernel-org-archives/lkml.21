Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255723;
	b=4YMxR9wKjkMgDw10KsGGPd7Era8+9Wms0Ttv9NeecNsK8edUuLZcxukkX+uWMlA99Ezy
	 Cc3albpWtoYdIbtMkU0a18vuYnMdcNFjRrSIxJUvuCpN/kAXmFHA8YMaiNyCqIxPLK7SN
	 WCh1y85hw3+JV+eA90lT/o4vG6+gTVcFEge6Um31wIfFKTnsJZ8RyrWqUa9QVjEmKjhuV
	 rETfSFhpaTa38ER2FK/3Wg4kSNIqeMlrTADyQz3/mTaKYGNaHviUJQWJLPkftrEbnfQ04
	 bKhFobtUK1Z+qKUJfK6l5hvsFTphFOfbU5GsRQc/T2LEp7jgndpd/fFRf27DGe+eEtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
	b=UEX6AGprhrBzRYfBLDCRLrOqQf2oPiIA4MS9SaNIFwsktqq8DXmKs2E457Axm5IeHH4J
	 nw++j7wfxM6NZ1sQMen6e5qtbLqBFs7ev6OdG2LkVGGbyP04w9YZskA4Ew9WHcJ7pMHHZ
	 Ry8svjxbKXOoTV6nS5t8PPEG54+seNO3BX/AIE7Jvup+VlWdzX3Xaz/kGHtCsSuQsk5UU
	 xv7CANUGvlWX7vlIDiEGdb8xhXQwx8jWhZZN9qzUQpuILmv5EilDjVG9VUw7nkwWMr0Or
	 zD4fILSwmbouOkcN8QLuYmvTLUNrcVdIjmUcS3S1r6+L8TtQPtfuPww58i3NJ3zT+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cl1tAK8E;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D73606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cl1tAK8E
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so109250885e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255722; x=1796860522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
        b=Cl1tAK8EiN30nNKBvpsRydWk+EhRkV7OVkvNs7Dy5f5IvPCnbue/ihbXb2Pf8gfCKP
         765S18xa2ava41ijWx7jDArESZ1T/omHZpeVnMgDTjJ5zMDxLIgjFBH/625bTXNkB+vf
         Qu65UwnUcAvvrl+5WytHeHNtRid9Mkuv6PxRbpaEjKjucjRaUwpNlzP2ut9QliYQ4N0I
         Mb9xRCDW4S0VnX8s/MkPOL97n7AtTmkOoZmUs0sierThm082Qvj1Evj/ELS/20uNd3kK
         UmcA17U6q9UrnUvZqRlX3FUOjelSLKh6v71nFYs6fw2LywGpSqbhiC8QcFgQJmTtCZUn
         gaxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255722; x=1796860522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Ew29+h1nCKlFk75SJso3OuVnks/bjbJxvQlZcKvt9E=;
        b=QfGTrSc5ztWM6qF+C9gZJw7NVJHgzCQMPhD4uONjja89QgBnoY6H+HCxBVoTd3ZBet
         +iAHYRwf5jOTK+WwgqE/eAfgoX/RsQa9zrmCPs4e29NTi/sza6Me7QKkGh0aTVx8JJdd
         czDvc6saMGMvI/lnTG098w6GSYqjLw52jKMQ3q3APb01g8x6UMLOLPc5QE8kebGDbWaR
         EODFxitcUbJub7WMEvQnWGcbf1ylB37UW0KgWoRlDLAlNxA3JVJLn7xiJNo6QjVaZudG
         +nIV26X5Pq0i6bmSIuEscjqR/5MDMdIsF8W7bUk1OUQI/y9jscZdr/EGCsEKsEnzMVU3
         bjsw==
X-Forwarded-Encrypted: i=1; AL+hErF0KA71io4sVAs6Qcs17qrJ8RyvCQkE8QMnQuB052LHbz10iaQ9u1nc00rJ6/9qiCrH/cZ03a7KdBG29XQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MB04qGNQnYAtjDWdGAojA529H7p58/QLbkd9SxFP+EDTvLs6W
	qvKuFOOVjczHIBcAQYBYR+5pW8iDi+2GJRC0mU6YJ3Lza72KGqvxsVI=
X-Gm-Gg: AZFdTZdfb64Q1TQNfVdwLdKX3Tvd+KxYvFK6YNxNWPDuZjWnABOYnSNZDycmvzibnJF
	fKYyzRIwnxzTaVgBIk+PBaavFLui/2mHOyZCd2/2b54YUtCcAcoEi/rnr6vRxV2cTZr03DiAR2E
	iPd0YepdUey9FAGtqREEaQgTcKJh5f3D6t2BPO5wXmVaie8oZLAgaXQ4pVO8zkh/VYgO4Ya93az
	VdJBTXoB+NiHltuFUyBeNY+hyNn2UrcEq3SUnF3pM40Yx8ooCCbMnlAHIetPys3is6Xg0O410LX
	npB12ot/mSK8+rtYBop6KA76a7jL98hqtBuNkoQPz7NPLDj91WiKJlitucuqYcMFS3pm4S41YuS
	kDWMU+TytxTSpOwuvrqZnAXxEWr6yyfDudPoQHyVRufAuCds5SVbhoC9Oo1IRKULu+Yr93RCCnK
	a89r/hSOHAc0panE5FqnUS//sfDp/i4llp/KNAw9Wxf8y1tXxGBNmAyE6HQ1naSoAxVrVioV/ZQ
	Kk7Xbj8IJz54zN80xnU/oSeCq1QOaYzYg/3gWp96GpLkFVQYLj6j8BjxVifLAOZmpKCjt2nWg8+
	zdggDuwXDL2044iz1F3xvVx4EllZprSnfHffTsbhwEgPQWS9JVaxO1YGbc0ZDQe+uytxFmvAxfS
	tRg9k/jzkGSg/SqI0TXgvco+UsdA2LA1K/48e
X-Received: by 2002:a05:600c:6383:b0:4bb:c0b7:6cb4 with SMTP id 5b1f17b1804b1-4bbc0b76d82mr250541835e9.11.1796255721676;
        Wed, 02 Dec 2026 15:55:21 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm25105385e9.13.2026.12.02.15.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:55:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Lontium LT9721 HDMI to eDP bridge support
Date: Thu,  3 Dec 2026 00:55:14 +0100
Message-Id: <20261202235516.10007-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This series adds Device Tree binding documentation and a DRM bridge driver
for the Lontium LT9721 HDMI 1.4 to 1/2/4-lane eDP 1.4 bridge chip.

The LT9721 accepts an HDMI 1.4 TMDS video stream (up to 3.4 Gbps/lane) and
drives a 1-, 2-, or 4-lane eDP 1.4 output at RBR (1.62 Gbps) or HBR
(2.7 Gbps) per lane, controlled over a paged I2C register interface.

Patch 1 documents the "lontium,lt9721" binding, including power supplies,
reset GPIO, OF graph input/output endpoints with lane/polarity remapping,
and the DisplayPort AUX bus.

Patch 2 implements the atomic DRM bridge driver, registering the DP AUX
channel (supporting both Native AUX for DPCD and I2C-over-AUX for EDID)
and populating downstream eDP panels via devm_of_dp_aux_populate_bus().

Hardware-tested on an NXP i.MX8MP-based platform on a v5.10 kernel
(driving a 2-lane 1080p eDP panel with dynamic EDID mode discovery over
DP AUX), and forward-ported and build-/schema-tested against linux-next.

Changes in v2:
- Use of_drm_get_bridge_by_endpoint() instead of deprecated
  devm_drm_of_get_bridge() so bridge.next_bridge holds an owned reference
- Fix off-by-one byte count on partial I2C-over-AUX writes in
  lt9721_aux_transfer_i2c()
- Set DRM_BRIDGE_OP_DETECT unconditionally so fixed panel detection
  overrides upstream HDMI bridge detect ops
- Use designated initializer in lt9721_i2c_ids[], switch to
  devm_mutex_init(), and drop unused client field and headers
- Link to v1: https://lore.kernel.org/r/20261124191803.283266-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Lontium LT9721 HDMI to eDP bridge
  drm/bridge: Add Lontium LT9721 HDMI to eDP bridge driver

 .../display/bridge/lontium,lt9721.yaml        |  169 ++
 MAINTAINERS                                   |    8 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/lontium-lt9721.c       | 1637 +++++++++++++++++
 5 files changed, 1831 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/lontium,lt9721.yaml
 create mode 100644 drivers/gpu/drm/bridge/lontium-lt9721.c

-- 
2.25.1

