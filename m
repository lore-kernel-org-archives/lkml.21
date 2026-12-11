Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974238;
	b=aPsos4ic20vKMuhP/zLL1ypsXemdn5/h8Aph342UqBI2IKu5xo9TEsINETKV9RgE4WFS
	 fD6toOsi05lJsfVtHuyyvY9SwvEO9pUIqfUaAZZCjxvZ9nPiFMMB64RJkYlsDPW5Jhfj9
	 avJv7xjmLwSnYVD0Yx/CAW018EAtVOsJGa5vfJ9I19g3OJCcKsVfVWZWim4jRqjGzU1cI
	 kUuLicM+TZcfRUFdn4djnnphXJXbmAahLZmCkSMZC7yJwPAiNiQY7FjQa6PQGkK27cxQS
	 mabGl4y39B57/ZxGgfPxjjbQ7EQyWgcj6JTmMXCUOaMpDjIARBCFjMEOkK60PftvyFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
	b=kI+8MHf7P9I/V6ROvySlQAy2MVRMvGT61i3ZZ8tae6e85j6giOVWsxfgSvIPI190YJ+6
	 cDwdIZCOvT+YBzIA0JiMh8eD0LC577TekkbXbCNgdxM+MunxeT6S5pYF2tR/saclNj6ws
	 +JBgdj/uMNPMLqQBSwPT0dOgpL/SN541r0BNkPMO+2Eg6JNwQkrqEbzYVbjgU8Psb/qcK
	 58/5FlQgg3f0pRngYTHXHqSkvkbkJGUXRG9V6iSio5Cw527eqcgAQP/SFIOgTSfqd/i2Q
	 gPjig0syOmatuzmld6UOmlNKb0C4qLi+IlgtdblK53uYrcs/QkjAyPyr4HKItNH+FCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kJK0/cY3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmZo0jPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891F2606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kJK0/cY3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmZo0jPm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u88G2871338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=; b=kJK0/cY3Vrf+n3dc
	IMuBPmBxHCPwbgrGAi1sGlf0b/dZBVdkwdMxBhBGTEfkYASgKC9gPQzn7Nl2ZNMx
	imGtwv5TLRC4jjeVZFI22Vc0f2oLb5iRHztRPe80yCSZDUhMMHbGkFqfM4tG/ygF
	BqP3rrrQin5pUXBlPVAwOBlqPIOIcoHzvTBt9kMN/QD9X26x8+JshEIi4qaTnpfT
	Hd3/5vSqklVfuW5qL7lT64L/zWu79r6A11hNAl4MHEHmTFfY9YuOSSpeXPgR/b5V
	och9j0H4CJmJgHA8nGmneupn6pGQRaXHSqsqniN+2/8RnmMcRc2HZDOiZfswZrGX
	MbLymQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9fb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:30:36 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b760a40501so6580667b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974236; cv=none;
        d=google.com; s=arc-20260327;
        b=jUk319R3g/BHvhiBFb5TwKGuqhK9InRtZbKQTbDfKdax1JWlfarqPiELFLsvrF012o
         YWgIFZdPKtogvRjuUWgSopo/PPLJJguD3IPJUXEheSznRmEyTv94q23cdlNwbIDykSYN
         vcp3cC5PnccHlxbpmD0Px5VSumXTknyComAc6mtWcUY9gigIel1edsbb1vxTH+2+KX+Z
         Hv6muVvQjGf4BPElMeJG1laRsllH8xUtunpg5du0NDlna5qqjFF6hqjBZCD9XdtdtzJ7
         CVNx+bfnUIep8FFPRN8dtceeGSKnM2RA4Znlt7q7nHdV80HPN1ONqbffK6u7FPMFJ5AG
         SejQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
        fh=JO2qtQuvk/ITjWFfix93P8VGjxh0kTE9KPNPa9qbQ28=;
        b=AAinqvKaBfx2Gpd0m3vGvH+kKNEcgez2MOy4MPvAuk2S4KzCyxB9q9q37X6ts/Xrrb
         lVbGU5X9Uqryri+qTHORUxSDJtCl1Vsmqq2TUk0MHosOCDqb31Sqvx6RVqkTWKx/S54/
         EFrE82fgfr+LJQo48dqQIK+d8ZB7Bhq8yJw1kabfKhX+OrvQEAVcWde7bac8huwo10Df
         Y0HzuejjSLvPxj/H7i/2WNAKAwwwTZ+lrEmTBH5YRxBdgILTQBqc/HIwKVpbCoim90J9
         biZsexgVOr4P0MEl6hiPcVZM4P0f3g2gUjve0WrVB/osnQTaG0gJLBkl3C95C1wRrPeX
         Lljw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974236; x=1797579036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
        b=hmZo0jPm0sOwBpLKDWZ7bH7/UK53AysYKbJZGDvSw3d83t8EjXe8hFLnKWlCm30Noq
         2OGr4wWTqM1LOxomeF91VsQWeVCZV34x9zoWtSaqwHVFVyfAAdrvdJlgEfbQQPd8AwF2
         pPc3Df2Rm5jaMGAEFHCAR71+eSw29qsm0I8y4+WvvkKpNpBgT/3rsdo1ZqZniFIvV7fH
         4WS3BzU0yYBsf40FCapmW6R565RLpxQWb1fKl1TQOM4KmlYWDqBeKkjkWp9zoD9Z/5Dh
         ji6+atY0S6QpjuydP0xa1xQPoENLa/CmbLgHOx4C6cFWav4ZhaQTiLxIKWkJZk4kvgWc
         Z7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974236; x=1797579036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k81YCV38TYGJ5gHpIaPYhbzHCFy3euOlcneFuue9zNg=;
        b=ULMJQfNtZyD98W2yhhlbxp/ZNvnWINgaeg6XvHYYhn3hO6VS1RyqzoiPLsBmIgq5E+
         Y+v/wNmF/W5ZP9T+riBmA1IaRukB1l6u8oaqEtnJl9WOj1EY8bTLgUoIQ6JuQ7bOdQWq
         u0bYS/KSqEgV1koD7raRnErhRcTiskN9LslG7luxiZMKdR9jyyLN5sTJyjX/TTdxxr/J
         X91JfED0jcffXKyxgnBiw+9t4AxapRxKn+fwo707OV8tjExUyK8C1M3/qklAOzOozgVE
         avdkmwxKWzfJfk0a+N9Ti3AWzB8UBndPT/7g1MJdrRSootPUf9YmtZltbW+gJHv6lrg6
         UEhA==
