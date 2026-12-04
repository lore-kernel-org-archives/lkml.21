Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364389;
	b=0bKUW2RLiWueTW+S8KLR7iwGOgPu1LjuqirDQpGiG/4WmQecDmTEsX27ORzj6w/GbQzm
	 xqGLZEIFaQ9QWLkEYItCRCjAtMxyCiltSuEFu5kbZ9ay4tXMLmWx4uSQXn7EQ+xMB5VYP
	 EH1XhJ7zqpYjcUWsu4Z5o4lIf9Xn54SKGzs+jEfpl5Z9VjI0YPq1aOrf2nL+J2ITea8Qx
	 63Fv06DmG9sxvoRawVIfq3Ld2IUECj/zo88l9BHis5IFmAsFL201VdAz4lPSd7ZPJMktb
	 xAObVSNBmg8Q/Wqlzne6T7ck2ep2o21P7imNkDGDrOzx1hMRzP6hTvic+3lzLCudkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
	b=uMGqjU0f0vvKF5EcktvmP3GXeDYT3sB8ZKdkus3IcIWDD4AD9mDSsuDxBjIFH0Ghflcj
	 kx4WaUVy7qBxXYnYnHw6hWFDA3RR1MUuiESYOl5UDDs8ZnsYARuiEm2Uh149KIVnRE+Df
	 aOWpawLUyEM3Sy1KYwpY2VLV8Ic7FtPz3o2cxElkyUydEmoW34qTdhv4Wf8cWKzvLlydP
	 aQKKWO7SX9cdFFNc758SrSY7MxpoZ2mA2BHhOrS3oZOHuRiCQm4iPXTsdaFHadda+xWqk
	 CPSO5TOIMQUKrbRLF3WAU+9X7GDZeIUdSajGT+R3OKojXSYo+UgXThl7fjF/ioJna7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/qzJjVo";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B777606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B777606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/qzJjVo
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c10dc41270so547379e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364386; x=1796969186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=b/qzJjVo26U8WGc5E9WJkA6OcU0pByhDmGiTBKG1EvhrLr4ALmtRsJlw5qiBYrLhbE
         3MFvRl2B+xgU+5MF3q+m8h/d1gRlHgfWsGjcybpptMmvrieFeONf8d9xot5nPGTO23eT
         6QsXnIliy6okMTnudMpIuHKXm3iJzir0WIezoygRxL5JPni8UzqB19v2R77D4pRac5Si
         h26bvgd16BkIoa5rGPRHJFgasmLEP8ZvTa+F5uDbXRH0ntv5AgTpdVjh8JiyDADHhysK
         RYuCYk+Wwt874U/D08aPgNMCR2lLkfex8ZCRN1w/FRybdp7HUW5hKGb/aIGj5kTt+6Zz
         EvGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364386; x=1796969186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=GEfht8GL3qqZHuPdS83VU8D5jmFPZaOCApKU6h/R8NUE58NLp8lT1zupw02yfDiw5Q
         DVaKzdmrwHv/qAlavB/nVyNjeuiYGU9prJxJmKbFGOgHW5GIy1fhrbMfUZRRTHJxRLCi
         Unf7EmM90uXuwMq8pnAWOsPcxTTfStLzmiyYOPvckJpGPumNWMjHILJ5IkIfiUzrBzwk
         K9+TaHA+FyGBjvQN8AamZCU/P7fpF8OYGiVe/jdUq1xI/0kbyTb8DEcboZhGnW1Ivtpo
         C8hpivl6JjxKwxgD1AGTxa+AMuTzLMk5JONXej1719kmpCc3q/olNSu45DKS+bQfcmhh
         4PRQ==
X-Forwarded-Encrypted: i=1; AL+hErE0677Az4a537DrZ4NBFy50eeVybEIJvpscW7deA+KQXz06+mBNzgnCZbTrJSfezy5Y/h9XRBtmPK2hK/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iXlRSiiXVv2I1e+CChrUfm/4ZWAgX03KILFkINkRiFIPyYhWB
	bksRgeMcgRUwM/pb0zpniZ23d46DEVY9KUWLI3zQsBRYHrE4cO3ZwNVA
X-Gm-Gg: AZFdTZevrKs+RqyVPRqxHUniyNe9aKZjnExUt+PN6dKyglt8LV1oJ+Lsicy3Or9uEwz
	7/6QixHkSYjMhKjlfEAQ00dR8ehsTh48TQPI/7s27JNRHYuGx5DGvZsQiQSVLM8e6SbCplncirs
	JZJphLMLDG1oKFBL0GDiKUs8GlE4NTedZzANkjrYElszg+03L5Gq8unfQDrTkbJn/UOYQtcwMt5
	TlWr1+ixPCKpl4DbTC+LWSEdtd7mAmSaZhUAGdN8TqARlpZ87KUiY/mp+BIl503H7NxQ1NI2oDP
	PCJ8XycwAfP6EIa6ceeOeTo4iv4UJZ7Z64dxlogycS1afbEbMVdonUUz9R+C/D7xLVVmCsDAi87
	J2E7vmt9INEknGxOlbz7+z2uhFnoy8o7wVUB2jYLnlH2QlGpZrVvkgCK87xgcJkgnxytwewjeyC
	gvxp5P7XbIUgHrj5cdKpakOoFcctFIsLUEHh+jNYjfV8dzsAJ3LrKyeaJrGn9mLR2Su2eWw8Jgl
	bu2eeaIrEnnv2D75yYITXWB/+UvpbJ+H6hwQe9aVSbYsSm8wFBLMg/q8mf5rolHzaPQxdoLmGSj
	BfZWxlWMy+rNk586eWRVVPiyNGURyo2Z8CChgJd8ZK/7vNIPWbaKh6f8LG6Gn4GdB5xg+qY7DMG
	FvjOLeU4Y0g==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c3861cd7eamr212788e87.61.1796364386084;
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:24 -0800 (PST)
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
Subject: [PATCH v8 0/4] mfd: aat2870: Convert to use OF bindings
Date: Fri,  4 Dec 2026 08:06:01 +0200
Message-ID: <20261204060605.20688-1-clamor95@gmail.com>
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
---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++
 drivers/mfd/Kconfig                           |   1 -
 drivers/mfd/aat2870-core.c                    | 133 ++++-----------
 drivers/regulator/aat2870-regulator.c         | 160 ++++++++----------
 drivers/video/backlight/aat2870_bl.c          |  78 ++++-----
 include/linux/mfd/aat2870.h                   |  95 +----------
 6 files changed, 264 insertions(+), 327 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

