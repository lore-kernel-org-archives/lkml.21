Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491337;
	b=dG8mxRYRN0ITS2HU1P5VJbbcX7+789+0qmmYb2yMpiuPCCOZU0j2XTXy6uGHRo1IWZEq
	 ybaCEIfs0QEYglGPLpGp2qN9oFx2aixzrqrDkufrsFiaOyfljlWyoC3aqOsKqgnYP6qe5
	 cgbuOpN5bS2h3raCjhPyLKXsyJS8hPK6bX+O9OJvc8wlCTZMF7RXBvohABdqTD2A4DR3Q
	 yoOCT37MGwPMxe9ETU9cVF0sjG2HJ9dCgeYZayA/GLw3kBE7pPOetQuKCa6sFshpiyDvt
	 yCYItoiEDotXIN8yrnEbwjRVtIkmj+vOKLnrlZm0Bbs/++QToaQPyaD9qhIH/3Tc/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
	b=L6/rInxLusPSTARN6++rOJISITb/dfhsYIgFEtI0vb6cFYUqrA3G99J5ZMb0FAM+eR00
	 DIenWh1gm8c7u6nNQtz+uyx/q0QhqaqwZ1xufBfTwWm0bYKe4yQMB45cnBeWpVcvaKf9E
	 q+vNUCWl1EpsBS22BnqvmRWFdK5RFpIO+DwUJO2yNHF3aMAREDRhMDQgxCfK+u4cAmFWM
	 veQk9gYSr4/o3H95kxFTgSQZIexe0EgHofmxHjqCnLERvpyw110NCDt+FJe4jak0JzYSQ
	 6vldUbI7S7cbhu1fDN5uLpZdwzHsVlsjwYgh3ZYTHq09cBBsu+0X8h8WpLPPG0zs/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhnWD0L;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335AA606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhnWD0L
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso912799b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491335; x=1797096135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=0rhnWD0L4clKal5LpsOLhK7//WVv6wEY5+A4GnTMQ4L9XquUdhjrgC7G7OvH1AqFce
         FTDNJdoExYbnbf7xaUBDiXwzfC0XCXWaojAhZA0fe/vepw64i2sfIx1B/rivP1/tGau3
         M428vyz+/om31XdgfT+yUVP/DgzZ8VIQPpgrnwZ2IQz7+/piqwMng+GLYo+/CTxozPz+
         iC414x+xz9j9XMnCtS2a6XxfaLHcnt/rJu3jzivmMGSFkox1ZkRhGyoY8GyFI0yOn8Tc
         yJnK8ce76KJUZrgc58w+ZBeK7MJtWIcYAzzsaFfYIwZ7pyi+BroVFl+QKMTO2M9LIoK6
         4Irg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491335; x=1797096135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=f1+rpnL12cwkb09Aj19lI2mDrTXzK5pvA+ZeGnhPwPnGrQ9ft+8G/zGIDWoAkwMuhW
         ORLYZMlt6cS219iwh0WgQK6ToGW7owqWGCoHOnEzjBTdm/SEK8HOrzIVH3pNu0oMnFZ3
         NuJPux+LbH39+Bnl2Pdlf7xaeKUwK2IvDdClXhO40ZdXo8DvzJP1YUzzCo7sFgewp4ie
         Tf+nhdpVYgry/1E8LuO+7FGeZfw6Znm4UvqdAOAv0A+fXyTnOaztygGnC6VIQBhdB/ZT
         Ut7yMkDC4Zb8PX5QSkn8X7ZkrRTwk7TdvUIIXEt++X26+0pFOQ6CA4Pkii4stC2m3mO0
         /FYw==
X-Forwarded-Encrypted: i=1; AL+hErFTgcMxy9htgaNEt3s9oCfcBRJYo8bKuR2qhn0B+UOxxJetLnVhHTM83gMJnAxmbRs+YVZNsANcVDvrt0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0uzl02zvCHnBIaHzGKNNrYMixxosEWIBcmqaNb++hCvYohUwR
	dEK5V3m2EuNiaDm5kmpwDeSG8JPFsk9gCBjk4oWWlHmwZ5l+I4D69kZy
X-Gm-Gg: AZFdTZdG7JQa9Ul4nHKYG0q3EN9ymKysAAzdgsQKsJqvUKC3ibyzWO14kbmek7VDsTg
	G5Fjs/DOohIFoC7wbesck30WvwNhRDge8Zn58/Jm1sVqjwmQIAAUMr0/u1Uuz3bWOw4QCMFJ7S/
	MJWrD3inru6b+ux/xJ9Kkrr10jx7UmdVu0eMKkJNNajd2L8PL3d2dLN04+ol4qsezDTJ8EsFmdq
	35dcUWBLezBAz0f/JCnzeThZQAMiISaEaZI03LK+NSugqoMp3cYB/yTyk7nwxeQ6zywIPpfIhus
	AHuxp1/wq4z7U4vL1Rcu06GnpVPNiMqutFbMBOqj1iPqIYpMs5XopVZnMRbFZC5KHmZBc0Oqhnt
	equyiLGTRjttzpS7MBg+KS/l3SJJt+2wKMwiwAoP0JsC/gzQXNURHkA6KK1+WNqxi3z59j7LdCZ
	ukv7DVc0jg6bLDvt3BBN+RGJzMjNb3v3Sdw/6L/rbtfuKtksQzQUcTA/b3agYoNDS8f9GVASvW7
	M2BLDsRg/ok3Ki71Ndgk2sreQ7N9zXsw4IRskLPCPSFyHSvvP50U/tWbQfBU/Mm2yY56WLtEIqE
	OtGvzh44ITMdlcZVh3eYais84q76KVtos1PMcdj3hKIOzbUHsEiIWocnEwg4W8o/V9aemfSo0SF
	O4W6No2vBsb9dS+UDclOfjRknEmsx/sLlmvj27dXsQ5oTVA==
X-Received: by 2002:a17:90b:3912:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b5e05d670amr5066961a91.23.1796491335549;
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support for RT3883 and related SoCs
Date: Sun,  6 Dec 2026 01:21:39 +0800
Message-ID: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Adds support for RT3883 and related families to mtk_eth_soc. It is
similar enough to MT7628 that it can be added alongside the branches for
MT7628.

Tested on ASUS RT-N56U, RT3662F, an RT3883 family chip.

Not tested on the other chips added in the patch series, those patches
are RFT. If there are no testers for this,
I will remove it in later revisions.

Related OpenWrt PR: https://github.com/openwrt/openwrt/pull/26849

MDIO, the PPE and reset recovery are not supported yet. RT305x also
needs a driver for its embedded switch, which is not upstream.

The rt3883.dtsi ethernet node will be submitted separately to the
MIPS tree.

Ho Jie Feng (13):
  net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring
    setup
  net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the
    register map
  net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
  net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
  dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
  dt-bindings: net: mediatek,net: add ralink,rt3883-eth
  net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
  net: ethernet: mtk_eth_soc: add RT3883 support
  net: ethernet: mtk_eth_soc: allow building for RT5350
  dt-bindings: net: mediatek,net: add ralink,rt2880-eth
  net: ethernet: mtk_eth_soc: add RT2880 support
  dt-bindings: net: mediatek,net: add ralink,rt3050-eth
  net: ethernet: mtk_eth_soc: add RT305x support

 .../devicetree/bindings/net/mediatek,net.yaml |  67 ++-
 drivers/net/ethernet/mediatek/Kconfig         |   3 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c   | 383 +++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h   |  75 +++-
 4 files changed, 466 insertions(+), 62 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.53.0

