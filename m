Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797383403;
	b=WK1QKpmQuG/D0UtKhZ3slR3vQMx5PjjxHAcd/NMUC+emLprMN9NaD3+KiVvtfDUI+EH8
	 btCGonLgcLvbt7kdXqLJ5p3J8ZwXs0ipiJ5iNRuAADAsS4CBewvxDVVXoITHcfVxcUZb9
	 7t2G2oZMHg00X9+wy63TZULcU/Geqvl9vyZfrIU6Oz5Jk4XzdosgK96kJKusq/+RjKu0Y
	 emUpmUFoCCPGU0Rbk4WhkfSm8h5OngT2Rh4EvmU99pxTzRzWsLu2HmFIk+msjhdIpDmaI
	 WEI9f/c5g4JkhNXuIcn+SfK15fLcjg0Z8kXZIM/GlipvjNTPndcTgwGlXHF7XGcqOHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
	b=AF/+UfxnxZG1y3zGw7S8nwldSVHVUxat8bmcmtGwrgLApOrKGeGykGmqzZhyJM0k2mtY
	 VPsQRXrF1j8jbd/EDmNIiq9QDJcRIQgglFIQ/azo0yU6fZ9sKiB6m92hsyZSp/ALKEy/r
	 W87WbXeBMppbFOutN0MjA6fWaUd4iyMwvgxF0AcWgPAl+CSPtWA/g50mSZ82psnDDjZWO
	 +mk7NpI67qtkv8RyBbTae9zwZEqVXmqKRUh9b4ibbfHTrhkP2trTgtdYGi8MJjYzJiBQS
	 v0U8FX+cb0rceiEupMHzrWFo90QM6o44EaxhYXuGcSsG0e9Jn/GaQ50hXiDBJ4d1/jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xasMcF4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90353606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90353606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xasMcF4P
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923e570583cso10528606d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797383396; cv=none;
        d=google.com; s=arc-20260327;
        b=M7CQnQIUpD9yTXDa0LnTC+UW7APbDiyleFUzXqNM8aNx4O5eBSOOWn6jKxnCxQ1Qdc
         XD6rz3IuogWUeYmVOseDwmxaWSjqkpO7LzetEoTery3gKIYTsnT1faqMgPbxS4q3sLxi
         QjzuwAypMh3yIE6/R0DIfAkNQDOcCTBVpR574HjtnG3grCRd3iDlkHM/8yh4kcQZLS2Q
         NJSwFfG4J6IVnkWKjjBbENvIBmLXjt7Bc1GroscOKjGE0wub7w6jcArzV//G4zTjDyeW
         CuT85yR9kT3pFeLGow+mKeDXqt4yRKbUINPVgCdreQSWKVFpjhVdT5Y33uJrvWCFLMzi
         9C+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        fh=qVet6cC2g2N//J3qzE60IbfMPtlL9tvxJUf6IcVYZQI=;
        b=FVhh78sM04ER00dpikcyE1E7vgpkMHzooVBbRaUFHWDYyXUkcwE5I7ieI+5uBXovxr
         p7V2hFGiWYhQn6CSiq3jU75rOcM3glLN32RM+wf+A2wpU4A3DPRlj/ZFiqNIOdLivNK1
         PEhu0KzgdA5/mQQzq0//wGcghujtCCuj2caUGxmYOUK5OFbIc4riRqVy9XmBGgmhm9TG
         WeUDLufHz6bCU1V53UNmaU2iR/ZQu+Gn2Ew56XXbJtPqk9uowe3yTl/rr8o06CuY3r3J
         bcWTrfC/XkFwxTc6TTWpKi/2fakkQaA9cKhauFgXQ70fgRCOlBIRdH66Aa4llXJnPjSi
         T7vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383396; x=1797988196; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        b=xasMcF4PzkdTO3Bu9T0a2sZuNcp3tctiCKDiXiaPkptpmMTm93IaZU9qfsWDSaD3E/
         txZxNwXCOOWUeYIFtD0vh3Li5V1fmA0hKlZXIRhGksAaa2SxO1u1++ZV5HoQimP/iGea
         SxPc+3B8JZq3rqIOjGb74qCyxEl//ZyXKjT+K/tyadolxGRVW+cRhh63+/CkpLifyNnq
         2Jbm/VH4VRgowGVllIUoPbWen9gyBHnnHXBiAOWZ8yZGA9EBSySQq6Fe/Dmv/10Q+GlE
         s9iaE+XAYmSeVRiVzDgCZTPSTLpM5536v/OE81ZLWEc5twjFt/vEWDOxxb8lwKIhkQah
         Lwfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383396; x=1797988196;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        b=GopkI03t457U/sJC+KEF977NZsGZW6IuXte/aSapUI/7mc8nrOLL991dUAm9mazHdB
         gowk0wcl6pBSGg1d9idnXSPloV3DN9WYutG7vvdnagLiLpw2ItdZrRMDe4V3ENg938b2
         9hMvIkva6tIU5nXNUH0slprV5gIuDNQyfwvlu7j/wc7Vrq9+1Ca8TnAOGAiWOH02vqSa
         aLv+2kPN4y2lpVHdTNKjtsbwjc8/moyRnOu4C6v38aguGbtwEVvcqtLC4okst5vpUV7a
         JPc2Wdwf6TRXMwy40VH1zyH3OM+puR64v3loez1gzTwQX8GdOIqxBGFcVGwMsSvyNqj6
         UFuQ==
