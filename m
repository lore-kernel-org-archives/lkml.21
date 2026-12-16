Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404304;
	b=e16rB9rb/3JooTVIzzOX4Zu/x5tGh6xhME8YK376fYXN2XbX+89IFKvxgU+e2dh+jTmf
	 vbyZarzSqZMBAt+4lzGExJi1/hySY3g1PQ2bPKay0PwQbom9d04fTnS9PQExJ0BIiCdA3
	 pkL1LVPh5cLhmf5a1MCxzbDxfnQ2B4Co40WiHYBS+Nz6xLVdOow2zRz1J5dMUU7dtU2oc
	 FkNfXCzWoUnD1yfAo8FYRLnm8HgL1yqynLsnZh330W5gCR38g8us2/XUHjCm0NDaC9Ysp
	 ZXAjIsV0WmXjQcYBLGYgej9jSjK6gu64Ib1/7ItU4hQrRf/V2+gOvmWEv23GDfEGGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
	b=dCp60BA6A+BfPx+itUqDnhSX33IxWZ0t7t302dmckZkRQLnuGhDiveZKS6yqG+63bqje
	 Uah2hbNH5W9CZ4L65RwTNw/t4oSgsnbVijRayaHy02ilFkx6bIDb3IS5zYaoP7u1gsOza
	 nubKDsAL0oKUSA72I6e7Ye4NIIl1ALkEYldN7kjOJqrXSd99bavRFDL/u71fcqo0yGlWm
	 k1L2ePdjRidWWpNbuvrH6pwYtFy3mT8rEyCkWFo1XgMfO14VByPTT1Q9u02Z/Ozstqz+C
	 yIMDNMGrlY4CX7w/85ZfFQgeTZR2nzMXV7zruZ/tjArbEVxIOyrVTPLof4Zttnwew/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkBAgrYY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CF0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkBAgrYY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so10572435e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404302; x=1798009102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
        b=jkBAgrYYJ91lqWoGh5Q65ehmE4OseSshHfbyN640QZ5M36N/IDI3fm1cccelz5ncNC
         H/kSxCUel1B0PHf5jG4gzKku2XJS3IeW24g4NMUf1BxShTpX47ELVXyFNPiIukTBDrCt
         Gizq+VBkQs4Ae4tJP7Cu70NyWEDVw95RSKDWSJ9tflIBwcRUhFXELS/gQgBRIB29DK4c
         1YPtudo/cFe5naNKOU1ny9WRsiZMAAk9mqqy7ZKXIaq72Y3hI3XYXsB0eFMlCzdNvvBI
         UhBjSJ9+oq2f4X658yWK1zlQuAnON2jMOeeW/tMtx+idz22G5PXQuMNcUabUdaEVsQtY
         Ulrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404302; x=1798009102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G2l07aYuk6Y5Cu/b2GnlsPXoJ5kSUCArTc9VicNz6qk=;
        b=tRr62lQTD4P/xCuNIgZekENn4asjsg8sZVsOxme+LpMYj1FYjMOYRXVTUbbLhFEUEy
         xlT9ZscF/133panzpe1DLRUEFtegTOR68fyhuktl/TmmjQhUa9z4hPJftyqwyBkjBi5K
         UjCUv0PhycD9ZqbwF2L0vhm7ntlRReTaOw8SuePGhNn0JU0vPWZz5E5/bN/04I80Xu4Q
         WglxFWaq4iyEQAckRRyQdlnSyaBB707JmASN3SZsBgKBotR5o/58Sg8eqW7zN49bpq54
         cdbKPBObZX2nSQz/zKEaorbN+n97QZEEJYe1NP3MODazugkp+YnZnpX6N+pTf3es5K7c
         lcvw==
X-Forwarded-Encrypted: i=1; AL+hErGCX/f1XtrNoPJgD4LQDx9WcySlabQDXwr1I+ByoCs6maztFALI639PoBvptitYuKKjsUIzqYQoSFLSNgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHTfVg2+BrPHBMVVvtzXd/27mYGujJK7d54MOaOlT2HP7LlB4O
	vCbXgjn3g5piJH0lvGRJpr+Hr0AvgeeaJ7jjQYYNPDUtujwlUWukNBRC
