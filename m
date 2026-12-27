Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396057;
	b=hwHJfsq9gN4iw2V65ESWXea+dxL7meygkimxe/DrmfnqSlD5nIavQmbMxHJn28paoaAL
	 TqDpX8bR8BZ4n35FckqiJCsUW5NjRepKzKQFstLPsZAt32eFvR2PRpjRXv9LiZfeNTaHm
	 ZzAJ8TSgQe+gTAIk/rdEXUVv1AOQ8LTJQEmFD55+mvgpMM8v1QlM+09YviR6V9IDEFErn
	 iZBIX5YspIC7fhTLKkoDzhymH/Lp10Gw9CAvbbjcDRUzIdY12xw/Td6QXWKZRy6kicwUh
	 Bp10gqDVzC/y5gc/hlOYUBZne1I1KlWzIRSAisfoiUXJGc+e5qNkZ69ts7zrwYhtyKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
	b=OKm1JFkU1av3kbhsVto1htI7zQO12QsFhr003DWAhGooFIuVkjVA/3M462Zl7hwN9OAu
	 Gppnf/RLgcxrJRiqrU5OXrF/PwEua0SsEjfz/5w1197CWjWR+CnM4GcZY5qgQhdNkFejt
	 3naYqLqKvT8hX3/kYWWBYb9cyogi29XODbI9K9UOT+hGEhTqeOMsYQc6oHWBoMCb43IiL
	 g6YuwsnF8yfm1Kc21hyowxUALdanfgWtmGhRSIM3y9KufLZhOu04mrWuIn935HH0x/fOC
	 oUO2/5mzs66wc6Lh1+DmUMdAtFi/92wt/uLkNdm31toOYyBL7JAcpizNlggbcKfqVww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwiKNtM;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5141606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5141606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwiKNtM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2070358f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396055; x=1799000855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
        b=cGwiKNtMMIolSqUunuWvH5/PkJgKmDf4g15yAfxmQfV14psVVNNEr01Ift8e5aaPJs
         qAWJoxynBDMTI/I+oUnvRuZgIaW1PXrR0V7p5RSpyFmky5CPUuwGtg7GnM0AtLjmMq2y
         xKnCwG0BYgiNccEURqq5OFwlg8CsrrWJ5TLs5PywuvQITHHLe5T0bwmU/nlANYQeSqnM
         aFgT/f9tNGxLYh47wPnzucpSEjSu1ukOiwmocdp9+kLRX5b5YwOVdMi18Fi9Nm8nJ1eg
         8EVupCPRH3UF6ZFJQuOQ7g4rE/9TC54FESpT4Vm33qHDhTsjBZScwgTOOhzagr731n9z
         SVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396055; x=1799000855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
        b=crdHbymx+D3mQx1x6UntYFoaOVXY4XK1MyI8Z2wvO/qoWErzTNpMDnE7bVBzhof3nR
         3ZuKuk541V14Gf4TJg73MrwnhppHM6rar+zytp9EfK0c/VYcsOKEDwWh91R4t0IvnrU8
         WX/8LYY/hNdicWwkE1K5iulf1MRex3DaBotvyJOIX7VMLy7cx6m1xFGY1szTHgCrN1Eq
         4Dx9UsDg5yHJXJf0s9xkQVKVKGsg/yTN61KyxBA3T5WrwDWIwvp0EQ4eOQM+LAkSUf2M
         Dr2PPBzNY9FfNtjBYuCiZNp9xCRdr0Mhh+Rv15EdGVv9KHhPQJNAffIDGPi7vwhbVoH0
         6MAg==
X-Forwarded-Encrypted: i=1; AL+hErEckc9Gh021SQwwFh4AaztWcNO1U0LsjNnFAN6VpGiR1EHBjXZfp2WO2a0cpB14XHHldFYY+iMQ0QCub/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDqq5pzSkyTHZN7oNazT517wgEGMxNtR7bnA6zD0FNL39HOIln
	reo3RPUQVHANu4vyXXqryNuRjAcpZpQPWmvoLbQAkcwsOUBZ6JxPdchB
X-Gm-Gg: AZFdTZdpIveH9NPNApN158Z0W5hsbgjRc0Gg6l253ijeEkLzbLvUu+dE9pXfOtgGPpo
	5pHYVAGr6WG064YHHuAAfCL5GqYVK+8rZO37gN0Zsc/F60oslH/8JaPq2hkuIde+jaoeXbRr+v/
	6h1ANA4jiZt/g2adrIQ+Zg+jqvA0CRMyxpgCdizm8uSF7u1P2zjr9gSE+gbKXYWvO1x0SwTtIYw
	EZy8QrrJXG1YCKEsWb5wb2zQUjswXOT1GnQr8rrmrVFKklnOgDdEqlLb9PEbGia305b/1Hvh5ZL
	GgPZ9QueIcIumVscArnK/puwR0oCfc97mTE8J5RQddWo1TRfJ008CCoCob9n8U7By7dErpE8TGR
	m2QEkpCd0qvF5pzXrP0Q1If97yMTjzQHiQCEz4WcjvTbgOKcS86BMmCCIIydoK4iJEetj7+vDk3
	iR/ST3r7GRJbsfbMJlxfrG9Alee3UjSrGSXhP9+UxcOgF2FBEcyV3VJ0dVqJ2RMTqihZ0oJL6mi
	FANTTK6pWRrLWTNauwjldCkoKDhs3nn0JsHwLDrkSVsfrzknxY45+C8uTgPl1ahKI0iaVZRVInC
	pHiOTVN1b4Dq1DSYD2Z7ak3so/cRTtgXBLc0LlAWBdN/Kueqvh2D7lIvDry5gER5omjhokwdJsY
	3iAZjUWO3v8zurW0NvlSLXnZGdAUxLQKT4nbRpEYYBq3LjLgvrXQUlUPel0D6cOyqCUjA6VPDXo
	KL0ze9sJ+bJuS7hee3D7k=
X-Received: by 2002:a05:6000:2486:b0:4ef:e4fd:acf0 with SMTP id ffacd0b85a97d-4f00dc08533mr24014330f8f.57.1798396055031;
        Sun, 27 Dec 2026 10:27:35 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:34 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 0/7] arm64: dts: renesas: Add ETHSS overlays and switch support
Date: Sun, 27 Dec 2026 18:26:37 +0000
Message-ID: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

This patch series adds support for ETHSS overlays and switch nodes for
Renesas RZ/T2H and RZ/N2H platforms. Patches 1-2 prepare the current DTS/I
to support the new ETHSS overlays and switch nodes. Patches 3-4 add the
ETHSS mode overlays for T2H and N2H EVKs, and patches 5-6 add the ETHSW
nodes for R9A09G077 and R9A09G087 platforms. Patch 7 enables the Ethernet
switch on the T2H and N2H EVKs.

v1->v2:
  - dropped including dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h
    in rzt2h-n2h-evk-ethss-mode6.dtsi
  - disabled the switch and GMAC0 in the LCDC overlays
  - updated the commit message to reflect the LCDC overlay changes

v1: https://lore.kernel.org/all/20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (7):
  arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
  arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
  arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
  arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
  arm64: dts: renesas: r9a09g077: Add ETHSW node
  arm64: dts: renesas: r9a09g087: Add ETHSW node
  arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

 arch/arm64/boot/dts/renesas/Makefile          |  44 +++
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi    |  78 +++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 ++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 125 +-------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi    |  78 +++++
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 126 +-------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 293 ++++++++++++++----
 .../dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi |   9 +
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 175 +++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |  88 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 ++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++
 29 files changed, 1308 insertions(+), 290 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

-- 
2.56.1

