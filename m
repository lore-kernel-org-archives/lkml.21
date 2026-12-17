Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526372;
	b=VW6tqRi6Ii0dRoA5xzbQt1xTE8DN0PwuPiUaNAHgPDws0/pBF6Xu7+uuUKOCjM4AAi+h
	 JV/OMvm9c2f1QrQ0RUb9onjEZIXXtPGUJppUUxWkjAPBoM2g5GD1s6fvcntS2QfaXbB9t
	 qSyspKYtqu1lxmCtrpG+B79e+XBxwJk8ehs3q0yjwP7CmlXTnt1GjcgaJuFH9+hwxaSrB
	 KIifbzZtTaqTgHSKdUqCr5BmC7vfymF2bb7dzF+eHnB3hoxCytmGIcHdGn9AHs+fr4cn9
	 68iOfts3vbmMGBBd56Yml44hd9ANSCSkXWzACUzTB+56U+E+RY2YW8PXevQ699Pqgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
	b=z9jrie9UmSjThiwreYizAbSaxyz90WfLlLcs+jFCRhPE8FCR3no3cSfXQDXYckjwxioD
	 rMWDgW9sRlnjuTT+eR4h+cCsCKV+eZh9HTmodorrtGZVrPuu9sR64zdE69H2dEh7nUOPu
	 zNpl2xAtbJRnsd0msA/DZDGuqypZmnBOa+WORV34ATiZDE7Utyw+JG/1Q7LohVi0ffr+8
	 yeObHry4nnoJqbgR5NPAFmIz5uuh6t/iV8oK0pk/ruVKCn2hCR8wSEQYxp5phdCqldPo5
	 gLkHxYr9yJRjSVAzh2hkKSapANBe9zTc/ujKjmhspS4+h+RllZekYAyR88U7RS+8rFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRfmaJp4;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE70C606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE70C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRfmaJp4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so12637eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526371; x=1798131171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=IRfmaJp4K3R3xNqnyhwuD8+H62HuLXb/jC1yiQAoOHXI+BNKRDsc7oCwrwvafxeJ9n
         fVZqcWvJYoZlxoL3I873tibbj0UKpfUIK9T79g8wR4AZLnPh4yJzLJkNivVw1gAB0RK7
         /78ZGhxDGohGtnn51xlK83vFO/VFahMsdlinDyebycrA3QfhcBiYR/Mf9PKT08TwQOtv
         cEFxb9uGESWsBy4B1rAg5YGm9C6KvdsvzipFQ+kfFHORJn9ZpEg/hYjiOloZ+KKm4oUl
         bHKElNZtGKhbWyRLf3Iq9BPEuTywuaFzqdhBdKI1kmbpUNh84pve3D7MjDKZoGZ88zE4
         DgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526371; x=1798131171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBmfnIMnj7dc1G8/tEacb1KnkjBuhdGUK/Xz7sDp298=;
        b=CTWxSZinLzRetIZWdKjQnUCf7bNFkHVl1D8pVUCl39b3U+5vuS8k0BXj7GpI9z8VNQ
         WAHoTKiREmu9qEwRP+mOgS06gvoslDoHvSL3biZvo+Uj6aQBYdJrwXFcqmvoPHIehBpj
         6NcOJXJAbKahoDi2gZyF4iulV3t5V9BvPKUbary3KgSCMaU62HSNNYU115/Q52AOIWMv
         NCzfZamgxtzZ4TzdipPBtoEWgwcov32ZXZ7SsGLbLqfijQz4P9IKNfrsKkI+77khWohS
         Qlg+LmCqfD4PGT3sxRaFkwwakuawkw38GS7IeMX7ytXEUtbYEyeD4wDNl2rfSNPkeU7I
         oRcQ==
X-Forwarded-Encrypted: i=1; AL+hErE7xo3Ppkj37aGyBABABGJlaWlM8GuaksTpI5DbKHnCoREF+5eWuUDRS8mHdiFXFJZU19qqVD3dqNu2ElY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfHZp7uxrBiHIGWQZ8+yc6jhZs6zNimQD8HEZ0Q336E3rjABiz
	jrp3ESIw93UGxYOFcxpMEfPl/9lXMmcN/OD1ryVEv4Sh+ZiSJYuVLUcF