X-Gm-Gg: AZFdTZfGpWQy6UphHG0uXhnzVqH/Tk7FtVp1Vblz7t1Mai3MZifQbhhYTnANeysxKlA
	u12djeV5x2TcWpogwD1AMeyAgzIZshj73NYgdrgf3Y6eAEgqHCancQliG2z2EabBb81cKSZsfXz
	7FGeSjmG3uhjDaDU9cPirRVi/Vs8nMOVDyyvasKl5ReDRD6DJ0/VWvM7kkXx0ch4LwGmlSRBAJW
	B31xk8Tx92zAH71SdTsfDtLq3NKgnuKALAmilGIsXWom99xzRlqghcfDNuttU4Mmly4jzrx+XW0
	YTtVM7tT/Icg7RCZgSRlemsIoAJX5jXuxmbDvla2nuO4NLCsZOiOyxxBM2f5deGiPvwmZgn6kI0
	PGMXlFZh1I9W0/E/aDNAD03LhCjseahJlsMVV9i3R3ZMuVvg4rgbIx46NwdvGKMU++rc843LNas
	AcnpKfORor8PcYKp2+iEUS7rMbt6aLbk97nlX5WMTDeATnAs0sFdYAbiz82AcBnq2lbJ6Pz50xE
	ItWjUSyTdPAuv5zpZPCPZ9mLEGjxOGioqxs7u53oJVrUAyvTZQGhqGTC/+FYnUgH1ysxT3EgNSZ
	9hKZQFmx8B3tV25d155MQKYcHlBtxyRPZSnKwqiT4PNhIYxzhgnC7Lf9Qu/89dxOsMZkUkFU0z9
	a5S0bU7OXFYjHAOnahRHN5RRjTOqkN+Xn62gmpNKt5b/qhXpIMlhCK3Y=
X-Received: by 2002:a05:600c:3f08:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bd936d7fb8mr23353085e9.35.1797404302073;
        Tue, 15 Dec 2026 22:58:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:21 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v8 0/7] net: phy: mediatek: calibration for AN7581/3
Date: Wed, 16 Dec 2026 07:58:04 +0100
Message-ID: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This small series adds calibration support for Airoha AN7581 and
AN7583 integrated PHYs.

The calibration logic is quite big so I decided to split
the driver from the mediatek one to keep things organized.

Minor change were needed and just additional symbol to use what
is common between mediatek and airoha PHYs.

I followed the naming pattern of mtk by calling the new source
airoha-ge-soc and related config.

The calibration use lots of static table and software calibration
at runtime instead of using efuse to calibrate.

There is one pecularity where some register and calibration needs
to be done on port0 first and then with the related port.

This is O.K. as port0 presence is mandatory for the functionality
of the integrated switch and it's assumed to be always present
on the MDIO bus.

MAINTAINERS is updated to reflect the changed code.

(this was tested from a long time and also verified by Airoha for
correct order of calibration)

Changes v8:
- Fix kdoc warning
- Make the calib table const
- Reduce too long lines

Changes v7:
- Readd missing patch for __mtk_tr_write
- Better handle EEE
- Better handle master-slave config
- Better handle locking on trasformer selection

Changes v6:
- Fix deadlock with phy_package
- Lock the bus when using the MMD package OPs
- Better clear and handle cross PHY register
- Fix non negative offset in calib table
- Add imply for Airoha SoC DSA driver
- Fix wrong documentation description for function

Changes v5:
- Add review tag
- Add additional helper for phy package
- Use __phy_package helper instead of phydev_p0
- Better use lock and unlock for phy package
- Configure base address for the phy package

Changes v4:
- Fix typo in Kconfig
- Prevent out-of-bounds for zcal_ctrl
- Protect concurrent rext_sw_calib_done
- Validate port 0 presence for calibration
- Correctly set shared local variable
- Use phy_package_init_once for shared tables
- Better handle early exit restore
- Better handle phy_select_page

Changes v3:
- Address comments from sashiko bot
- Apply review and suggested changes from Airoha
- Rebase on top of net-next

Changes v2:
- Split header register patch from cal_cycle part
- Fix missing EXPORT_SYMBOL_GPL

Christian Marangi (7):
  net: phy: mediatek: export __mtk_tr_write
  net: phy: mediatek: move MTK GE SoC registers define to dedicated
    header
  net: phy: add additional helper for PHY package
  net: phy: mediatek: split Airoha code to dedicated source
  net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
  net: phy: mediatek: add calibration logic for AN7581
  net: phy: mediatek: add calibration logic for AN7583

 MAINTAINERS                              |    9 +
 drivers/net/dsa/Kconfig                  |    1 +
 drivers/net/phy/mediatek/Kconfig         |   23 +-
 drivers/net/phy/mediatek/Makefile        |    1 +
 drivers/net/phy/mediatek/airoha-ge-soc.c | 2065 ++++++++++++++++++++++
 drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
 drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
 drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
 drivers/net/phy/mediatek/mtk.h           |   16 +
 drivers/net/phy/phy_package.c            |   61 +
 drivers/net/phy/phylib.h                 |   82 +
 11 files changed, 2701 insertions(+), 531 deletions(-)
 create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
 create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h

-- 
2.55.0

