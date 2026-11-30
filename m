Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037953;
	b=MKEn7NI4fYjBN1vzQtMv5YPFnciwNYKMHaWLKOgP8z7zwrV7buw3xi8LNYfuK2n1LtCj
	 zlfX5PWnSLZVETuMwP2LfBTZBIMBRR8nb9l1BhgAk1C+agg/A0IbAnrb/t/pqCZorhjcW
	 2fBIfU3i8iyL+L9AZnufAWQTDIwpar76zpxwaOQmT5UdGTwx++r2X8sQI7+CdBuVbn9tL
	 /iFx7r8WGRwBLv2I3hMBsUcLQcPx/BrB8BE8/mssSg4Szp8PZR6fcBTpToufmIRNkVUCh
	 JBK6cYSvze3C8lgNJuw178WL0aC/+MT9E/11aPgC8+zu14puhLLWgyZsc2HgDxJlszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
	b=zsxh6bWS40ltCAYcugTib0P3fqJ+XEHV6KXcUlJZXathYU1XeRfFWdkzITWEPKK1AZZd
	 b/NawLqU/j1G/YURyrPHh4SGtoA8aXWIv/aLIPsS2sC342o59B2mU/+lu0hYOF/a+xZ90
	 5hatnnYzVxI5bSCzhJnpBO88SxkAPvHY85Hn00UMOQeHdbWMbaKnTGe0MY0jW7x5Pfkh1
	 o8+50DCSOt3jNE5/x3gjz63pYW7f4ACZXoLOUnM5pSLYwJDPyWinDwqYMXm+DrdlgxN5n
	 VHjHNNoVCCFvZbcEoi1xSgSkpK25TzjHfafrERby/cszglsTKynOLu3t91yuQk7McBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi6V5eWa;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88769606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88769606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi6V5eWa
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f048476ab9so71243265ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037953; x=1796642753; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
        b=Gi6V5eWalttylgy0p/V1z3Ckr7NSVyqtCri1RzWBLpDIYmL7gqFl89dBvcdWRi/2Fv
         Y3H64MtMJVLkAG59EWToGacXfK1y+2ZAPJrxx31qSD5IT3zlfWb3Nt0B+9fiNKEhxQip
         C9XB/weLmjahFMl5EcXmaGGqC9YFMDq//+lRuhNSYSEUDpCU5VHl/Py/Bwn5bHqbHEjd
         trIe1h2BmwEc+HKih0d5DA34Ita/NSdbGTMqsRDo0gptlBCn2TL9HKeGKq37pwYUT1O4
         0A5KIz/w+e/IfNC5xDgtBM/OYQwx5a7X6u+mS+EaymExml3qpL4l6c9cBLLClO2itCU8
         GcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037953; x=1796642753;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
        b=uxHB9ETHzsP8LU9OKRcQCadT/CsrG/4wKPhgfBM9toslgLRvxx3+kRnmIg4mjkbYZl
         6KYEDzOrpm+D6sDO+BmW+73+MTT4nJCDdfiDLOMfmrAIxEywehJcwsphRlFLhmNzYvY3
         Qi/6l2IBj4EAOB8rjseje8U8bt57ZaC76sFgg3wz4p8Wx25oXuu8tQ5WcPmVOhUiY4Wx
         6ayNmcoLqBt/x+ug1i3IBn1n7oN8j6jlnS+ASQJpsLdRHHj1p6q6HAnkfMK32zJ+KsQ5
         /mEKb9Erxw/XYGuEe3UNqy9uETM2soH+jA74UQO1Sn8jmt200Av9p4n2LWoyj0poLMS2
         xRlw==
X-Forwarded-Encrypted: i=1; AL+hErEFeZt90xcvEftwwQ+3kT+wG/h1Z+MORA8K8gDCpwW8GkMnlQs1BnyuyJaEuYRrvwbfC46cetDFIJ+hO+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aOaLGc2+7MyAiB2tWw9pWk8HNhxu4nv7tLnkyGj6k2xVwfWT6
	IyC7K6Blc9LRfIjsImu2lk6HNZsUzXRb5Keb2mXtyVcTXvznl8FXCROo
