Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607366;
	b=IAtcoO7XcfROXpAy3KuA82HuODhYp8bdUYRRQodiD1kpj0OoWau5DTQEmC2kR37iSf+2
	 lLGrB2VbpTHjyV04LUi+95AW2RWXtiwZK8hsbipdLM6L5mMBA+NV+6xZNvT3vKrPX/j5W
	 Vr7leDSzJ26Ibyih6pkcHiOWT3n8nNaqI26pnMVxA7WAjUsnX9No260BUxnkJCbCTooNS
	 xRWVuuSzrnRg6VrdhH5MBjbx0bZM3KRiPBV70jiJOlhsukxGP9gkRvtwnbg/tYdC2VoPg
	 wcco25Zg/Vfi19oxcxd6eVytVhk6DC5e99foh9Cj/FFe/b47m1AN8T1wTfs+uUWvMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
	b=y6S/bnR92ucsoHwIv7pPcQWioo/BEU0GpuuUva4EYl6IfewpuDKz20EYvJynHx6n5gA/
	 Z+7ZQMyo+wgl6+66Sg8eGdGJ7Mxk50Mp3AwAvKXeUrbJ8K8xHqVIvyqZ/z2h+E0kNtSVx
	 JNUp5J7kdPSl+uk7pAnuru4nsAMFYEHrk4po77t36s4p6fN00sA8rxQ1M324tqXFECfxL
	 K2/Kjp8yqu2NQNZiUUpXpZAHv31AzBAX4jmHyvG5PVBnI91OfbnUasBlz7j/lSKDLQPl5
	 k/FfmFD8+rZ6Ot3CaRQ3Z3eEYzaeOtHx24mnfxdKQCXFvmKrxt4bxu/0FfY7tjUIkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LktL8itJ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79AE606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79AE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LktL8itJ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2217252f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607364; x=1797212164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
        b=LktL8itJrbbqEOnpF95uuMp0MlnpqBFIoXa27+h6rHSJw3ZdcF61uLHNFFLSdjOZ6L
         bl4pcM6sd0iIry2bZ3gJ7jy7kClh2LgMk2lGzJCjARYgBSxt4zjKLuoWqaSV6EDXUp9/
         VXO/GFiqwgsTsQXKL6dZDcQ7nme5ZOBlGsRZyJb7kLj8rcvHVyO3gHPCpKM6zUBSls9p
         wMpAu835NsEoiLokhxSxKEbeiOc/3EvwPWkirtVowDguj/g/og4HQv9dKXnZan8bY4RP
         WPCjccC+wwpxJZmOrzu3dLCD1NNB9IeTJyGPXN7gD2aQ+2OAwXsjuV+94CMDGQrqh/b9
         FAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607364; x=1797212164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SDxd9jQmohamiUxSd6R2TvQiZ35mLzC2zb/wJoqmst8=;
        b=nZvmmUwa4Dt9TXBTS5zYm/eI164lvnPS6l0qbIvsJoiWUE68MYixmx5FQiHZJwRKCI
         DdWs13kGlOLn0oImEzxzDFZAdCGZPjqrW2i6JX6N0V0cd4kfaTsvBnVVTYu4FQF3qeWK
         8RWkTUZ76ng++MJeH5E9DMxwCJiS/iGxj9hzJTenfC//hSxxJvz26VDVrL2K0RssCf/7
         MmP/WprVrTd13Lj721v0UtmJfLGXlHRT3E2ZfPXTJsMiIwexcsZtLpQ26DJVSI1HQxV5
         u5cpgl1wH0ASq2ySPw/g6EvOMIFij8fZ9bstitcF89gUZuUgHiPHGzdVqvOk3utM+hW8
         XETg==
X-Forwarded-Encrypted: i=1; AL+hErHEDYCtYHzdbhfH6QMxM3BxWYSycjcLgQA08X+z5IE1NYWYZJAdL5poqTMYEqTjQT4TiA1kYbqXD50gBbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtu56sI2mC6GmlC71qsWkJ511pGUgBBKBvYJI0Cix0J2KeIgVU
	FD9U2Uw7f61EhBPQZ6oASZrO35JuBttD8AXkRuzANxGXOpChwKIbWn00
X-Gm-Gg: AZFdTZdeT3ezk1lKVvWXIDjH++NDo7/9A1B9zbsTLaz/tzVuaG8ai9KhZM9aK0piCuc
	kKBr4GNkABdyRoiOgpjuWIfmUhTbuKCJN8s7wII8GSK0Vru1rVN5PBqzrWYBfNDLdGpTtfXg17z
	i3+03JL/K2QIs6w50/5O6c4e1I5GV/MPzQKxAh/dHOrlzM2n/j71di9ha+tZls6zrRULiwiM6up
	7vVAXn/haBnUBd1BpU8VBF2eiv5Sa5i8f3Q7Ji/ueWU81+yJ36eLCyQTlQSSX8yolIe10yFNqQy
	7Ql+fI5oIy0AZKC62wukfxFiAdC3z5grh2CT+wOyUDkwJsFZnRDQEArRWUkx40wDjzHJri7+P23
	W1vagAV/b4M+cFKTp8JcIEOAZtOu3GaEki3j7i7Ja9Oii8S34dck9p0pUE+JqUk2e/ySUZoxUna
	fMKK7lDpJDaJ2NKuRYZjqiXFlOColmCyalJGAhmkH5WPjnzF6h//NyOLBHS9d3KsFm+XMs63p8n
	muS0wa9+N+epPX9BMmSNG/lazhNEHIdI9nBxVLKHSxpEkn053mRPH9tG7Y76KaGc1OYhhPyKC7e
	jZq0idYjtFzDRle8Fn51cm3l7ly4w+HP9itQ4qqmQNH2iU1xZ8bdVHOi3fk336+NDCvnAmZcHfi
	D/e3J408c2TvYNrzo0zl8vQY3AA9h7TSMzaby38fk
X-Received: by 2002:a05:6000:4714:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4d1ec16d2f3mr15481506f8f.47.1796607364147;
        Sun, 06 Dec 2026 17:36:04 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:03 -0800 (PST)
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
Subject: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
Date: Mon,  7 Dec 2026 02:35:28 +0100
Message-ID: <20261207013537.329845-1-ansuelsmth@gmail.com>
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
 drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
 drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
 drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
 drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
 drivers/net/phy/mediatek/mtk.h           |   16 +
 drivers/net/phy/phy_package.c            |   59 +
 drivers/net/phy/phylib.h                 |   78 +
 11 files changed, 2686 insertions(+), 531 deletions(-)
 create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
 create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h

-- 
2.55.0

