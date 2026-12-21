Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889879;
	b=RRDkCbWeAt/SWEnbAi5TCfB60ElhYjYHO8xrTbIxR4dVBgkDIT3rq54YWFdVsGW3ZDeF
	 3sIjb9hT0xndJNwxFbuyVfNLIu2nDkQ4rew6pNeiERzG3N7D+kAWeGFpAxNQS/GtXqegi
	 BrdN7QDzGt677RlA7qBnPN8j5Avqqzy2fOgDIIht3DZO/8MgcDQyfSLad2dhQCTNOsowM
	 dI29W3Psvjm/JM79YkMxjzhW+Pw39RRhjEztVAmtrLzfHseA/IXTm/lbh4LHaZVYKtO8f
	 9+6JBQyFumw5uCfICl7GXicOJ6vqvmbb4YhhSQRTM4GTv4OzpWy3SCBNHr/C7Gf22Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
	b=3ufIKqfPD/GDxqJ1D1ZsIuCwKQa1TuXA+fAkzXnzUzuKHMSA3FRtaICvALUfSMp6/UWK
	 3fuFqUp7ynOTNrYUp+64G5fUVBrrLGrXUMqnAocVuw/TbNOTF9gwzr0QRIs+3X8qdnmMw
	 NhORS2fkfWfHvHFAtTnUHEHP9rOrDQ175IZQJul2gMAxfRsJ+k4obJpfac0mjqsNBgjPp
	 2geo3DDdPoz9hzQ5A1nnWKxczmjDEDgycx8KN21Z5UbEBAvtLCFmI2Jka907ehQO4kAJ9
	 8FDtfUlPaV6urcuS/rYuvwIyOP65KlzfA0k6xtsm843w1DvB1+8DLa5sgvgy8zQTmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVLichwM;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9746606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9746606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVLichwM
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso84040eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889878; x=1798494678; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=CVLichwMElZ7o+BmMIiTDVRVvPq4gs6ggws1PWCrBQ18Rx8/9kNjTIkcrMFksazc0X
         YHkZ/dwEmfDW36dXG/sBQpWzX66Osk0afJ84qdfgs9zOCKvWo3GFJkloeyuo0dO4lLef
         jef9Nv8mIENP3ZkV+8Wx87hzEfJ++GkT/tqO5Ej8NsFOgi3jllAmPyVLQWpDVHnnSn0u
         rD5SqLoGc1BdOnElYb5be/OBD3Nrq+QpocmlOPRJELEFKHm4NGE5KCm9J6dQHiuxWjTA
         CzckufJ00sM+b6OhGq/KmpCcJK4tEbrjlEiEhGXdOQp87X9nEUr4YD6ZDVCkYpyZDtIe
         euCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889878; x=1798494678;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=vy3yddIbkqf4TZipcIc30LnsdMLvBBp5U6NebZvpz1uWORYAmyGVIMphkIGM3IF69F
         X0ar0jMLt4IE4FAKw1vCAEvw3ilT5/w4a5BjJ+d4xEQpSuYGcnYr4nNTrgh4jJpo2rQx
         n9dELDO+CIq/sOWGkuH1UkEdt/pMbemgnCzD1eyGm3i17YFe8tvHtztXsFlbfX4FD4c9
         wQS1DAogOWj71IJP8uLSYNdONgLEYs9HsFqlq6Tnb0/BVc8zDdbNi7YYr7LQrLbWpkcC
         Kv2TyB+JJYWWHw0xQ0c/B4GBnZYi3u9l2EyKKzXTooa1hSgAJM0HXqLgeENXYxiR6xRb
         frpA==
X-Forwarded-Encrypted: i=1; AL+hErFc36Ylp88obeVSWOhhEIwoJSfOLzAr6nixeN90L+1X7oJUYhTY29TIwSf4L12pOWL2ILbyLiM2syHOMQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ha+nDdeaUYf0rDWawsRj5UV+hagBoL7KuWlsyo6gY2DKNmJA
	iJ7zkOSv4IJKJ1909vaOFYLWhaPjEbofbOhef4zEZuafXCkbkLBUN+Tx
