Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855559;
	b=07m02TF9asbQQQgqoETQCSqb7GbdeN0SZugX1Nkn3oecIjKVeGsfgXHRD5YutUU6kMR+
	 FfF1z5lme4qtWRzj1Zp0A/oBWhbFcb/7dcYLbqd33YLtnRsyh74g3U/3XGmC/bFwoExiK
	 Tq7J/DA2BKZLEaRoPlk9hmcebOpzhmL1i4KLXDTJHtZkns2YzCWtIf8aNyU+lZSjfA92L
	 paUY7sAE3w29KHI5aoXe2pzfaBFjEP/Q4SVhEEPKa0Xi+KnL+GkAmAAckB2x/eNeMvWTm
	 S0vGWEKa87M3pDkySZ576Y+Be+l0OR8MinbAhf+97dIKh6bA2viW2tZ/rV175sOxfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
	b=vell/Mw/HZ1Pl39O6oUNBBPEpWZ/D4ZPFUmz5MvJ2QqXOHyY4nhUZ5h715J493pNEzdY
	 D92l8ghE2VvqajmAZZUESR0Nw1R4jLURF20tV/MA6NHJY2m8Jn/UwF8TFcFQgdAaq/slF
	 EFWQMeXs4vc3qaDcYGtyzLsv3rer2frco+8KKyB+RRGaczdfChD9L3XTpyuwDiG8hgmiY
	 zF34Fnuvptx6JJDlTRKnDNRW7LXYLn/sX0ANDKA7i0ct5jabA5qvwdQBaxt5OJ4UTFo7J
	 fWblTkZUuSOGKtfEIbHcnG0iO2IXr2piSG5iRQfXHeySjtFlSwS0QL6MkBMZAA5x+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muacpkJt;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724B1606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muacpkJt
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be4fea434bso302916e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855557; x=1797460357; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=muacpkJtcqM9U1zN1kCACbx/jl7VcHXuWGkZYJYUaIe+brNiU3naoQakDZtfxDJfSR
         U9Q8+aHIQvVVEiUlDwUSRP6uw5qALfN/NomHTKFOf0Rhk6FP4s92VLPI8QmaRMaVfQZY
         9QMOPA0Q334S8be2/2n6JAaEhmB/yJGsEInsB/saNrMLEnmDvj60nmsqMOd7NuZKVC4q
         gR7riqyTAXqZMZYOfRyLRDP+0fUhDSTgyk32OQFRQ6YzndlOGhkznBN+N75w5c8bwYUU
         kU6UukdvHx8AYoBJ1Bz8BPy9te/1Jy/btWXoNlwfnQ3A/LCdvOtTpMZ0pFpDcatkUjKm
         TYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855557; x=1797460357;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=KWOCdlbSIHDGRsfsZp936r9AkZLr7sFacXQnhWsrkUgi6HI3v6pnspSimykAmg6X0U
         0WCdo8ASDdivQXzvQpq6TnpSbdVFdEVO8CXpdSDo2aGtDtgDYI4ov75XWWu9tnvG7+uS
         +v17mY/uUigBqnLzCW1sB7Y/ha3EE/L2ZNG1g+vkWO+FJxRCYUlPFuuf1fiF5vE07+Ti
         TbEHS0D1GFrHUbj8wMF+eYdjfLqmcPC37SCFKin8la3u+MvkcXhKO0qocFwvLbSaQNbi
         CoZSLsSVHB3wJtbAbONHIGijpje9P19Lw5SJs2ge0Y2+WS2TsaM5cY4z0mJvKYWXzLRC
         rW6A==
X-Forwarded-Encrypted: i=1; AL+hErHDjTypS40r4dW7CgfMBQfR+GSuct73D6Cn8hInpQ/G5zwUyE8zCkkbFubAdCE1+EviO2rLnBgfS1yotGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKNBKGY8MBQJSsE/g4+pCoSSMG0uMEvQ+41KJG4CVhpTdRGaYc
	6bIzzlMpdLg1JPgMot8oEz+u4LsMOWkHOI27HbI3jLJ6laY5gU8KXJmOgGq8oIY=
