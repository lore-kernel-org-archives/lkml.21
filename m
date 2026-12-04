Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374764;
	b=JMcOJG4+l8wnkEnTVY3BxOt4WrIcqkQNbbj2r60UukCv0FibG8KiMTO1INxicWpNvII4
	 4XmMw/6V7K4l0yTd28Lu92X4+tvnyV+f79G6ouuvodA5CEoKTYn481M4r8D9aOgw+vdhm
	 HzDhDs1mp7NPiZPkQD4NuRtQY158LtEpE74jkUOrKoC1ZONEyApaVCo+Wk7Dd5in3fxK6
	 zwO+kL/CCGVnx/UB5e6YrUUzB6uYAl3vYmjP9stMga/GVK8BwPDweMA5IjC1IEP9Snh45
	 K5ff/LF1khdzJIsnz92fXQZN/U1m/epQOuIEharMBFLVLS7QqwKRagv2mef+lBSYm0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
	b=YK6iopJkX7ZlASr4GmKHFymviIhAKyALNsMiLrsdG1OM/flvDmAwruffTWfV7Yy6kYBz
	 FbHImRzNLDkSlAHt/3b58vLq9VPrWBMgdBgOeikj1Vqo7Mtx73jbsNwgkry1bd49KRg0o
	 JG1CuA11ZFO7/kRGhUoL6PHs2MIqrY9NCXK5PYtrfS3In1vDVYRWc/x/yQ8MZY+crjnwK
	 bn/3xcAV/ZsoXzFm3flF4N6PuFjokfZSQcUrfi8yM7RmUhl3nq8YsirjXQEK3hU/ZRvpH
	 NBqxTZgyEbQJGhc8UZjtH5lTqvNGsJGBVSVoEsrMmwhwHBJFNaDCs3JqOxC1vTILYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7lOJbO7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9UZoE8e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7lOJbO7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9UZoE8e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HqBt1688304
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qOcdz5nSsDWW/TgcEE5jRohi
	6qeuE0x7zuYp6dDizQU=; b=f7lOJbO7bkxMviB+aPO6FLzVojPitLvrOOAlzz59
	9zaXVf6e54aL48pxzKtVyxhvPOfqgxpdQiv+lmFbG3VD7W4IVZ3ZIaZqRy+mPwUy
	LIxazsghUMlaS5MjEowzzurqV8FJlcN+fP6UVKw/wkyHRksT48FMHozx5lCBzOgg
	Dib0DVOwxDUgEi2y+LRzCICe2wQihafnwlvlxxnIHWH110VHKIiPl/R02ZaXqVC9
	BZ7sk90BtaYdPB550QU06zlE6EJVqirgT/AeoRQshDSHr4R2hmZN/AsnkMV7Tl3E
	node4Je54fR3uA1lfWhDWqV2abkioFmpR55kUecCu2RwVQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xrmwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:59:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so12201251cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374761; x=1796979561; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
        b=O9UZoE8eR6aoqnOk6aJLPfJYfxYwzLXWJN9fowsRnqJeaFZJg0JRoZJYFUGBpc4rVg
         H3i2BHmkufGkXOnebAiUKwV1KJeoQUxDjVt/1pvX04t9UCrDgPy6ZiOVmxvXLZRG+JdR
         zysd8UQTD2Dn1YDrGS2y65pkGmvLi7Rec29Jkff+zpVS2zrApsKYQfWTGBGcfjHRtfHg
         vYLlBzi9LSWzPxcRj1rmeHO2QtSXYdk6JO+nB4G2pOQbieZ0WvvVxMQz9sbLs5bQ6BUq
         vvAacaS+psUd48GtHCq7ggH4go147YBhIOMjQyrnzRAimvqTLAx5lihSmNwk3Imtb4o8
         MO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374761; x=1796979561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
        b=WaOBvotdC38Jj0N0Z0sEh5iuXxGaC14ND52sNAVidEARTYkkDYh3q4EOvVs1YfTTSs
         z4f3EQzJ8/X+19YpjaSYxoDQjHH/BbSTA9C/uWctxhjoOBKLIcnK+tLwDpylriWhO8lj
         UZJfbxxfLUG7Ab+I8vaEeB9og+/jF/zA7vsJDAKq/0pPW6i1Ka9oGpiY8qySF49QhhL0
         wVS7JBnn6BzHRY5Ok6tMhZVMQ8UDPlYQQMW3t/cVeaoZBCH83Id6cs5+fZXlFCdwxjIS
         lXteouwKCZVp2jNd8S2NxrxBqvcnZgUaxFV8ChIHgvjig1DMeTBOtCL1viLBnxhlTAL1
         BNtA==
