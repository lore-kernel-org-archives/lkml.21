Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524957;
	b=k6bo1dqWE6qVPAAPtJ841yCt4WYkyw8iNjydFlvuNg9TG0XdXAWPOFOgFArx23UjrzLi
	 6SoY+3i7ZgP68plX2Q+b9LFNuUinJSnmsEuMFJm4ixegzT3B3c1Thsncc/r3SS0Gu7N1Z
	 Nr+255LOC14MjtaAcojFN0gkTvb6znbLCxCpRov358lsW910GPJnCWnL1hBvB/q3qzyg2
	 H/qM/vdTcAvh3XKCsMwkK/vD5qskwSbZWfy71ksRbB2UOnB2fXFL/TmgFdf77KkQNHlPt
	 XtKdaQA5CZLduspLL35QbX5dGx2HMo+Mt4Qv2onuLBWGmByC3C+z+lQ5Kg1tWeATD0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524957;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JqQTGjqlabMerzV3RDvyEl+iUIpQ89593Xfv9CVH+nw=;
	b=P5Eg/AzVXBg4zYr8EC4FmWRQ4d9J9d1gaxr1vVfPFs3dyk6vID8umDi/GsfIQMpLMri0
	 MFnzE2J9Qa2u9xGEKcBZV+sLxtlyD209gbuv9Zw/zbhn9h8Jash4gMqMMDfYlYbDwVMk9
	 fa+HZidD4aa1+xaJzmRWqN0HzsmUUtYMKJe1sujbMQbGJo18/M+IeRoACBy+JKfNuur9C
	 FbkPhPdwfCkAy3mqIwVbgxVaCdqALij7TIkiM59du2DKM2t8EQoKiGBxhRlfPeGENRSwA
	 xTHykXhHsqyyfYIABFEXCVXwqXZ3V0jcHnuaAJrAIjNqVRC7KVyd52gABBo8mdreQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p1Wa99yb;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A503606A332;
	Sun,  6 Dec 2026 02:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A503606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p1Wa99yb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=JqQTGjqlabMerzV
	3RDvyEl+iUIpQ89593Xfv9CVH+nw=; b=p1Wa99ybLEaUH0QRZareHsULLGy5SY1
	2MO+mZrvZlyJ0N9u010mS/DtgB5ROo+aBdHQQ/WQ0IQUMPL5Qbt8tTEiM9TGwZXD
	dDDwD067AccDnBraCCmXRBPjJ0BIrqolYjYOiDuKlE27qi34opqHwTBtiUPxd2Do
	hyBD4sXm/8cw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wBHDMx5yxRrHzm6MQ--.31468S2;
	Sun, 06 Dec 2026 10:42:02 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH v3 0/2] Add AiLian MR-DHV3 board (Allwinner V3s) with SPI NAND
Date: Sun,  6 Dec 2026 10:41:58 +0800
Message-Id: <20261206024158.31959-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID:_____wBHDMx5yxRrHzm6MQ--.31468S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw48Ar15Cr48XrWkJFWDArb_yoWxZrc_XF
	yfuw4rCws0yF4v93W5ZF4DJFW3ArWkXr1DZw1UZ3yIy34UC34fCwsak343Jr15tFWavryx
	u348Aa1kJ39I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRRjg4UUUUUU==
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BrwjGsUy3olPAAA3Z
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Add DT support for the AiLian MR-DHV3 V1.0 (Allwinner V3s) board
with onboard W25N01G SPI NAND.

Changes in v3:
- USB is host-only for onboard CM108B audio (mic + line-out); set
  dr_mode=host, enable ehci/ohci, drop unused ID detect GPIO
- Replace deprecated sunxi-common-regulators.dtsi with a board-local
  fixed vcc3v3 regulator
- Drop redundant mmc1 disabled override; sort nodes by address/label

Changes in v2:
- Include board hardware details in the commit messages
  (PCB silkscreen, SoC, SPI NAND, UART0) as requested by Chen-Yu.

Patch 1 adds the ailian vendor prefix and board compatible binding.
Patch 2 adds the board device tree.

Tested on MR-DHV3 hardware.

