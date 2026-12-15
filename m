Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324070;
	b=M3zFFy16tpo5IrqZPXC3djgtaE+Mz7RVJY9a9Jz0v4nB+RgC+nF1tpxBpEfa/CT6BoCr
	 Fn7cOhNjzbLREuG6Zm/8VRTapB/VLobFJw1XF8l9x51zoKIe3t2h/d+e1Xc4NEwXxgUn3
	 YST/DqGwXVmMDGSd7x75O/f35hjcv98MdK5FbAKS4ilmSDLIYLHWXTSwvKyZ8OiOwkgwh
	 L0o7fLuwliQ8B3lExxCrbIl76RTvlCMw69HUGnp3x/8HmuqXujnFzHvrX9HsngTXRdkM5
	 aWYyHKLXMd2tpB85Ep5ZRRW5QAmEJghDA7+3nbogcxp2pzGSpRvDkDJfi1B0nB6SeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
	b=tnW+uenEgAjeyu5bs/3Wdiw1o3MxPx3qxlN4o1Vh6XaZiRRLsoqqSDCcJHXx1pWLEm8/
	 WkE3C++19o5rCrXzxTVNMe9gCYyRXpLh0L0q5H0y78tB0FLMJVLuZjqGzEmEd87cU8NXI
	 PVgfnbVTZcR/Vf78vXKlYGJ//dX/gIlxdU0Eu89rZzEGEZxk7yyO/wzKMBsvfu+D1Fgil
	 4aTQ3D+7AYNrm9uEQEN9QKHbYkb1INbyh/YraYmrMS3vo7bjR+AWGLJqyLjy3XEmviNX1
	 PMal1u8ymE65Ya8oBpMTnZUKIHrjsdh34zWiSVztrqSbrKsfYE+g6pDxuxan2EluDTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7yFxmZ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCCC606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCCC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7yFxmZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so340294f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324069; x=1797928869; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=Sk7yFxmZMZRa0+h3f4A9SamRGAqQr7XZC0LpRIybmzE8VJEw6cvzyCzZouqz6R0QPh
         5id4vCloi/oGQHNKXTks/QItgyblnFFrFESW/6MpQQkl/H+HYMjheFujc9f5iSpAHToC
         tH/TeHO/Zxiw5sBSMQDjtzAKq5afitO0izUdZbe02nB+HeVZhWypUscvd1BhcI3sa1Ss
         3GrRn8r5Y/PEqErNQC39PTM6RR0/Nmoz/nxhTVunTBAK0nCfenekd+Y8aAP7Ykg+LSml
         H3LKOT7U95jTmUxsHQIhauekENvxFUWUoEIB//8U4XhJh+mzZ9crDsIt7UrS51r7WxJe
         iESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324069; x=1797928869;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=vG9N/a3cMSCKOltzew9PL4FQ78rL7+vsir2C0zof8NsVomi9lnFf52TJXAh6z8jLqi
         8jO6auhK5yJCFXt5f15pdA0s3+DbjassQ9oE3BX68M/JhP+l+dEXoHkE50iz/twvibIo
         DbWuoyLQ8XE9opmhSOAf/g0V7L54rws4tJg/JGYNXrZWPpieCBkz3BQnXpRi0kGHtdQ5
         Ah02QdmoNF9OXiklEsf2x8zuI2AKy/n1voMghcMdF6hZDWWViP8sN2mOI9CLUnIS0Y1Z
         g/ySxK9zj5WGdA5YnuUgMaguYYnlAhbFWRdDOy93EimjH5AaUNNulu+Y/52ZC4+gLy9b
         sVng==
X-Forwarded-Encrypted: i=1; AL+hErG3S/piDtshm4MLyCpju0j/OdxC+r9bBZrcudQ9bFN9qx0euQgDrI0BWyecvc3AwCg7V/Fr5t9m2ghq7Ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDhst0AX6QIQz5sZ1/vcSDYmuIcnML2tW1dvXA6r2DQ18dgLAx
	2msJZ42CrJQ6Ff52x/c1sJfeivFsxebSMotUWxT0BFtQrxR8MmW8/b4z
X-Gm-Gg: AZFdTZf8G1acm32j2eFG9ylWHceareSKVcnNmbTduuMgbQtDVqHh6t43W4DADYzSfTO
	NvJ2fniQQB2vJJMW06P43OPJc1vhPV873XW7peC2Tqbug1wzYxTM12Ve6g7O1v32UmY4F47EA6s
	SE5qw+Sq5Y8aFDCYmSXVItg/99FKdfQNbUCH/9rZ426HyyPaWRviHJN3+Lqi/bx/KE2yji0UM9O
	y3a/jzPpKmq+HlgR1VrQJbW41orwBJzm85PuDyF/P8EG1+kXytC8CJXRxY9Nn8aQkCeLgYkBALc
	7y9c8KBS+bs+neB6GRoUCMrbCCzB2RGkaZ+Ros/Zj4FjxxTju0lFAOYoG4oj5hrsiyKcexVBEgX
	qo0ZHg34EFegMaIb7hSunBAEr7EY31nGGqY1rZjKthn2A/+xwTrjYMe8wofB+4FeXbx6mun3Ypn
	HyfLfeKHop4Yeh0rkNOWq0DiVrmm8SW+Vinzu5z1e4dQa8KDYjzTl+ZPRY6Pn1mhAQNwi4NTciC
	HFUB0Iurranbil1dJn5ghUXDNMB1XA4F+9Bpx3Kf207YvzHhKn0Rc2S4oM/NQS8n4zN619OAgHv
	4b9yel/IKipY+UOQ3Fpl0kFvaMOsCfMTwRlWUz735Tplwn432FEXc4GveNqn/YF2oNDltzEHl6u
	3EFk/5n57QbW/1Y/fV8D+jm99/lK8KKR6j6GzFA==