X-Gm-Gg: AZFdTZeUgzT/3/ihnpQ1WjvkJ7TLWx4Ut2bnyWO10uvJu9ZFqfcSJvfMfngRqUFOAMM
	fUpCF2ubWkQBQ0i5+9xGtpsvbGBcZl6NTOhIzgEdkgNpKWtFTwj8Cx6HEPpV3Oc3tCubiij9xZ5
	lwCczvR5M1p3mMcuW+rMDuD/12BUhKlijPr61baBz9PICws55+PWrGce6TNZI2CpKp23TVLsNzZ
	HCGt0CqEY61e6UYgoCvJQ7Qgw3y6gkTve83paEbi42rs+BQRDkuEZruUvC4tzvpw95F7X46mEg2
	ByCqW9MIhkuaLhB8UnoeEFhg+prFihNNQ8qzoSpGf47bS8E1MmwjjkyPynV13S1etPn2zhuU0lC
	Awi5KC/FbK0vPn/Qq75S6TRDjnDCdnG+mT/FsMhEW7AjBfC+1OfdtmOYy5jqopWWOLsb32QXacj
	+sCzXpweXwwbpAYJcd2fmTHyBNmo7mpP6t0nswIcBYuO6+Pd4XJ2KWUYNaXNWSroUqszbHfJaPf
	oEnL5L7rHkbPt3QmbvDmcwSiXj9Q2vrqVwxzBGCEyXc7PTts/P1AN0Ta2QN21FtirmNREiTtxtj
	9XXsYTS5oMzXpyMo9CyrrPeH/78+Tyg=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr33913954a91.26.1796037952715;
        Mon, 30 Nov 2026 03:25:52 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:52 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Subject: [PATCH v5 0/5] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
Date: Mon, 30 Nov 2026 19:25:33 +0800
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC1dDWsC/5XNy2rDMBCF4VcJWneKNLo6q75H6ULWJREklpAc0
 xL87lUCAZOdd3Nm8f130kJNoZHj4U5qWFJLeepDfhyIO9vpFCD5vglSVIyhgFsZs60eSprcXC9
 gvYc0zY5RqV9HgHYrJdcZgtGjoIFxJQXpZqkhpt9n7/un73Nqc65/z/zCHt9Xie8sLQwQInJEO
 zBllP86XW26fLp8JY/Sgltd7tURKDhD9RBNlGqI7zrf6mqvzrtumOfSDaNFod51sdXNXl10neJ
 ANYuCaS+3+rqu/x4gwz4EAgAA
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
"UP Squared i12","UP 7000" and missing groups and functions data for 
INTC1055 & INTC1057 & INTC105E.

Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
on the AANT0F04.

There are no compile-time dependencies for each file, all pin groups 
functions data will forward to set default when pinctrl upboard probe.
It shows an error when run-time dependencies are not mapping to right
groups and functions.

The pinctrl-upboard is provide additional driving power and pin mux 
function through native SOC pins->FPGA/CPLD->hat pins for flexible board
level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
Changes in v5:
- Update the fix patch to use `if` statements for improved readability.
- Link to v4: https://lore.kernel.org/r/20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com

Changes in v4:
- Add an index for ish_uart.
- Update the fix patch using a better approach.
- Link to v3: https://lore.kernel.org/r/20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com

Changes in v3:
- Update detailed description in the cover letter.
- Update fixes patch detailed commit messgae.
- Correct the I2C group mapping names for the UP Squared Pro 7000.
- Link to v2: https://lore.kernel.org/r/20261125-upboard-pinctrl-add-intc1057-intc105e-support-v2-0-c8079f8f569f@gmail.com

Changes in v2:
- Add missing SoB.
- Fix CPLD I2C pinmux-select by good method and update commit message.
- Link to v1: https://lore.kernel.org/r/20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-2-f2322a91686d@gmail.com

---
Gary Wang (5):
      pinctrl: tigerlake: add ish_uart0 groups and functions for INTC1055
      pinctrl: alderlake: add some groups and functions for INTC1057
      pinctrl: meteorlake: add some groups and functions for INTC105E
      pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO OUT not function mode
      pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E based UP boards support

 drivers/pinctrl/intel/pinctrl-alderlake.c  |  40 +++++++++++
 drivers/pinctrl/intel/pinctrl-meteorlake.c |  32 +++++++++
 drivers/pinctrl/intel/pinctrl-tigerlake.c  |   4 ++
 drivers/pinctrl/pinctrl-upboard.c          | 111 ++++++++++++++++++++++++++---
 4 files changed, 179 insertions(+), 8 deletions(-)
---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261124-upboard-pinctrl-add-intc1057-intc105e-support-e87b40e13654

Best regards,
-- 
Gary Wang <is0124@gmail.com>

