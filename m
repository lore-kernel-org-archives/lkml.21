Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997426;
	b=1FgUe3bxQsEaIDRtB7MX37ze4NNx8Hzhxr+MtcZWMSJogfHBcMmfWmVDvkQXsvl9rmyp
	 7Ufaq9nBTtNorB0tUVkfGjseRm0Lx8AanJtjJFQungdp/EePHA6e2zuMEqG0pfBdCU9qR
	 VZW873hkWfuy7zqSJcawgTPSTrTCZP+ADKTGgdDxidlfuDMs9KavBU4Prp4f+RentpmmD
	 dxrI5NtfzTOee0rx4B1Gq5UewCCFTJMo3BH4BDcc3padrBuhO6dP/wmltAvu/i1lC+0n1
	 PXqxHpj2R6rY8V3+oCczjwNFsYVfDq4Kg+22QJykQ55b2bswbcDYxsx41N4/tq9JM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
	b=5PQJBWFMdm5ZEf4V0khWjqa38na1M9WhM3fuKhlAImTPgvEScn4FojADlXUD1kmf1g5d
	 kvkvH+wgxWJpsKjwdopZ/wVZsqvfTlVI0iVs+fiScSRdXRUoxiGjDHJgNjyGucKTskTck
	 j+eBmqfXbqdZ2icSvVrHVC2DySP6xuRDYdWl81krN8kRlTA2PKwpgjWAC2q/ST8XNGFdv
	 fXc32FmhtqTkiQVtPvbZMRfHWJv0rMxWS6Tr/VXec5ADi+pBv25V7AFwM0DwqpWRrxQ9s
	 n8GL2y372n+DyEDfcNcLOhNk8BLNBAX8+KCZb3l7wC6vKpeb3HBhBnwfNhJBx+9JdYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TtvvijrH;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64FA606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TtvvijrH
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55b2b09e44so155859466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997424; x=1797602224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=TtvvijrHkqfvOt8VI6972cqQC0q4kIY3xHbQD3OW0uF3X3Hs2gNubTNZRNII0gctU2
         +/a2hEm3IB2BcBywhU4+1hrztyqBJrE26c3NXRjpbxt1KeEVsAf3IhsJPbh6Lv3qlRTS
         zt1q7pl3VKlyMLp8bmKrvSapCqbfcIwtcmgwI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997424; x=1797602224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=mOV3Yf0DEG2DBnPMTICZINJwa4ZIQZP33iMOu7FA8ikCOXvhauVcvpBj6/EAegd5en
         +IyKWEM9ghuMaeJajLIAeaW3Xx/vkYo3kH/MTC5LyUpdWbcTPQdTeg9HmKRunsXMWgSk
         VTSc64IegCnOBS7de2WKe998pFvnjaEI3EVTp0Kz8YSG0px4VI43GN+t7ZOfkxggvwQD
         UUxrHpwKb83FarDaCCbq8dcnNlH8EBmwxyk93VMiIyNzUlHqJ84thtw2rhAvo019MC/1
         U/YWhp3AP3ojtLIjbUL8oUtCpZ7oDyQ3HHuRbx0xD8X0dN+Ve5jyk2oTGmeXY+Cmtnzt
         xXOg==
X-Forwarded-Encrypted: i=1; AL+hErEcRnq7i2vZ2GZSfmw2oDQrGVVG9kf3Z8qDBIbLIh5qAHlkTGxtmiiyl8Hxqk97wZvkmhch8flflvL67QI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDVDCZIiEWoF0UIXq0dE3o49Uux+skv7M9pkC4x0Gv/v2opFie
	plVhV+G4gRIQ4724HMqpgt6LNIhLmr884WMxCxwPWvIaOO/+Nn9ICVxEyEUSnrv2FJ0=
X-Gm-Gg: AZFdTZevnH7CjaYlKZE6I9W8FStvL+G4CY55/vtStX//DGDlhJBgA22gYh1IUN5H8rT
	Igf17JH0KHsS1rn2yf26VOf6IBr9+GJPtn+wQnvBXBjua4Z/A5SjdsgVXM784nMFcmHgxIV7wh0
	5EtfBN3zG6//950dW0Vf/1jCPyw82HtlwkRKh4PxpCukN5127CxyU8RdfTC+iqKCEd9cKTP7uj/
	EVLiPdpyZNevAMZM9vQ/qa2HZ2oCqx9fjhLPcwm9dmdabKVFrOtsA6bR1valq/futk11cEFEKdI
	1Zubztgcul0mlczmsiLNe5HaMaMa3EHWq89FSZYUwpenPzLcuXt2UEviBhn+C7gGF8qjNvgLG5/
	xoW3p2f7vFQxFLWrzC5omAPyh1JcMN5rg3ERpVv9Bc1AHr/41JZ7vSZ2FSswMVI5ZjDstcLcODE
	YAjCbWVHXtrKla1I/nm214jmnJE0Gd1cRFCZqcC9DPrmS+uiXHtx0bYsyx+pJeYrUdCzBc+cobk
	GkrAg7VTgaZ8PpIZlLRc43rsniOKZRSVl9BujC+KmaioX/8il6V//FTNUjd5JGbekR2I9OOIyBz
	H/+CSHGBY27lncOFCmcAUjHCQNvn/sYWjtF9jF00bhH9dnaMxseFw5XIXMIT32FneDwFl7RY0No
	cPiD5Qscw8safx75UlIEfdS6clUhDJprj2uxCLTB+r6Jmwk+ZEB7WwZCVmnfXo42dzXKHqkaqfz
	oNtl05MJh6xnQTUh7/LQg1Iz4+Ld2aLV0PeWFhogZe+G6HmRQ=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr201824666b.4.1796997424055;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 14:56:52 +0100
Message-ID: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The driver patch adds a polarity quirk, so that it keeps
working with the existing device trees. The DT patch must be applied
after it.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board, with the old and the new device
tree.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/

Changes in v2:
- Add the polarity quirk for the existing device trees
- Drop the Fixes tag. The patch must not be applied without the
  driver fix
- Add the polarity quirk for the existing device trees

Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpio/gpiolib-of.c                                 | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 3 files changed, 13 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity

-- 
2.43.0

