Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381406;
	b=bRCbTiao4stUrABkZu7aZ1Y8jtED83vu/nyLqDcRuvYVQL7KeFBiYyQstdMqVr+z4dQz
	 xp+GmBwAnI/DGHEAXQm84n4vJ0OhYjOCsfLKjh8zVXU87dqAi1pMV70cS+2vnhdTn4Kdo
	 D/5xC/vxu/2n7BD4CLAW9H7kxLtE6XDyByA5y9a/w3BEvWvoyRoDu4NPQlpZ7Z1Pwoi31
	 HVsg5o15owPBdnjnmtG725RoRkPXAcwg8iiuiZHxuGkD/PPOBorkJhbThJgMAmH8fk1jJ
	 fGeAQ+HfvzDqgm3KGc3Y4+8oi1L2LSowY1NOBdRouBwOtnKnbKYbYl4mXRe9iratFDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R6cmpAqiTER0uYZYIamltvveHP72dF4Sdal8z+biGZE=;
	b=xc7MoBjOMSgLpZByf1xGzygMqx267l9KCvmrZ12zu2pKPylVl5680fCZPcDtzSqRvZ3b
	 xW4WtZRxN/auqxWoysgyposSLrpHEUQZq1GdG3tegCovKMY5oDt1oWn2lIENQS370wF/7
	 3yrrNj++p9nYJ2YNDrK9CcHEPT0oXiV7ZkIF72zJ6IE/0A8N2jSpbu9+8eq0hYEa3X+CL
	 Xc/hKQ64o0Qi4cAMn3qcFVwaS/hu+RhkfCqFxBgNelxHFXEHG0DasjFJUcSiD75WFzyK9
	 qLIXhbudKS8jB/jHS6JwF2IuAsHIQO5jKR5Hf90b2eIk24LjfuVfQoaB67Xqs/gS3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="YXfR/xT4";
	arc=none smtp.remote-ip=209.85.128.199
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE531606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE531606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YXfR/xT4
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7c05e9dceso218267b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797381404; x=1797986204; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6cmpAqiTER0uYZYIamltvveHP72dF4Sdal8z+biGZE=;
        b=YXfR/xT4dNVoufGw9xoy+Chit59IEFlzNLfhWuHYMCqIvVrwc98lxYY7HEZHg1jvSp
         Rh7oG408/EeDzrHHgkI/7ha1tW0Y0qNmQpIWrE4LLI/ffAd9fCviR14OtX3pd7vARlDK
         I8qWYRMf2mYmeZzbNQr7GK31LCyBtjVdFiyXOlWr4pTLVESAdViVcKaEj9cNeQ7/eiqR
         oWtbNhWhbkn+osFrWnvV6kHTFIN6ObeDqPFhLn8sAX7GobwH4QSfCzA4eF8zgKTn+fnK
         fT9CQ9xm0Md0CHarFdQIsJ0NimmJhZVNOTccylsRAS4lQ/1EeTkTR6/4W+jM1EiorzbR
         QylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797381404; x=1797986204;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6cmpAqiTER0uYZYIamltvveHP72dF4Sdal8z+biGZE=;
        b=ts/WUXYPAXH1fP3A2dtFglX2hbmTxuGmCkkMn0aNK4g28Mird4RBQfrunxfsgwjqdq
         lcQfhwOsGgkpAxQ55nQz1CoR5xsYe8j8lRUjy7qlO8gmE81BLh4B4cU5SijjwkzvzR8d
         iMnqv/WEDn9TFd8pU7ouVxevxBL99u5cQvDWmD/5ib0mHGwI5p0N8hsgS/hes1HYZD02
         3pIL/fICOP0Mv3QLDvHMPuR2MR9XiJQtd6HyXvDdZIOq5LuiI4xPQC8UOctGnpuUTHUh
         8VkbnbeUwrh6LK9CHNlugAL0xN7oEvZoaSmNYunDxPynSSzEXEbMyCUJhjDp03EqtRnX
         GSTw==
X-Forwarded-Encrypted: i=1; AL+hErET36Sq89MmVyTRcKZMmmkUxyrBKjHCssUo9IMRHW5ekphv4DFQkxlb00K5HkGjhQ3/aH+dgpu1NODoF8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU/VAD4VIK5gQA38T+bqE2r3AXZvLzTvMsQw5Yj9NsjIDCaj6n
	/Sm6c+A8oKHulTiJjdqI1ZP4Ji/RzFNhIaBXYbHWvBwoGgLoLDEAxtemGleQLb7kMeEY/b0V637
	+XpVgaycUYQ==
X-Received: from ywg25-n2.prod.google.com ([2002:a05:690c:a0d9:20b0:8b4:f811:cf45])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:e184:20b0:8b5:5b0b:9061
 with SMTP id 00721157ae682-8b7bf2b6a24mr776467b3.98.1797381403612; Tue, 15
 Dec 2026 16:36:43 -0800 (PST)
Date: Tue, 15 Dec 2026 19:36:42 -0500
In-Reply-To: <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
Message-ID: <willemb.35888e0882403@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

