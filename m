Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008731;
	b=2q+lkKlzShXbQI4W/cVcrVzarQgU1nX+NYfd6T1r59KMxMdojksgc7n//hQcbZi0UKK1
	 FhIWtfDfFm8bykNDppODZKK4VCcUC9YYeLftnNNQwsql8sMBQ24o0V3Ccg4Pxk312mhuq
	 TaPm+LjOaLYByWCEwCFHrcEdHu2UgvjyByHQ9C9oG6PJTA/J/HQwLou+vBrD7unggS2vZ
	 Ylay4z1lpKKGkghqSHw6cUz6xCXhbTAwToGX1i0XRWeDY0ge+4DutA2hww+E6/TODs786
	 PCPJkFy8Z2Gq5nRepct9lWRLp1p1gedTMQUMwzQyugs4M+Hr02M9SNlOsmCumgJrdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008731;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/Gd3kVyGADwpRVrcOUw263bXDXpl+ydwwNYIvg/dwgo=;
	b=RaL88plN5ePmX/+uUV5y0h5p/mI5NhqFnsc2RRfzq5yYCTS725mx8rdU+tvt4bK7nzQr
	 VYL8B6gtGWVes2Rb7GNhbMsyYwfHyGCzYq2FQLFQ6lEOMR/yUds0kpGsIGN+aIlrx2MFF
	 GdjmygukX8vQCiKm0Wd1CK7uD0piqD0HC/aImuNSKJ9zMhJpGq+bCPaSAUHWcO6muH14s
	 W7D+sn1xtXipvErO3EfPP6MWqL3WSuGMn7/97cacavAeei7DyFSxcca43C2Kp7a81VLUm
	 xo4u6Ll39WtzuFFCxqUr/ZD7u4bK/OtLqd1K+O0owSb6UUyGaIQZbeXG1+oYMCndJwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=T2oCPYBX;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79989606A33A;
	Mon, 30 Nov 2026 03:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79989606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=T2oCPYBX
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D8981411A9;
	Mon, 30 Nov 2026 14:18:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796008720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/Gd3kVyGADwpRVrcOUw263bXDXpl+ydwwNYIvg/dwgo=;
	b=T2oCPYBX/VaZ+yYgmB5QlAjToBXQPVU5JvOJJOPnjzPvH5iLuhhGYGaUZz3uNjRijm7y+/
	5UpomAQy42aDJBKOBsQ9x385kj53twfZdde87gYdJzGb7occo/WzCEzptYmvpwam508V3a
	3GI4J7o3Il2LY7Hy5Bny2E91Lv5+v76OYYw+LM091kv81qaP8r4QWWkmJ64yOXDU6S9Kk5
	Ut6ipTzQB0X7FtvFsrJ5Ro59lAvQ3F75GecYpEeyPyM7uwjgA0jGhejkwktkEjJfPq89iz
	v+RAYAIxSz0VPhbigVoPOydZvPa3lIgCAQWNUd+9F5i5gwOfH39bJ7yQCsx2+w==
X-GPT-Reason: legitimate; this is a technical software development
	email containing a Linux kernel patch for Allwinner A733 hardware;
	the content matches the sender's domain (alastair@d-silva.org)
	and the intended mailbox (alastair@d-silva.org); the presence of
	technical details like "dts: allwinner," "SPI0 NOR flash," and
	"kernel.org" URLs confirms it is a standard developer communication;
	there are no signs of phishing, urgency, or marketing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 0/3] arm64: dts: allwinner: Enable A733 SPI0 NOR flash
Date: Mon, 30 Nov 2026 14:18:37 +1100
Message-ID: <20261130031840.3709230-1-alastair@d-silva.org>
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

Enable the SPI0 controller on Allwinner A733 and the onboard SPI NOR
flash on the Xunlong Orange Pi 4 Pro (XMC XM25QU128C, 16 MiB) and
Radxa Cubie A7A (Winbond W25Q64FWZPIG, 8 MiB).

Dependencies:
This series depends on:
- "[PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support"
  by Enzo Adriano <enzo.adriano.code@gmail.com>
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
- "[PATCH v2 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support"
  by Alastair D'Silva <alastair@d-silva.org>
  https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org

Changes in v3:
- Rebase onto next-20261125 with the A733 v6 SoC/Cubie A7 and OrangePi 4
  Pro v2 prerequisite series (4-cell GICv3 interrupts).
- Enable SPI0 NOR flash on Radxa Cubie A7A (compile/dtbs_check tested).

Tested on Orange Pi 4 Pro:
- SPI0 probes at 50 MHz max and registers /dev/mtd0 (16 MiB, SFDP).
- Verified non-destructive read of the eGON.BT0 header at offset 0x0.

Alastair D'Silva (3):
  arm64: dts: allwinner: sun60i-a733: Add SPI0 node
  arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable SPI0 NOR
    flash
  arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable SPI0 NOR flash

 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 13 +++++++++
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 24 +++++++++++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 27 +++++++++++++++++++
 3 files changed, 64 insertions(+)


base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: 85db03df3394cdcb2780a0da122a74b2c1fe220d
prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: ef2f0344452092edb2221b93c44a3e82cb896a2d
prerequisite-patch-id: c598480f753e36b7f6230129b864c559b9f185d5
prerequisite-patch-id: f86b468a896a40f132adfcba885700327dff1bc5
prerequisite-patch-id: a733e6bbf6de77dd9f260e65912894fd4d97aa78
prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
prerequisite-patch-id: 4555860586ef50f27bf787a23f6ba693e9c3b0d6
prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
-- 
2.53.0