X-Forwarded-Encrypted: i=1; AL+hErHQsbOL9Yg5SfCmJD0ULYSwLBg6s7KiYD/hJVIfw5gy6IQBDrJN2gK0rWNp2keE7/0R9XFPVWKg4+hBxF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KV4pFVNUBA9uHVoiVygW7AWBivRFwm8rovIPJqh8GkyUoaU3H
	d62SoyTsfkninzfNbVnWp1m8UObtsbYQQtCNoiyJtwEuMdftF6XcfG7yMPEBNySqnCRj8Spw1Wb
	tMovlNGf1ofKum6mVZfOlicY8AsZ7TMeSok+PGAbk3Ojlryv9VK5+32nyk4GnTcJhUtc=
X-Gm-Gg: AZFdTZekHyuCijUUwhy46Olqb3TsuOsirGuM9cUj8YNmtqZ6x2oLMiAIbb9Lw84maWJ
	ytq2t15deDd5IzWwOpPQrksNaDs9BXjUGw+S4QQDptnOVQtoxP2xkcrx4VfDoJ5qDfxzy3rPTv3
	u0QbBem052kxEA9ZK4PeK5ri/MKdWyfvDQASnVuuWjiWbdKOLDhQsaT9ipJzdezq/pfa6CYSrh8
	1VRG2tA5E1JxTcgFcOTSCW8jxSWztPFMoynsaXDy2UmQqg1zgLOoQmvPwTYwL/B58lVO9Sb7W8X
	iSG8syP68GC00Ybx6lboTN7Ro7xysnwcz6ZDHXD2TbX4AkQdWve7R6gvnzlYwSB7kOHIQ5LhOpJ
	5ntIo39OqRfJQCTEASXICuiO8w3T1DVZ2tsKQ6YoJ6FKAyyHozM1yUALquQYVkQ==
X-Received: by 2002:a05:620a:4413:b0:93f:1936:b20a with SMTP id af79cd13be357-94a82e15f0cmr193843785a.76.1796374761190;
        Fri, 04 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a05:620a:4413:b0:93f:1936:b20a with SMTP id af79cd13be357-94a82e15f0cmr193840885a.76.1796374760566;
        Fri, 04 Dec 2026 00:59:20 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm43059995e9.8.2026.12.04.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:59:19 -0800 (PST)
Date: Fri, 4 Dec 2026 09:59:18 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
        davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Nicolai Buchwitz <nb@tipi-net.de>, thomas.petazzoni@bootlin.com,
        Alexis =?iso-8859-1?Q?Lothor=E9?= <alexis.lothore@bootlin.com>,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
Message-ID: <axKA5ry_y6xtxw7F@lore-desk>
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6VChsmVOFxTgW2WY"
Content-Disposition: inline
In-Reply-To: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b1280e9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=P-IC7800AAAA:8
 a=EUspDBNiAAAA:8 a=7nEZQZkm6ugbmrWLwcwA:9 a=CjuIK1q_8ugA:10
 a=LvgjJtUaS5z5E0CIcmMA:9 a=a_PwQJl-kcHnX1M80qC6:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: ITPa12n3XVmAeIsFk6Mdc2sxyr2b3jm5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX5wGSNQMXF3UI
 lzkJDwvhe7RvYA7XN4/UndJJ+hjOzZDtYT/qy6IxNK+T9qasvvQnQPsz3u1FEWa7X2rSG4WAuIs
 gpIHXoG7+OMPQ3oXwdTMiRNpDG9WFWRHvoAFZfcH3e6FVmLZQMz8bD91rsxBrgOFKGUl7o+XVW4
 ERVjs3DKqSigPAAD6OsGHrMakh1CQDQW+GSKeMifvo/46BukIRYT9+OJh3ksChPsllkMEoAhm/7
 hA6NuDEqOadgpbpMokcKt4daEwTaHWuAKN1lv0I4qZdtpzydRoVqdvlLrqmqQNYhqLV4LfSy5qf
 eBXCtks97is2UQb6V8CNZh9RO8Lg89aHd5EzMrf3RznP2W5Q2Isbiib4iAxQhKhgElOWlu4UBQD
 2c/IJ1OYooQ4sViyIAAUBirxhe0l8UuVW5MfQSEY4ZOzhZ4namU6/TVPCcPt1w8bl+6WdXZ8CoS
 qZuk0KiMxhMatnHmx2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX52510nsQB1MR
 ed8Uu/nfnnQfwOkP8u3fEvLpQUQR25Z0TG9fMCfQJtq4giBnTr3bGdeLpfJ1N77Qdnmex4eJgmu
 /H0Q2+kCAZUiJLEPO2B+rrCxiqe0K4s=
