Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575810;
	b=AAKRs3+khBvwdj60+cgoBESwcvBlIy2dBoJOZyxbDskCy2QRtBNOSyI6XU30PRxnhSUy
	 AIexdCHjV9JNnN9ug/tbF4ygNkiGmgpkndZFtpe5DZbx/VXpkowi504GeA6yfDlXcd/ay
	 SgKLujxPqRpFcOXmtGFDVkmDxCFAS/FbDYeQbjjbgb+y5uhcVnJAFWmvBD8YEyEEDF5MF
	 DA3hFMgL3fFO3vceOuBKa1YOej9iWMBrvBaCnqgncK/6DdhHLRxwLh0SSzbCmisnhkeop
	 fL/2b9oPl5m8KstvQOrrPk8EeXMM/jlr3HDgIhTTiXu78tzGxhdK/zc7NhmkSWT5DwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
	b=mGMygX5Ww7k2yFFBrWOdsSAf67D7PBWTqvqrZAXcDLDVi3vmhtbSg8VwQoKZZU7fOK7O
	 qzoPrIirn730VEu2A8q+x4mX9J6TzFeNCZMjigaT8RGcV+X0+7yQXgbzZlsvGLpb4Bk8s
	 9qbdo7avo528HYuJWhbkz1kWLwND7/lBogkLFEbzhUIEGHqwO85XTs7PZMkQ/tGlTOyzG
	 qM2v1KvtTIOU3mlCBqL9YFaul+rgMagbKABB4YleFJi8oBg+Ski+LZDTuno4G5u2iQ3Z7
	 dJ7XwHkmuA93qPptDn114LpWkwK/oizLLTz7mlMfTnMRsEGW0mNb7TYZxaL63w8Vlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSmoQRzZ;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AED606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSmoQRzZ
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603e0fe3bcso75130671cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575808; x=1799180608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=hSmoQRzZa+r/6hKZsVi9VIKpb6pVyFCeMEUn5gWL7BXSNfvU+HnO9KXR8lFkmy0ZvU
         jAAD3yuJ32+AhAMHZ1X8kuDXGbklft+ybWxKzqmVJUaJL8kKMndWCrnR3vF+il80ECPa
         yAVFPEjuo1nmPwBKssY8Ea/IlMGbkOTwo+Dr4SDBH4HfoovKDJdNKM7o2KOWBEIAhQvD
         L1RAtyqdfNyy/JC+lkloJ9TXGW+M5YpCATez9pS0lVbXU6pBdqu2yotIIlwVt4nhMEmp
         20DxYfEyN576SPigRihTquLaLQbyfuSXOSgCWSWYaYQsKoq2YkvDM2Wx9mAYb1/jcMz2
         9xrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575808; x=1799180608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=biNqsyfhHmeo7WgluzTtKTPa8Z5gjDV+cXh3AKRPjUsDRaux01lgxLa710ht2NhxKg
         e/x0JYeu8UZzALzyABUnFrdRPFz8PSWtimbZsX69iQDROUK5xQEMlz3mjKbwATLRABWC
         f58PbDVCAfZWLtiF6UNl/2vjpir+X09T9ZzovHC1DsraP09luqO0LJU6rje+jsx5y9xe
         jAzm/qQf1JVJMLppY6DfrtLoJm0DYVPYXp3xQ2fJXGOZI3UeX/jGt0QXd4KwjFRMQPZY
         hhn2m0GIKOtrQ0XS2zca3lRspjuVYO+OCfi2Xu5KKlTvqjW24Fkbfw9Ps2vYtiV05ZD+
         MqRg==
X-Forwarded-Encrypted: i=1; AL+hErET7RlhRgbHmmfLE8CovT9II4GsBvLRjuvJV3SheGgEEbhoPh+1ikggARjefX8JcBwQdJwS8ouGK6bKJL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uElsDIW5IqxK8miIMkp8tHtD8F22vi3Qu1wvOBL4vBA7R7cQpK8
	j2r4tTSPae3WtxiOwoLKXEQ2OmD5ijMPkjQhWQLLME8Py9xwuRX46fbq
