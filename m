Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454441;
	b=SoiuApSFE4ch9QfTFqK3oiX1P4f3RNSJCzmE3HJDwRtCPiAtVFl1bslSZvPhj8bUpcmA
	 K729Wk5xNBXc3/MfEHC5WpIYzz7/4170XYUONHOlC0qwgLTklrQ9cwsbl6FbZfzzq4n4p
	 Uc6JD3GG03x/Fc/ISYUDrFQgiOz71y3Jh/E8ECwEWDFhnL9KBOF+syNQjb8z3WJlr1bSg
	 akHBeuYmOGuwOFXtNNpUFD0FEGI7p0jEfvS2SOr0wrOZs5RGI0v7A/HTKEQj0rXd+1ysV
	 swVf0pH7rUMIYJs2vHqiLicg+Bbig/A8/PlqFwf8r+39qguH6zPJh3wprGcX+op4Vog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
	b=1wNi/xVmdEjhKbsEWFeXf7Fsteo2GNJJQaq5Zz3coQxxqXfxiIiWhQH9v/7wshGP4/LT
	 m0W5snyF4qbmrcP+Jp1K0vusUIfm7XSm6N+Bit3oKR9j4cGVqP0b0xG7Q1VdQo8+s1rmQ
	 wNLkZamVKAV2JOtIbhNuwBin9N8W1ZrdtL7X2S58a1z85QDAx4J3lQSv9xmqpK+QCTNf7
	 jRf/lR5Rg9aCleKRn20qQgr9PYIWeT0KVvlGTLUNXJm20M2M6cD+oVdODhL4FIJwEbI73
	 AYPeCv1yR5Y0WPx+iayA9eGVAVrNbzH+r5qtB61YjiokqzBeB0OfPezbSjnuXQn+QIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oi3X3BLk;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475A3606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 475A3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oi3X3BLk
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59f95a796eso600152966b.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454439; x=1799059239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
        b=Oi3X3BLkMKv9tl3HZItEaUfgbCspHMaUgb2aOBHpOIQfNfvQO1BrNMwODVFG+sZTXp
         erThirtXpEaMer767/JZaxG/l+R/l102byZUP84KSmaw2UIiJygEO6UDe1G7+5ZbiO3J
         ul/eB6DuhUZ7lMELNhgImaqqGOCOZNnwljGb5leQYZYvZcy+etnUZBA4N1B8Q7940SvX
         SulyGyZnRg1I+Wmnfke/INodr1Inrmg+zKouYRw/VU2YWtImvD89nKwIfPUtXDOg12Gv
         H2BbKoE/43blKaY3/WKrn3AbpHYAKrDs6kER17ir4gRljXWmNOms3qgnVlyPfjfIMoMH
         N5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454439; x=1799059239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
        b=F+eJwOSfRQVT8I3na2547NdprhLavazLPsuxFsXynA0P6KZyNCFNMfi1O+gYje8mIy
         K1tIn188jI3uUsKuYPfDuSYQyghSvLnABxU8J1DOaAg3tiUi5gqW6NiqknGXIjmoWwCf
         GUI3HvRZi91vsQfmQLAhT/kTnrYurJhAfnWAbgkZHWTbP/kCjP0pdRtlXr2eedGmemd3
         GhLhBO6Nrabx6UPTM3vQMadSiWyehPlMb2W11LFc77J2KfhRkA5EUvry3X9Ry1JcWGy7
         w4R4pVzBBE13whB9p+ltNnstybu9jhsx5k/wB3f4NaI1gYhcBwhpUoDqNGASpF1y/rUM
         RPug==
X-Forwarded-Encrypted: i=1; AL+hErE4XCVDtZM2jhOxkHiDhYCA1Plj1OSc7eQJCSoIkwscBiDX7mp1P0F4Y/yVddw25AL8O3EYRIS2VxtJ7Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQNrOMvILDAlk7/r49JYf5Nx0igG6FBlft9V/g403sj4vtJO3W
	69Xhc7n6vaSYgNImJGq+TzGdtL4Y+c3T0ylZEilgm6YfF4DXCDsJpoKY
