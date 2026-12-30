Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647035;
	b=GkX8FbUo9454LyfcED2dc4RYgFT4hXHnJLFxHs86InSDXmirFAvzwLO6P0G80nfqacLL
	 V9N0+erqkAX73HHuIotGpDHzk46JM1+4X0a7ffDKwM6jIMH3j0darBKz1b/BecJmhDvXZ
	 qWigjLA7slzoUFi4AwI8cR+mLenOe2zrdZj4IdUhEXaJMJ/fuzM+vJcdQn1ZWj90z/1bS
	 KASXfQaPOunxzB3Bd6zHNMvhvLw4L+kg0jDn8Jf29aH3WbrmYN1J6s8IRBLVmlmyWgyBW
	 9lSWAKBTShXWJEkAZFQFtl9pyg7XEMOQTI+To7ejL4A3hoiG9R9wc6t/f6DkdhqwfUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TXSljpWDsXREyUEcC+M7plGTtWoXb2jLZMTBnIWdFkI=;
	b=I7lIoeHGNyFk1HtLEIT6+o2SAkwGxRwnnW9hKt5aZLSilpGmQfwqN8DIGBqGQBBcHrEf
	 XNXY09jbJRkAbGygmvpNzvOTgm/lQhr15fs8kO6dBpxFg+/68vpBOaNZl2ItPZH5rdZBE
	 6aLjWK9KMy0bEUjJn6ZUNbREqZiNLrwYxdo8nWOL5lHPWTDy6k2tUEXVlUrzD35c047AF
	 k5W+2OZOotQHLxN4fxa5JcVNf3rWAdrJM9dNqj0TvRN2noJhj6evsW+l1185QJX8atx60
	 0qJyN3JM7POAwvnTfRNU6+UtQuCU39TDIB3pN4B/vLn2qtSna3ekBdBH8rrub1l9dQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXY3MSW2;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EFD606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EFD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXY3MSW2
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso7049599c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647034; x=1799251834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TXSljpWDsXREyUEcC+M7plGTtWoXb2jLZMTBnIWdFkI=;
        b=rXY3MSW2kuEro0iPu1mhBS3Ys8ikGk70LEw1RMW6QLoCYFoUzF+1329FFN4Xv11Kcc
         aYTvs3c9QQC1zUO3HvS616xN6UaTRZbStJFglIdNNasYg1TizK/zMJx/qUBE+1k0/0QM
         yBpsJwRjmvn3WcwgpCs+gEvbBCWSbCESrT1/W0Ke6J4/MaeuBGgyxS+rtFE6rIVxPrI/
         gLvupQYtaEfMRj8jfN7g7zgqVqo9parDBCcdYQmcNHhV8vguVB427hjZmPDN8dYDSd/b
         wTdxMZEQ/L8PVVVKOlluT37psShJSqkw9Y5anhttHYrglJUoBHp+pzNffJE+cw5AVGpt
         YIFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647034; x=1799251834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TXSljpWDsXREyUEcC+M7plGTtWoXb2jLZMTBnIWdFkI=;
        b=GU+9cMvjNVYvanMNAqBe20SQI7KEts9QBhefXlMMBK1gmXzPQs/BR0pdvqe1XYmfYN
         KQoBaMRMCGz6Uit9as/qecRqB12bejPQb6ZbfbObco6Adkcu5BkZBSTtu5N1Vc+R6Ksf
         h8RdMqdO3JmwEpH6uqJfgyeJytoHObRKm2uTlj2l0pYICwVqwkDY9TdSdhCqmIWxsdgc
         mSrJ8NIPB507tugqahfXJroABHI5eXgx7yFJoczYAU3B+k+4QbGylQX7nPwTsYB9k13h
         jwuZosDk0E1E0Mqgkw5zUqvU6Ct4xBiGWu9uzUTh3a6h4pjmhNccCfQXBFyK0TPtD48V
         VXPw==
X-Forwarded-Encrypted: i=1; AL+hErGCAKc/d9KildJsevkGuBrf83g3Yxks0rdtH2USHz/kfESvKgGuO6nSZ7j5A+99My4XW1NKELlRCcdCOBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZpd3OLAT0GW0jwLL8WdZjI/WJ3cuMsYmAxZHHGVZlR1nZfwe1
	xWvfZMmP/Qn4cAMDhncpYeffJ6hKfaz+U8u29oNVapUvx6DiFH51WfXE
