Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951822;
	b=orIV1+03FSYVAPBskQjp63enYNW96B4VuSITXmkT3Ky703szuCAIElURbBT6vKKwrqjw
	 89w/75+g8wSETIDMd8flEmE7L4uDV6o6swfyco/GY9/3eXIDeSB4PzITAG7Snb3HgkCvy
	 ZLg9jHiJYgk3JzO7WhiTMNuA/sskVfVwfy2h03sULhYoj5IpEpiCbIlyxyczlbXUqXdqp
	 YD5UQff7Y+3bWoNU+hjCwNlLtpS2o/sJkL31PFz/tFXbeMuyCTmbXuhTVprBcvWW3+qHh
	 DVZnidv3jX9wJWln2QZrEDuaornAVj9trJgXP3cbqq9cXwby8YTE8L93POe1MGaC5WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
	b=dcusYFdJPYkYg1+0rkpvYPsASvVEd5AIKCWmNqc7Z9UABbCF5tU0tOpD0QJyHcQjf2bq
	 FnMMaAVh3QKgK2SuGtvIeaOloIkF5gXqE07eXiw5V3Vuj/5Th0zNyBJ1mbgzDXPBokZIK
	 BATdiIJ2oYQhl1GrMtwG4CgLivgCvz04mN/qGqTMFjhuFuSXLy8M/kJmeSxD1KFxbukLf
	 WOkatHK/FXI6c7nieb2Ica/FBHPB8BvYtnRZWfLfGCa0xoq4h/6XXHb77W0R+io4Ni5an
	 abwol9uAc2t+OX0KWeKVtAFJqWesykw65pwm7nRcymiZk+XD0/dLkWeeSRaavl9HNiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hly5NPbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