X-Gm-Gg: AZFdTZfJfvV+H8qHK74HAyPvoxLqRg1pxrsu5faY85lK0j5OQmfRu8ovxoJQCic24dy
	f/oK7NRy6CMkmrD4xzLtxMyzy9BHMBSo0Dgt7nKlB4C7aR0UdyGVavjq0d68l8RIJum89k6rttV
	iphPRl0+82LjhsDaWVG49+/by4iRVVfLdnWNMgWDOEeqIL3bbuy5PRJ6cdesqo8V/fWzyqXLz6b
	XCpX26MFAClO59bYPm4M39VZQ8s4jUmLDzvZLnVnLBdUjUkC7YsTItryfAr3cr/Bi/i3zmTxcUm
	y0g5fBcwbx4/aIk2zOOsAHZPd64TCE9SIw+Z4RSfcCnwueeodMjukvgKXtCsT5tdDe6tEcjUDtI
	gdLFhhx74E6B5ff4W6c632olj/eO9xpzwDbS6SrH/DZtWrqU4ietA7wm+rkva8o3SwIir8CykCQ
	nfl/8W4qAp4sKhZ+hFRN1JnSUqFCqXtlJhAysoMWbe/xA0VRqgvcyJFHTfCdn4OJkwwa1wTVtzp
	nLMsswvqQ87rnUFwc542vua3TcYGCEYUUWHyJmPMUux6tZFCMYtfAKnnvSkYQLdZjWbtCKvdlWj
	QTNaeV4NenaF+4myOde/fhDdugSj/bYxUO84gCQ60TPDlyG8TiNWI8c1H0Bt
X-Received: by 2002:a05:7300:8c14:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38a9a32f316mr12040616eec.11.1797889877681;
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v2 0/6] ZTE zx297520v3 USB support
Date: Tue, 22 Dec 2026 00:50:00 +0300
Message-Id: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2OSw6CMBRFt0Le2Jp+qAoj92EYtPUJNQLaFoIS9
 m4pxuFJzv3M4NFZ9FBmMzgcrbd9F4HvMjCN6mok9hoZOOUHxtiRfCZeDF4TI1RBlZaFkDlE++n
 wZqfUdKk29oO+owlr/Gc4fA1xImwaaOWRmL5tbSizDqdA0gxnDNaKxvrQu3f6NrKU2G5w+r8xM
 kKJprkQXJ5QMn2uW2Uf+9gK1bIsX6bTdTzhAAAA
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4794;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=5yEiep95rXa5Lf572xtHF5BYSuf9gvmMHO6F4Pium4c=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c8IS5190iKFKpg57f1T2T0xl0W+Ux5vNdz
 a9Wi7pnmE+JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLNaxAAm11yP9Z02DS8BjxgitVqP243vX0VtYo
 Ca8QZA+XwAzAVB17n767v0TAVsUxrZU0FP6OmDZHQHIDENHrpW/W+dzKxjULCgsnYuq1IdfMLYI
 7oXVWoriZ1eIDAddeOvnA931Q0FLnOIHSnNQLvMtiK421VX98x8rS8MdPFBK+flJBXLAzIZgM+u
 T6fl/AyzhWLMc2gk4Xzem6dJSQrBcib3DXY8O2HUXhtP1gnCMFPmM2HvnALCPq3Cl/fPIYR17tP
 6ZwqNG+5nA1lNH/JezslM0wc2WaZrV4w8cf7/9AYNshE69zAb1pyszJAFuB2YQL6rR59MVBbzQn
 NIBtfb8yP9z3JbTVHo+q+SKZ76AeN2XZPHMxcF91q6kRCg32P97SmyHV70xBhJk3DAeQhIy5PfJ
 X6L31cT3dUpGUpfJ2d3kS+dCfMvcFCohcDVrkAKkAohTh8GnPz49smmDNMd4K9kG6+M4NkVCrHQ
 oDmXb/TrKyZJagg3Fg30hlnLdznxwRO0I2ABsGwnUTandULdCmmj7iR4dmfBsCcRwz3LrMgWkuV
 qDEqxq2yKtN0H0GMjJNM/1i57pai+SiW3JBv8ar6o3linLUxyeFRlPACIOdJIgh4s76j1xy8vvk
 c0Ld2fM+XzvfCDDGLTN3vW5EfZ1shXlyf4+ejMwNxk6R/A2txczc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

