Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043705;
	b=PQWj1UmGY2Igi/G2623B/qVsKbwduFrdkLiupSJQvnxd9tT8AYBEzBTjW9xlOrAvxmbb
	 Q2MWjL7AHyTc7n6h+L/eeQ6wuhBJqxgkm7LwNbO8sbfwFay1uTzpkL8WSzPzuPUcYnRtc
	 jxfILLU9pFqGiDm1CG91GzTACIcgUBtwIdhyU1Qk7GXgRl+Ql817yyASIYWJdTT73Iy6P
	 0ylM+FLD33Gekh5jxivLCQQSbAIcRc38K4YoSyZSNvXgWO7TljYCMyXgZ5Aq7vj36YF0W
	 d5qJUQ/rn0bgQwdjgYEoUoegvcpPy4B7g0WEq/0eoTNRMrUJt9ADtRlM4VCeIFZtEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
	b=QOuTN/93N10hHKNYvrBNne6iQRR4j7uqF8qGSSlg719htsd9eaYx9Q9FfXRMEWE+pWfP
	 T6Dpw4c7coIC3gPQA/0+M05gvFMx+lRa5vyfbV2adLtANDtrdjYX5fGNFbiZOHurbs5LR
	 nnOd+w7GH8DJJ4YuZalrVxoHUb8cvbQTTTgNDUzlW/+aQxoFIjeubiGOIgXt9FVpuoHIo
	 6ti73/MGe267t7GgEymSFGWuhuCnw1PfBcx0kw66hFUawEzEhvc6HBDInvsoQztg3TtSB
	 D850LUDrmg/Ae5w1qgyEFjjYtl6LD45sGmyhofqhs5jTV43AA2V15dPmsd7B6ZuonIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MuUxPVue;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxnC+ydv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209ED606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MuUxPVue;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxnC+ydv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpKQf3232224
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=korXERwHIsoTb6HNUZLDLa9a
	SOeJZ1A4p7dwW99Oub4=; b=MuUxPVueaExbFtnWR8LlAiN3yS+sgM/zTmy1bkgm
	NbHPW/dXh2KGvmXMq6dev7G4Ra+ROjyQuBsocH1Tya82lpOmF+nq4iYDfLCQuj5V
	ezFm+UX2Wdci7rUz4o/pdqXyjSDXBjKt0dzixrdlduisLqEI1Y2xRSl3ITPmH5ZK
	9g6hPofzy7DPWDnCNMXnKPb9JVGF9p1Lmmd84gpF71Lg6DJeGzD0YnoM/rcJuV62
	NepnF+KQhi3zTJ+eBAJnb+UPonrE6H0iZT/TGItwnEZ9fPbEx+YRMKuBGwwO7p+a
	yI7UOAIcrhbnYm0QY5P35luXrnb1PXAFTGAnzD+8WZItLg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st9tnw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:35:02 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926500e3e64so16579226d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798043702; x=1798648502; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
        b=gxnC+ydvTWpTgBx+X3nY5DMg9jZrpyzcYoTagnXF+wDg6qFxBSDYFbm+MsH16M7WbB
         Mg3aJy+nKviTot7dmqyBRZbr93+GXE97ZC45z/CqTvGq2T/am0CGGuqmz8iN2lHVAyLX
         urrmP6MUvoLssJ9FB7bF5baPv7sX7D52mjxVJX58T97A7xzpjN3C74WhkdfuFejp3ayv
         lABn16STjd7L9nSap8u0tkad+luGjr5sGfv9D21LIRqpsQALjK++PhT24x2ydIIeQhqJ
         AJtWrE753OmLZvCXGePJL/U2rfZuCDNSwPNxWMbLPYIaR5SIZ4zGZuwrp6UeRxZcpkuT
         dd6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043702; x=1798648502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
        b=2z+g421BIEY+3IegWZ9bWl5hRk7By66+hn92FpOux81ZY7nAnUcqGK1dl3S9vWve9m
         eemaQ1B61zPGw4HEFxcbzATVCwYXmkSN6qAZEVcl3aXUUAeww2mUcy83kSR9yfwiwMao
         /2iGqZ/++qJfc8JeRKZA1d0X/ELYt9x7uMAmBnptqoJhY/gVRKuM72AC1YnddTAqMGhJ
         AtehoXWcI6eKrzce/AWsSkhacvKXxMRb0caWNOMHx7Io7AGJ8wxxGVWfI2s/n/sxLrFX
         3hp/hf2JjE6bzNagepOVxfqRqn7Xv8/Tu9Yd/X5Rdby+4AmCs7ayaiBNouWabYgfOCv8
         CSRQ==
