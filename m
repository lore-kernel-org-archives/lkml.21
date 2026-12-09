Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802291;
	b=bwpNJ/RckbFrbq6NWaJZNkRg7Eo0aPhft1PUG0USugBwyWJdhS1MCTTal9edYpbIHAwu
	 ArFbFjhKedevKpAHOQHarZ4hNRtaWZ2HFUoOpox3BXVub496dJ42I7Ti1KtzGoQa5MGwr
	 x3xY3Zed0RESEdStiEUtilDPa56FNmlXxAG+9ctQNopO8Qn6ABI4Sl1HWRq94UWLvT7XC
	 wIN8cAmZSo4hi3Tg7/RvQo2NauRqwAmGlNdZYPd8qnMsXZ0skh+kdkeoFsjNA+YH3ybrU
	 N370CTr2f5kZOsUeMxt54e1vWWc3ZNStRFGv07iuGUMRkLl691hDVS/D/zDOchBr0lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
	b=CtOmD4Zr5UW6ZKseL/f43e2gv7AHkfBA1ADgAFsoM+AMHEL+YKDsXpbY+7OWbhbZpy5i
	 U4K/vYoUiW/HpfJ9NQYOuT7hOVDZ5eyWWvh7jK7EpEV4hJm+bospdBDMuRwvZJUFq/AP8
	 VrqwBb/DhSl8/G6cPnDopKwI0enrt5GNaB715PMAZ/2u6z3l9/VsnDNHz5LUhtcgKSujv
	 JDpEP/J+t4KMjInZZOR455kGZ/3xgxNgkA60+n6XMHj2IuckJEAHLskk9KHR0q82B8m1w
	 37eXC6UfpYb+hMOUWzY6x+o9y7WQgc5KZHEMxtai/xZpD1IQPGWBOnUqHX4p2a8qnOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LTm46Z;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAD0606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAD0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LTm46Z
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02f04a426so6304535ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802290; x=1797407090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=R4LTm46Zm4nV3cQhSmqwY2uMbnLX1B1qZWRJAvp7I3YM/8VDXuVFFeVDzuZAWHa1Bb
         li/4z8zxBh3Ta2Eb+1HwQeRFTLFgcW8bJY3MyZb4Ea3MlhvyqOC2eObjWTfypH7py/no
         6l/OGwGJ8MXi60+qqRWCJRjUZjrTPsOeT28o0cUfSnHH2+jHtFaN2f/C6XuyS1ERIu4Q
         00G+nGpLz2H7eohnyr9iaEs3WUYi4G8TbAwEtXBkhgG65Uj0aYC9HxPxwWuMRUXQANc1
         YOzBmRfMVXi1JJ/hGlxwm+v4SQbOx0/VTYImWwuZ+EeVx4VA7hr7oRM21jKqlU+dh07U
         iKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802290; x=1797407090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=nl5zK6blZ5LlQfL6RtN556Y+mXbAW5RWoYlmtzdaYGk0uxHacHH1Qec5XuMvLWUM8k
         AaK6cQ6JhIQ6AoQFPy00dV1/a+2HmCtqehNgy5DlbFnr6PeNb/gShM7PMNwH2YT02BIE
         kfhkcfHWxVSv8IiTEDjm7Q1Khhcp2WixtBAZJwmsGqn3DTM1U5gXuHZ8QXPFQDB+pyvC
         eC4ljp1dBirwhDKRIrYNydvTaQ100ib5LT4D4gZAh7RO/LeuQlAFxAujSaaQmSyVXNQH
         8XwB9aQ7N2Dpx1RybmSLYTI8um0wfy7gIJIIKsav1FSa22sYh6INnpuVrQuN83a9I/cw
         fUfw==
X-Forwarded-Encrypted: i=1; AL+hErGBiICehMHDfOED1Fd0MY5u6lpS5YCLecwsuBSIb0IXryGbDwwfgHIh3slsAliqSgvbiloUzuHE1Bvdb8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGILK76tx/zFpu/QaXbtghfUmXo9SxXqGUyU2YqPB3gi2BzfCFU
	6oxH04yhjJv/JMrXDob/i4Kt233/In1u2vnBO6gkr2PYYGU6iAGq6qMf
X-Gm-Gg: AZFdTZfyEMyIxf6aVLmRkaRH/szgbFkQWHInbzgkGBxySHv434aYXxoqzezFOiAAU2S
	yFy4Xi7k5hYgixiOs7MsY2wS85q9WP96mHGWXldhLLnXNjkx4+Oobe+MKGh2rp3DXLXkZzboCpd
	CDWOZqNQyYzAiOIpdmX9XVdnOV3pf1VW8L4y9bcXxRcfOvbltd5MIPo9Ngj9oQgmyd9FCwP0qqy
	3jOjDq2ZjeO5T80QltCXKmKyhDcrZjy86Ec/ceafhxwjye1MowoQs1JIDTW8Nh5MeG99jw1IkTP
	LdZpVfvhufEa46f7LMbsaAyLi/QvTpb1EDhA8/OpzJh+8mv3afSw4gyAHRbyOcvyKONegmgphiV
	O4LIFzP2QyEEj3F44JFrmotAu7WDCC0LYV2u64p18jO5BJj90fxFqEqaweY306Gfn6hria6cWSH
	bZfQwjq6x42/odzPP0qwckIta0DxNUleQzbgqIo56LQFWqBcI3/bhJhxqlR8eUwbLHaPgIV8whz
	OqwMa8X6/IT0s3GOV6fxI0tydD1oBWrkRz4C+oQh/LOvc3fapQhO8M1bt66C+xi1I0z7CbIBldU
	TZGQR/DfAcOAAsgWPveSLjFS4e2rxt7EXutySh+nzwFY5DPKNLQL/Y8Ls62nQTfuIWDZYsIl0LB
	xSEbpMjyfVr8=
X-Received: by 2002:a17:903:291:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f42c53fba1mr21116295ad.26.1796802289881;
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH v13 0/3] i2c: ma35d1: Add support for MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:38 +0800
Message-Id: <20261209074441.2726458-1-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series adds support for the I2C controller found in the Nuvoton
MA35D1 SoC. The driver supports controller mode, optional target mode,
and runtime power management, and is intended for single-master buses.
Multi-master arbitration is not part of this series and can be added
separately.

The implementation has been tested on the Nuvoton MA35D1 SOM board.

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
Changes in v13:
	- Use devm_reset_control_get_exclusive_deasserted() (Philipp).
	- Use DIV_ROUND_UP() for the clock divider (Andi).
	- Fix target-mode races and recovery paths: issue STO on bus error,
	quiesce the IRQ in unreg_target(), and send I2C_SLAVE_STOP on
	target data NACK.
	- Drop the arbitration-lost target handling (0x68/0xB0) and the
	redundant zero-length write case.
	- Misc cleanups, including I2C_FUNC_SLAVE and the Kconfig wording.
	v12: https://lore.kernel.org/all/20261016010448.324856-1-zychennvt@gmail.com/

Changes in v12:
	- Synchronize IRQs while initializing transfer state and issuing START.
	- Clear wake-up control if enabling IRQ wake fails.
	v11: https://lore.kernel.org/all/20261001075101.489660-1-zychennvt@gmail.com/

Zi-Yu Chen (3):
  dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
  i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support
  arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC

 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      |  63 ++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      |  20 +
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       |  72 ++
 drivers/i2c/busses/Kconfig                    |  13 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-ma35d1.c               | 774 ++++++++++++++++++
 6 files changed, 943 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-ma35d1.c

-- 
2.34.1

