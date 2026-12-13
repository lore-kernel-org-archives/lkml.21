Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189391;
	b=J1Or9/IYoCLMMzoZK9MwFCEBgUR66IUwYVix/rWWHLAJqbK4beLPMt4xzaVJH6VcvniS
	 TXCMDxan0euXiWwjQhGt+xdGyTzFWDGTcR3XaGYRewnWfQtWEeZKoN2W2Lda7UA5zboGn
	 M4ZZ/j2xVLJlC0+54fD2dxwONNxWWICAZG4GAw6T0CSBmNtkVpxcGfUyq4jSmw+CBDY4s
	 jXpEo2uwECwaIFsnC7uFf3MGadsjpBtyhcwTyvzcgDMBb3yZJh7n7N0gxiLyCBgFkjcJu
	 viLumVGgWwnle371nFAopnX0sREpigf0wxqTC8DXmnoZognHI63Ub7AZGyhBYlNbjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lEtQ3/b2w76hOoeNOaLD0rYpH3sbFprvh0j2/c66JVU=;
	b=A5yoncBb4DqM1vQ68KCGHyWqeNCxR0RBXOKgYhsa3yUU/iotN0epIFxWdlq+aSgRgQsG
	 fSsoWXXJK6qFqNJcKAynfcUvb9bg2lWel3zx0g/TJbEZdaDuBpsA6I2v/QABwmLutTdO+
	 aHo+KSb8DzqTXI2WL0bnWz2KZRhD7EzZXTJ7joY47gQB++xEhnAhjlhZ9NHaYPgpYkNdR
	 NbpE9H2wYcpKZoQ3PC10F8KMxp5UuGjHLhIvvJtQIoeiqLYVs6jJ5iKo9Y9V+afyDw7Nu
	 tQJe7lFbePBD7vZwgRSpismaQIvdomSqbvNwWWZddq/OxTShTVPUoxCqbwLKfZmqs9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOozJt+8;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4174A606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4174A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOozJt+8
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874781f6easo198760eec.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189390; x=1797794190; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lEtQ3/b2w76hOoeNOaLD0rYpH3sbFprvh0j2/c66JVU=;
        b=DOozJt+845gNb3OgjvH6dsj+8+DrNp7K7PiqXiXm3r8Nmk0oDevK3mkP+uW1oupHAx
         WhSs5MgjEqNDTHAyUFoLnttXxhtHo/WupL0i+c5ZKnyFLqwF8V9b01sPB7xOpT6xqPYR
         5Pbd6DvzMzOuWvr+r2+PWbr7oEcJsLc6nsp4ej/u6FXko7EsOhTRTOFRDSo2YpmsnddM
         R0PmwhVL1vNZVouVERFNU6+k5iNbWojlaIx6RcLFI+8iXTWorkpLjXoCvH+8GESs/b+c
         2HxbYuwoVUFwumq/WA/fZ9hRk9fP/0EIxfEisUprY7OfgvUqLkjdBL+2QVvEGormrjar
         eltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189390; x=1797794190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lEtQ3/b2w76hOoeNOaLD0rYpH3sbFprvh0j2/c66JVU=;
        b=mCNbERmLNZ8YNUZCOu/Xc013rOmS3bjpB/jRPYPuY/kxcnywSFCtY1WLWnBPVaNgEu
         uT2OveNbtvqpqmt7P9E3yin+dAjvk7/ah4YPKguuW0s0XQme/K9cqxU36U827sniRH4Y
         CWuvw0aOLLfI+WN+DznKBIFdOHGOzb84AZ1HfOCbSPIYoDibQZkJj6bOa1fes/37Rojk
         shnpgShSrqek9IMxTz/VubCz6hVZCbLKt1a+oBU71Z39qV+DGq/mUgqrpmFtthec0uc7
         cbcoAmWTxoTTtxmegtodbvcNkM8Yx2q59gbrQm6zB1Bla4KwXWdgKV2FGDTxV7m5MFDh
         QkYw==
X-Forwarded-Encrypted: i=1; AL+hErF4Z6DfBCYBnkj0oukUG/EGpf37RSB/aLUw+v75C/xT9Wml8iXFLfxU/hYP6ULyMUsuRA/TZ/jnFHZvkZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiXnnkstr0d0cflZo+kE7zWxcAwxx+C1yU3vyliKdnUrri9zuA
	hzd00W+aiBpH1q7xSLOfgIbbICmt60zWs/V1+jcIab2M6pZeWLq9eZIN
