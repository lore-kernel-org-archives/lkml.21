Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124265;
	b=by0F6hCAiXBtXGGgasiy5dSlXXJRqeKI2rs8xF058vAncLoHZ7lTTuUwpYuLibddvDVW
	 Ther4OV/yktV4kgQt9w4bmzpu/JyfJ9LJjyN4WUl20hiRP+zJTNYEhJwhElbryyhOLgYi
	 RXAiUf3yvm1hH/fDEKBsl+Shl7VorqoJxVnEmXcoWTLAzr92EBLWJGhj1dC9TJEJSpO4t
	 D1Mj0C5u6CRra7f2QxaSxAAP3xvrEtDdcZI8XW8KgW/f+0NVph0jz4Bb7LM221fOlvBn/
	 0BNld8LBDIgde6rV2Vtg5Xq90WS5oI9t7gI366PV5shxDE2rAxqYbWNZblvB+ApRBvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
	b=w0Qa4sScEQRRp46iCcazqe3XY0x3VuVIY+lfolnZG2oOrMBBHvuY9f6fLKDEdiu600L3
	 fGEp7sgBJpWOguY0oFE4L+UuldqoWpyieJiGO1MBF+tPiep8IU9pdc2fm6VXEzLYg/SYw
	 1cSMpqrwB1uA5LxqZMbpZxuR3Ut2ml2CfdclCQkhZmOyq+3i36X+DoHNraF5FPCmNEw3h
	 grDSycFmpvy33JeIzGJ8fRWRfbJDk09e1Lah53Gn6uOf92yelPueFqnXqY+sQY18oDQdQ
	 b1zYyOc+PcTpsOpW162uadcYURYTolZhJW3hGXx9U+64kwHHPHUJ2RFXHlbx+bHMd4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba2qLJ22;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A240606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba2qLJ22
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso678804a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124264; x=1798729064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=ba2qLJ22O+8Sz27evXuPAnQAv+06c1jv65zT7/hcZk1r9VWgreOhkdrI6xkOASXZTi
         9D3n1d4zjqWpQeN41fVBICA3pPpbY/I6ZYXr8Zb1hyiPQYUhAMwNQ5q21pM5ph0GL1Rz
         p3AxuKfs+g/SNYc4PBuYsZQQBd5q0IY1k+VxiaWgYsYQuhsv1JXLbHD7hbVN6gWnuQoW
         QCXDFrXu9WdIa0RF1d4xHX7PrnA74DG6mIJiTECvt480wjx2fHFZapDXGI/N1ojTZMXc
         FKF0yz3U9pFdO4EgyBNE2m48CFEVWNYB10T5tWl2lCR8QvRsPoQ8cW9Z5saVMw/UZsJf
         Kjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124264; x=1798729064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=Lr8juQcZqAeis/g6FIbq7HvX7ETcg6CpZvV9kLuJi7+NvMwuFYAm7Cf29TD6U6Dnsw
         MP9Rnv5cMjPkBlilBQyJN7V4BE7tqghiJc3sBrZQEWhz20WM5lbNIwLnmYwEIMmFVKH5
         /6cHyuBlnL4FdMRArjuB9ShNWmEK7IvBEsr0drHse5tekQDlxwQPmen1prhubIVtcNAa
         kPEtSwf+n2ygGtTSm5hroV37SE3zDLtLIwSBxx4ySA7eB/S4T/BIxkEBxZWyjkGz82ls
         Gs+8SOPeVeEUBrFSpc4NfaF+h3mLIC0NjYpNIA4uTRXTzUIuXMXIpoZJt377OwAoJjzz
         z3UA==
X-Forwarded-Encrypted: i=1; AL+hErEAqL9bLcaviRTSBZRaE3U3oOrnFJfJO8fHTgpuXrJfN95VhhneASc5NuHzn2xTLRoXuJkFzkyrOJ+I3Sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSdxDhxr/FgciGh5YS9dZY8RAy/YqwxE0tb4iFqcmSnmqf2Eo6
	KJfWgkCvaImQRwQ8MGcmhIp0hZWZdzKt3LXtty0APs8zohumEjMKQiBC
