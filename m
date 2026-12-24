Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102432;
	b=YYTP7sXHHGtw0X7Dw/IRD2ZFOoG4PEas0RO6p/2u5A9ZNlFPUpzt5Un2z8NAvzR4VwgM
	 E1znd9G0bEorhZqwRnvjiwOWWS1fGNo+w3pJJIAv2N0xDCimVsbRNz2b0QNcpi2T8WHax
	 GJBXvflN1ZwKdbk9kc85VLKbctYiqR0BNykN3nLa5YHqQShOdsVJaLZtDLSrnC0mjqbgz
	 J8rbL/PtHjr+K6orMqqiXvp3e/oPLaifbttPUMB8AdtlK4c+jbp5URLU/z4SSk5/GIg0b
	 mCsQJueAKLftvKz6xn789Jt1Y6alZcBGIXnmifW1sTJZOdmZaYWrxWOz8A41qgEpIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=;
	b=TxoCuW5Otei96b+Vvz3lw8HiQCjC8hlL0JEog6nOyhGCopYIGxh/NMbzEzlDIIg0mjYn
	 ydVZFJ2w+rnZdsApeiuqBjEqaiPWqMoGPJSrgfOn1vpYPHyoW2myRJdN9uOhn3FrIj7md
	 3UgI2ZqPlJcIotBeIi9lczU39FoxxiuJN1GFAfiI3NHp2tRDIbIcuQT5uy5xeqqCz+ojK
	 CUk/dHbsOQADT0BbhGMQOWExtF+5JphnVO6XMH/1L0E5bqRswvdvViaBQW8beNeDSRB8z
	 fdaJkXLNVcsdN3Iz3ftypIw5oMF7phYG9iwSudBidxx/GUocXO4GMavsPHWoOx1D1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fE+Ogquz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XItLTcJC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D92606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fE+Ogquz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XItLTcJC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SJGQ518950
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=; b=fE+OgquzxMvGBnC9
	qMfMtmHYJEkmdzPE9OYyaTenmOYHr5QGdU9GK4kegYNeM4395AwwVuSR0jcj0gw6
	XC1QoF0+ZpOqZrVVs0/CuZKuiCgfKCdF0p/3KxVwAehlluqAZxZRJ79SOvgTvjvu
	m5KyWhWSHwu1ojWUuCec2+WTAVDNRb4Kas0O3gziRb2SgrISk2C6tSv2gfUHDlMk
	SdvGsPMQg+lUdK4ZmaalFp8mYLluFYbrc7vSzcBcoPmtIo3yNjjWSMuzzUVJ2hk6
	23NyvmzMRWbdE0rFwaRa1bv7SemYD/6Gm3doCIbazb74nbBQT0nYLuGSzOl5CY3f
	3KVUjw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamt33c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:53:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so3602611a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798102429; x=1798707229; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=;
        b=XItLTcJCYCAngrDbZeC0bYsojgWZTSyTRQIcGCV9jxlwxtcG65NYyaOmSZtMZuw5Qo
         rdN7unqlZZD6eloSU8qhGt3LSpFVM/QYmkoGsQxqe96GqfNBh63WV9TAC0n2cdBXje1D
         Zh2nkERA1c5n/Mw9WBpFv44ko1//NPhVmgRFcHvQWdYiEqJxwBVa9X5bGjWZut3LpYVD
         HnFlMdJsv2y7uSmksvuFac/F3OqCpG1W/I3vH6qJ+gIHnfCTclaeZuOnmpRdyQtPyNpb
         jc/I9d+DJDgaT9nr6pTr4MFmZwKhCV5Pcd0O0n8MZPs04bA1j+17zKGQ+kDcVpUI7gsi
         6JbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102429; x=1798707229;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dFl2zEA9rvb9STUpiFtGQdL/FuGlZMQZSJ+/APtEdg8=;
        b=aZxpPWU/J/ZeYL9u0r0JGLyZhOuwBI4LpndDaRqyzXTJUhIx1YIrVUVT5sME81crXy
         fHJJDVAtj1L1PSu2OI6pNTsaWhEJW8mgEvbtX6sDm8UXYE3RbUbiNdJK8P3k1fZ5ugyK
         npO2t2kHaGNHnYZm8NWvW/V5ZEuQOg56rRpUr7CBJva/1nmQjrsKe14poFc44tjPNVA5
         qQEh3/LxaFa4+mP+tUSZw2X3kcbubmZ16nerdA8HSYPmLF3KjlPCD1whX/bocpHB+x0q
         0Knb6DvISRFy8nrH+Q0sFqAL60lLvnshPhDSg84X6sTSulyeDPUDQZnSJz6Efeai2Ayx
         37Eg==