X-Forwarded-Encrypted: i=1; AL+hErGkC7jtaQSatqBQ6w3qYQZ/4ew8RrTqGCoO/gumO33asHIcscjmnlHWRss3wzWtFWvOzdePcPeuBSgbO64=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL1UsGmmuVlYOf74cyn2IZM417LeTJx1MIZ29OqdiAJi4SSrbq
	BNuGXiUpxTTBB78kmz8Bmaf58UanykqBNhvo+IC21ZHMC1WeoSp6fDmEcdAb8xQIM5oFi1ky55G
	2q4/BMqv8LDkEhblWpV+a9BkMjpp88K8=
X-Gm-Gg: AZFdTZeiQ6CFRZV+2Gbx4bLsQkJ6gqsh8jgthOc1xvL2sO2Rp/6sEF6RGC/Q+FFrZTm
	AL9NvrlssDE3Cn8tDX+oJsp6amNOUEoVSDujY7WyIamo8+KaXEtCYtdqtxB+TfW3bVGr9ifJZgP
	MS81LUsK33xq6fF0HUOZgz6EkvuqCh4doyeNhEBGR4SvanffL3B1jhd/shCXnp91gd1s5WjYhby
	O1vicjGPBmEMzB/C1GOkDEcxQgp6Sjf0p9QqmEOV152/8/PwNRwCKo8g2IlGu4kON6MQ1+es8yz
	gS5aRztRIEypKr8wNHc+CQOhAP3m2G+GQpJJY8chn2EPxq8AMXJnQw5LnicXR0BlGMjAVAFa11B
	/J/+9XGhe95cyZMhncqXVEEbmniGQJrLdEGmb5igC5NYo9qnl8m7Cjc80DmMFWIeqpPvR3Gh8eK
	4m6skqsHGfjM0f
X-Received: by 2002:a05:6214:4508:b0:923:dc33:3ed8 with SMTP id
 6a1803df08f44-92435852f01mr18567716d6.14.1797383396197; Tue, 15 Dec 2026
 17:09:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com> <willemb.35888e0882403@google.com>
In-Reply-To: <willemb.35888e0882403@google.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 02:09:44 +0100
X-Gm-Features: Aa3M54octp1X_ytXrmdu7E5P5OrhO4DMk3CBV-Nlv5qdis0AXn7dTlUnpOm95hE
Message-ID: <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Il giorno mer 16 dic 2026 alle ore 01:36 Willem de Bruijn
<willemb@google.com> ha scritto:
>
> Christian Marangi wrote:
> > On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > > Christian Marangi wrote:
> > > > This small series adds calibration support for Airoha AN7581 and
> > > > AN7583 integrated PHYs.
> > > >
> > > > The calibration logic is quite big so I decided to split
> > > > the driver from the mediatek one to keep things organized.
> > > >
> > > > Minor change were needed and just additional symbol to use what
> > > > is common between mediatek and airoha PHYs.
> > > >
> > > > I followed the naming pattern of mtk by calling the new source
> > > > airoha-ge-soc and related config.
> > > >
> > > > The calibration use lots of static table and software calibration
> > > > at runtime instead of using efuse to calibrate.
> > > >
> > > > There is one pecularity where some register and calibration needs
> > > > to be done on port0 first and then with the related port.
> > > >
> > > > This is O.K. as port0 presence is mandatory for the functionality
> > > > of the integrated switch and it's assumed to be always present
> > > > on the MDIO bus.
> > > >
> > > > MAINTAINERS is updated to reflect the changed code.
> > > >
> > > > (this was tested from a long time and also verified by Airoha for
> > > > correct order of calibration)
> > > >
> > > > Changes v7:
> > > > - Readd missing patch for __mtk_tr_write
> > > > - Better handle EEE
> > > > - Better handle master-slave config
> > > > - Better handle locking on trasformer selection
> > > >
> > > > Changes v6:
> > > > - Fix deadlock with phy_package
> > > > - Lock the bus when using the MMD package OPs
> > > > - Better clear and handle cross PHY register
> > > > - Fix non negative offset in calib table
> > > > - Add imply for Airoha SoC DSA driver
> > > > - Fix wrong documentation description for function
> > > >
> > > > Changes v5:
> > > > - Add review tag
> > > > - Add additional helper for phy package
> > > > - Use __phy_package helper instead of phydev_p0
> > > > - Better use lock and unlock for phy package
> > > > - Configure base address for the phy package
> > > >
> > > > Changes v4:
> > > > - Fix typo in Kconfig
> > > > - Prevent out-of-bounds for zcal_ctrl
> > > > - Protect concurrent rext_sw_calib_done
> > > > - Validate port 0 presence for calibration
> > > > - Correctly set shared local variable
> > > > - Use phy_package_init_once for shared tables
> > > > - Better handle early exit restore
> > > > - Better handle phy_select_page
> > > >
> > > > Changes v3:
> > > > - Address comments from sashiko bot
> > > > - Apply review and suggested changes from Airoha
> > > > - Rebase on top of net-next
> > > >
> > > > Changes v2:
> > > > - Split header register patch from cal_cycle part
> > > > - Fix missing EXPORT_SYMBOL_GPL
> > > >
> > > > Christian Marangi (7):
> > > >   net: phy: mediatek: export __mtk_tr_write
> > > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > > >     header
> > > >   net: phy: add additional helper for PHY package
> > > >   net: phy: mediatek: split Airoha code to dedicated source
> > > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > > >   net: phy: mediatek: add calibration logic for AN7581
> > > >   net: phy: mediatek: add calibration logic for AN7583
> > > >
> > > >  MAINTAINERS                              |    9 +
> > > >  drivers/net/dsa/Kconfig                  |    1 +
> > > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > > >  drivers/net/phy/phy_package.c            |   59 +
> > > >  drivers/net/phy/phylib.h                 |   78 +
> > > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > >
> > > > --
> > > > 2.55.0
> > > >
> > >
> > > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > > failed the kdoc and contest gate checks, and repost as v8.
> > >
> >
> > Ok but it's getting quite annoying to post revision... sashiko signal a
> > single medium problem... fix it and they magically become 14... and on
> > other series you post patch, they are ok... then after 5 days magically
> > "cross-review" and you have even more problems and you also have those
> > review embargoed (for not a specific reason since the embargo is to prevent
> > user from spamming net mailing list and wait for the 24h wait time, so you
> > have to wait even more days to check what the bot imagined as an issue...)
> >
> > This is personally not working out at all.
>
> Sashiko is a bit non-deterministic in this way.
>
> The cross review is the important one and cross review generally weeds
> out false positives.
>
> It's not perfect and sorry if you're hitting a particularly bad cycle.
> Haven't checked that. When that happens speak up. In the end a human
> reviews and can overrule Sashiko.
>

