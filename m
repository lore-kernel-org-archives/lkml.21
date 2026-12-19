Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708639;
	b=w067ps7lSz64/mt8aH8H08nXwZ52FWTfSr/fGD1g8oES02ZuGAVS14tk+Qmh2+HWA10W
	 4xzXtlgbKqJUChUxT/q5kmFVdgtDsy/kf4a9hZyoPFsP5tNaOIof3x1YeA+xFQS7riEJl
	 Zl0bW13NeXqxFhQMd6bdPNIKF9AkggrZ4OXrdvGw7XBLUHqBziNF9RtYDnlqlmok2G6mf
	 keEqizULXTeeQoqZkCznPMojy/4GmMO0xyE9f0a0kMoxfl3d6fpUaTSBcjBzCCS2rAWya
	 yYjAdGBUYyPWVlgKq1QbidwVbFIee8vg6zNhwrz78PhZ/3/+l3BtPzsNtYjX7NCeq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
	b=q+9AK8cdIw3dbLrLz68AUwJ9JdYKdC3uqKlZ1V+rMKCo01F0oBDJdYFIkc4p3OpV/2jG
	 KTUVrN8Did/OgGqeYmCXfclSyRpGjqrqdnNOuJIsNQm7cVRmm1e+lHZ9k9gUJOoNZBnZF
	 Z9ORL4dIH3Qk6/7uwwmabBC+TH5S0oLFI0nRPM/5wJkDhp7HdD2U7wrvjlqwsNetadBbf
	 wh+pcb79UwYKgACXHKxpanQy6r+B0HdyiBSqdpK+8pXqaQJ2LMPMSSagEmwG9yREDbBHd
	 H6zNXDYjUsm7kNJclVpvZbwqvadhAiAI0tif31avy4LEX85C5gB9UiloIOfqgs4ycrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZTOcl9iT;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A25606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A25606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZTOcl9iT
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95302c86b9aso12338685a.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797708637; x=1798313437; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
        b=ZTOcl9iTaVh7SKImAD9f6on5ax1UY27PJNQupH9lPHb0gv9yBMFBWpdVghkwxqQr+m
         AL10spZA+XYj85RdO/eemtJJiDShA3kMZ97OpLYfu3GTuTbroBVjJiY6FJfPTMDwb2BG
         bYJgyeP3+SpmMxBjEY2+KtL5UW7PIcOlN+MAPL4YrQQ5lJLZKwp96SzmroHUzFBeVQEJ
         3cHTLB7n27FMSV9Bh9vwOTzT44MiJeB9iK8BS1BZrRe2sUVOONM1NyyxpLK9TDCFQ/DH
         N74E0f5fGkp2FdIerdFFxFFMrx9nmcuPdJBNFenbJzt/qqRpFZ80YSMC+bIZTI/aCdi1
         jOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708637; x=1798313437;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
        b=Du0ZxAzCMRUwNhCpcv5uLECK0qgEeZmdoKvfSUrj6XHUtd4loIVw4y60ZWz8IIEUij
         jpvKzoYrLlGi+Y9ZX+JCnC2yPQ+gdjuCMzLVPZJepy5jLkVWHfKTW7RSj1msySEV9wCg
         96phONUcl7v30q1vczt+8Olf6bLRpZmFd0ip5ou2X3clQTGttzCaaKAopBGn+qYd7eyV
         A0zAGJKVpBGdh01XLzIalGJCyIZaSjLDxi1+WFY4HAHVr3Rg3645bXJ/6Vy5Qc6hyXkZ
         M1oOadAlMEAVJal4Dlbc3aMkW/KEYgYSc9cXe6CSBTYSL9mbRtR9ZbSjh+Jni52V0ImY
         zx8w==
X-Forwarded-Encrypted: i=1; AL+hErElu8oHqV8S05j1l6oZo795pwynfVduuEFDyJh/1gc+5ZnCpSvD4llat2BVsVD3KApmWlGTFcx07OFM59A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc9Wc3M5uv1F9r/SSDAgOkXLeHRTL0J4vL1QL5o/8YwjREz312
	yFM35WjyvNKxYN+PPh9C1I/ZyNGg5DxDyHDxadG3b6WmGrKIFn8UqgnsLVqv3UudaiV8WIEOSL2
	S4P9hPTAirA==
