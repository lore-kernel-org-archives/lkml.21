Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683358;
	b=zDl85Rnm7cK+NKK8ML5/mKeSfHmkcDa7Y+ddPtMwrSJn0ex0+OMkgmlrw0UYGFyvlSRS
	 pXQGWrUaJN28U/jsEO158e8Ka8X5xzmN22kpsAzuoujWHaN58nwPbstp8yI9NoYUGIZf3
	 vScEv+mBMHnTojVAZW6MMnXcWxWVsHpHmQDE6fFAuhtOWZ49ibX6j6FtK+Pnr6Kh7WWQH
	 I504XCwgYdsWw0Lvtjq+Y3dmvVwQYzMssmF125JLv5emzGQMBS90WJpxqIPKcR7x7V678
	 YnnvEYeC93kC5Y34Lxj6desPYCWzkfDo/zjDUrWDqIW9l9pPaimQwlolXUOAd2XXnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
	b=fMAg1rm9QBz1lOvCzG8AOtunjgWVkHn9Ls1b3jmXsD3VunBKWzk3VPYt+4K5cciiEibC
	 7P3XPHI7xutkJzrIxa48pZ7bJVwEX0o+xr5HC3fnX9M9bOkdJFAgOND3LkA1CbudBuYA8
	 oUe8qUOkhqECAjrdgC5TmTSgwscgTT6ZpXbXInojQ+8dAjSBY85d12NwZ1jflQmChAWUy
	 xZEu7lzz3E7ShHfBKLQw5GvD4igJKEn/2tHEi0JkmSRahBB4c+KFuccBaopBAp022QGX+
	 sH8aNIXOWpXUrzOCCOEFmxLVGsP/SM51P5nGAMXygjz2fwiRTXdspoMNT+Y8XHasw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BAA606A687
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BAA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56081eabd66so97009781cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683356; x=1799288156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=O7T03W6bU8DRZ3ZrJhyv+cQdObwgskj/JEUKWiTZvFUMnYG09jd/yXAnieJwTl+7sp
         KqLhuRuzj/0UFKVEZJ32WlZfNiLUpe8wrdByvt4XI+z6BEhXH9u+HZqVClifQwKrT5eA
         t8c9UnwV7H3Xphw2iRlAjb4Asa90bc8tgjom37JsR+tp2/TwEr4Cx6MSgWKHC4sZwVWb
         4jWtcD4gPxTXep2c967iaAR+4l1U8mqJUuMDBAotaevutvPRke/UtRAWbOWhln56HQYT
         TWJlwc4n23lxLbJMl8dbw9hCuJB7MApaCUwpAv3CDW2Mi6tue9I3AMk4cJg+dGa6deFU
         NGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683356; x=1799288156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=SN4pjsbmL1okbdVo+VvpCo/AnLeOQrEnPwFy9mt/rN2BKOtwgRs4DDtuUVvPFeLhbe
         /b1UMmS2CinYdg0+XhU14aqTq4LgosKcRg9kmcGEmuiNYlzPtwFtCruZLMK1HXmgmtu8
         5+OpkxfIDTC1E1HQSnqJ/bqog2TFR84Q5ub1BSQ4L/xAXI4kSVq8FStt7+AhVQP4vCDI
         4nWFRNvQb8SKk58HckbGlw6/x3Sb7m22onBT+JD7+LHiaFddHeHd7H9imaUB56zGp22i
         HK/4zi+GyfxVxcY1FxOaeedby3qK5nulyeUzl6ZP7e+7ZCZrklrP8JIEIuObUgArBTXz
         GuJQ==
X-Forwarded-Encrypted: i=1; AL+hErHXffW8vlxodkAzBTnRhXoOUazfERycdBKkuC9Y5aVyA5Y956UVE2plSsZ26f4q67o4CwGsWNwVHv34Qc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ5CKR+nQK1ydoIXyjwGhWB7jNZYsUf18ghJCcAkyV5dYzYVZP
	88lMIx9YpbeNWGtzyqIc1oxtstP44f8cFcC1PXyT0HlMrqrN7Kqg0ecm
X-Gm-Gg: AZFdTZdMzeE6mLQzGFGqcGGpiwD7YpxKipE6CSW5vCBmLJp0lYo7tKq5XPz8TTBah0R
	lCIYGriYyPTAVm6O7cgcFFoGx4lsmCKI4+I3H1jp3745YwO7riH0P/6itS6f/4FLFskglnwoCvH
	VFXJ75/zGWvg5IjRNGYKFBM0dHtDuCkJaIcw0g+KTisTJX004XJo30eNehtDZ30lfy6pUrIu/Cv
	jYmbd4FS1zzT1/NBCQGUQpbrlnJ2BpgdJHHEYVZ+J19ISOEm4sRUu2Q2W0EcJZjnLkFi5y8V1nL
	mA8tnKg7O6LXfVm8HTm2tc1VWeFiNEQ4q132/eQFYvNhgKPScW2FOhElvYsXi1Ck+bHAn425F2p
	zeUdvrlkKklKu9BtGfTNYu5Lrd1W6YCzVDGduecjtixudWv1D+9a0AnfyNzgDCADlHBV6osS8v3
	xCT5dA706lhUogV3fInDtcBk0XducYYEONYJOy+BfSKkTZZhmSsVVkkpZ29pgSvAqFWjnZQVEYO
	Eltmc/I9MWezQIZ84iGFSbtSnfjDbHeDkZeOacdFSsHkZVe2DuJaa31eIDW9NGVklTjwx8HTyeC
	kfUQ7jcKRy2dSI84Lw1t6oINyGw8KrN0xT6Sy3qXJbqdEhuvbyBUvL7rHKTOBzxvofUqjVtEtIh
	0cy/xbMEUXnCCCHIk8ydv81bcdslg6QSKFdVwo33oKQ3lTZuhznN7fNDdrwod
X-Received: by 2002:a05:622a:14d0:b0:535:266e:f121 with SMTP id d75a77b69052e-5608f3bce3fmr512128451cf.1.1798683356583;
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] power: sequencing: Add the Samsung Exynos Modems 5300 and 5400
Date: Wed, 30 Dec 2026 21:15:46 -0500
Message-ID: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

This series adds a power sequencing driver for the Samsung Exynos Modems
5300 and 5400, which are PCIe devices in phones with Google Tensor SoCs.
It turns the modem on before the PCIe link is trained and provides its
two resets.

It builds on its own. The clock buffer of the modem is on the SPMI bus
from [1].

Testing: Pixel 8 with a Modem 5300 and Pixel 9 Pro XL with a Modem 5400,
on Linux 7.4.

[1] https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Trijal Saha (4):
  dt-bindings: clock: Describe the Samsung S5910 clock buffer
  dt-bindings: power: Describe the Exynos modem PMU
  power: sequencing: Add support for the Exynos Modems 5300 and 5400
  MAINTAINERS: Add an entry for the Exynos modem power sequencing driver

 .../bindings/clock/samsung,s5910.yaml         |  45 ++
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++
 MAINTAINERS                                   |  10 +
 drivers/power/sequencing/Kconfig              |  19 +
 drivers/power/sequencing/Makefile             |   1 +
 .../power/sequencing/pwrseq-samsung-s5300.c   | 523 ++++++++++++++++++
 6 files changed, 717 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
 create mode 100644 drivers/power/sequencing/pwrseq-samsung-s5300.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0

