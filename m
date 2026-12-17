Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550332;
	b=kJIcq5V7e/jGKZWQSreW2CxkOyvBQ1vNLN+peer0v6b228yK6AN+PhzQB9Y80FyeSyo2
	 eMrrCzDHOopIM333rBugIQCzDP41qcVD+fVUdyw0gglbIT/J4QmokLle/YlSwJFaEAmgk
	 CxeBvXGd/ieVjC/OWYlZp/73BHfP4mupQ/5v7LCL3gwz7aEXf2NRPk9r47A/a+ySR4bBS
	 rrlI2LdLFB64oPehqE8jsEJp3bQ1JEhmcgIBk0lOY0DO1ummUv6PbSt8i2KAV78LzG8of
	 qk6UUnWa/6bP0qiKitJGIF3IlbL/yA5btddNvyARGmytd/hxmSnlakFhWOXtOCaOgUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
	b=msqbPwtxwvBBtMKfLiMeQpejWYh/QJtkrjj2OjckKArjJ4YQRfQXRqhQzNWwPDxyOZQM
	 GWgip4uSYChUrmCGSAU8YO2hYeaOoFZox6EyZFJ7hVHy+LssCSPJ1nBH2D4FOXaqpMRsf
	 Q1EDT3MEcR51muytW7H1uBA2VGIsyMqGap8XwGCDtiPQuF2Twqz2RgmdDz3jUdiP4lLUU
	 8TudIZCg9KEqABK52c4Fuu+fYSz5BbQARfNmBwea9vOxpTxZMaQVRBqDAQjhnY+4CrxPk
	 DfIWREIZ7KY1hcISFCv1mwIoCTBAVPGNOSdMCkhib7skbjAFAcy1Ocr/qeih+P7GHbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZXSoeMAA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86538606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86538606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZXSoeMAA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so47790f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550330; x=1798155130; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
        b=ZXSoeMAA2ULceDoVQP7dWGhzmfTJJ/izjX5lxqQBrWLpXfBMTcUciTXhCqk7IVmvCy
         G/9wjCnLgJvDtTZEX7pjdC8My8zb/TrfuTDiaPqqewB21aBWNkQGVkGugi04l68ta8Fg
         hhZPOy+ulgBwBtRWmAiRwrhqAjhweJc84CGaGAwUN3bScRH9VI7koDbT0ngHEZFm+u0t
         0LJGqPD3O2pq3QcO/JNGxxB3Td/TIMGNaxQw0e/DYholrSHrtdEPjoFzBfsiIjPEPj7N
         RkiBJk6jX2N0C7xPw09zK+G66pChWrCF7+X9FV306axM8Cbigk6ylzy0nu9dryrczudN
         Cusg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550330; x=1798155130;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
        b=DFyFW+oHAYCVWmO7Y1LxSaoFgB6YIpGZKNpv7qoNnca43/DQANdGhGd3BCM8aHiZgc
         /bF7NH/h5hS0fpw2DuPzKzmsAmk8qpl1tEPKE5sEDOd+vavb75D9Z1q+TnoQU8I8P4xf
         NMNaTlHcLZfmE8HPZLe7DeoZnlJN3pIVf31wTxCAkANg/nqw0YxM49qINXC0w1u13hrU
         STIcfEJjLNKzfHdieZUEOfqPQZBTeG6TLhfLpxABbcs9/G4HpCEvBa9B+6jWBirL714o
         ZC9EXFMG+UO7djfztaM2YzzYQe3H6LjAGhqPIEZ3N3TLwqHaCAmjWkqcz07M4YOAz36m
         Pwrw==
X-Forwarded-Encrypted: i=1; AL+hErEaXMkUwgwEr2CyF6U4+3bpaCREY6ZDdwwyNPsjMCqI+fbtEUr0O1uQ0O6Hj4xAi70Ub/bioPsgu403UoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG70bBwvUj7MLsdllb2wfmqhGLwuYz17D6gpObYJrhiSCebYZ8g
	6iEPuBiJaOwKEv8yRRc/ZcTDOoVgAVNfigtu3a2/QR8LF7peWy8ZkENlf6VGS8oEgIk=
