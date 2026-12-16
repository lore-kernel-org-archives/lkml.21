Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436789;
	b=vq+HH+fqJHDRt54VIZo0SpdCpdQkvqP4ErjopnGFDfr1rOVjmd6D+FNyIfTLQRx30AO1
	 o7W+N69XJwO3xhmZIUap0RsZy3t/akQmeJwcgKOyNFrgMilNdfpzRJ+d1Aokq6+U26F0d
	 hzXWUdtMDaSb/e83PWTmaTVAGj7j2iRPvnlTjQvWdPzu6mQwu8yJ5BSTV5uPLEFxCrU4z
	 Awd6ikgMMrI6xduSPaD8fcgGSNtNZdkh3HitahTJN8skEAWXH/xCgL/k71yOmjvUpAip0
	 2JYUCo4w+qiGD9K/Emnf2zBnfh5yP/G4bgWCU/8XbO1fUyQWioejXN5iGE84xfrp7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
	b=nsTJ9EBA20+5qZOduXg0KiXzh7PakXeQhde+BAbcF2bS5cfi4fnkrcEd1SKQdFnPJXJk
	 +WCe9ZdHBGSes4y8S/8YabPfBoKoC3tZvJd93t5KgOA9MLrzXIu9FExicZQK5te5oSplB
	 WbvdgMTqb+ksv6Rk7U2tXL5gxebaC56Cl6HfvA9hbhqSTI5StOTS5xOQ+V8AGmd8p1dW/
	 jZwD/yq/tNHiZo5ihq5xs5exDNviaBhrUMHWz1zfwanVbj3i6tpB+1jFXO+3+QmQDIx1R
	 RuaP6lRGQh9wdq+m+UYcY3PQwwAy2Exrb1BLvowVTJZnH8STdAIXeCPHPz9uGEqa+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTvZcuAI;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAE9606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAE9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTvZcuAI
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02426c82cso21372661fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436787; x=1798041587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=RTvZcuAIe9nw8eDUJei9WX9g9IsHjYzA4Qjf0u9TB3YtO2EKEx2m0b1EMcAmvSYkpI
         3yI6EYYMjiouWiIt2qC9/ftVkaagx01zjlPoRbtJ9AQJbcv448IiLzE82VYFPEQhL3uY
         pCiyeFLLoHUh+NL4xw9T0hdAcRAKVvJ0AMe7UKPzNl7y1tjo9ya4YGqBv4w985Al3By6
         EWGB6c+8DigYY/UIoPEO55gSmobBH3x/b9mtfN/bCg7Mn026AN38tRXwYMIebHD0XeAA
         ag9ljM4Hhd3u7eoIBj09FeI81wQkHyb3DwHIp1Qq5LXoyibI3qrwVnEx/U9lUi0uQY7X
         cplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436787; x=1798041587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=rrDv+tU/OGemRpjKnm/vU/ZWDAWFqd/j4p7TBaizqxRuSnO5ZkFmb7BWfcQc0R2x5v
         EDYKfrC+H+ABNWTMmEsSihjL9LBCGfaoOiaxQiWtjNk+OWSV5/rqqz2bkF+mPlQY97gh
         Fl++wBeEdbOVB4RKxEqbDulHWMBdcLZz6qh8zdlwpD0rpOhrZg4rb92Xr4Ea5oVu0AZ+
         i3VzUtnA9rNgr/Cxfn3tm4tU82x0SQS091MjgGLHfazhLpGkAs5Ci2FHqk1fbztLeq0n
         VuBbzzTBaUMLOfxy9CnOV6fcs7rwgOmodWYbaO+wvqhAm4c6KAnGAj25ozSyG53XaK4q
         pgYg==
X-Forwarded-Encrypted: i=1; AL+hErEL+yQNq4cmEGhnfs6cVKsRW9WGTC8Ly9FM9vz7YlyFu4fOqkWHb7ZTHAo+30Uk0HrBSHaNl2FVH9OJES4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy1FV6pXeKDTbSv+s+kCzNBDaRCEAEwUi9hDJOeeBlPNzqe5zh
	NqrJdVf9jxf4RAxD0AzXEfxkFyNwV7hZkRANzAL8xgVYQwYv2C/vZBvo