X-Received: by 2002:a05:6000:4285:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e5599705f4mr13804080f8f.27.1797324067838;
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm2156824f8f.7.2026.12.15.00.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Message-ID: <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
X-Google-Original-Message-ID: <ayD9ILxU8_16T5GM@Ansuel-XPS.>
Date: Tue, 15 Dec 2026 09:41:04 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for
 AN7581/3
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <willemb.16d57a3650fc6@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <willemb.16d57a3650fc6@google.com>

On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> Christian Marangi wrote:
> > This small series adds calibration support for Airoha AN7581 and
> > AN7583 integrated PHYs.
> > 
> > The calibration logic is quite big so I decided to split
> > the driver from the mediatek one to keep things organized.
> > 
> > Minor change were needed and just additional symbol to use what
> > is common between mediatek and airoha PHYs.
> > 
> > I followed the naming pattern of mtk by calling the new source
> > airoha-ge-soc and related config.
> > 
> > The calibration use lots of static table and software calibration
> > at runtime instead of using efuse to calibrate.
> > 
> > There is one pecularity where some register and calibration needs
> > to be done on port0 first and then with the related port.
> > 
> > This is O.K. as port0 presence is mandatory for the functionality
> > of the integrated switch and it's assumed to be always present
> > on the MDIO bus.
> > 
> > MAINTAINERS is updated to reflect the changed code.
> > 
> > (this was tested from a long time and also verified by Airoha for
> > correct order of calibration)
> > 
> > Changes v7:
> > - Readd missing patch for __mtk_tr_write
> > - Better handle EEE
> > - Better handle master-slave config
> > - Better handle locking on trasformer selection
> > 
> > Changes v6:
> > - Fix deadlock with phy_package
> > - Lock the bus when using the MMD package OPs
> > - Better clear and handle cross PHY register
> > - Fix non negative offset in calib table
> > - Add imply for Airoha SoC DSA driver
> > - Fix wrong documentation description for function
> > 
> > Changes v5:
> > - Add review tag
> > - Add additional helper for phy package
> > - Use __phy_package helper instead of phydev_p0
> > - Better use lock and unlock for phy package
> > - Configure base address for the phy package
> > 
> > Changes v4:
> > - Fix typo in Kconfig
> > - Prevent out-of-bounds for zcal_ctrl
> > - Protect concurrent rext_sw_calib_done
> > - Validate port 0 presence for calibration
> > - Correctly set shared local variable
> > - Use phy_package_init_once for shared tables
> > - Better handle early exit restore
> > - Better handle phy_select_page
> > 
> > Changes v3:
> > - Address comments from sashiko bot
> > - Apply review and suggested changes from Airoha
> > - Rebase on top of net-next
> > 
> > Changes v2:
> > - Split header register patch from cal_cycle part
> > - Fix missing EXPORT_SYMBOL_GPL
> > 
> > Christian Marangi (7):
> >   net: phy: mediatek: export __mtk_tr_write
> >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> >     header
> >   net: phy: add additional helper for PHY package
> >   net: phy: mediatek: split Airoha code to dedicated source
> >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> >   net: phy: mediatek: add calibration logic for AN7581
> >   net: phy: mediatek: add calibration logic for AN7583
> > 
> >  MAINTAINERS                              |    9 +
> >  drivers/net/dsa/Kconfig                  |    1 +
> >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> >  drivers/net/phy/mediatek/Makefile        |    1 +
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> >  drivers/net/phy/mediatek/mtk.h           |   16 +
> >  drivers/net/phy/phy_package.c            |   59 +
> >  drivers/net/phy/phylib.h                 |   78 +
> >  11 files changed, 2686 insertions(+), 531 deletions(-)
> >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > 
> > -- 
> > 2.55.0
> > 
> 
> Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> drivers/net/phy/phy_package.c (missing return value descriptions), which
> failed the kdoc and contest gate checks, and repost as v8.
>

Ok but it's getting quite annoying to post revision... sashiko signal a
single medium problem... fix it and they magically become 14... and on
other series you post patch, they are ok... then after 5 days magically
"cross-review" and you have even more problems and you also have those
review embargoed (for not a specific reason since the embargo is to prevent
user from spamming net mailing list and wait for the 24h wait time, so you
have to wait even more days to check what the bot imagined as an issue...)

This is personally not working out at all.
 
> Also, you have 22 outstanding patches on net-next, above the limit of 15.
> 

I'm greatly confused on this now. Considering the patch gets flagged as
changes requested when sashiko found the minimal error, I'm not sure where
the 22 outstanding patch are. To my count it's really 3 pending (actually 0
due to cross-review) on net and they are some fix to phylink.

Also "above the limit of 15. Did something change and now the 15 patch
limit transitioned to "from each series" to "globally for each email?"

Last time I checked the rule it was 15 patch max for series...
Would really appreciate if you can clarify this to me...

> pw-bot: cr

-- 
	Ansuel