X-Forwarded-Encrypted: i=1; AL+hErFSB8bksm1NisaPp2wKDii1pChPqxfnTAJDZTNqS4lg9VfT069DS5a3BTIOqtpesN6OfRw61n69aY2zvf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D2cSBZ+oPqZBQHwbNv4YkxkSMWobeZsRO0HBixY1OpO8DHdSX
	wZQa1mGuYthxMTMsC6031+RC+lJHfpPahmPTC5hYEwnHixlFEBIE1lpwWz5opvr02gS0d1iL+PR
	zUSkXkHlzqb4b0hVWCRGJ4Q/H6QCv/zvzLLP8Rn88RGz9nHaAnv+eOEoOYGlUTNX1J9Q17kdzsq
	DJkvUiVRMZATJFADxSPUun1gE1+4OnCqM7N56cLrtfflC0QmqHiJxDJZk=
X-Gm-Gg: AZFdTZdUmcIxd/oI2wumr2JK7BFCJRnY9Sx/Rv3UEdzrIle8dnkiYN3bXUNXsbMceEE
	n2JaUX8+kgcL7adXIXldsEFfNF1Nl3+YquEpI+pgVJXZ9T9HxoVu0LnHsUwfB3UYeHQsZeFCQVc
	GzwKl0V+TR5T2OgvCbdKQOaOwYM0S19aQOq9a60AlC1knO5tjOLK7HUlUQ1A==
X-Received: by 2002:a05:690e:16a1:b0:67d:b5fe:1ce1 with SMTP id 956f58d0204a3-68050082dddmr1426524d50.20.1796974235753;
        Thu, 10 Dec 2026 23:30:35 -0800 (PST)
X-Received: by 2002:a05:690e:16a1:b0:67d:b5fe:1ce1 with SMTP id
 956f58d0204a3-68050082dddmr1426513d50.20.1796974235145; Thu, 10 Dec 2026
 23:30:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
 <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com> <sashiko-outbox-261077@kernel.org>
