Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466373;
	b=BUyW6QNC1z/fiMQmSXf6JhXO00sOi00id93j0oLRddkgJWCCvg/j5ik4BlNt1M3Wik8E
	 6MxIC9rzrjzZAToCyeS/h39kX+/t1woReItn+E4TkvfOb9OME6/uH+os9qg9BKij3xDnK
	 UVEjlBfPalUz8+6u/YpXT/HZq2spnEjIOLTYrCKrkNxsy8L083r6/Nb7lTxNOZgtGb1jF
	 CDiezWwi/q0x4cfJzznVPcXEiWImzqZVhhT4+PqN2d96SFZYJJyx1ewI+WQ717rfW2u2K
	 sBAO51XziK0UDvbCdwtturCS6hm5LGkJll8R1in/yxHyqQFI4vIDVeiQ5cvWy/fcl6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
	b=NiXOl7RuWfZqs1KkzGgVPB8NJgPJU4tmz7WpDuML63wrQCr95Y8091HpzEiyYxNKIqXL
	 l02T44xC1tdquY+pI9JuII2+rRvKCS29S2ivssHdKPObKKH5eike3yZhOisStvKmldHSY
	 V9ZdUPOGKKqBkTtgYyZGQCwXIaljfvrJQpUxq186ULr8NbCroefh+4MfWe7OaDc2s8AUc
	 rEngFDr394fsyQDY3iAv2u00YG7GVXaOLeRY8aZQ0IXjm6PR13Hdeq1RzadUnI1+n8k2e
	 hYE3zhyu9WwDUrJ00S+mo+InmieQ0wlSR7hjWndpRGc9fJn6AiTRsJjMavtEUEpB2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C7B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50bc4276797so80264fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466371; x=1798071171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=lQzE9iyTLtBG22UK7ztjzwxEO6nWfm38lCbIFAkbfib1+0NR++r6qCGD3FfFijg5hW
         ta1plVo8Gymh0rBmbktSRo9OM5KN9q21NWEnedQFXYXeL/ist3NI39gpc/N0vGXNPYep
         IP8t9+ri0WdrjTwsRnD2mULzCefT1AcdNDjCQUobNjO7BFkD8mvy2FoearaodhYDzk3t
         uioDmxTHCaYXY+gKsg0APnVwyZ0eypExDkMMiHSxYmfaKvdAk74N36aqn6ID18cswhM/
         L4igQ09bysB42efvEBXTyAGvO2y5ork00RT6HUwlUPWEwopA1k/eyH1dIjGnHLyxCr42
         Wy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466371; x=1798071171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=yBIENA3qVonwbFImL73bWnOsk5UU6pEPh4+Vxky5KcfzZkxlSCey8gJPZ+S5umVnqF
         DMCjf37nR9ojKWQkljOn5kTqBcv70ogqvjqJ3owGVfi2s6AhqHPqu0DwVgkPrMBlB6dE
         t3Zk22iC97h1GiTydfptgXisQWhn3tc4uY6BNjPY4XEI1CGvrpI9/gtjUd3mdhChW71d
         huDHZBAVVfsnX39Vuv4mIYHy1ROX4Odgi9nzhzTg8XgMF1lNJD6kz357us9AhHg6c15Y
         ZU9OkYUoXoBgjvWCCz1nc6upxILFd01h5CWIFxWb+Z7Sj0Ex07pH00zE5YUzbISkL9Ii
         b1NA==
X-Forwarded-Encrypted: i=1; AL+hErExyZC2T1l7BlZB1Ydoda3Hu67A2ZxGrezMJtBKq6b6MInS4uIGAA0ExaN8M6YSrEqiLI97l9vLefnDwo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+4FKlFbrpVV4VAzG0xy/DRPipC32VCIEzmT82xoY7LlBvybhW
	mnXUwTA5mMaT1YwduR65scZY4d6MJDQAnt6uCXhEwxxFF6381bwQThvriC97YFcvtRc=
X-Gm-Gg: AZFdTZffgEkwqtgHVPuKBbns+iuQ+MOSnjR0Y0fPppANsC5oK4DRAyGRdUvsbS5PA00
	R5e4XkwK9cF2+QEieFFsY6tLxTJ33HKKD6z8PZALYTa1Bxsznvjukexc9CM/RZIeJGfP9oKJ1G4
	y8j8hWej8SOEghIRWB0p2CmLKxZHBiireb9UA08P2f7oLIjaPSMQ2iC9TiK+0uliGjyHbqkb8jx
	UOB28P7kIJTOsPx99jc90C/WonHAm+YGpUnocwy4fqk3mDMnTVxDnwMRLedlDrPPOWtrly3c/JX
	D1cc88O+2jo32RHoz0Uu5NHpU9Sa37cFkvvYefy83mCjcef8gDomQaUNY07TJpp0E2i8Wc0gtiU
	Vm3yTuHZYO+l/iZfT+5mZriZTGTgibeU8AMWKy2qp5XBlCZhlldsnNjBvkQ7jJUIxwlli5i20zv
	tJl+/L6m09ZMxrLQOabodEcyiMwIGQOFWO3QAUaslD7zvAu4Gj3mHOngsqUBoiK+4XBVEg3bUXG
	/sYgI4/Abl4JHpRfNcsehyWEjdWmj0ZS8CQuO0L8Dc0oSBRRZ5DxeHZN/Jo+MOOP21bXs9oT28b
	5sGFv/xsdxInBIxZzwUOcGMgp5pQAxQkhXjBM7SC30AixTzE0NgVmEL7xifpdKPyxgoOb5rWyX3
	5kZE=
X-Received: by 2002:a05:6870:e249:b0:50b:3765:cf5 with SMTP id 586e51a60fabf-50c8bcb71d5mr45545fac.26.1797466371672;
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	daniel@riscstar.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: phy: qcom: add qca808x support
Date: Wed, 16 Dec 2026 18:12:45 -0600
Message-ID: <20261217001248.2558159-1-elder@riscstar.com>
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

The Qualcomm QCA8081 PHY (and compatible devices) has four power inputs
available.  Not all designs need to control them, and some might connect
multiple power inputs to the same rail.  This series makes it possible
to optionally specify these regulators.

The four optional regulators are looked up by name, and each one
that is defined is enabled.  When this process completes, if any
regulators were successfully enabled, a delay is imposed.  The
delay period is defined by the PHY's "reset-assert-delay" property.

The datasheet indicates that 23 msec exceeds the worst case power-up
time, so that is what will be used for the TC9564 board we have that
uses this PHY.

					-Alex

Between version 2 and version 3:
- Added Krzysztof's Acked-by tag to patch 1
- Added Maxime's Reviewed-by tag to patch 2

Version 2 is available here:
  https://lore.kernel.org/lkml/20261015143849.483339-1-elder@riscstar.com/

Between version 1 and version 2:
- Add a devicetree binding update that was not provided in v1
- Remove #ifdef CONFIG_OF from the body of qca808x_power_on()

Version 1 is available here:
  https://lore.kernel.org/lkml/20261014172300.292324-1-elder@riscstar.com/

					-Alex

Daniel Thompson (2):
  dt-bindings: net: qca,qca808x: Add regulator properties
  net: phy: qcom: qca808x: Add regulator management

 .../devicetree/bindings/net/qca,qca808x.yaml  | 16 ++++++++++
 drivers/net/phy/qcom/qca808x.c                | 29 +++++++++++++++++++
 2 files changed, 45 insertions(+)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