Yes it's a bit confusing since i normally checked with sahiko but netdev use
the different link https://netdev-ai.bots.linux.dev/sashiko/#/

One pattern that I see is that "the speak up" part most of the time
doesn't work.
And I totally understand that with the influx of patch, it's almost
impossible to
catch up and the bar is at least that the patch have the green icon on the
review bot.

You can also understand that, because of this, developer are taking the habit
of fixing stuff reported by bot to reach the green flag even if the issue won't
ever happen. And this loop increase patch, reviewers have to catch up and
things keeps growing...

Honestly speaking given the situation, the embargo thing is causing more
problems than what it was intended to fix.

If I got the idea of the 24h embargo initially, it was to prevent user
from spamming
patches if they weren't aware of the 24h wait on netdev.

This was correct at the start of sashiko (but even there it didn't
make much sense)
but now with the cross review, the embargo gets enforced even with patch that
were sent 3-4-5 days before. Just because it takes time for the
cross-review to run.

My take is that similar to other subsystem, I would just lift the embargo and
selectively ""instruct"" anyone that spam patches...

The bot already have some check with patch with fixes tag that doesn't correctly
describe the problem. Can't we use these automated message with user that
spam email.

Removing the embargo would at least reduce the development time in the 24h
time frame.

The developer will still fix the patch as soon as the embargo end and
most of the time
the patch will be sent with a new revision in a matter of hours.

Or at least remove any embargo for cross-review.

> > > Also, you have 22 outstanding patches on net-next, above the limit of 15.
> > >
> >
> > I'm greatly confused on this now. Considering the patch gets flagged as
> > changes requested when sashiko found the minimal error, I'm not sure where
> > the 22 outstanding patch are. To my count it's really 3 pending (actually 0
> > due to cross-review) on net and they are some fix to phylink.
> >
> > Also "above the limit of 15. Did something change and now the 15 patch
> > limit transitioned to "from each series" to "globally for each email?"
> >
> > Last time I checked the rule it was 15 patch max for series...
> > Would really appreciate if you can clarify this to me...
>
> 15 patch per series and 15 patches per tree.
>
> https://docs.kernel.org/process/maintainer-netdev.html#limit-patches-outstanding-on-mailing-list
>
> Against net-next you also have the 15 patch series
> "net: pcs: Introduce support for fwnode PCS"
>
> https://patchwork.kernel.org/project/netdevbpf/list/?submitter=172773
>

This was introduced this year and I wasn't aware... Sorry for any mess.
But my comment on this is that it sounds problematic to me for single
developer. In case where a major feature is added, and no review are
done due to the complexity of it, it would effectively stall any other minor
development of it. Seems very limiting, not talking about the fact that
it really limit community developer... A company can totally bypass this
rule by just pushing the patch from a different employee.

My personal take but last year changes to netdev development system
really seems like they are favoring company more and more and completely
destroying community submission. Eventually developer gives up and
only company gets stuff merged as they are paid and they have unlimited
money to leverage AI to autofix stuff. Very very sad situation...