X-Forwarded-Encrypted: i=1; AL+hErF4MN3gRt6+unxp6X3QQPQEsnhsaDs5WlJ1O4o6xo3h8NSwOj8au2hcmRnfO94w4tOcHktDfltU/ZpdMn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoELo6J4WUfZaHenpdrYomvBJy3TM/sLWeME53fegO1NAop2D5
	hTCPFWMbW4FK1TsOwDx/c3Q/29OA0hgcIM/UKOEuh+i+kiB/C/4H6ZGZgUBe3DIDR2/gv0TwoFc
	LRosEpwhGCEIgLe2wi0Cjfr5obqNx2mFrj9txxxwKmVRXdhibpTCFqSKICGtx0KGDCWc=
X-Gm-Gg: AZFdTZeoJHCVWLLWuw2Q0Cy3G37soUsPjk3pOTOg8IzW/keCGF3SZub/wBVVWq+PTfP
	A9TSW9EqMdh2TTPqFIygL3Ou4LiAlDZ2+x7xbfAuvaOd2hSC95Xe3Unb72JcvFxSrYqeT2aoPa/
	bEQ8HQ2La9v+S9EMUfLZ1taaDg87dRn8hTzOISfo5RpNIY3gi/GtMHacghFz0y6czfvbUHPr3Rk
	MbboimBeovkgy81SNZtD0DPYfoY8NaX7A00dF7qRLoKUqPKKUQoiGoW41AEDvrofAASwCHiZaMc
	Y8Zc7nXBT8Jmmaym+EDdse/mXMDFuoDuh/Ot22wEqD+ulUsOpI3bwKPGDSJ/WkOSJEqHgy9aXLX
	WNPWM1LF6gz8cSfpuRPj2f4nW2bB8mnbO7n3xG4HMt3iSZi2MyeRzOYMBUMya5LGfZUeTXc+r0e
	A=
X-Received: by 2002:a05:620a:9486:b0:94f:c26b:22e7 with SMTP id af79cd13be357-95629264347mr796151985a.10.1798043701998;
        Wed, 23 Dec 2026 08:35:01 -0800 (PST)
X-Received: by 2002:a05:620a:9486:b0:94f:c26b:22e7 with SMTP id af79cd13be357-95629264347mr796144885a.10.1798043701315;
        Wed, 23 Dec 2026 08:35:01 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm31982561fa.34.2026.12.23.08.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:35:00 -0800 (PST)
Date: Wed, 23 Dec 2026 17:34:59 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 04/11] net: pcs: xpcs: Support Clause 37
 USXGMII instances
Message-ID: <ayv4M2W6rakxBf5U@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="0HBhAv0KCbIEbDXg"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX523/VA+en+UT
 UuaZmZgTbfjW9H62FMmv/cS1Rptz5vdpjVCEC8SFwLpgYScba7Pe4WAoypUpYQw0NPQpddTyzEP
 Pd9Z2anpZ7wFkMO6F5bmZUE8JPgaXQ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX7DoB9V0yhD0Z
 1meDz7WOaNFQAl4HwOE/IQ8Pjkt8ajkKA2nMiiGkC1ARjBe0XCWeRFuLQChuIYpaoGf/9X7gLHp
 BSCMwj4W7By0OzVyBBokEpUNxeGVHrxSw7v8IJYiN5IgW5R7lwN9aFG7QBYUmgr23SSx6Ctm9TB
 kq64SxbUCF+i8ZD/RIdskPSlasix7YkutmFnFLvyHKKbJ1R9Ue50JYv9S8yarFy7Vl3BAdg/vXv
 vCw5pXeqLuI0ljy7amosf6n5xASLaZN7U8yijwH+nbEnXqcrTQB6kvNYdeYsxTjALIJeeJwc4/E
 bd30N7LsWskYuEMwVVoLdvjwmzvGGHTaIbCe5+Ez+TiMNc+9PEW4acfUwifj/VpDaQBfKJLAwf+
 /wR4a1FTzYxdbidl2bIDIRJ7KT7gDdhpTSObQIcn/G+CcEf2rP+rlmycD924lah/7KUNEY/mg2B
 xHfb5VyYh3aguY9xKww==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2bf836 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SJNnPqh5OXEXLPdt9bcA:9 a=CjuIK1q_8ugA:10 a=BqqrYFKHUzRFBZ41s8UA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: WHRM02-tsbJhRmrKHIKTBfhsivwgguqX