X-Proofpoint-GUID: ITPa12n3XVmAeIsFk6Mdc2sxyr2b3jm5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040035

--6VChsmVOFxTgW2WY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> On dwmac sun8i, the TX pause behaviour is controlled via 2 registers:
>=20
>  - TX_FLOW_CTL_EN, to enable/disable TX pause and set a few extra pause
>    params,
>=20
>  - EMAC_RX_CTL1, that configures the fifo thresholds to start/stop
>    sending pause frames
>=20
> EMAC_RX_CTL1 also configures the DMA engine, to enable/disable it as
> well as start/stop it. There's a chance for a race if we trigger an
> action that starts the DMA engine at the same time as we configure
> pause.
>=20
> Let's move the threshold setup in the DMA configuration path, making it
> the only piece of code that touches this register. This is OK, as we
> just set the thresholds, we don't change the FC status. That's also
> what's done in other glues.
>=20
> The thresholds are now configured unconditionnally, that's also OK as
> it doesn't affect anything else that TX FC, and only if it's enabled in
> HW.
>=20
> This didn't happen before, as we didn't configure the thresholds up
> until:
>=20
> commit 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when th=
e RX FIFO fills")
>=20
> This was reported by Sashiko when submitting the above patch. I've
> tested this on Allwinner H2+, but only to make sure FC still works, I
> haven't tried to reproduce the race.
>=20
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c   | 17 ++++++-----------
>  1 file changed, 6 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 613199da57c1..5a660d22b219 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -562,6 +562,12 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct=
 stmmac_priv *priv,
>  		else if (mode < 128)
>  			v |=3D EMAC_RX_TH_128;
>  	}
> +
> +	v &=3D ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
> +	v |=3D EMAC_RX_FIFO_FLOW_CTL |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);
> +
>  	writel(v, ioaddr + EMAC_RX_CTL1);
>  }
> =20
> @@ -774,17 +780,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_=
info *hw,
>  		v &=3D ~EMAC_RX_FLOW_CTL_EN;
>  	writel(v, ioaddr + EMAC_RX_CTL0);
> =20
> -	v =3D readl(ioaddr + EMAC_RX_CTL1);
> -	v &=3D ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
> -	       EMAC_RX_FLOW_CTL_TH_DEACT);
> -	if (fc & FLOW_TX)
> -		v |=3D EMAC_RX_FIFO_FLOW_CTL |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
> -				EMAC_RX_FLOW_CTL_TH_2K) |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
> -				EMAC_RX_FLOW_CTL_TH_4K);
> -	writel(v, ioaddr + EMAC_RX_CTL1);
> -
>  	v =3D readl(ioaddr + EMAC_TX_FLOW_CTL);
>  	v &=3D ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
>  	       EMAC_TX_FLOW_CTL_PAUSE_TIME);
> --=20
> 2.56.1
>=20

--6VChsmVOFxTgW2WY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKA5gAKCRA6cBh0uS2t
rNqFAP9vesUQtdoCeyt4SkuGGL8ZpvviHFXElUaUOlWtjPmWHQEAoGhdppBi6Kai
UiqScDdBz8ILL1u+JrN2dzHTcgxziAQ=
=my/4
-----END PGP SIGNATURE-----

--6VChsmVOFxTgW2WY--