X-Gm-Gg: AZFdTZcO7inE+sqQLcUHy0O7czrfDYmn8igzHcSVOfTYxwgCPs/BbgB1hEs7YR4Zj+C
	eXP86O5/t8O0ZfeappVxyUuOw79Gvo096HnXKyDFZTT6ei4x2ALPWS4rgIZvg1PGdjQE0l1T7p2
	wA+qfGDufjGKVPSIaDd7Q5b1b+IWqxPn4hm0hCdtystT2SNks7EhL7qwY3dTpyArxWZQqrH+OlK
	WjmNblOoK8upgssgiXzDM/luzbdC1XFC2R8ZpXlsYNW93N1mNSM7ToRZTR5Iud3XxTfg3EFayza
	bItMklH7u2TkKJHA154te+ODb9HFrxCBR/3x4J1frgJaSoEUUgFD9ikCSspnh7iwIbK8Wr6E0an
	0igCH3xl+RvEKDVav1JxEWBIl+r4zwG1Ho+SuSeSroRu7HpdzFcYKVURYukc5Tj2th+HFek9b6j
	fx7i+NLBN7VwN37QedmRp/u73JzUPLopUKCb4a+V7SWa2dqF8DaQC6IAbpz9IjikOiBtDvQimQB
	JeT+dK8mMohsJ5yuRwdmol4r3VZyAHGcW3w8YGrY6cxMdUJw7d88QjidKWKC+Qss/7KN8wssm/n
	9vq/+34Zo6g8w4TM0a+d3VewZiI2FWU9trrzptEbyXXbYEYdO9IbeRfscfkaelt0BpTucRCBpzu
	ceofmI1iIWT6PcuGmEoOozgQmrVZ1ViWbRZDkp6np4w==
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3160309eec.17.1797526370736;
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:50 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 0/3] Add the YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:41 +0000
Message-ID: <20261217165244.2284702-1-weihong.guan@gmail.com>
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

The YourLand CodeBook is a 14-inch RK3588 laptop made by Gedu
Information Technology (Shanghai) Ltd., whose brand YourLand is. This
series adds the company's vendor prefix, nanocode (after its website,
nanocode.cn), the board's binding and the board's devicetree. The
company agreed to the board going upstream; Zhang Yinkui of Gedu is on
Cc.

The board's Bluetooth node uses the BCM43752 compatible from a separate
binding patch, sent to the Bluetooth maintainers on its own:
https://lore.kernel.org/r/20261217165157.2284544-1-weihong.guan@gmail.com
The devicetree depends on it: until the binding is applied, dtbs_check
flags that compatible, so 3/3 should wait for it.

Tested on the machine: a 7.4-rc6 based kernel booted with this
devicetree, built from for-next (b26739a00150): the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, microSD, SPI
NOR, Wi-Fi and Bluetooth (on the fallback compatible), the keyboard,
touchpad and both USB-A ports (USB storage, each with its VBUS switch),
USB 3 on the left USB-C port, the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording (built-in microphone), the RTC, the
lid switch and the charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec. brcmfmac looks
for the Wi-Fi NVRAM as brcmfmac43752-sdio.nanocode,codebook.txt.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Changes in v2:
- vendor prefix nanocode for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland (Conor); compatible nanocode,codebook, file
  rk3588-nanocode-codebook.dts
- the BCM43752 binding sent on its own (Heiko)
- devicetree: comments that only repeated the node dropped (Heiko); the
  two USB-A ports' VBUS switches added (v1 relied on the bootloader
  leaving them on); microSD at most 150 MHz (SDR104 at 200 MHz fails
  reads); GPU sram-supply, microSD supply no longer always-on, no
  cap-mmc-highspeed, nodes leds and charger (Sashiko); the commit
  message says why the left USB-C port is host-only and why the
  headset microphone isn't used yet
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-1-weihong.guan@gmail.com

Weihong Guan (3):
  dt-bindings: vendor-prefixes: Add Gedu Information Technology
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-nanocode-codebook.dts | 1418 +++++++++++++++++
 4 files changed, 1426 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3

