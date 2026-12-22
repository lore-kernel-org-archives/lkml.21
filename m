Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951135;
	b=bSbQl38MFSGbh6CgioI1Fzvusm2RNHN2NoKlvXJOAUpDeND5HQD5RTIXGO+LNtdr+c+2
	 aXErSPiX7l/OSsXP4G67//Vmy4eIodhtnB2Ck/ZtiV/RF9tfmwTkXwXE8srMdSJj0ljkc
	 1s2h4MzDWoy/vt0sOpwBogFG7gqsYpbxj619UsykV4sYPR+WD1J0c4P/T5Uj2clOvGKrp
	 sSUZmZ//wQYPW/VEWhPc0zAbUEapZoC+AqQE5DoxVYa+kjfPJo+jc1/xxz22FVoQfipwb
	 d0R/rlWQdDarAByozKi3l/LVsfD99+YEZdCaqv+nknUUA/pRqwyUlWtXuOoU0CSz7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951135;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:References:In-Reply-To:X-Flowmailer-Platform:Feedback-ID;
	bh=B7vmriHtFheKW3FtD9/bHmgTItAEcQmlYGhNPgM4O48=;
	b=has+703wt/oVqGXG6W2C9vSSh6y85tdz8qTVw/NONtxqarArdTqgaGpH+quKx9oav9Zd
	 v7YuIYLMsOWTYIsEk6Wv8KS2jWnIA5WVC55gRRA6RH79WmXKs3PtATBHgyo3uTMAw0slH
	 0Z3rIidTDSTcUcKEtzoPHsvkEUMVk79exaeFM4aFQAcCWaofAbIxpGJKw08+S09JUhCRn
	 4PTz/a0XmYjRYF9TkwjPcnYNH8xIVIGUqvl3Vb4TKoUfYLaQTROuo6PDBxG13PqlCR4lk
	 8+Cq6aTRaWRds0lnyXdnuc918HbBGJ3xcRB9S+TmB1tE50aOsDeIKxsAB+XQ6bh3rwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=dQMqrUli;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4130606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4130606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=dQMqrUli
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261222145210a2a8e12e25000207b5
        for <linux-kernel@vger.kernel.org>;
        Tue, 22 Dec 2026 15:52:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=B7vmriHtFheKW3FtD9/bHmgTItAEcQmlYGhNPgM4O48=;
 b=dQMqrUliDra0348HScVwZCChRynH2yoyyHoXTBp+PAyKZfWfVCqDjLOL9cyfFmc+MWXyQK
 wvt4FDB5ldoqi6iWE2GsKkbtOZm0uetHDgVvWaje6Ppm++X5bqO+ODM3llgvupsfymtJM8Kj
 J5NwGQ44LOxptJEpDIrsDdPF2mgCo7Zv4CqIcvvEztkTOCRbPk1LkkLkUEezqElencICRxGn
 pGL8fcrwRelESwUIFxKEreqGiPY3SKzxnBrhScncTuZcO+3OtWsFbuvRtIlkauF30Xa5HIqh
 98lJyoYRQvjURiG3iby2EiFeb4c4FLNInEmpsodn3kMYsIj9tmQ2B1uw==;
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:52:10 +0100
Message-Id: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: "Coia Prant" <coiaprant@gmail.com>
Cc: "Jakub Kicinski" <kuba@kernel.org>, <netdev@vger.kernel.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Heiko
 Stuebner" <heiko@sntech.de>, "Maxime Chevallier"
 <maxime.chevallier@bootlin.com>, "Maxime Coquelin"
 <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Russell King" <linux@armlinux.org.uk>, "David Wu"
 <david.wu@rock-chips.com>, <linux-rockchip@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, "Jiawen Wu" <jiawenwu@trustnetic.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Andreas Ziegler"
 <ziegler.andreas@siemens.com>, "Felix Moessbauer"
 <felix.moessbauer@siemens.com>
References: <20261017054406.1828061-1-coiaprant@gmail.com>
 <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
 <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
In-Reply-To: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer

On Tue Dec 22, 2026 at 3:44 PM CET, Coia Prant wrote:
> Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
>>
>> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
>> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
>> > SGMII), the PCS does not automatically restart auto-negotiation when t=
he
>> > link goes down and comes back up. Without an explicit ANRESTART, the l=
ink
>> > stays down forever.
>> >
>> > Add BMCR_ANRESTART in two places:
>> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
>> >    alongside ANENABLE to initiate a fresh negotiation.
>> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completion =
is
>> >    detected, clear the interrupt and trigger ANRESTART to restart the
>> >    negotiation process. Propagate the return value of the restart so
>> >    errors are not silently ignored.
>> >
>> > The restart cannot go through the .pcs_an_restart op: phylink only
>> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardwar=
e
>> > state from pcs_get_state() is already done elsewhere in this driver
>> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
>> > so the same pattern is used here.
>> >
>> > The latch is cleared before issuing the restart, not after: clearing i=
t
>> > afterwards would discard a freshly latched ANCMPLT from the new
>> > negotiation. If an MDIO access fails at this point, it indicates an
>> > unrecoverable hardware condition until reset.
>> >
>> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() befor=
e
>> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already do=
es.
>> > On the non-inband path the function now returns the result of that wri=
te
>> > instead of the DIG_CTRL1 modify.
>> >
>> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that althou=
gh
>> > the DesignWare databook says AN restart is not needed for MAC side SGM=
II,
>> > some implementations (e.g. Rockchip RK3568) require it to recover the
>> > link after a disconnect.
>> >
>> > This is not a fix for an existing mainline platform: the affected
>> > platform (RK3568 XPCS) is introduced later in the same series.
>> >
>> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
>> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
>> > ---
>>
>> Hi Coia,
>>
>> this patch, now commit e42329945d16 in v7.4, seems to break link
>> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
>> XPCS.
>>
>> My hardware reports the device with:
>>
>>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mod=
e
>>
>> Symptom: with the cable plugged in at boot, the interface never comes
>> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
>> link down. Unplugging and replugging the cable brings the link up.
>> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
>>
>> My understanding of what happens:
>>
>> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
>>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before,
>>    if the PHY's copper link was already up (e.g. from firmware), the
>>    result of the last SGMII AN stayed in that register and the XPCS
>>    reported link up. Now it is cleared, and the PHY apparently doesn't
>>    send a new SGMII config word with link up unless its copper link
>>    changes. So the XPCS reports link down until the cable is replugged.
>>
>> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
>>    link down with ANCMPLT latched. phylink_resolve() calls
>>    pcs_get_state() twice in a row when the link is down, and a link-up
>>    result can land between the read and the clear, so it can be
>>    cleared before it is ever seen.
>>
>> The commit message says the DesignWare databook doesn't require an AN
>> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
>> change applies to every XPCS user, would you be OK with making it
>> opt-in? For example, a flag set by xpcs_rk_create() (like
>> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
>> config_aneg and the ANRESTART calls.
>>
>> #regzbot introduced: e42329945d16
>>
>> Thanks,
>> Florian
>>
>
> Hi Florian,
>
> Agreed =E2=80=94 thanks for the report and the analysis.
>
> What's odd is that Rockchip's original vendor code configures the XPCS
> inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
> Once it's wired through the PCS subsystem, though, link recovery after
> a disconnect seems to need it, so the root cause still needs more
> digging.
>
> In the meantime, gating this behind a quirk flag.
>
> Are you planning to send a patch for this? If not, I can put one
> together and submit it soon to fix the regression.
>

I think you are much deeper into the code than I am. I would highly
appreciate if you would take over. I can happily offer review and=20
testing on my setup.

Thanks for the super fast reply!

Florian