X-Forwarded-Encrypted: i=1; AL+hErEkX5tNSN3+9aVscsTC3z7vohny49koAHlse1Gh0w/lgovkt3RLAxjdjvf8fVboSEKvOflWa02VQn/YPus=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnPuA6uNCTSIXO5pRX+kOK6XdUQt3w3kjgr6LO2juNA+CSK250
	NZF10O94GRqaXTiwwc1sr7b9uTMN+LQrU27zdo+v2yxoiI4bFS80vsCfK7rqVuwQBvDga6vmLSs
	MSuxjvOyacSeXMGxQZbWW8z5fwmwHf4fu22EpGTyO4H+kmZSHojK74VRa3+wLoOAh5qk=
X-Gm-Gg: AZFdTZdo0WwrN8KMpGY1LqUb/IqR8FAV5b6v6QGaXUN+J8JG0g8jywFnOiHJiLGfWL2
	ezlxomnubJKbP0d7wV5cTyXR3cnbuTNXZ1U8pwq+6727EEFp0f/xkBO7HQX22S3IvP3zy4gdCpr
	GrWGDYoigdAaRmKsuACOwIFSMsYgCEWR6TP0YmDHIZqQPKtfaVPAsAp1AvUsarfPZsob4P6H87f
	f2YDZmW+Ae9OHqo7z3Lp0tYfddMkVKBVBbFaGexVv4g/rGoT5FEtqB8CfVvKUczK3jrL/cLPywd
	JVQxZr4UuGVCUGPLRrVWR1RkTJMchFFUChUlhYvj7Sn6unfYz4MaC07+eVotl1fysy2ozWuHF5e
	61KclzauPtAs0/IqiNoH2BjdCkfxSdrlkfimDDyoEH44eaO5LTac3kKZXG15uE5CpYS9XMxoiIA
	CkTbyUvC7r45xq7N+kdcdqewemCA==
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr6947948a91.51.1798102428965;
        Thu, 24 Dec 2026 00:53:48 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr6947930a91.51.1798102428427;
        Thu, 24 Dec 2026 00:53:48 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm28358777a91.2.2026.12.24.00.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:53:48 -0800 (PST)
Date: Thu, 24 Dec 2026 16:53:41 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX8590V/7QrIhC
 xYyVuwLMfTqgPoZq1WuUc/l4OO0xdqqX2q4S+cIf5W6AEgSvslQJYsxGunNrFExwiZUyYmWV0Z8
 Id9OEsvZFVdw4fGG1LZwhfWdISrdhnk=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cdd9e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=73wBTDEL0XAg__kAccIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: M-UUajK7pjcrN0rVu1LJRe4ja9Js0uNg
X-Proofpoint-ORIG-GUID: M-UUajK7pjcrN0rVu1LJRe4ja9Js0uNg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX4kUmKOiIIFb+
 eJJvN3HdEMlV8D7JM/gjX/p1o4q7/XTBlnd8SOCczpSrO2WRVMlJaUk6rhkn6Eq1zrrO7eOPuz5
 o+ZDzTcdcxn6jBeIKWyvrhaFgaaN2J67hnil9ZmyQaYbBDKtmuS9O2wMr0ETjm9NGvBTT6buVp9
 CKd5BRngYwi1tT4UR+gssdwsZ582vS2FlOR7OKKqezf7qT37xp2MWFkjXvEV6ebvhHrql16gHSN
 zNxOcKHpZ3E9pZvX9MUbDdlSMLwdxIIcKW+HR1ifcBHIlbz9uUOhhPqI2yhAjuMg7xKNSJ2bffP
 OZ79WeSn2BCfASfEWGaopa4DHXU7kMzTP+S0nFsPahYvh+6I/uLFNZtYOVV1YkNeizzGDFb6ted
 lJ29c4sHbxJQNRA0vqoGw/b7SngEfmBkDzVlkVglFdyMosQfn/8xmoNTIdQS+mx07ULsurLvpa7
 6R8Zp1UBmqz0P3mw62Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