X-Gm-Gg: AZFdTZeJw265okazN4ugd/27BJ+0E8Dh9zF+yTlUrMmYJ+12lngNjkMYjSiu6RJNLwE
	fkmRI/cdCax3kI96MjckPXT5fgd9amA0MqoXfV49BeSdXoxmW7ZlWlDEzGppabTJNDEYZllBKj0
	8khIUXnljAaBLxwgo2hCN8F4R3PwMmjKQ1UQfD9juuBm/Da5cGQ5gR+amjFDB1dtoTB4ZtH4Q/w
	KHJShpFrA+AX80g4JJDO7ZIZOUpaP3QNVx2COGHnov7k0AQ9Q9u4rK65KmdUQg8LvC8uijYBcAA
	8fHMYlLr0LbnWUrIyUQx9fC85BHjoObNkfSgYZTGKlPONkR6Ycr+CA0JtpSwmBuHFNO6CKFNO0z
	cW/YlAC2mx4ROkccTovMDrimykyyUZbETR/n04CiKKYJO9MUTtp5bBW0UqlqWr0UV7EFwKisLI5
	bxWuuLBkhsYU6wCYlpVKsUHiPKivXOqFr7NXVVx3CiQ3KkmUK2Qub3rYjg7jCEdpKYDrSa9nMZk
	a2ebpyQdX8UWrbd2Fde2+JpGRbuUpdYckSovGRrJAkgtwwVgvm4dvw0itiJPzAitNreydo86YWV
	4rf1ai4bwMiYK4YBr+akdccNVrDCWM7figSm4wHpdiKEZZDgRNOjLZsNY714xsdL
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7647774eec.0.1797189390205;
        Sun, 13 Dec 2026 11:16:30 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:29 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Subject: [PATCH v3 0/9] ARM: dts: ti: omap: fix dtbs_check warnings for
 omap binding
Date: Mon, 14 Dec 2026 00:45:41 +0530
Message-Id: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQqDMBBFryJZd0pmDGK66j1KF9FEHaimJBJax
 Ls3SqEFl+/De38R0QV2UVyKRQSXOLKfMpSnQrSDmXoHbDMLklQhSg0zgx/NE+wcoeMXmKo0Fp0
 tSdciW8/g8rwXb/fMA8fZh/d+kHBbvy3EQyshSEAtiSx2nWrUtR8NP86tH8XWSvTzCeXRp+yrR
 mqpWlXVdfPvr+v6AYOUvbTuAAAA
X-Change-ID: 20261109-ti-omap-dts-fix-a63ad1ed3298
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=3077;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=VFTvBHAlsUSIoySuMn/TInhzhSoyYU+FjpVgRCpcTZk=;
 b=/hjdeamffSNE9pU3pJMcTnrkkX2Qnvr8IW7d275W2kneLEuadoYaqwKoHFjXE1JOHaG0ysLIH
 jx3Tqx8PawCAhGQTwdE56B0lbJUxRmaq6jyFIdQkjGQgjCKbVVjGkMz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several existing in-tree boards and SoM variants were never added to
omap.yaml.

Patches 3-6 document the missing compatibles to omap.yaml.
Patches 8-9 remove redundant fallback compatibles from
omap4-panda-es.dts and OMAP3430 devicetrees.

am335x-nano.dts and am335x-pdu001.dts only specify the SoC compatible
"ti,am33xx", causing dtbs_check warnings. Add board specific
"newflow,am335x-nanobone" for the Newflow NanoBone and "eets,pdu001" for
the EETS PDU001.
Patch 1 adds vendor prefixes "eets" and "newflow".
Patch 2 add new compatible "eets,pdu001" and "newflow,am335x-nanobone"
in omap binding.
Patch 7 add board-specific compatibles to am335x-nano.dts and am335x-pdu001.dts.

---
Changes in v3:
- Split the CompuLab SBC-T3517 AM35 change with its explanation.
- Link to v2: https://patch.msgid.link/20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com

Changes in v2:
- Add "eets,pdu001" and "newflow,am335x-nanobone" compatibles in
  separate patch with corrected commit msg.
- Link to v1: https://lore.kernel.org/r/20261111-ti-omap-dts-fix-v1-0-19022d1ff4b4@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>
To: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
To: Roger Quadros <rogerq@kernel.org>
To: Tony Lindgren <tony@atomide.com>
To: Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-omap@vger.kernel.org

---
Bhargav Joshi (9):
      dt-bindings: vendor-prefixes: add eets and newflow
      dt-bindings: arm: ti: omap: add EETS PDU001 and Newflow NanoBone
      dt-bindings: arm: omap: document missing AM33xx boards and SoMs
      dt-bindings: arm: omap: document BeagleBone family board compatibles
      dt-bindings: arm: omap: document missing OMAP3, AM35, and OMAP5 boards
      dt-bindings: arm: omap: fix CompuLab SBC-T3517 compatible
      ARM: dts: ti: omap: am335x: add board compatibles for nano and pdu001
      ARM: dts: ti: omap: omap4-panda-es: drop redundant fallback compatibles
      ARM: dts: ti: omap: omap3: drop redundant ti,omap34xx compatible

 Documentation/devicetree/bindings/arm/ti/omap.yaml | 107 ++++++++++++++++++++-
 .../devicetree/bindings/vendor-prefixes.yaml       |   4 +
 arch/arm/boot/dts/ti/omap/am335x-nano.dts          |   2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts        |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts       |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts         |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-ha.dts             |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts      |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-thunder.dts        |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts       |   2 +-
 10 files changed, 122 insertions(+), 9 deletions(-)
---
base-commit: 65f4ccf74634be22d5e57d7159d667845e354c42
change-id: 20261109-ti-omap-dts-fix-a63ad1ed3298

Best regards,
--  
Bhargav

