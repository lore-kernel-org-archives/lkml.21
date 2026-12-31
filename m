Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761104;
	b=dm7X8x/z0QzHcYcf3KCIV5Jts6lJBS73SPnoeeChpqHabVIaErpldP2BKhlccmEiKJyE
	 ejhS+g9MFDApVqFmO8YNp8QSA976PBTE1AJpksqFI2zWVwyG+mtI0MCCnfYwTh+BnoXe2
	 Q6/H3vPA8BJy9pKlHRfRLX7a7SmX21B/tc2rwgVwfogW3NrT4yEg45rhq9fj4dcMiJnn2
	 9Uv816QSePm51MewtH1b8ZVsjg97FDWT4ieQ971Pdz5RJQQYePscKsjbfYmd8kbsKz0zU
	 FVkrw/wvdahhDsCBjAb1S5/cZuEM12F7aIdg1wKZJY660e8ywz7zO2kofb/DU+hj7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761104;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jl3F5Ta/FEPHclAYutwpiYJRv8hESFFphZ+wqOk5Jxg=;
	b=RG8bnDK/IdsKJCpxJogJMmvCqByIir8B3K9koDeLd26q8EYPuU2HlSWR9dyZZAs02NCS
	 ErulcE55kpS5cIXe3eQK06SL3LBqFzkTADkgi6nWohiNGJk4wfFytL+polRiH+zdDYlnC
	 Uj68PgK6LVl2UKDt0iaDMp0sw5RjzhMTuJnuI0vN/Wd19awjxDMC7sh4eEP4ZPA/RLZ1P
	 jKDvooMGuHOx4NTS9L0aV1eRK0bkv6Zw194MxTHB/SFTagijuWmz1Sm7XtpPfBfL+9Dz2
	 2Prg0afovd/QkWMHFS9j72napHZdGnKHlh6PJ/2cCycjLpP4F4U8B2sS/2Bp5BSoI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B646606A69A;
	Thu, 31 Dec 2026 23:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B646606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 710862005C;
	Thu, 31 Dec 2026 23:51:40 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Roman Vivchar <rva333@protonmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 0/2] arm64: mediatek: Add the MT6769-based Volla Phone 22
Date: Fri,  1 Jan 2027 01:51:26 +0200
Message-ID: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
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

Dear Maintainers,

Please consider these two patches for the Volla Phone 22 (Mimameid). The
board uses an MT6769Z. Its device tree identifies the SoC as MT6769,
retains the MT6768 fallback and includes mt6768.dtsi directly.

The board enables UART0 and reserves 384 KiB for Arm Trusted Firmware.
It requires a bootloader that passes the RAM size and fixed firmware
reservations to Linux. The U-Boot revision in [1] imports these from
the stock bootloader (LK) and preserves no-map. Older builds that
supply only the RAM size can leave firmware memory available for
allocation.

Entering the PSCI CPU sleep state on the stock firmware stalls the
system, so the board disables that state and retains architectural
idle.

This work depends on Roman Vivchar's initial MT6768 series [2]. The
test base includes patches 1, 2, 4, 5, 7 and 8 from that series. The
two watchdog patches are already in linux-next.

The board binding also depends on the Volla and Gigaset vendor prefixes
introduced in patches 1 and 2 of the MT6763 series [3].

I tested the device tree on the Volla Phone 22 using an earlier build
of my staging tree [4]. That tree also supports storage, display and
input.

The board DTB built with W=1 on next-20261229 with the prerequisites
above and passed schema validation.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/
[3] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[4] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (2):
  dt-bindings: arm: mediatek: Add Volla Phone 22
  arm64: dts: mediatek: Add Volla Phone 22

 .../devicetree/bindings/arm/mediatek.yaml     |  5 +++
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6769-volla-mimameid.dts    | 43 +++++++++++++++++++
 3 files changed, 49 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
prerequisite-patch-id: 5c5f77adbf428ab1d7f7d3ed4c6b37aadff03562
prerequisite-patch-id: 44d29701f22b496468d8b1636f0f2efc0e0d8f7a
prerequisite-patch-id: 08c65fc36638f4438bdef33704e9c72c249c7507
prerequisite-patch-id: 52f42e0848d4c571a3d79b3d516b9f18af43cbce
prerequisite-patch-id: 66b7464c0a3cfbbc46fccaec91bf68064ade63fd
prerequisite-patch-id: 975968282e7d8b257cbe7f6f784dc0659615e7ef
prerequisite-patch-id: 9fd43d58c30b780794f419ffe156485d90bfc651