X-Received: from qknwb4.prod.google.com ([2002:a05:620a:4d44:b0:94a:ce95:3f95])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:28ce:b0:949:733e:ddd8
 with SMTP id af79cd13be357-951de5803c8mr466878885a.54.1797708636643; Sat, 19
 Dec 2026 11:30:36 -0800 (PST)
Date: Sat, 19 Dec 2026 14:30:36 -0500
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
Message-ID: <willemb.4ab64c3db79e@google.com>
Subject: Re: [PATCH net-next v8 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

Christian Marangi wrote:
> This small series adds calibration support for Airoha AN7581 and
> AN7583 integrated PHYs.
> 
> The calibration logic is quite big so I decided to split
> the driver from the mediatek one to keep things organized.
> 
> Minor change were needed and just additional symbol to use what
> is common between mediatek and airoha PHYs.
> 
> I followed the naming pattern of mtk by calling the new source
> airoha-ge-soc and related config.
> 
> The calibration use lots of static table and software calibration
> at runtime instead of using efuse to calibrate.
> 
> There is one pecularity where some register and calibration needs
> to be done on port0 first and then with the related port.
> 
> This is O.K. as port0 presence is mandatory for the functionality
> of the integrated switch and it's assumed to be always present
> on the MDIO bus.
> 
> MAINTAINERS is updated to reflect the changed code.
> 
> (this was tested from a long time and also verified by Airoha for
> correct order of calibration)
> 
> Changes v8:
> - Fix kdoc warning
> - Make the calib table const
> - Reduce too long lines
> 
> Changes v7:
> - Readd missing patch for __mtk_tr_write
> - Better handle EEE
> - Better handle master-slave config
> - Better handle locking on trasformer selection
> 
> Changes v6:
> - Fix deadlock with phy_package
> - Lock the bus when using the MMD package OPs
> - Better clear and handle cross PHY register
> - Fix non negative offset in calib table
> - Add imply for Airoha SoC DSA driver
> - Fix wrong documentation description for function
> 
> Changes v5:
> - Add review tag
> - Add additional helper for phy package
> - Use __phy_package helper instead of phydev_p0
> - Better use lock and unlock for phy package
> - Configure base address for the phy package
> 
> Changes v4:
> - Fix typo in Kconfig
> - Prevent out-of-bounds for zcal_ctrl
> - Protect concurrent rext_sw_calib_done
> - Validate port 0 presence for calibration
> - Correctly set shared local variable
> - Use phy_package_init_once for shared tables
> - Better handle early exit restore
> - Better handle phy_select_page
> 
> Changes v3:
> - Address comments from sashiko bot
> - Apply review and suggested changes from Airoha
> - Rebase on top of net-next
> 
> Changes v2:
> - Split header register patch from cal_cycle part
> - Fix missing EXPORT_SYMBOL_GPL
> 
> Christian Marangi (7):
>   net: phy: mediatek: export __mtk_tr_write
>   net: phy: mediatek: move MTK GE SoC registers define to dedicated
>     header
>   net: phy: add additional helper for PHY package
>   net: phy: mediatek: split Airoha code to dedicated source
>   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
>   net: phy: mediatek: add calibration logic for AN7581
>   net: phy: mediatek: add calibration logic for AN7583
> 
>  MAINTAINERS                              |    9 +
>  drivers/net/dsa/Kconfig                  |    1 +
>  drivers/net/phy/mediatek/Kconfig         |   23 +-
>  drivers/net/phy/mediatek/Makefile        |    1 +
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 2065 ++++++++++++++++++++++
>  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
>  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
>  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
>  drivers/net/phy/mediatek/mtk.h           |   16 +
>  drivers/net/phy/phy_package.c            |   61 +
>  drivers/net/phy/phylib.h                 |   82 +
>  11 files changed, 2701 insertions(+), 531 deletions(-)
>  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
>  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> 
> -- 
> 2.55.0
> 

This series fails to apply cleanly against current net-next
(drivers/net/phy/mediatek/mtk-ge-soc.c:1179). Please rebase onto latest
net-next and repost v9.

pw-bot: cr



