Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261613;
	b=jGEEHUgp8WTt1jQncQm5izlSHvlQ8oj0VlvhOdrIS4ilJehWoGwOcGcINxTJ9lzdub4w
	 mkKIHkLbmoiR1TCYBi7HIhPGO7/pd+Zy8NChM5sglZZyb5AI+Al1062JMo6u4itqHGpU0
	 htKmgiT+JdAEn9ASdTRiKtTjr0wh8ciBdp5x9hj12xgGoNVyShy15PhIQwoZl9VFgdwpc
	 IlE8Q6tN52s/vQg9ZX2h2nJfTl2ScPkHP+YfO3ky1IuYf7Ekcn1FGThb/fdfCd3vDKNLd
	 C+n7ubuybUymLPYgefnUwdXDWN32mPOnN0HaeYsPMy9ORZSQiDcfH0XTSBWtDyDsRdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
	b=TrOEjDlmDH3wFqTWDrwQA1nvXyaPs/zlenENu+tt2hMVxxjIeg+qZP7xO3nS8U5X0YuV
	 HJBNFCQVfrVX/fXFQmgF4S6f3b2GAIcnS3M87lCdw0hB1lAeVvZEzKucKbnzjgKgPLLz1
	 6bYGQPX2sJgEh66jpE8gGZlWRGAB2Te3aXhu1EyV70Os+pRbnEQ8cUDyf/Qs3K07Mf8JS
	 vHn+s4pdndmCojSNR+9sbkS7nFcqSvkhY2/9pm9abAvrIcur8II0KBtwIsNlG5zg9yUUS
	 NWYgFr4riFu2sewIuAntF2cHPbnreKd94Q0o0uPkE9Z6CPnE/orbA1LDqSsSCPYhZ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu6uUsZU;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6E3606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu6uUsZU
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so8451349f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261612; x=1796866412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=yu6uUsZUyCCyyDW8o/H5+I4VjG5gpzCko1fDp+8J6UqDW84ZVFqqvbT5T/6xEPiNnP
         TJaXi80eIYPXnKmJeZ+U8g5VESgvTLHSYSn79L4TnRWOZOi+q7MBr7N6CwmUKMuKw92w
         7y1c9eZJ5jSVSA682oNDRVoophbtZugaFPsTd6ZphEEMqUMS1cgqE/tM8eZ3XBC1UqZ+
         jLZebOOQqcJqX7HgHA5CU9vLRbRxgpgN1cozlHtI0tOSil+/GisHtN0lzwUPMwt+yyfK
         D3ZaLbzOXIcOyNDI7jlYpQdnHZvvCPN55s1lfv1alrnezKxfQnpCtcM8eTawuDeaf+Af
         KXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261612; x=1796866412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
        b=RgZO3LPsKQ2V8uXGKYpRQ/TNyMMsaYV/LuBynzMKjtZIwmmSqKb949ZKXms2VfLOUm
         uyBhI+tpcmAaVNaHvSEBaDwE2h2pYIDLiWegkctjdsYZ42NuXh/jWq91kIFQGZl9p+YI
         tZWLTHb3SM66iPxO5yQAibijTTqxpUdpAib2zwTBtZbnz/RtxV0VQ3dA5VpXr08RDtEa
         smaFBPoLNQTCvhejhXaFaL0gFWZkXALAN1eYCqGKRNUBsYoNXni0kFZgrsWc2FT/9R2U
         BukO8EujaQGhMN41A96XZiqrTrzlPLK8vGxStjP3NuqBJCFWm34xRsDEVMyqD34gcsaM
         mrPg==
X-Forwarded-Encrypted: i=1; AL+hErGYutU345tO9LNjXlgHWiUTvk7iP/YMZ+9Ar6iA9y6W2irp1JHOpTqc0JfqaPIwYj/i2xxich1hqRv3+8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y8inEUaKeJIrSVGmhQ72A4ApG1/J3h4LuwynjQLFa5sdnJZeL
	mJFtVzLCPU3Ob4HUq1O9ZW9R/4Amk4L+MOuu2qXXkChv9xyCTBByPFk=
X-Gm-Gg: AZFdTZeplTeh2h2VDxDDkJvLl6pvhGW2M5QGSRxHYcHWmElFFM/AWGNmTYfTL8JAogn
	/kdqWmVufV7qkxKUqRZ5x/BbmRo2upqY04MFFc00RLIwMd9RlYZ0MISYbCSR5ftd91DwJZKP1GU
	edzbF/9oHsLY/XplqPdiC9c7Lxkiqiz1ShWwdQgsnDCu1XhWWJ1Itm/nGnEunVh7ENuoCZ0y8Dk
	2dWfAYNcpQKE2WAt2G53p4CYthjRhMEDudT+8FcjdXOQjsMTSuAuNUfgHXSkmSj3mEtoyPbsV7K
	dRJsKYEjS7Zw4KdA43f8iGV9v4hbv9V4h9Z3/C+2ttw/StZtwWTpmn7jt1MAVhyknA0jnw18U6E
	UOZvvRjdsfGjCw6a5sQ4eMLLseUfAfqEbpoVDHdkZRvGz4SYPrsC/RiEeGtXrZIGHQQJd4J/sLn
	6wyENyFaKCjQu7r9Ppylcdmdgy128SNNsXR64UbLPY22I/rTYSV04cI4eZ0VGVzU6/0kbISVPmo
	Xs4o8bbWt1T/qfTm6diQu2ldEa7RqL8XYGyXCTQ6O+XbYhrIdBj9jhYzpQcSev8AxkG2WOqLL0B
	waoC6UT86Wf7fQtpgAzvERvDUABYvr8MaZI6MihJTaM7wuCcemkXCKD+d6RIXezFqzMQiWAmdyH
	aLoym0tSGjD0ERXjtzxDjR2S/ntlwK4uhf7OfvA==
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4abacfea2c9mr85870834f8f.4.1796261611616;
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
Received: from localhost.localdomain ([193.207.118.159])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm78226989f8f.38.2026.12.02.17.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:33:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Thu,  3 Dec 2026 02:33:22 +0100
Message-Id: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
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

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1907 +++++++++++++++++
 5 files changed, 2186 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1