On Thu, Dec 24, 2026 at 03:50:55PM +0800, Hongmei Xu wrote:
> On Thu, Dec 24, 2026 at 1:17 PM Shawn Guo
> <shengchao.guo@oss.qualcomm.com> wrote:
> >
> > Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> > AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> > misreports its speeds in the PMA extended abilities registers. It
> > doesn't. The PHY in question was described in DT without
> > "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> > phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> > Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> > 1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.
> >
> > The fixed list also includes modes the PHY doesn't report, such as
> > 1000baseT_Half.
> >
> > Read the abilities with genphy_c45_pma_read_abilities() instead, which
> > also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
> > mmds_present so that this works when the PHY was found via Clause 22,
> > where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
> > phy_probe() disables autonegotiation. Keep TP, which the fixed list
> > provided and the PMA read doesn't set.
> >
> > Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> >  drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
> >  1 file changed, 5 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
> > index 312bae4927a8..a3c57350d0d7 100644
> > --- a/drivers/net/phy/aquantia/aquantia_main.c
> > +++ b/drivers/net/phy/aquantia/aquantia_main.c
> > @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
> >
> >  static int aqr113c_get_features(struct phy_device *phydev)
> >  {
> > -       /* AQR113C does not correctly report 10G in PMA extended abilities.
> > -        * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
> > +       /* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> > +        * haven't been read. Set the MMDs needed to read the abilities.
> >          */
> > -       int ret;
> > +       phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
> >
> > -       ret = aqr111_get_features(phydev);
> > -       if (ret)
> > -               return ret;
> > +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
> >
> > -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> > -                        phydev->supported);
> > -
> > -       genphy_c45_read_eee_abilities(phydev);
> > -       return 0;
> > +       return genphy_c45_pma_read_abilities(phydev);
> >  }
> 
> Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
> now it totally relies on the PMA registers reporting 2.5G/5G/10G
> correctly in case of C22 access for a C45 PHY.

Being found via Clause 22 doesn't change what the PMA registers
contain; it only changes how they're reached. These are the same
registers phylib reads for any AQR113C described as Clause 45, and for
any Clause 45 PHY without a get_features() callback. If they couldn't
be trusted, that wouldn't be specific to Clause 22.

On Nord RRD with the PHY described by "ethernet-phy-id31c3.1c12" only,
i.e. found via Clause 22, the PMA reports the same as with the Clause 45
description, and with this patch ethtool shows:

  Supported link modes:   10baseT/Full
                          100baseT/Full
                          1000baseT/Full
                          10000baseT/Full
                          1000baseKX/Full
                          10000baseKX4/Full
                          10000baseKR/Full
                          2500baseT/Full
                          5000baseT/Full
  Supports auto-negotiation: Yes

with the link up at 1000Mb/s against a 1G partner.

> It does not bring any benefit instead it raises risk if PMA registers
> can't report correctly in some corner cases possibly.

The benefit is that the link modes come from what the PHY reports,
rather than from a list in the driver. The fixed list advertises
1000baseT_Half, which the PHY doesn't report. Reading the PMA in
get_features() is also what Andrew suggested, and what other drivers
do, including aqr105_get_features() in this file.

As for corner cases, there is no evidence of one. The misreport that
the original patch was based on turned out not to exist. The other
fix-ups in this driver each correct a misreport that was observed. If
an AQR113C that misreports turns up, it can be handled the same way,
e.g. by adding the missing modes after the PMA read as for the AQR105,
with the register values to back it.

Shawn