X-Gm-Gg: AZFdTZf9n8mGN38n8U3A6DBLoDk55AC4CJLK0uAkPm0LYNlLSboiy1OAgGn5hjTNBas
	hYZf1IvvmHFcSc8j+o2zBQSsOrCK2mmS0uf9CthxrF6/5fZmsVE6hc5PalgwH5QA8RtuOFZA4LQ
	VzRphKSK99f29NW+RUp+RyyQ+diwdZrc+qlgNFJbXsTziGd+u3ZKXF7Bdortezr3C08Rg7w70/R
	TmY2HPE15TSJc6oAlUzl5uygP9eS1wU2n22qlevKfs0KPDEQGA8eenwqybgCw+1WyCeCFK31/UM
	nLbU6aX8vw6uDrNp8YHFCD+ByxQsRjTbG22E7RA1leqBnciyQjhWp1UF4XCQ1tjWBlgWAA++uEg
	6x4KLDk+ZWJPhwVN34ybvs5YzIX5X8CfPdkasthotLamUkwk/M52qv0m5tBhRL6GAI2Z/VhGbn7
	LClncsLCtsqSDP2TzSOt99bAKVvDDqVyNFdK2jNI7yydMHu/1pxNeeUWtnb5hvjN03h+OBojZ25
	2zLcIp59HTRFJfb3eFB2gceaTbuxgA2hnVu+AN+njHqYNbNWJS2Pngya8tLPf6N/ZkHh22/O9bJ
	3YUuNS9B8XXcLXftwoLVCiND6btDPH39STFwmTpJXxRKvVNe+A4I1WPErN3GZdLSJl9dsjGUGpl
	f0icrASQpexcZP5STFcmqUuEIUbcc3dCCRjwGPGcEhJWujIyjpZBt
X-Received: by 2002:a05:6512:3c90:b0:5c3:98d3:242c with SMTP id 2adb3069b0e04-5c54ba3f6dcmr980516e87.0.1797436787088;
        Wed, 16 Dec 2026 07:59:47 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:45 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v9 0/4] mfd: aat2870: Convert to use OF bindings
Date: Wed, 16 Dec 2026 17:59:27 +0200
Message-ID: <20261216155931.420378-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Document Skyworks AAT2870 into schema, convert existing driver to
use OF bindings and remove platform data, add support for
in-supplies.

---
Changes in v2:
- fixed led-max-microamp scaling
- fixed max_brightness parsing
- fixed regulator init_data and of_node passing
- of_platform_populate > devm_of_platform_populate

Changes in v3:
- removed max-brightness property
- switched from dedicated max_brightness property to dynamically
  calculating brightness steps
- update regulator registration to use mostly core regulator framework

Changes in v4:
- set max_brightness form aat2870_bl->max_current instead pdata->max_current
- switch gpiod_set_value() > gpiod_set_value_cansleep()
- constify aat2870_regulators
- max_current in bl switched from int to u32

Changes in v5:
- drop max_current from aat2870_bl_driver_data entirely
- remove legacy gpio and mfd core headers
- headers in aat2870 sorted alphabetically

Changes in v6:
- led current set to default matching driver behavior
- max_current initialized with same default value as pre conversion

Changes in v7:
- rebased to be applicable on top of devm_kzalloc_obj conversion

Changes in v8:
- removed GPIOLIB_LEGACY dependency

Changes in v9:
- set led-max-microamp  before skyworks,channels in example
- removed MFD_CORE and added depends on OF
- dropped .id_table
- rebased on top of "backlight: aat2870: Initialise driver data before registering backlight"
  https://git.kernel.org/pub/scm/linux/kernel/git/lee/backlight.git/commit/?id=92253b8e7ef7ee6251f149888e1b9b1c31ac4add
- rebased on top of "regulator: aat2870: Duplicate regulator data per device"
  https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/

PATCH DEPENDS ON https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/
DEPENDENCY WAS ACCEPTED BUT NOT YET APPLIED (as for 16.12.2026)!

---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 +++++++++++++
 drivers/mfd/Kconfig                           |   4 +-
 drivers/mfd/aat2870-core.c                    | 133 ++++----------
 drivers/regulator/aat2870-regulator.c         | 168 +++++++-----------
 drivers/video/backlight/aat2870_bl.c          |  79 ++++----
 include/linux/mfd/aat2870.h                   |  95 +---------
 6 files changed, 263 insertions(+), 340 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