In-Reply-To: <sashiko-outbox-261077@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:30:24 +0800
X-Gm-Features: Aa3M54pB9ZYGTabo1UMoVXWItOURckuVweKQZsEYRSKS2h-aal-zgEtPyUUNaTQ
Message-ID: <CAPTcHHRaBcuyLNPxJ1eU2v-wONeAHFMb+=TOZJiAwnXZXRkfEg@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Jn0TB9l8Un9VL73Ike9Ky3laBhnWC4K-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX+KV3SYWUf9TQ
 AIfcxfj7Dkom9rhjIJ6fZbIdwIFTFuU2FJMFnsZDKphWzliB+n2qqZJUSw4JTpnXUflsxjR9PnR
 uXYTpyXhaWdill6s6w9VXXzbpKFNWEAIP8/hThRTeKmf9Yjo/FTrhRqRMg9buDcewFk65gu+Efj
 fPjEwjd0/erMLzAzT42JyKn4kXcbF4froohlnHb9GBY9wkbKBCnIsiPBYEYVLmqlK09duNOwPrx
 e8HidAuvASxmKGCVIBh30my7I3W0VyEk+9s/FKJV7lHiEE2Zph4RDGdqcXRjDrNj//cAnoDXIW2
 FT2BqxQqypI92F82SUvAYazU+7ZafogEeXDWGZDgSusKkh7MtdBf6shsCq78P1eVOoginc9NsI1
 s8eOq2S7o4ExsicTxO7kUu3zioWNR5Nz34v/eyDR7V3KkuXC3asdBm+YyPAGuhkWnFxIbkbN92T
 UkKqxiKf5/6K3jd3ctQ==
X-Proofpoint-GUID: Jn0TB9l8Un9VL73Ike9Ky3laBhnWC4K-
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1ba69c cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=h_5RpNmTB-byIyUKEKwA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX7X/Rb14GVcuO
 K0nihfSJeNhBwkT1PaMy8PvauMvBsoIGR9HX40UG6Ex7Sg9VXDGq2XM3M40Dc+D93QZHARHVe9s
 8yF6JUTlO92Zp/X+0JjZcC/1GIj93oQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110029

On Thu, Dec 10, 2026 at 8:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] net: stmmac: qcom-ethqos: commit message misstates loopback
>   clear timing
> - [Low] stmmac: qcom-ethqos misuses fix_soc_reset and internal
>   stmmac_do_callback()
> --
>
> commit 29c5589d286d9ce3e4e070846a01e99257de8cb5
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This commit registers a fix_soc_reset callback in dwmac-qcom-ethqos that
> enables SGMII TX-to-RX loopback and the functional clock before invoking =
the
> DMA reset callback.
>
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_mac_finish_serde=
s()
> > via the mac_finish callback on subsequent link-up.
>
> [Severity: Low]
> As reported by Mohd Ayaan Anwar on v1 [1], is the commit message accurate
> about when SGMII loopback is cleared?
>
> phylink invokes mac_finish() from phylink_major_config() during
> phylink_start() while the link is still down, not on link-up. On the
> dev_open() recovery path, __stmmac_open() calls phylink_start() right aft=
er
> stmmac_hw_setup(), clearing loopback before the link comes up.
>
Agree, the commit message is not accurate, the clear og loopback is in
sequence of phylink_start(), not after link is really up.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..dbd3b53b31c88 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
> >       /* Enable TSO on queue0 and enable TBS on rest of the queues */
> >       for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>
> [Severity: Low]
> As reported by Mohd Ayaan Anwar on v1 [1], should a glue driver override
> fix_soc_reset and call the internal stmmac_do_callback() macro here?
>
> Existing fix_soc_reset users (imx_dwmac_mx93_reset() and
> loongson_dwmac_fix_reset()) replace the DMA reset sequence itself, wherea=
s
> qcom_ethqos_dma_reset() only runs wrapper helpers before delegating back =
to
> stmmac_do_callback(priv, dma, reset, priv->ioaddr).
>
> Moving loopback setup to qcom_ethqos_serdes_powerup() as suggested on v1
> would still miss paths like stmmac_change_mtu(), which calls __stmmac_ope=
n()
> without serdes_powerup(), so coordinating a clean pre-reset hook with the
> stmmac maintainers may be preferable to reusing fix_soc_reset.
>
The fix_soc_reset is aimed to be used when SoC has its specific dma
reset sequence, same for qcom DWMAC4 SoC, this can be considered as
the specific DMA reset sequenc as well, so reusing fix_soc_reset is
reasonable as well per my understanding.
Please share your insight here @Maxime, thanks.

pw-bot: cr

Best Regards,
Hongmei Xu
