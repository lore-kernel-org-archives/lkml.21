Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453045;
	b=X7+ZCKUxVsACHy1E87tenWiN/byC5DSmCOWJWWycoZJjYIQ3CQj6wI6BEvnNmGlRy3Ow
	 uiW6nc3cqHBHEyXHcVkc6xln7tsV8RMUGBLr9lr8l3RaPpq0Zy+4DDZMBMlMyUB/TOBbY
	 Ro8lNtEcynOfsxWcOn/Cun8gSXZyr6GJErVsQ+WBBJCyzjGKmw7yRSks26fAIe5kUvybq
	 W7etUbxrGaLdv5kKKUXImJZA9JxQRAwLYVDbacadI7StIQRK1E7CbwMTyE6QPkmE/Mb5X
	 Y+SdY0f8gv1tHnD5ujow7om1AP+9wGIWzzEu9ArP3SJCE1KyPBzr/fhI4e9GXZRZCvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/LIVyq6GChLQeWSyDCV/bIddYr5YmByJfWBslpY28M=;
	b=YBqVQaVVLvlT1i1A6vNf0++byqMvmKBrBKsi9OGLeD4Ek7kcw9pyDNsdGRgc+4Uiz5yd
	 lFbFmOsg3fQcqdaC/9SyUjlpxKbdzgGO3tVtKoYaPWWYmB0u8Z+nyMs7KYTsgr5RHIZ31
	 aioYY/d4BHTMATucBEq6luiMkBDmbwgv52BxD5anyhsQnNwJJlnXocpezC3NcQPpb0+MS
	 RrBTpTPPrxXGvUceMitQGFA6q+8nBylnjtXot9al9WAk/RxkUMhR8OZbQvEUy52o4ZQad
	 Hxg/I6ONI72Ce1uAb12jyqHZxtbeQJ1LfTbCsRDn9YkVEzTllotpWUmld1UuGhShPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUfEJnec;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB97606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUfEJnec
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14313e64eso6177315ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453043; x=1797057843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/LIVyq6GChLQeWSyDCV/bIddYr5YmByJfWBslpY28M=;
        b=rUfEJnec17ahmpezCeeSybLXMlI/sqQMXyPRwyzVO8ewnYDOgYX410C1quzaVMYPTf
         nx0Ei4ZUjpwwVLJKzU0H/gsnwmXypYyhK3uadS5qSxosLE/kFaXPS6uCGd/SUAush6qM
         xQX8glJUbSR1rSQ1g84TDDOdVgilsqy/oPSZis4Yw4OmqHYoTwilL/KckS9QDr0qlwyp
         RWmpA2NFQZMILsp1FuquBEU1k+yMOw5NzVoPR8K3Hf3HGRZtrH5K8r+3BuWh6ws2wKfB
         PMKyahDpj6icmmbFO+5MYebWk5kj5Rf1aQtGLH4kMnLFI4EdxxlM93E6v53VS+/tnoCB
         aWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453043; x=1797057843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/LIVyq6GChLQeWSyDCV/bIddYr5YmByJfWBslpY28M=;
        b=UUeGr80g8EQdk+9IQ6aGIXrsJPm/sXzbAPd0/42SBuxTtai4tIJ/VGOJcWNkD8V0FZ
         JLPCH+sHuCZBepvuWava5dPsmsMp384+E6AUj5H4tC5Xgy8hAULfNVKuZbye3Poala24
         d6W22sHtxe63iHtV75cxI99COBMtrOqTUd/oF853VJKnhnhhb0sPIVwEYCNMz0J9kfJh
         cxUUrDyydfHryTq4ky/PsWrBVF2hvKrP16PFKP6A7zdOWD8PzX3k5fJ4jnKd8dLBTdSp
         MqkLF2mvP52Uf2eMh1TZ6oESY4Emz1+YH4FYr67DUInUpVJ/4v+0822+MovVHYVrVtAz
         gc0Q==
X-Forwarded-Encrypted: i=1; AL+hErH/9bHFm4nQ+npMEWVNZ7mT1zkzq87TRCuONgC/jSFIpG3AtDA/sQPYjNdHLyUmw1lwys0VqNFtrduzBGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4F0wI3OCwJtj59iMX0fXEgi+4XuvpnMLJ3j9w6UMsF2urdMvK
	tIOje1NtFm4FK9otBSOBzpKKpCgTrVb0eR4xjOnI3bBxK28lzwKQ4Tdwcd5vIihuww6LP5+TJNM
	=