X-Gm-Gg: AZFdTZfXxCUw62XVsJ+TsjCHKjjM5/Ugs0XpgoCJmO1T8HrwU8WVPsZRvg2J/bWk1Tl
	v/1MfgSDncA5oWnJuTfT5G4UPyOaPxyf0rNmxpqOccellh2qWNgyNCr3ds3CPEDfU5GEpp49dxU
	GA5P04vsHNi2XnwXQ7F6vlyVJ5qO+ICwtkwsUldcfCshibmENX0IqWniMnyxw+f/+2mciDfq029
	d/3S7xDOowYB94e6qiS3/lCXFEdH5H/JW66QMYT+J8/dfWEJy/kT+oARXGvfcAFe0NDKLYuqFkd
	4G69AzhCoPYjknCTCBnYpGT/8rOWDJ+JFLRYElO13rN2SA8tbBmxnVxO+8nv39Xfx78hwbOF12W
	mBFv8lmn63GvbZCo9PK+RRADsNIGSvl1T8M7SBexMXJoChFpiS6jzDf1E7paqYHo6XUhaAu/4O6
	6YDSiF8qQf1AEWhzLf+etkvX7C2JIRAzfwMUqa3iKj57sryENlEfkHX0ygR2N52PZ2IpK7MTLuj
	Z/C9/LQHxseef/Qw0g7/Aq6BKG/8VM30kPXOFLLlKk9Ym9JEhKCGk3eWmF9km+JT/j0/yTF0TKf
	+zbe3+lxpGMXiLAKHUoV6VuY7EP9vnXTGHm2DNcc3hSbkiZ7T3DNEr4S7xRhZNAwzOiE89bxRqh
	E/iJbyFb93y9z/2TLX/XKY7EXI1urU6McunJAYHfmfc26RxMv9dmuK1CLKWqW
X-Received: by 2002:a05:622a:38d:b0:560:3c6c:ee4f with SMTP id d75a77b69052e-5608f458d62mr390974771cf.17.1798575808343;
        Tue, 29 Dec 2026 12:23:28 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:27 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/12] Initial Google Tensor G3 and G4 support and Pixel 9 boards
Date: Tue, 29 Dec 2026 15:19:43 -0500
Message-ID: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds the TOP, APM and MISC clocks, the PMU and the watchdogs of
Google Tensor G3 (GS301) and G4 (GS401), and the device tree for GS401 and
the five Pixel 9 boards. The GPIO banks and the keys also need the pin
controller series [1]. I will send its v2 next.

Patch 6 needs the clock fix [2], or CMU_TOP warns at boot. The clock driver
and the device tree both need the header in patch 2, so please share it in
an immutable branch if they go through separate trees.

The CPU map in patch 11 follows the three frequency groups. Can anyone
confirm the real cluster boundaries?

Testing: booted on a Pixel 9 Pro XL with v2 of [1], with [2] and with a few
patches for the serial port and storage. The reboot modes and both watchdogs
probe. I did not test the expiry of each watchdog.

Based on for-next of the Samsung SoC tree.

[1] https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/
[2] https://lore.kernel.org/all/20261229185652.1949184-1-luka.gejak@linux.dev/

Trijal Saha (12):
  dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
  dt-bindings: clock: Add Google gs301 and gs401 clock controllers
  dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
  dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
  dt-bindings: arm: google: Add the Pixel 9 family
  clk: samsung: gs301: Add CMU_TOP support
  clk: samsung: gs301: Add CMU_APM support
  clk: samsung: gs301: Add CMU_MISC support
  soc: samsung: exynos-pmu: Add support for gs301 and gs401
  watchdog: s3c2410_wdt: Add support for gs301 and gs401
  arm64: dts: exynos: google: Add initial gs401 SoC support
  arm64: dts: exynos: google: Add initial Pixel 9 family board support

 .../devicetree/bindings/arm/google.yaml       |   22 +-
 .../bindings/clock/google,gs301-clock.yaml    |  140 +
 .../bindings/soc/samsung/exynos-pmu.yaml      |   11 +
 .../soc/samsung/samsung,exynos-sysreg.yaml    |   11 +
 .../bindings/watchdog/samsung-wdt.yaml        |   12 +-
 MAINTAINERS                                   |    3 +
 arch/arm64/boot/dts/exynos/google/Makefile    |    7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |   50 +
 .../boot/dts/exynos/google/gs401-comet.dts    |   50 +
 .../boot/dts/exynos/google/gs401-komodo.dts   |   50 +
 .../boot/dts/exynos/google/gs401-pinctrl.dtsi |  230 ++
 .../boot/dts/exynos/google/gs401-pinctrl.h    |   18 +
 .../dts/exynos/google/gs401-pixel-common.dtsi |  126 +
 .../boot/dts/exynos/google/gs401-tegu.dts     |   30 +
 .../boot/dts/exynos/google/gs401-tokay.dts    |   40 +
 arch/arm64/boot/dts/exynos/google/gs401.dtsi  |  544 ++++
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos-arm64.h        |    2 +
 drivers/clk/samsung/clk-gs301.c               | 2794 +++++++++++++++++
 drivers/soc/samsung/exynos-pmu.c              |   15 +-
 drivers/soc/samsung/exynos-pmu.h              |    3 +
 drivers/soc/samsung/gs101-pmu.c               |    5 +
 drivers/watchdog/s3c2410_wdt.c                |   37 +-
 include/dt-bindings/clock/google,gs301.h      |  479 +++
 24 files changed, 4668 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401.dtsi
 create mode 100644 drivers/clk/samsung/clk-gs301.c
 create mode 100644 include/dt-bindings/clock/google,gs301.h


base-commit: ed03062e554d48f505aa231c41989e1329510a98
-- 
2.98.0