X-Gm-Gg: AZFdTZfuEpibnXTZc1CWYSpSC/d41o5xKR8gsZtEeZidmvpY9yKYguoyEoJdoDPRRM6
	o4DkIgyzZaOhfIn3j5XczGiHFlSxWx4JF/ClLg7bcCobHjoqC6Zaz4pO+OaBegHF/7IntIpu7Mz
	CGSBum/XINvQ3wti0e6s016/waDlr5HOdfoQXtE1QATNKW6241WgJFwEQIdQii6afj9HuquGi9v
	aU9ocm/0Svx8VQf/28HTl6be3ijTkQXEkNuqMuJcn2PXDOnO4DHkiD4DAc7OvBhQ7sakFdU7R6E
	j9LFUHMoh1uevI/racKKQxosL80XWt47IsyTuSvrAPJA4UJWHapbe5AORbE/SB//YZvhfijJykq
	Pm0wZdbpAgJhE3sANSMEDrHo09/sjJVob1ytUGJgFDlx/Xx7qhGlBTw/7L3ZixtKYFWoN21dWMf
	MB0dnZbpzNU+slMo7dGuk1EVVVb7uRrqqq6zQ9JhlGu15bbAwwLYmRwuKiAUyum/oSex2gWVEto
	WtNzUWozNg0mFb4jSN+x2osA51vrClcuGAcBZvP1oXtimaPLhlUoEgaLMFF7/L/bUKLVvdc4ddP
	Ym+tCwMRH8KMLo8dqzP1vLp65T2SH/BB7JQnrDNgMEVQUNh/vKSiXjeiMXQf3d4H8LePNRE=
X-Received: by 2002:a17:907:3e1c:b0:c55:4202:adee with SMTP id a640c23a62f3a-c59ea812982mr1026321166b.21.1798454439266;
        Mon, 28 Dec 2026 02:40:39 -0800 (PST)
Received: from localhost ([2a01:599:10d:f11d:bfdc:d569:ceb:99e5])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5f57c5sm744768366b.47.2026.12.28.02.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:40:38 -0800 (PST)
From: Jared Frazier <cscidev001@gmail.com>
To: jic23@kernel.org
Cc: Jared Frazier <cscidev001@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-iio@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] docs: iio: Link to the hwmon documentation
Date: Mon, 28 Dec 2026 11:40:33 +0100
Message-ID: <20261228104033.49320-1-cscidev001@gmail.com>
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

The IIO introduction links to the input documentation but not to the
hwmon documentation. Use full documentation paths for both subsystems
so Sphinx uses their page titles as link text. Adjust the wording to
fit those titles and rewrap the paragraph. Reduce verbose wording
like "as its name suggests".

Signed-off-by: Jared Frazier <cscidev001@gmail.com>
---
 Changes in v2:
 - Use full documentation paths for the hwmon and input links.
 - Reword the comparison to accommodate the rendered page titles.

 v1 discussion: https://lore.kernel.org/r/20261223112013.46640-1-cscidev001@gmail.com

 I used an LLM to interpret the kernel submission guidelines, suggest
 the link syntax, revise the comparison, and draft the commit message.

 Documentation/driver-api/iio/intro.rst | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/Documentation/driver-api/iio/intro.rst b/Documentation/driver-api/iio/intro.rst
index 3653fbd57069..194f6a35cd3c 100644
--- a/Documentation/driver-api/iio/intro.rst
+++ b/Documentation/driver-api/iio/intro.rst
@@ -7,11 +7,12 @@ Introduction
 The main purpose of the Industrial I/O subsystem (IIO) is to provide support
 for devices that in some sense perform either
 analog-to-digital conversion (ADC) or digital-to-analog conversion (DAC)
-or both. The aim is to fill the gap between the somewhat similar hwmon and
-:doc:`input <../input>` subsystems. Hwmon is directed at low sample rate
-sensors used to monitor and control the system itself, like fan speed control
-or temperature measurement. :doc:`Input <../input>` is, as its name suggests,
-focused on human interaction input devices (keyboard, mouse, touchscreen).
+or both. IIO fills the gap between two related subsystems:
+Documentation/hwmon/index.rst and Documentation/driver-api/input.rst.
+Documentation/hwmon/index.rst is directed at low sample rate sensors used to
+monitor and control the system itself, like fan speed control or temperature
+measurement. The Documentation/driver-api/input.rst handles input from devices
+such as keyboards, mice, and touchscreens.
 In some cases there is considerable overlap between these and IIO.
 
 Devices that fall into this category include:
-- 
2.53.0