X-Gm-Gg: AZFdTZeRpAJSQMt7loV4WOG21im6oogwx6uu4TFg4Sqj5yc6y/b00LGRiPJnslAZZYb
	duLzxwBTLd4GaScp2FRi8FpPmoDvHYhnTwwGDjv3MNDVTGaOflHlXo7c4OQ1miXnHqztG1WF+M8
	a2h6Zir++0eou1SlFJKvU8hIuAYjrUIPIzSZAwb++SLS6Q+SeMGVFD1TqtnBxRLr3SjDFvizD9P
	gqG2vzA+jd4Dss8PbH10Krv+JEqOKf0eVcwC57sCkZflCfnnzHO/yNLMv2cD45ltnVfoB07t6sn
	2v5Q5UoMqOVWKsrer7xCtpoJU8U1pxcxGUBek9RIKn9xrIE1UHAdEMbJvesGGahm/X0zK67ugan
	9jiFL6Lm4Wac8Oz9Bnyu2NE+6FLwdPDhlGRJdTj6FJBK6mY/qRrS/LbR+5sjH33iQBisgBkE12d
	L8khf0NTX7EDjLHr4OH19olOJ/urXKRdNjLSHqCNKPYrUL+51UhZfVDhXFCKFzHhlaDwRYqcTbF
	z+7EX+v3l1FteFVJ4MCj/gDletFYgkl1vKbNJWMb3Hdvns8bT6uQzViWvxlnG6+gNCAoFoYYpB4
	Ye/AA7m0HNIwt04cJVrFeir9KiPyZA==
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr38672635ad.46.1796453043167;
        Fri, 04 Dec 2026 22:44:03 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:02 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via gpiolib
Date: Sat,  5 Dec 2026 14:43:50 +0800
Message-ID: <20261205064355.137581-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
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

As discussed on v1, drivers/reset/core.c should not call
gpio_device_get_chip() or chip->of_xlate() to parse reset-gpios
phandles.

This series moves fwnode GPIO specifier lookup and translation into
gpiolib:

- Patch 1 adds gpio_device_find_by_fwnode_args() for OF and software
  nodes, translating specifiers and flags in gpiolib.
- Patch 2 makes swnode_find_gpio() match a consumer's parent
  gpio_device when its fwnode matches, so multi-bank controllers sharing
  one fwnode resolve the bank selected by of_xlate().
- Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
  reset-gpio software node offset against entry->offset.
- Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data.
- Patch 5 converts __reset_add_reset_gpio_device() to use
  gpio_device_find_by_fwnode_args(), removing the #gpio-cells == 2
  restriction for devicetree providers and the flag check in
  drivers/reset/core.c.

Changes since v1:
- Moved specifier translation from drivers/reset/core.c into gpiolib.
- Added support for non-2-cell devicetree GPIO bindings, multi-bank
  single-fwnode controllers, and OF flag conversion.
- Updated gpiolib-shared reset-gpio matching to use entry->offset.
- Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.

Tested on NVIDIA Jetson TX2 with tegra186-gpio and BCM4354 Wi-Fi
reset-gpios, resolving to PN.00 / offset 85 with ACTIVE_LOW, and with
KUnit covering 2-cell of_xlate, multi-bank 3-cell reset-gpio,
invalid specifiers, and software node lookups.

Pufan Jin (5):
  gpiolib: add gpio_device_find_by_fwnode_args()
  gpiolib: swnode: prefer matching parent gpio_device
  gpiolib: shared: match reset-gpio against translated entry offset
  reset: gpio: derive fwnode_reset_n_cells from platform data
  reset: core: translate GPIO specifier via
    gpio_device_find_by_fwnode_args()

 drivers/gpio/gpiolib-of.c     | 93 +++++++++++++++++++++++++++++++++--
 drivers/gpio/gpiolib-of.h     | 10 ++++
 drivers/gpio/gpiolib-shared.c | 70 ++++++--------------------
 drivers/gpio/gpiolib-swnode.c | 39 +++++++++++++--
 drivers/gpio/gpiolib-swnode.h | 10 +++-
 drivers/gpio/gpiolib.c        | 80 +++++++++++++++++++++++++++---
 drivers/gpio/gpiolib.h        |  5 ++
 drivers/reset/core.c          | 37 ++------------
 drivers/reset/reset-gpio.c    |  6 ++-
 include/linux/gpio/driver.h   | 12 +++++
 10 files changed, 258 insertions(+), 104 deletions(-)

-- 
2.56.1