X-Gm-Gg: AZFdTZegZT+7dTZ6fCmb24QxF3d4b1jiEGrC7cvvolaUDguPufulPi3YPXQZZQ12Kq4
	6PyQOuhPoaD5ZUdcn5kHzqVlc98JP4LbUqBys2K1dQIrT4t1jxBSwkzAVrGQMKFhvbn2I+umHBL
	seREe0LwrWSfiMTJD8MtCiiZ/XJ8ecOT/fZgEMHzbJ2Jp4a/Xy3LtvOX9NTJWlohhLS+ARFXvHO
	G+jrsLzAjW78TBevBzc7cs/z/YiGNNxlgHhxNwPFnzAUKqrWOtRiclE70vKl1QjYAIG+eNyEirY
	mY1XtJklQ2FHa064e7c0b0PQoj70DwICsuTiq/+72Z6q9XeQz5gfaGNbjuL5x5BnopkxW54xh8y
	45W6KZ4t6kL+25FnC/6+/QmuzN0iq/kMjm42R3bLYxD6/xFgKEqmi4decEWsaftOQK6TnematHa
	EQILpVYL6JJ9TOHBc2lXNBaQHmIDNNPNtSh8P0fJuWXnkaVWKGxAjf+o8V3gZ0ptSiVoqAPw9jV
	baYk87a9M/AbyGcCvu5S9YpmYx8+RGVTCnw3PlJHaFBZAUch63doi2BjW10sR2EckSctxzTCape
	cBuwzVW9980hhma+z/p+4UMPDtCCQH2q3fWQW2HcmOttJ4ezfKOGOYlvosAKK9EpdUQgSGA+4UN
	qZA0RBrrc/o4sn7ORPHI6YiMm/hgOFquc0w==
X-Received: by 2002:a05:701a:cc19:10b0:1c5:d0d1:4e0b with SMTP id a92af1059eb24-1c9bbc5ba08mr26348335c88.14.1798647034185;
        Wed, 30 Dec 2026 08:10:34 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:2322:11a5:6153:a2f8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm90079854c88.4.2026.12.30.08.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:10:33 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>
Subject: [PATCH v2 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Wed, 30 Dec 2026 13:09:57 -0300
Message-ID: <20261230160959.4030891-1-franconbiasin@gmail.com>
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

Hi! this is my first contribution attempt. I'm trying to add support
for the rear camera of a Mi A2 Lite running postmarketOS. The bulk of
the work was done by Claude Opus 5.5. I read all the code and ran as
many checks as I could.

These patches add a devicetree binding and a V4L2 driver for the
OmniVision OV12A10, a 12 megapixel 1/2.8" image sensor with a 4-lane
MIPI CSI-2 interface. It is the rear camera of the Xiaomi Mi A2 Lite
(daisy, MSM8953).

The driver supports five modes in SBGGR10: 4096x3072 and 4096x2304 at
30 fps, and 2x2 binned 2048x1536 (30 to 60 fps), 1920x1080 at 90 fps and
1280x720 at 120 fps. It has exposure, analogue gain, vertical blanking
and test pattern controls.

Hikmah Gumelar has posted another driver for this sensor, as part of a
series enabling the cameras of the Xiaomi Mi A1 [1]. I'm Cc'ing them so
we can agree on one driver. This one already uses the CCI helpers, the
subdev active state and the streams ops. I'm happy to test on the
Mi A2 Lite or to merge the work in whichever way the maintainers prefer.

Testing: on a Mi A2 Lite with qcom-camss and libcamera's simple
pipeline handler, on a v7.1-based kernel. The sensor probes, every mode
streams at its nominal frame rate, and repeated capture sessions power
the sensor up and down cleanly. Raw captures of a red and a blue screen
and of the sensor's colour bars confirm the BGGR order. The Mi A2 Lite
ties PWDNB high, so the powerdown GPIO path is untested, and the
rollback in set_fmt() can only be reached with CONFIG_PM=n, which I
haven't tested. On media/next the series is build-tested only (W=1,
clang), and the binding passes dt_binding_check.

The board devicetree for the Mi A2 Lite is not part of this series: it
needs the MSM8953 CAMSS node, which is not upstream yet.

Changes in v2:
- Use my franconbiasin@gmail.com address
- Binding: make reset-gpios optional, add the optional powerdown-gpios
  for the PWDNB pad, use MEDIA_ORIENTATION_BACK and a 1.2 V dvdd in the
  example
- Add 4096x2304@30, 1920x1080@90 and 1280x720@120 modes, allow
  2048x1536 up to 60 fps
- Report the 4112x3088 pixel array and the crop of each mode
- Read the 24-bit chip ID (0x561241 at 0x300a)
- Add the test pattern control (register 0x4503)
- Handle the optional powerdown GPIO
- Update the exposure range on every mode switch (Sashiko)
- Hold a runtime PM reference during probe, so the error path cannot
  power the sensor off twice (Sashiko)
- Restore the previous format and control limits if set_fmt() fails
  (Sashiko)

Link to v1: https://lore.kernel.org/r/20261223173139.3673586-1-franconbiasin+kernel@gmail.com

[1] https://lore.kernel.org/r/20261127134507.125513-1-hikmahgumelar@gmail.com

Franco Biasin (2):
  dt-bindings: media: i2c: Add OmniVision OV12A10
  media: i2c: Add OmniVision OV12A10 image sensor driver

 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 +++
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/ov12a10.c                   | 763 ++++++++++++++++++
 5 files changed, 895 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