Christian Marangi wrote:
> On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > Christian Marangi wrote:
> > > This small series adds calibration support for Airoha AN7581 and
> > > AN7583 integrated PHYs.
> > > 
> > > The calibration logic is quite big so I decided to split
> > > the driver from the mediatek one to keep things organized.
> > > 
> > > Minor change were needed and just additional symbol to use what
> > > is common between mediatek and airoha PHYs.
> > > 
> > > I followed the naming pattern of mtk by calling the new source
> > > airoha-ge-soc and related config.
> > > 
> > > The calibration use lots of static table and software calibration
> > > at runtime instead of using efuse to calibrate.
> > > 
> > > There is one pecularity where some register and calibration needs
> > > to be done on port0 first and then with the related port.
> > > 
> > > This is O.K. as port0 presence is mandatory for the functionality
> > > of the integrated switch and it's assumed to be always present
> > > on the MDIO bus.
> > > 
> > > MAINTAINERS is updated to reflect the changed code.
> > > 
> > > (this was tested from a long time and also verified by Airoha for
> > > correct order of calibration)
> > > 
> > > Changes v7:
> > > - Readd missing patch for __mtk_tr_write
> > > - Better handle EEE
> > > - Better handle master-slave config
> > > - Better handle locking on trasformer selection
> > > 
> > > Changes v6:
> > > - Fix deadlock with phy_package
> > > - Lock the bus when using the MMD package OPs
> > > - Better clear and handle cross PHY register
> > > - Fix non negative offset in calib table
> > > - Add imply for Airoha SoC DSA driver
> > > - Fix wrong documentation description for function
> > > 
> > > Changes v5:
> > > - Add review tag
> > > - Add additional helper for phy package
> > > - Use __phy_package helper instead of phydev_p0
> > > - Better use lock and unlock for phy package
> > > - Configure base address for the phy package
> > > 
> > > Changes v4:
> > > - Fix typo in Kconfig
> > > - Prevent out-of-bounds for zcal_ctrl
> > > - Protect concurrent rext_sw_calib_done
> > > - Validate port 0 presence for calibration
> > > - Correctly set shared local variable
> > > - Use phy_package_init_once for shared tables
> > > - Better handle early exit restore
> > > - Better handle phy_select_page
> > > 
> > > Changes v3:
> > > - Address comments from sashiko bot
> > > - Apply review and suggested changes from Airoha
> > > - Rebase on top of net-next
> > > 
> > > Changes v2:
> > > - Split header register patch from cal_cycle part
> > > - Fix missing EXPORT_SYMBOL_GPL
> > > 
> > > Christian Marangi (7):
> > >   net: phy: mediatek: export __mtk_tr_write
> > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > >     header
> > >   net: phy: add additional helper for PHY package
> > >   net: phy: mediatek: split Airoha code to dedicated source
> > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > >   net: phy: mediatek: add calibration logic for AN7581
> > >   net: phy: mediatek: add calibration logic for AN7583
> > > 
> > >  MAINTAINERS                              |    9 +
> > >  drivers/net/dsa/Kconfig                  |    1 +
> > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > >  drivers/net/phy/phy_package.c            |   59 +
> > >  drivers/net/phy/phylib.h                 |   78 +
> > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > 
> > > -- 
> > > 2.55.0
> > > 
> > 
> > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > failed the kdoc and contest gate checks, and repost as v8.
> >
> 
> Ok but it's getting quite annoying to post revision... sashiko signal a
> single medium problem... fix it and they magically become 14... and on
> other series you post patch, they are ok... then after 5 days magically
> "cross-review" and you have even more problems and you also have those
> review embargoed (for not a specific reason since the embargo is to prevent
> user from spamming net mailing list and wait for the 24h wait time, so you
> have to wait even more days to check what the bot imagined as an issue...)
> 
> This is personally not working out at all.

Sashiko is a bit non-deterministic in this way.

The cross review is the important one and cross review generally weeds
out false positives.

It's not perfect and sorry if you're hitting a particularly bad cycle.
Haven't checked that. When that happens speak up. In the end a human
reviews and can overrule Sashiko.

> > Also, you have 22 outstanding patches on net-next, above the limit of 15.
> > 
> 
> I'm greatly confused on this now. Considering the patch gets flagged as
> changes requested when sashiko found the minimal error, I'm not sure where
> the 22 outstanding patch are. To my count it's really 3 pending (actually 0
> due to cross-review) on net and they are some fix to phylink.
> 
> Also "above the limit of 15. Did something change and now the 15 patch
> limit transitioned to "from each series" to "globally for each email?"
> 
> Last time I checked the rule it was 15 patch max for series...
> Would really appreciate if you can clarify this to me...

15 patch per series and 15 patches per tree.

https://docs.kernel.org/process/maintainer-netdev.html#limit-patches-outstanding-on-mailing-list

Against net-next you also have the 15 patch series
"net: pcs: Introduce support for fwnode PCS"

https://patchwork.kernel.org/project/netdevbpf/list/?submitter=172773