X-Gm-Gg: AZFdTZf3E/2jOCpj2FBBaRQU2nxASX3aHqRbWtKoNlG8LiVl+jIBeAKn3sb+V2vsXtC
	JgOXmGX6lrsHhJPb2Vf832maex4NL5Tr9umW8OJ6dsQ7DF/Rmy/VB34ofybD7VltrepDcAw2YrG
	6agG+piIgEHEWizyVSnI+PeAO4bT3aOx2QBIbABUmtUuzgi0nLz+kkbhEVDC3f2Bm5+ngauHRo6
	JLl59SDXBbW1edXGKwjLr4LU3KeX7u0tvo/SSmC3X44iAL0hH3Kt0rG0UJ9O3rntASjh+aEt+nU
	7Q01goUDkRYwq8Bx9InSxK1Uk8A2aTF9RnbKRkMMQRYBXH5fThzV4hVNi6X704YnjZjtk6Xyl3v
	XMlJw0/aI3vZW3PNV2zrMd//BXSawCfPsT49STDASvsnOcR3U/jfNmozlMkpBcS0v9uZiBRtrhP
	eIy7TnnkzWrFEdWMJMt1j48OkkKZreM4rEm55n/hDRzYvwRO9l2R0+JrzG5h7MR+atbSVu887PV
	rNlan2wmDHdti5XggGvvc6RjFiQ1dKXzqC19lZnEKdvJv6CMaoEiZ1AYNsvB++5HLLBSYlYcAAV
	dctbBYKVqFMZJ1tMUMZ12wbp3NST9b16
X-Received: by 2002:a05:6512:3f09:b0:5c1:57bb:d916 with SMTP id 2adb3069b0e04-5c418eaa54dmr149230e87.2.1796855556382;
        Wed, 09 Dec 2026 14:32:36 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:34 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Subject: [PATCH net-next v4 0/2] nfc: s3fwrn5: Add optional supplies
Date: Thu, 10 Dec 2026 00:32:16 +0200
Message-Id: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2Myw5AMBAAf0X2bBNtqMeviAO62IOibaSJ+Hcbx
 0lm5oFAnilAlz3g6ebAhxMo8wzmbXQrIVth0IU2SimNe6XThW6Z0VG0dGNdtJVpJmOssiDZ6Wn
 h9C97EEe8FGF43w8QznUAbAAAAA==
X-Change-ID: 20261112-m52xq-nfc-netdev-709568b66d1d
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The Samsung S3FWRN5 NFC chip has several power supply pins. On the
Samsung Galaxy M52 5G (sm7325) the PVDD supply is switched by a SoC
GPIO, so the driver has to enable it. These two patches add the optional
supplies to the binding and make the driver enable them before the
enable GPIO is driven.

They were part of the series "arm64: dts: qcom: Add Samsung Galaxy M52
5G" (v2). As suggested by Krzysztof, they are split out and sent for
net-next. The DTS patches stay in the Qualcomm series; the DTS node
uses pvdd-supply only after this binding is merged.

Changes in v4:
 - dt-bindings: document all supply pins of the chip (AVDD, DVDD,
   PLLVDD, PVDD, TVDD, VBAT), as pointed out by David
 - driver: get and enable all of them as optional supplies, not only
   PVDD
 - dropped Reviewed-by from Krzysztof on both patches because of these
   changes
 - only PVDD is switched on the Galaxy M52 5G; the other supplies are
   untested
 - rebased on net-next
 - Link to v3: https://lore.kernel.org/r/20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com

Changes in v3:
 - sent as a separate series with the net-next prefix
 - no code changes, Reviewed-by from Krzysztof kept
 - Link to v2: https://lore.kernel.org/r/20261111-m52xq-dts-v2-0-063289405882@gmail.com

---
Asdlerto Korry (2):
      dt-bindings: net: nfc: samsung,s3fwrn5: Add supply properties
      nfc: s3fwrn5: i2c: Enable the supplies

 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 drivers/nfc/s3fwrn5/i2c.c                          | 16 ++++++++++++++
 2 files changed, 41 insertions(+)
---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261112-m52xq-nfc-netdev-709568b66d1d

Best regards,
--  
Asdlerto Korry <korryasdlerto@gmail.com>