X-Gm-Gg: AZFdTZfBvRtCuEG4wr4RNS2KtTZ8OzANgKkADm6pz5aIlgf2yUl3VZQ1xXPrc5oK3Lo
	VyjuIv5ddgjkmKflwPVz4XWFo0jb915u0mjGxfveHp0gcrLyOw0ChHd+zYRTVb+2LJlq2svWUEl
	xDADmQuWsFr9rE12MtJiNPb39q9jopjXhScZSvNbOt674eOqhmG+KPGVdgaOON7OXgqSytpIl/D
	bLknThaMcUt7eA/qKgykhG00RibeL5asBSyraqA9+vMjR+Q92Af0RT3RdyogLWpxwCaMq2oCxbw
	/iZNzrrGtwQEv/VRvT1lg1tbCAhYo4KvMAfgqHQdY9VJhEJCQLKgqo1y1fVMM4NAqk6rnp8PJg1
	Il+fxNNCykGmQkx86HZKwINVjRo7KzCGFRtL3jRgPmq7qNTwPMAjvPd5QedscAEBAq3FcXr5DNl
	zJNtu8eTXcJZnGY4asxjdyYeIjvj8ezO7CYGiG8DYwiXYkupZjtbIajhUobpGqO8ukleAwAsR7D
	NF4aVt9YRq5qSF+xoLKk9RLz5VUmPTkUh0rQkfUOjXPgB4v8eK+ZcQQqXJK4F0zCI5VWIStPmTB
	7n7THrHLv6p93evYuZKn4+LkjiM0WzZbbUX8MFJIY4GcPTNUASz93rUUZpHxyIDYeXVES4Ol0NH
	s94RN+M+XIQGHYQXwsdSeJBJO+5YoSfn7gmRpgk3iN8e+hz8f8Lo=
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr6884291a91.19.1798124264271;
        Thu, 24 Dec 2026 06:57:44 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23778185a91.1.2026.12.24.06.57.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:43 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Thu, 24 Dec 2026 20:27:13 +0530
Message-ID: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

This series adds support for Google Tarkin, an ASUS Chromebook (CM1405,
CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

Tested on an ASUS Chromebook CM1405

It depends on the Genio 520/720-EVK series v4 [1], which adds
mt8189.dtsi, and on the MT8189 pinmux header [2].

Changes in v3:
- Dropped the hw prober patch, it is applied (Tzung-Bi)
- Use IRQ_TYPE_EDGE_FALLING for the GSC TPM interrupt (Sashiko)
- Use bias-disable for the eMMC reset pin, the pull was already off
  (Sashiko)
- Dropped the vaux18 and vsram_proc2 always-on overrides, mt6359.dtsi
  already has them, and the vrfck one, it does nothing on the MT6359P
  (Sashiko)
- Fixed the comment on the always-on supplies
- Link to v2: https://lore.kernel.org/r/20261211133756.18950-1-sinha.aryan03@gmail.com

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

[1] https://lore.kernel.org/r/20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com
[2] https://lore.kernel.org/r/20251205064357.13591-1-ot_cathy.xu@mediatek.com

Aryan Sinha (2):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 438 ++++++++++++++++++
 4 files changed, 505 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: 7aeee7d452186b3bc1c11722b7ddb7dfbae7d396
prerequisite-patch-id: 7f2d960cde2f0e0a307721150e83b7b05b9a60d7
prerequisite-patch-id: 056bc0dad2858fc30824fcaf2bc55c71ecf4a22b
prerequisite-patch-id: cbb095d95655a5f03ec66e163313544cb6f684ef
prerequisite-patch-id: 2f24de41c48d02650f513b1f32d8a6538b70993c
prerequisite-patch-id: 3496dfffde507d9e03bf5fb33722e6151db089f9
-- 
2.46.0