X-Gm-Gg: AZFdTZdPF+rrilT2DQqr8jpeGCwqRy3HfNTSK+fmkUrNZyHAVAaAOAoaKed4E/RdX4C
	8LPH5Grxe9p809/1UP4bmCjmSAK+EG1883leXXy8gdu9ZcksHAz5CElt17AvcsrIHWKbWnN5A9z
	pV2ov2IkSrxmAQlCSmF7D4gWQIMgyGrIzG5lofGbposLXFzZEGXQi6P9yDiLbZ8xl0JslJSwuIU
	kb792v/kmBSwD4gWSYsej4W7RJ7/C32ryaL2dfPnarj/PZfSb7S+U+ZBt8qON1ynNqIDEEHKJ6s
	yn4BJfZyBPnv4fE8GoUStg/NT0CRHC0O52cv+wWmTogD/HP2K/dygXq04HtruquhOY1+503So4h
	wcfaAT7ZvsINi4BRe+GDIwPy+ZwRe0eAPVA2suffFoAOi2UrWw+M58P2shGcFsgCbzgBk3Cgt5f
	POtmkttwZNlgEOgdjJrbdbC1h8dahWlSrAx3JsbeXflPK2MTa/wFzzqRjSau4OQ00GnQ4DonRb6
	7yty3Z5a+IIC7n4DwjPceABO10akW5HwhXdqonjakLva71bwT11LN7YILPMyFG3FCP3F+EZOInF
	r0APTyJ+zszPWVt/drFP81QULIDsvlAHqsLgPGbFyiE2uA15wOEr2wWBN7bX2nDR8xnuNkiIdDE
	AyA==
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr34363255e9.6.1797550329903;
        Thu, 17 Dec 2026 15:32:09 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:08 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v2 0/2] Add MediaTek MT8196 SMMU wrapper interrupt
 controller
Date: Thu, 17 Dec 2026 23:31:57 +0000
Message-Id: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAO1wJGsC/32PzY7CIBSFX6VhLYYLLS2u5j0mLvi5jEzEVqBVY
 /ruYp31LL/k3O+c+yQZU8BMDs2TJFxCDuOlAt81xJ705QdpcJUJZ1wCQE9jGUBJmmOc6S3pacJ
 EB8dZC56j7Cypl1NCH+6b9fv44TybX7TlrfpLJLzOta58YsTojNSOMYZyaDoGIGUPaFuhehQOr
 JVGsU4pI7j2drDcoRDkbT+FXMb02F5YYJP9u3YByijnyrPWKS+V+DL6cQ4m4b72k+O6ri+SUuM
 YFwEAAA==
X-Change-ID: 20261117-mt8196-smmu-wrapper-8d2041f2e65c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

On MT8196, the multimedia SMMUv3 comes with a MediaTek wrapper that
merges its interrupts into one GIC line, which stays asserted until
each of them is acknowledged in the wrapper.

This series describes the wrapper as an interrupt controller next to the
SMMU node and adds its driver. System suspend is not handled: the
wrapper and the SMMU lose their configuration if their power domain is
turned off. This is to be revisited once arm-smmu-v3 supports runtime
and system sleep [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Changes in v2:
- Rebase on tip irq/drivers.
- Binding: add Rob's Reviewed-by.
- Driver: move the Kconfig entry next to MTK_IRQ and use
  guard_chained_irq() in the chained handler.
- Driver: add irq_mask() and irq_unmask() with the IRQ_DIS register of
  the wrapper, and mask every source at probe.
- Drop the MAINTAINERS entry.
- Link to v1: https://patch.msgid.link/20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com

To: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Alexandre Mergnat (2):
      dt-bindings: interrupt-controller: Add MT8196 SMMU wrapper
      irqchip: Add MediaTek SMMU wrapper driver

 .../mediatek,mt8196-smmu-wp.yaml                   |  70 +++++++++
 drivers/irqchip/Kconfig                            |  11 ++
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mtk-smmu-wp.c                  | 175 +++++++++++++++++++++
 4 files changed, 257 insertions(+)
---
base-commit: 50116671ec4397e3d1cc6b90599b32afc8c2de33
change-id: 20261117-mt8196-smmu-wrapper-8d2041f2e65c

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