Hi,

This series expands the device tree and drivers for the zx297520v3 board
enough to enable the DWC2 USB controller found on this board. This
series depends on the zx29clk MFD driver that has been accepted into the 
MFD tree, but not yet merged into linux-next.

The individual patches contain a description of what they do and the 
rationale for design decisions. Here is a quick overview:

Patch 1: DT bindings for the node containing the necessary power controls
Patch 2: Add the socsys node to the MFD driver
Patch 3: The power domain driver
Patch 4: A minimal USB PHY driver
Patch 5, 6: Link it together in the DTS

Dependencies: 1-4-5 depend on each other at build / DTS validation time.
2, 3, 4 are build time independent but need their previous patches to be 
enabled at runtime.

The MAINTAINERS additions are going to cause issues though. Once the 
patches have been reviewed I can either take them out or create an 
immutable branch.

The open questions:

1) How much documentation is appropriate in the binding .yaml?

I want to document the identified registers *somewhere*, and since the 
yaml lives in Documentation/ I put it there. I do understand though if 
the Linux kernel doesn't want to be a backup SoC datasheet.

2) Power domain vs reset:

The pm domain controller has a reset, isolation and power register for 
each of the 5 (maybe more) devices it controls. My binding links them 
together into #power-domain-cells.

To start up the GSM controller, its driver will have to assert and 
deassert the reset. The GSM controller (Derived from an Infineon 
PMB8877) has a self-arming watchdog and after 2.5 ms it stops 
responding. With the power domain it is somewhat awkward:

devm_pm_runtime_set_active_enabled()
pm_runtime_get_noresume()
pm_runtime_put_sync_suspend()
pm_runtime_resume_and_get()

And hope nothing else is holding the device and that runtime PM is 
actually compiled into the kernel.

Life would be easier if I expose the GSM reset bits as #reset-cells. 
Otoh, I'd prefer not to do that for USB, as USB already has 3 different 
reset controls already and adding another is awkward. I could of course 
also hide the USB reset and expose the GSM resets.

For now I postponed the issue and don't add GSM related controls to the 
bindings at all.

---
Changes in v2:
- Fixed issues pointed out by Sashiko
- Removed the reset mfd child from the socsys MFD_CELLS list for now, 
I'll add it when submitting the relevant consumers
- Removed manual devlink to pmdomain consumers

To: Stefan Dösinger <stefandoesinger@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: linux-pm@vger.kernel.org
Cc: linux-phy@lists.infradead.org

---
Stefan Dösinger (6):
      dt-bindings: soc: zte: Document zx297520v3 socsys controller
      mfd: zx297520v3: Add socsys to the mfd host driver
      pmdomain: zte: Add a zx297520v3 power domain driver
      phy: zte: Add a zx29 USB PHY driver.
      ARM: dts: zte: Declare nodes to enable the board's dwc2 controller
      ARM: dts: zte: Declare the HSIC controller node

 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 ++++++++
 MAINTAINERS                                        |   4 +
 arch/arm/boot/dts/zte/zx297520v3.dtsi              |  42 ++++
 drivers/mfd/zte-zx297520v3-crm.c                   |  11 +
 drivers/phy/Kconfig                                |  11 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/phy-zx29-usb.c                         | 183 ++++++++++++++
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/zte/Kconfig                       |  15 ++
 drivers/pmdomain/zte/Makefile                      |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c        | 273 +++++++++++++++++++++
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 14 files changed, 657 insertions(+)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261117-zx29usb-c3a90ab59354

Best regards,
--  
Stefan Dösinger <stefandoesinger@gmail.com>

