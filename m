Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429506;
	b=wB9ph1fIelcBWD3dv68VfFkdxNa1nS8nf1Ue14igBYc+gOkFBYBAR/CJEaWItP4OrJHM
	 8bUt07bWdQEKPi5qKsUQ1A/hi4bF/41YaqtA2y9a0jvVk2vkReIlj7IsEuWkbFCVDxUUq
	 QsOQrfMj7f9Sd0Qqolmtlos5B2TfdltgHlYRI6Ou8wOp/hL8viylQJRTDyVpWTriwvSDY
	 LcL+EQPlZ762LR1tOu+QfnTQtNqH1DZbDjjm1gZQDk7jpqNEled+NzBGJSDNgixeTkLmV
	 EK8lnHYTKzDwnoPyxm6xYV2EVq6cRALYyvzZ7uyRwu0gkIFC41Dvlqdxz7q7lMiVKKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
	b=XRNFJKs6fiu+7udeYOuV/LZH2yBYx7m1wJYEU+zDe6MeKhPr+vref4CB4JsMmSoi5T1T
	 l/YlkwH/yJu9TS00UpOAPgOSQnIuwioJoh0VUPyIRgyP4PGK6IKQZZ+jkl5DUDBuqUvbI
	 H5G5wjJqWpCdII9R7vzK0csn1wZ/q4Fo0OCw+TiGbE2qxA377nPvV64pRdGlqp3H2PLdA
	 8YkEkvQ55VUCf0kgLKJU/NvEnzd4wNjhqtSmXkvdwoj6QaE+e+bI694nlfajw4aOb/nTp
	 x98jCm7TixrmWLRU8qY50fWLSdRDqftlu+dHS0uHl3YBehoCKSKh6l4g7VMnDMt2XHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvZxWaF0;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E03606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E03606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvZxWaF0
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387609bc451so27910eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429505; x=1798034305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=qvZxWaF0gqlvnLAMV69lqGBxP2LsUIBaDjAZDeqYoi+GqPE9mW2qWqJsHpLLx6CioK
         awsoEZnTLt40hjp6MkdXPyyQZBODHscDs3YY76y+aJ6pvifrwtv2pJibYBvZBoTcsOH4
         Lr70wRdrx7/6LR49IiOVqOuoxOOwfD++SwfmiRCBLCn43MlkLU0w3dneQJbi6WtVEkrO
         EVuciFB+Y+4mCMcGjzQroLd53qQwi+Q6i4s8sQCcibX6Xnv3+PK3b6ddPD/Xmt+TDOle
         I/RFh6oVo53vEmsQcB9sTO18bCi4zEjrJZEKpRxP1PHj0DDkRsYnMu7VjyfX3+P4t3/w
         Vgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429505; x=1798034305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=g6I6NdbJAytwKe9mtwt3ieJRhx/P0bho8vvCUIYBypBp/51u3h1LwEP0DWDrUxzhb7
         xtwSbH2ZFemgKmHoSwyLawVKBGmrXSAqMizaN5F1ZIhRpJjhoGrjibJCAmHptvtt0ccG
         7oQ0CdsSe5cdHEcwdlKmkqTa/ZRAp5XCocR4OyFfnmmrdItMgbBaGXXPeaF6G1bVB6do
         xeZwyAKHbBSZ4sFjqteFwURIRx7KTNlf0wTVpkdNmLDRuhjMcK96/Eoa5yOvCn0X8emC
         Nv4gTD+ULs33tcmteTMHSu9AO7zvkNvWJVHGPw5FNNAKTd3RK26h5d79FW9vLuBkJEWY
         GN3Q==
X-Forwarded-Encrypted: i=1; AL+hErHW4tf9X2KSMZC7nSd2wY8Q7jAfmXSgx+0/7jXJUhcbp9SbAetSwbg6S3+sF7Gw8G6AC4PG+JO5O5GfRBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4lcoWHUbJVI+45XI8KNMQrGA5/GCQx5DjmWRFt5uOsnbMylNn
	ks5O+9+otLFKKaX74TKt9TrzMAamjew+E5zvBBk7NE7vIkhRHCpGcCVT
X-Gm-Gg: AZFdTZcHnQpn/6Kd16n5t9ZTvoVL6VGhRrnAErMVsKIq+tfZ1ncc99jP6TpGJQjpfD4
	pi9gR8le57ZI874AUb4Jy7DtXF7b5y0XvvO0+c2hXlT7fuDfaxUvM+8Tv7alwVzHo9A41xAiOCW
	lRcPeQWvT02ikKAOQyY//FLGm7SL4i5s8McL03IX4t3409wNQjKGSF2qBeCeYUs/5Ib6lT+HCZU
	ExzVomtUsrIw6KfxZRoW5Xk0d9X6hGbvWX4pnd/sSC5/2n+GjKU63YZLy6ny2ec5aoEhKiabvVQ
	tkM/G98qUyGs+tmhJIxtfykxCrg7zH49oumEa6mmSJFHipfl84bzvos41Alstl7UUdUB7UcpKkB
	cM0PaT6LLNqRS0KUYlE03yLDk0nBrZiS1IkISZzFNSRMuFI4JGFh33onxU1ORoAwle/yjGPtQi2
	FFN8B2J1kW/Bt2lNoNaj4/ZUAP94FA5XG3sSomr2xppgC9x0DV8VSi4OlUoStd20XqkGhkYHGSg
	pxAdIIOrwVKocShWZ60cXsjTMCRlKyH/ohhKC5HCI2HPKWNYmabhQD4645C/YBkkkLnhUHM2vDA
	r9XrM3SwDpc/pCzPwy99AmocLI8EZfHsc92quGVh7l7vrsXm+J4mGRGzKb+kK8AW7WmsRCEYWMi
	F6olEQmwilr5h98DpiJ4D
X-Received: by 2002:a05:693c:2298:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a6578d116mr134459eec.3.1797429504483;
        Wed, 16 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 0/4] Add the YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:53 +0000
Message-ID: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The YourLand CodeBook is a 14-inch RK3588 laptop. This series adds the
YourLand vendor prefix, the board's binding, a compatible for the
Bluetooth part of its BCM43752 (AP6275S module) and the board's
devicetree. GEDU Tech, the company behind YourLand, agreed to the prefix
and to the board going upstream; Zhang Yinkui of GEDU Tech is on Cc.

The BCM43752 compatible takes over Hugo Osvaldo Barrera's posting from
June, which wasn't followed up: per Conor's review there, a binding
entry with a fallback compatible and no driver change. Hugo is on Cc.

Tested on the machine with a 7.4-rc6 based kernel, booted with this
devicetree built on for-next: the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, SPI NOR, Wi-Fi
and Bluetooth (on the fallback compatible), the keyboard, touchpad and
both USB-A ports (USB storage), the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording, the RTC, the lid switch and the
charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Weihong Guan (4):
  dt-bindings: vendor-prefixes: Add YourLand
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../net/bluetooth/brcm,bluetooth.yaml         |    1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
 5 files changed, 1403 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3