Received: from mail-ej2-f5.google.com (mail-ej2-f5.google.com [74.125.228.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FB0606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FB0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hly5NPbh
Received: by mail-ej2-f5.google.com with SMTP id a640c23a62f3a-c5582d80c51so48932166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951821; cv=none;
        d=google.com; s=arc-20260327;
        b=Gt3XRgxh1dPvOrW3dGIgK3QzYtQ0Wt5mlhAiRuDYSIX8WaP+4So6GXPNU1+mGu5V3e
         QUB2dKu6Cl5XIQb5VWCn8K99k1OrusmxY0QAMrLCCnTKHpihN16XgFifBDVhh3h5hpkD
         cxrS+X/Guw6+uZe8yKxQUM4++wr4wsMqssS1XX5HRKD9X8/j8puwIRjmRF2DIcAQQ9me
         ZjXR+h0fnAR+7jl8XYhzmwh0jO7XKIzcSsFPqkyrNwMqOdO4oRO1xE1esKLeUq7PH33F
         57f5NeyNwL42aFcMmgc63ts1Zc0jgga3MUBzn48kId27FmknnQXHma0uWYdnEFz/GsC3
         6mXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        fh=cSarGslowjtwkPz3rsuDgkD73vt9yOYVhYwNPTaRFjY=;
        b=sq4C/iPdPir0Sprj6XRcbAgdsIvveCJh96BGK3fvW8qbYm9xoH48dXAWuffUyOHeo/
         E6TxFMVXUll0hneM6srIUEbWKb7gE6u8IswgujI3bNt7q9f7xWtx6liCny7cvcUwgs6l
         0xoJ9fPXX4HkNERhzHsv6K8fsG1Qfmo777OpM9PP+fuYCpPL/bfW17Oq3+Grj6oHz3+0
         51waRBpW2DE+SMuOT7LSUGnZNs/dPSg5pKGRXy1+5KG3c81NYIIErOci6BMwTlIBuBsz
         K0S7YBixlA2k17tVyG6rqLceMnhFvYJJMoqBJMEXxpy5FoP3HbWKywkTkcdM0bTiJn32
         IKUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951821; x=1798556621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=hly5NPbhhXkv10G2NNqozQqrS5gTvPDR8bacwLgR4NiymZyIfL40Hur6aYnmE3fVrj
         8Jq//ZSdh+/9iaAlis0HDbYPb/uFJK+7lKhGxsljGuRNGn4V5VoHQBUt/p/PufnhPe1F
         AAsJI83bzsE53N1L3c9NXEK9Dp1hIEY/wR/R+1+4Cs6EewN03k0uDnxjzXgF+HC9GVFb
         6TeeeUibxj0MMH7czdHo+s+34oL080TiKAVEj8TtC6cdaHZIkqFvd52fFovkDJXeq309
         jizcYvRFUMjYKsmfdf+pGwybYes9iDmDyklxbxkio7j2R/AR/IAZbzVPVWEAl3woOYPe
         ZepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951821; x=1798556621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=dErHtrSP7Bd+TykNoYLD953w9BG31LPYeVATxWeYu4lafDqYGOIvSSTS3B1Xj1wFkY
         SYx7Kn++PNRPEoTIiyimUhqZRnR/5FfPLNboDQqxvxkWvK79DRXiCCkL4amH2BIIxNlw
         RSwS41Njsgclaf9lOUppiz4SDRrnT/aK9gJkUz49lWRs7+8zNXgXsTnd7gisebT534t3
         poeKIMuR2ZfAN/IjyEe5omnwEcw9R/bV/RwCdVjIIE2xYB30zrTN2SPW6897uh77hynL
         c8MeSaBliequJdBiK08nNE/WOoSXs8DS68up4cWF5XDwj3ZDFwJnPFEsEtW+vUdG1KT1
         DCLQ==
X-Forwarded-Encrypted: i=1; AL+hErFYGghvvA1qzrkx444W9fB+mvXeEhqdAxJzig7SRy2/7dFoT2oAZ2h4TXSsdo16MnGUb0mzzh4q4dIbRuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPIK5pXfpxpqBn8G5S/NBkIBpWgwI/gwHzhIY5nKvhsapVWs/i
	ecGHK6kzdVpbgBAPPlAJngIVg4tUM72BJ+UsSkTvTK1EunOyLTomjf3nIjQorZC0nuFEDHyqFnk
	xmCQ8BEIT+PQ3sFvCnYjRJGIvsnSzqpA=
X-Gm-Gg: AZFdTZfa9Cn/zYVuz4B0NFWt8hayziJffAp8A/I6To+hT72GOaFkKPr6L0xtyo7+wGW
	IbXXcvhQ+mIcMGbDS/EGtSsSulS/Ea9K0HONLmDF5xfdB9iCeqO2xdaK7IgrjsjeQdYfmsEvDg6
	KX9DjV3T+WckrMt/Was2naVBiOZrJLzHibBcIfftAhBaXnUszUop71Dej7NS49Kep6FFS8z58xU
	7lJF8jKC7hvGwWVrYAEypewtaNFeTBVJRmOFiDfkak7qKFxU7xG5ReqXpjK/ox5Wu/Cec7GI8Zc
	q7bwRra4hJO+XP4d/FHhx8+fuxgpeNVWAT8XFpF+bpH3nXg6jTf+Nzs4b/4jaQ+UizcT9uiLwBw
	sJOMAuBMLJKnRbTax5I4HuesuSDriUq2vZMyJjVPJuBy6VBv55hnqDgHY8jIj8q+4eTex2eIh6Q
	7FdK6FViD3AVYj6+BrW80VvcVZy8mxnX/5
X-Received: by 2002:a17:907:3f83:b0:c52:5592:14c1 with SMTP id
 a640c23a62f3a-c59ea94be52mr165467266b.46.1797951820379; Tue, 22 Dec 2026
 07:03:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com> <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
 <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
In-Reply-To: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 23:03:29 +0800
X-Gm-Features: Aa3M54oVocGVQC0cDBTpyKIlEYfC6-A4rAXfVPgm4_GpeZWklu0_WAaqNci1lbg
Message-ID: <CALj3r0iXG=v8m=tg8pHKsEuJ9DrfhEcPBbh6RCM=oA7iChFZOA@mail.gmail.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	David Wu <david.wu@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Andreas Ziegler <ziegler.andreas@siemens.com>, 
	Felix Moessbauer <felix.moessbauer@siemens.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:52=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue Dec 22, 2026 at 3:44 PM CET, Coia Prant wrote:
> > Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=
=E6=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
> >>
> >> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> >> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> >> > SGMII), the PCS does not automatically restart auto-negotiation when=
 the
> >> > link goes down and comes back up. Without an explicit ANRESTART, the=
 link
> >> > stays down forever.
> >> >
> >> > Add BMCR_ANRESTART in two places:
> >> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >> >    alongside ANENABLE to initiate a fresh negotiation.
> >> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completio=
n is
> >> >    detected, clear the interrupt and trigger ANRESTART to restart th=
e
> >> >    negotiation process. Propagate the return value of the restart so
> >> >    errors are not silently ignored.
> >> >
> >> > The restart cannot go through the .pcs_an_restart op: phylink only
> >> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardw=
are
> >> > state from pcs_get_state() is already done elsewhere in this driver
> >> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> >> > so the same pattern is used here.
> >> >
> >> > The latch is cleared before issuing the restart, not after: clearing=
 it
> >> > afterwards would discard a freshly latched ANCMPLT from the new
> >> > negotiation. If an MDIO access fails at this point, it indicates an
> >> > unrecoverable hardware condition until reset.
> >> >
> >> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() bef=
ore
> >> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already =
does.
> >> > On the non-inband path the function now returns the result of that w=
rite
> >> > instead of the DIG_CTRL1 modify.
> >> >
> >> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that alth=
ough
> >> > the DesignWare databook says AN restart is not needed for MAC side S=
GMII,
> >> > some implementations (e.g. Rockchip RK3568) require it to recover th=
e
> >> > link after a disconnect.
> >> >
> >> > This is not a fix for an existing mainline platform: the affected
> >> > platform (RK3568 XPCS) is introduced later in the same series.
> >> >
> >> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> >> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> >> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> >> > ---
> >>
> >> Hi Coia,
> >>
> >> this patch, now commit e42329945d16 in v7.4, seems to break link
> >> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> >> XPCS.
> >>
> >> My hardware reports the device with:
> >>
> >>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link m=
ode
> >>
> >> Symptom: with the cable plugged in at boot, the interface never comes
> >> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> >> link down. Unplugging and replugging the cable brings the link up.
> >> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
> >>
> >> My understanding of what happens:
> >>
> >> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
> >>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before=
,
> >>    if the PHY's copper link was already up (e.g. from firmware), the
> >>    result of the last SGMII AN stayed in that register and the XPCS
> >>    reported link up. Now it is cleared, and the PHY apparently doesn't
> >>    send a new SGMII config word with link up unless its copper link
> >>    changes. So the XPCS reports link down until the cable is replugged=
.
> >>
> >> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
> >>    link down with ANCMPLT latched. phylink_resolve() calls
> >>    pcs_get_state() twice in a row when the link is down, and a link-up
> >>    result can land between the read and the clear, so it can be
> >>    cleared before it is ever seen.
> >>
> >> The commit message says the DesignWare databook doesn't require an AN
> >> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> >> change applies to every XPCS user, would you be OK with making it
> >> opt-in? For example, a flag set by xpcs_rk_create() (like
> >> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> >> config_aneg and the ANRESTART calls.
> >>
> >> #regzbot introduced: e42329945d16
> >>
> >> Thanks,
> >> Florian
> >>
> >
> > Hi Florian,
> >
> > Agreed =E2=80=94 thanks for the report and the analysis.
> >
> > What's odd is that Rockchip's original vendor code configures the XPCS
> > inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
> > Once it's wired through the PCS subsystem, though, link recovery after
> > a disconnect seems to need it, so the root cause still needs more
> > digging.
> >
> > In the meantime, gating this behind a quirk flag.
> >
> > Are you planning to send a patch for this? If not, I can put one
> > together and submit it soon to fix the regression.
> >
>
> I think you are much deeper into the code than I am. I would highly
> appreciate if you would take over. I can happily offer review and
> testing on my setup.
>
> Thanks for the super fast reply!
>
> Florian

No problem =E2=80=94 you're being too modest!

I'll first look into whether this can be resolved at the root level in
`linux-next`. If there's no progress within a few days, I'll submit a
workaround with quirk flag.

Thanks for offering to review and test,
Coia
