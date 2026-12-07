Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681643;
	b=nqb/k7qD9NnWe79wjRfSmBiStz3n9ohl6XXaezapptdBDuJ4Sjmna5H4e74wFgXBCOIq
	 svhYha8tBo3ZP7H2j4z3I+UV8wnvdxeRArblPf7Lw4qP+sP6W51+qSLuI+pCqvu4zLZvo
	 Nksg07Qx9pAWQW2cAZ9/UFVwWwewAXFGSXAlWgtwBbA7q8beSSgK2987qh/6ZIgyxjkfp
	 sGmbnuxuzPtp47Frfq516gPMZLZnzV5c+BS1W5O992zgcvjLSGy4VurAef49fYVDGfSHy
	 tqnne7uqGAZBhj1NUqlogDK11Ts4UQv4YBGHBzT9tqO1WTYKEheKWfu8MdMZWW4ur4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
	b=OwaOZcUpxHl6QbguWdg865U4/ANhmURp6FO/FSlt01fQEIczhwrr1jf/+gMVHV/gIQUl
	 hHcSBMAHAl4reM1kw6z1Mh63p+mGlRZFFHSGUq/Zb7ujrLSQtQbsETEQhjWUAgR+hcFzn
	 mLSx0M1MoM/65Lx08jlzD9MdMfaDLQvaFJnuAmklyM+t8iITGryEby1QYJbEqtE/eXz9N
	 ZaxsDjzu0tk8CNpv92C/aeZ7NvUjWWpjekAKEVSgNdTdCRwYLwib6eYbjPzr9EdMybry7
	 cyn0i/Qi9HDobeIbywyvpcxK2TFgi2eGDxA2EozkNvy+qkG4jSs36C6ATVBqmMr+iMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emkhRsyq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5416606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5416606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emkhRsyq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26441745e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681641; x=1797286441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
        b=emkhRsyqjx1naKzM5tRkegnfUtBXNT4dS+GX5coUK3eCVvb8k36wwwFzFCljyqnymD
         dXW2OptFopfAcU+lMFQVUmYi38i0nntnkA0+m/zDvBcjxdOOByRFo+/6G4BCtNq99mYS
         L3L314cy2I151rZorYgfmjPtzpdvYprBLil54VBZR1JsVUKNBjlotmJOhppAxOn/8bgU
         U7wkRFR+R7lCX1AHKkMBHmw5jE/WUDMhlEAWdaIqDC6nnRGyMFKANY29BbsaxFvxGHAT
         VpqUGvmw0X0YI+YlJpWMJGmsbceHbKaF3E4o0y6AfalHw1IDg0TE0NWTTrQBhiNwkzUA
         6L8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681641; x=1797286441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
        b=z4uHfDuLerN0qeImONe3oYJst7jC0QiEKRGJz5cRWbVgJshzjobx3V2l+vviXY1MCR
         +yrGEMw6O6CVCAsLmlWKy9Aa8D/8Vb52UhH8zwe7+6d2AbhBuzJjGIF59bz80Kf7AdKy
         MChSUvZmULbXGzmwojfmsIWqirSSo8xIWc5sLJeYyKkNrVsDUFTqLMd/Qr5UNR0S6poK
         3D31ESe2srDWMLgbg/OGCVycLk1jafY7wT8NrsLvXAnr4nGxX7corXZwTlnC8lOh6i4t
         odRCfbgzqf6hlnzdZMkGIUlZF5ZXcJUoUSnhhdKs50PtL/sbt+9noZ9DQsJ/IbQFGkvT
         5Tlg==
X-Forwarded-Encrypted: i=1; AL+hErE1a1xoUPy4Ah8pol34x369iPD/Ac2DrRBzugx8BKCZUw2KgMNEd8D0/VF9ML9tga0nbO/wy+E0yQjpHy0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r/nTdHbcGwZsDkcMjO/PRDi+gKJVWIy3K9lj5iFZBYV0mDO1K
	8s0fTenC32bkK3O6MkHs5Vyj22NDunVIg5MnYzFnHqGuA3IwpniGTMNn
X-Gm-Gg: AZFdTZfeaNCRJVwkN7U+oYEWOC+4wEpaxgxlQW6JL+Oz6mdQUBSEQ4lmve+iLfEh5eT
	WJDZXF0dMSZ1YDiwr96UWgWsQ078G/TuCTEAFwp1TOvu7mdrOq1ncw5h866BoeM2dWfmnhSvpnJ
	4/NrOwK1jgvBdGbWxL5wKEUF8l6EOZRUISNk6uvBYesrjHowRuNwCRVrnydB1Aa0ImgvvAA+f+U
	rSUGpm6sT28crXcE/4D31lDDToT/cRZ9w0xQ2yFv7Ztehvrhu4R8xBn4UC4rIRCER772dEHZHwG
	7H0qQ9I6N9yFw+maUKMSNPKU/DnJmf8go5AOD5W/OD+xp4En3SZFxJIQcKnTYpud6vg+8tlhOe6
	QxbgkLLNco41vI2zBjKUDT+y2fYZGJ2pTT+UxVAOaw1xOhGOia7hWKqsOuU4AykO2AZFsoqsMCS
	0Qv6ehpCSNZ8chl1SYcKI3Pb2DU34JkFX/qEcHAvWVeAG9ZcDQjQRWSO7mrcBSjvn+FK2UEbIGh
	flaxXM3aCHAGjiImiiyv1P3pBW/4esDutnXr6pUpmuMnQdWkmpyi2VfekZtDfkBPhZ1PCaXtlDT
	MWXd13q7+8c3esNirAoptisUJQ==
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bbeb8bc0cfmr240481775e9.8.1796681640954;
        Mon, 07 Dec 2026 14:14:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm20877065e9.9.2026.12.07.14.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Mon,  7 Dec 2026 23:13:48 +0100
Message-ID: <20261207221352.64396-1-wafgo01@gmail.com>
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

On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
with 2.5G SGMII on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U: switch reset by GPIO, 2.5G IMP link, ping and
flood ping on lan1 and lan4. The board DTS and the SoC side
(SYSTEMPORT driver) are sent separately.

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |  4 ++
 drivers/net/dsa/b53/b53_common.c              | 43 +++++++++++++++++--
 drivers/net/dsa/b53/b53_priv.h                |  8 +++-
 drivers/net/dsa/b53/b53_regs.h                |  7 +++
 4 files changed, 57 insertions(+), 5 deletions(-)


base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
-- 
2.56.1