X-Proofpoint-GUID: WHRM02-tsbJhRmrKHIKTBfhsivwgguqX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230063

--0HBhAv0KCbIEbDXg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Some DesignWare XPCS integrations use vendor MII Clause 37 control and
> status for USXGMII. Select that programming model with a platform flag
> supplied by the provider and use a USXGMII-only descriptor without
> applying the normal descriptor-list ID match. Keep Clause 73 users
> unchanged.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Again a change I am not very happy about. Please let me know if there's
> a better way to use CL37 instead of the existing CL73 USXGMII
> implementation.
> ---
>  drivers/net/pcs/pcs-xpcs.c   | 141 +++++++++++++++++++++++++++++++++++++=
++++++
>  drivers/net/pcs/pcs-xpcs.h   |  18 ++++++
>  include/linux/pcs/pcs-xpcs.h |   1 +
>  3 files changed, 160 insertions(+)
>=20
> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index 3ecba4c57a9a..4fc0cd819064 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c
> @@ -288,6 +288,7 @@ static int xpcs_soft_reset(struct dw_xpcs *xpcs,
>  	switch (compat->an_mode) {
>  	case DW_AN_C73:
>  	case DW_10GBASER:
> +	case DW_AN_C37_USXGMII:
>  		dev =3D MDIO_MMD_PCS;
>  		break;
>  	case DW_AN_C37_SGMII:
> @@ -360,6 +361,54 @@ static int xpcs_read_fault_c73(struct dw_xpcs *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
> +{
> +	u16 mask, val;
> +	int ret;
> +
> +	/* Select BASE-R PCS mode. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +			  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Enable USXGMII before accessing the MII MMD registers. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_DIG_CTRL1,
> +			       DW_USXGMII_EN, DW_USXGMII_EN);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Select single-port 10G-SXGMII mode. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_KR_CTRL,
> +			       DW_USXG_MODE_SEL,
> +			       FIELD_PREP(DW_USXG_MODE_SEL,
> +					  DW_USXG_MODE_10G_SXGMII));
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Disable Clause 37 AN before changing its configuration. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			  BMCR_ANENABLE, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Configure USXGMII per XPCS databook section 7.6. */
> +	mask =3D DW_VR_MII_AN_CTRL_8BIT | DW_VR_MII_SGMII_LINK_STS |
> +	       DW_VR_MII_TX_CONFIG_MASK | DW_VR_MII_PCS_MODE_MASK |
> +	       DW_VR_MII_AN_INTR_EN;
> +	val =3D FIELD_PREP(DW_VR_MII_TX_CONFIG_MASK,
> +			 DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII) |
> +	      DW_VR_MII_SGMII_LINK_STS;
> +
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_CTRL,
> +			  mask, val);
> +	if (ret < 0)
> +		return ret;
> +
> +	return xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			   BMCR_ANENABLE, BMCR_ANENABLE);
> +}
> +
>  static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  {
>  	int ret, speed_sel;
> @@ -690,6 +739,7 @@ static unsigned int xpcs_inband_caps(struct phylink_p=
cs *pcs,
> =20
>  	switch (compat->an_mode) {
>  	case DW_AN_C73:
> +	case DW_AN_C37_USXGMII:
>  		return LINK_INBAND_ENABLE;
> =20
>  	case DW_AN_C37_SGMII:
> @@ -751,6 +801,16 @@ static void xpcs_pre_config(struct phylink_pcs *pcs,=
 phy_interface_t interface)
>  		return;
>  	}
> =20
> +	if (compat->an_mode =3D=3D DW_AN_C37_USXGMII) {
> +		ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +				  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +		if (ret < 0) {
> +			dev_err(&xpcs->mdiodev->dev, "PCS mode selection failed: %pe\n",
> +				ERR_PTR(ret));
> +			return;
> +		}
> +	}
> +
>  	ret =3D xpcs_soft_reset(xpcs, compat);
>  	if (ret)
>  		dev_err(&xpcs->mdiodev->dev, "soft reset failed: %pe\n",
> @@ -976,6 +1036,11 @@ static int xpcs_do_config(struct dw_xpcs *xpcs, phy=
_interface_t interface,
>  		if (ret)
>  			return ret;
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_config_aneg_c37_usxgmii(xpcs);
> +		if (ret)
> +			return ret;
> +		break;
>  	case DW_2500BASEX:
>  		ret =3D xpcs_config_2500basex(xpcs);
>  		if (ret)
> @@ -1193,6 +1258,57 @@ static int xpcs_get_state_2500basex(struct dw_xpcs=
 *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_get_state_c37_usxgmii(struct dw_xpcs *xpcs,
> +				      struct phylink_link_state *state)
> +{
> +	u16 speed;
> +	int ret;
> +
> +	state->link =3D false;
> +	state->an_complete =3D false;
> +	state->speed =3D SPEED_UNKNOWN;
> +	state->duplex =3D DUPLEX_UNKNOWN;
> +	state->pause =3D 0;
> +
> +	ret =3D xpcs_read(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS);
> +	if (ret < 0)
> +		return ret;
> +
> +	state->an_complete =3D !!(ret & DW_VR_MII_AN_STS_C37_ANCMPLT_INTR);
> +	state->link =3D !!(ret & DW_VR_MII_USXG_LINK);
> +	if (!state->link)
> +		return 0;
> +
> +	speed =3D FIELD_GET(DW_VR_MII_USXG_SPEED, ret);
> +	switch (speed) {
> +	case DW_VR_MII_USXG_SPEED_10:
> +		state->speed =3D SPEED_10;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_100:
> +		state->speed =3D SPEED_100;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_1000:
> +		state->speed =3D SPEED_1000;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_10000:
> +		state->speed =3D SPEED_10000;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_2500:
> +		state->speed =3D SPEED_2500;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_5000:
> +		state->speed =3D SPEED_5000;
> +		break;
> +	default:
> +		state->link =3D false;
> +		return 0;
> +	}
> +
> +	state->duplex =3D DUPLEX_FULL;
> +
> +	return 0;
> +}
> +
>  static void xpcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mod=
e,
>  			   struct phylink_link_state *state)
>  {
> @@ -1226,6 +1342,12 @@ static void xpcs_get_state(struct phylink_pcs *pcs=
, unsigned int neg_mode,
>  			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
>  				"xpcs_get_state_c37_1000basex", ERR_PTR(ret));
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_get_state_c37_usxgmii(xpcs, state);
> +		if (ret)
> +			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
> +				"xpcs_get_state_c37_usxgmii", ERR_PTR(ret));
> +		break;
>  	case DW_2500BASEX:
>  		ret =3D xpcs_get_state_2500basex(xpcs, state);
>  		if (ret)
> @@ -1493,6 +1615,20 @@ static const struct dw_xpcs_compat nxp_sja1110_xpc=
s_compat[] =3D {
>  	}
>  };
> =20
> +static const struct dw_xpcs_compat synopsys_xpcs_c37_usxgmii_compat[] =
=3D {
> +	{
> +		.interface =3D PHY_INTERFACE_MODE_USXGMII,
> +		.an_mode =3D DW_AN_C37_USXGMII,
> +	}, {
> +	}
> +};
> +
> +static const struct dw_xpcs_desc xpcs_c37_usxgmii_desc =3D {
> +	.id =3D DW_XPCS_ID,
> +	.mask =3D DW_XPCS_ID_MASK,
> +	.compat =3D synopsys_xpcs_c37_usxgmii_compat,
> +};
> +
>  static const struct dw_xpcs_desc xpcs_desc_list[] =3D {
>  	{
>  		.id =3D DW_XPCS_ID,
> @@ -1529,6 +1665,11 @@ static int xpcs_identify(struct dw_xpcs *xpcs)
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (xpcs->flags & DW_XPCS_USXGMII_C37_AN) {
> +		xpcs->desc =3D &xpcs_c37_usxgmii_desc;
> +		return 0;
> +	}

nit: do you think we could have a better integration with the current lookup
codebase? (e.g. checking the flag parameter in the for loop below).

Regards,
Lorenzo

> +
>  	for (i =3D 0; i < ARRAY_SIZE(xpcs_desc_list); i++) {
>  		const struct dw_xpcs_desc *entry =3D &xpcs_desc_list[i];
> =20
> diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
> index bd99de569833..dd39774639d1 100644
> --- a/drivers/net/pcs/pcs-xpcs.h
> +++ b/drivers/net/pcs/pcs-xpcs.h
> @@ -12,6 +12,9 @@
>  /* Vendor regs access */
>  #define DW_VENDOR			BIT(15)
> =20
> +/* SR_XS_PCS_CTRL2 */
> +#define DW_PCS_TYPE_SEL			GENMASK(3, 0)
> +
>  /* VR_XS_PCS */
>  #define DW_USXGMII_RST			BIT(10)
>  #define DW_USXGMII_EN			BIT(9)
> @@ -23,6 +26,9 @@
>  #define DW_RXFIFO_ERR			GENMASK(6, 5)
>  #define DW_PSEQ_ST			GENMASK(4, 2)
>  #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
> +#define DW_VR_XS_PCS_KR_CTRL		0x0007
> +#define DW_USXG_MODE_SEL		GENMASK(12, 10)
> +#define DW_USXG_MODE_10G_SXGMII		0
> =20
>  /* SR_MII */
>  #define DW_USXGMII_FULL			BIT(8)
> @@ -61,6 +67,7 @@
> =20
>  #define DW_VR_MII_AN_CTRL		0x8001
>  #define DW_VR_MII_AN_CTRL_8BIT			BIT(8)
> +#define DW_VR_MII_SGMII_LINK_STS		BIT(4)
>  #define DW_VR_MII_TX_CONFIG_MASK		BIT(3)
>  #define DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII	0x1
>  #define DW_VR_MII_TX_CONFIG_MAC_SIDE_SGMII	0x0
> @@ -77,6 +84,14 @@
>  #define DW_VR_MII_C37_ANSGM_SP_100		0x1
>  #define DW_VR_MII_C37_ANSGM_SP_1000		0x2
>  #define DW_VR_MII_C37_ANSGM_SP_LNKSTS		BIT(4)
> +#define DW_VR_MII_USXG_SPEED			GENMASK(12, 10)
> +#define DW_VR_MII_USXG_SPEED_10			0
> +#define DW_VR_MII_USXG_SPEED_100		1
> +#define DW_VR_MII_USXG_SPEED_1000		2
> +#define DW_VR_MII_USXG_SPEED_10000		3
> +#define DW_VR_MII_USXG_SPEED_2500		4
> +#define DW_VR_MII_USXG_SPEED_5000		5
> +#define DW_VR_MII_USXG_LINK			BIT(14)
> =20
>  #define DW_VR_MII_EEE_MCTRL0		0x8006
>  #define DW_VR_MII_EEE_LTX_EN			BIT(0)  /* LPI Tx Enable */
> @@ -94,6 +109,9 @@
>  #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
>  #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
> =20
> +/* Platform flags */
> +#define DW_XPCS_USXGMII_C37_AN		BIT(0)
> +
>  struct dw_xpcs_platform_data {
>  	struct dw_xpcs_info info;
>  	unsigned long flags;
> diff --git a/include/linux/pcs/pcs-xpcs.h b/include/linux/pcs/pcs-xpcs.h
> index 36073f7b6bb4..4ea995b70150 100644
> --- a/include/linux/pcs/pcs-xpcs.h
> +++ b/include/linux/pcs/pcs-xpcs.h
> @@ -20,6 +20,7 @@
>  #define DW_2500BASEX			3
>  #define DW_AN_C37_1000BASEX		4
>  #define DW_10GBASER			5
> +#define DW_AN_C37_USXGMII		6
> =20
>  enum dw_xpcs_pcs_id {
>  	DW_XPCS_ID_NATIVE =3D 0,
>=20
> --=20
> 2.34.1
>=20

--0HBhAv0KCbIEbDXg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayv4MwAKCRA6cBh0uS2t
rNT2AQDR52YxvkAkjxlv1MKJLnXsQlxNolG9DB8SobnTtOwXmgD/X8khlKez1+T/
1dj+qg6JKm5dcae8SXPujr3nHG+MXAU=
=ejSh
-----END PGP SIGNATURE-----

--0HBhAv0KCbIEbDXg--
