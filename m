Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097609;
	b=3w6VcU/AdBHTGy1kHPkytOnLtTb2GufthTamRJmNDoamc+tRzju0c0pEQEzSH7ABN0Lz
	 ION3qVcNIIxK0Q+3rbL+WpYZf3vYOT2WBomRmlbVAioZXhSy2NQigpWvSjg0ofypEZpLc
	 26aAKcGZO8DHI/RCRsj9mhDOf+iYyTOXmv+0u7Hc0ktZb2XlIGWn/eoJtj4WmpGrt0Rke
	 WGw1MctIo+4JZjdY7LEmNW4l2Z9BkcdIDJoUUGmFT9DVzYYiHpnayWVdHSvFgUYViDpZs
	 WVRXj8scYDGy+MNbgfPHpMFSe41ARxqvdyOrIyAhaPmbS4NfWBa6ZopRYOgdj3W62+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=c1vxFEpM2fipGMxTXYqs2kprEC3YAAMGys6VdMkoGfF9KaxvuV6Q6NNOuyRI4sXsGuyv
	 NhEUtQgEMoOx8kpJwI2qOUNgwSSMYFYwOlen8VgoEZ+e1l5/mA/Fp3e45RR8hNKnRUQIp
	 WievgzNBcLqfK4lrFUSBBXSyZcilKKTObWA9ZA8NeO74bXQbGzuJn7d2Dg/YlGmW5XuPa
	 ehzpmCGxyayv3GkEsFTsYNgXeqIgiNj1aJp1HOaSUmyOCUx5rcpOPv2C5NlbjYgb+udRy
	 0cHt6E1IqaVCRsv7bQ3C1VtSGcY8YlRz7BPWidEY1MmKjZNpFzMFm8MHcw5F0FJagwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847B7606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041909eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=n7BhNDgWjurh7IF1g7Jf5MpeOaFEUbX/QPG7Xbg+vvmmKnWOROQkw30g7oXVn+6XaN
         sOi2+k2Xvv0BbBkBhIvrH7P+VVMH5FQkoNG2W1oWcFO1C6OtRoeoRA9kb2A/AWeDz2OD
         QEC7DftcZgjxsoCheoDVRXFcOgplO+Dp+4g+usUU88eAwUf0Pveoo9WISx5U6Xnk07Fr
         jQROpffOfflS2vEiLF0yLJfvkloovsqxgpzKhBqKeZnMTOqTnVPBGtt8QPbZVQ77kvV8
         VOlRg8ohgN4gbKLq43ZSMEn45LRt22m4Cn2MEHUDvpabBnLgNUJBztVujvXQE5hHgpK2
         4jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=kaj564ck+cbgmTxajaX9x3cbdTYd/YBw1jiINqt5iW1sOe/lRrYUyxrpRNHh7M6SSt
         +VMYF46//IMNE/pEIciYIrCL+K0UUAMVBC6cDZLpT88Ybb0NL+DpVSM+NyVDCHcG5rCc
         Su3zfjQNWnK9FpcCoPga3QFri02t6f4HI4uME1M866w0kpCwXuG/8r4KfZ5f15nYCkZ1
         Ot9CKCwhgtpXv2ZnfmlUFq0NOR3krX67sx+sN8M5wX/7+0nJ9+RnFEofSgb11hBiD3DX
         tnXQ6spTIDkz+NCAX+vww5DJ6bx2QSTY6n4YqK4zXc7KBmiKx/h/bdkhS9pAQ2yM5hLk
         Jgmg==
X-Forwarded-Encrypted: i=1; AL+hErFwsUG2Lr+JodS5reH2wlDR2Tp6uUbYuNVgXFrOnrCClZKsuXzB40yLiavqMbnMQLZypU4pmRwuQZ+Nf8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEW0OljGam6yNLikLHwwBSrdps/SdnH49Zsscy20r6f4yUl9tn
	I9tFRwRRc9akC3xDs1QXpzwpxJWTYjvOyrqxrnpjCAgoh20Jt/BjraMY
X-Gm-Gg: AZFdTZefuspIC6SxzqcpUUd6cZtAmxOE/xCfQ0DiP6EDRZ+QJnRc2bk/6HhYgWAHAL0
	NiVhShWLHJlLPsN86ZEpfIJ7D9k38CYqqqD1bApQ940iqp6m7/ko5MoV+aC32y5HoYrDLwOaCqS
	ol33/LdfW327G7yV28+Fc0S8Ogc3vE3T1mZzpG6svxcadxsjuCfymP2j/NT8+mKwD1uXJpGyDRm
	hYbnIXTdij9C9KA28VxLz73soLFZhEf5I+dXkIzaIqbeZ20H6Sp69f0HvmbqLuR5oC1Y6sWa7ax
	GUk4yeM/AhnbZhUTvTbFolLAck+QUaM225lBkIGu90y8ZUPv+n61n37zC4i+YojJ5fO90Hh51xZ
	dBfVT1bh0zv7vJ5fmxCzCz4G/JopeulIHOaEC3fUBluO+cA5H+ajEnQnjMLhbdDVIFc+bdKyaCA
	g4THGXciYa5eFPA/lST1uKNQlxKOXzZ+vai67fYNwi7hdvPuHbjPJXwmrx5HCZarc/umd2aHkCD
	elpbSQRQUW2nyV+jEEGF3pQbLsGNbhhzALXqTifRscqjKKG0S5yVLcxuK8J5AfVdHC+3QmtcHp2
	DR6oxXEbI7lo1DBhOAyRvYK5ft6cdIN1Suxe3GHGstvPij4bu7IZK9eouHE/SLDbSPcRWf5VbAB
	S/p+/AzLx7ipTom82TLfs58Je8uX0Nr7q8Epaqu489UhQi/BTjiVx2mr24ztODSwjlg==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0

