Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046131;
	b=C4lbJKmUV8GE35lea/XlobxhpOyZ0omZMqOP/fPYzP0/McywQSVUzBLLrqD4fyh6YQoF
	 99MvAC06SgAa/dkOMCs66NO/oAAKvTDnCACY4MNLctEC+J+Su9m4dONqXSyhAJDmHFAjh
	 9euqpStCiddO8NTtmWPKCWTEqfju4N+KKelev60974aFHSqSxVtSq3nMqOnH755RF6+/q
	 oXzF1EGiyJiTvLI1Shn174udVu7fEcCluW00mU9ZFpVpy7nokZ3HnmFmtuRh+BQ7DTchx
	 Pi41vzsq+KYDiDN4DQAN1OW2atlIZhlKXl/5cX5Dh80gF6GozC5dCwrhBueX5XE5tjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hh30xsOnIQxPWkXmf080N0dUWQD1dDC5NGbv8yRD30w=;
	b=PmHImiKbPoVab4FkUD9/05y0mMUV45Gc/QS3yhSSgseECQb2VGifQ8jYycpnk4WdhCmj
	 YeTl1fnBRHBYhIWMzqmmMjVmi0eW7+6oMVBm9W49V2Nb3ZoTEBarJTQgCTp8a8d/fd9Mn
	 LiiF5S5kM6Z0/FxWrQoD8TK6NmVs0wGhrWg7cX+c2Dk13844JPBC7d8Es7N72XDc6gImf
	 FhXwWx4RKN241ItXHTS2HB8M9+qS+Uf842OqjqF3ckEnMI+wglWQLLq2wYnuavRWYE4fM
	 UU+5645qYC4N6SIqQR4sgiGoIxJ08aSU+0fRmMUkflGUkuGB7TxYTNEC4GEOHN24kHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LnovUAp0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4mdo3sy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C7E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LnovUAp0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4mdo3sy
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpCZR994800
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hh30xsOnIQxPWkXmf080N0dU
	WQD1dDC5NGbv8yRD30w=; b=LnovUAp0IQT6s2OQ8QFpjJhD7GGZRkuSoYx9YJje
	YFuDPq3RDIvAbMR6l9g0q2oBnFBLLmie8L8fhIVVzt5idyvYXp4FayPO+SDueL6A
	K6nGvcZcLkxJwYPjIFRvW5428rQKuhk3qR5Z5/meAzHOKekmX6DAnRH9X7ha5HJ5
	rAIqBY5N8oZpl5JRDYE9EFFkeriutmXSSc9xloIakPwcwOdn1v+lhMYVrNn1jc66
	8uMUlyeckLCMNooLs9k3LxDdTgJ0KxLsTeqMVoJOj4a6H28OabJ2zympNN1/Gn7t
	nMQTpLc/A5uUce4VpEkfeuxCA+Nx1lF/41pnzhMzZ4xZzg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bs620-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:15:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so305222385a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046127; x=1798650927; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hh30xsOnIQxPWkXmf080N0dUWQD1dDC5NGbv8yRD30w=;
        b=R4mdo3syYxGxTxVHqd4LyzUbqPejIWpvglGEcusqg8O8z/fn2qbHzaP5ILh5sbXLTq
         89T6KtGkDLP2S+PJpbv81YC5xPS9D9j6j+o3OloWNt+unNLXvVOFba4VRr94FXNrsRb2
         wvgV4FeFrGULe1qH8qE42n3hTZDT7040e1JkOIArb4H2TX26UD/99jOUnOgmynjd6bev
         AFvlI+mSBCk2d/ME2p+ndbVNlaN0JeCkIW1RNraMPP95+gwSEel9pKsutLcvy+x+twQI
         8yT9sH5tp3DGqKXp3tikz8ishePSKdfZyrk4UiKNNNvmvKt4qMbPpEK+RTPXBtWSQqrD
         du+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046127; x=1798650927;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hh30xsOnIQxPWkXmf080N0dUWQD1dDC5NGbv8yRD30w=;
        b=GS8Y0BYv3ds5+93b+ZzC7C7g/whuk6L8oQWrtuVxXzdlDdLceNgyWhi4ZfiR8U5UWm
         bzbx47+K2CfGpJt9bQiFAP3q/Bnovm811jtrzkieE/6rcne/WEIBkBk6sT+wNzYzRrzf
         U9/SH6RoPGHbiOqq6k/RddZgYnUl3FKCn4KdEOGrCFyKzdoqecxcRfynlh8ER3fZGGIM
         nieSttkY2OpbwGTfU80U1d+tb7pP+d4w6/WLj3p0T/Lo8gQ24MrBggegQx3sO+1WIk7N
         5vVvQ7duoP1zWBBF27fI/myPyApiMMRr16plY0ZEBbad+2c+90mYnUsnXjBOctOb3lCU
         k5lQ==
X-Forwarded-Encrypted: i=1; AL+hErHQTS63itTqhs+j5q1OBcIWHdNNziQRGKHPW4NZ9V1RAqavpgJmEql+EgtRt5LD7M3YD8rB0kIixBsS8tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuGguRbMQIZQx2GJy07hpmceqJwwvPAMtUjwM4mJ9iBWAcx3OB
	rnp53KAHFxTIHr/UHqv0hLjNYs9ZbjYWFk4PYT2e0SymY6AaY7x3pZ0bTC5ow+yg/F5IqsE2X/I
	2RWqq9K/HOMlKv4gjc+ELxxAzAtsudFKZ2Cl8VtrtqFEETkdRmWLqabgQhCkGwbFg7QM=
X-Gm-Gg: AZFdTZcsbCiWh+kS7E5ya6zaAr0inlK8TzwWNW516klPUWPPakpp4k9u/imYUCbgZRM
	Iu7rO2cxGrsRa4K6KOxV4k+/N1vLkx4Khm+MbWKC6dTPEGTc8nBru1NZ+jKLGv9CvBxFue4wdYF
	fN+X2L27GYUZVELMgrz9/ZqwUqYoQXCNTY3RFsiXC4TE/x1UIdgX9ho/Rh5w2NYtgSTOcRxlYgD
	8w5gFvuLAJlyYdB/kvyeRIHDagynGhBYv/ijkeUgYETpTLDzMSgDH1VRq07M98O16FNDseX5Y6T
	XbT1oKubCzh1G1sS0rXY3SBehC2JhKQkycJiSs2Mt4/di6Uv2eXyF/UN7N5JGA4luqyyP6GFc07
	+2a+fTWTuFOHQjBdpCSagiATdcTeUWCDQ6dvwgkADGwajmN+ncRfxZ7Icury987G7Zc799BsZKa
	o=
X-Received: by 2002:a05:620a:290e:b0:94a:c232:5bf3 with SMTP id af79cd13be357-9562dffc72bmr1139529385a.48.1798046126807;
        Wed, 23 Dec 2026 09:15:26 -0800 (PST)
X-Received: by 2002:a05:620a:290e:b0:94a:c232:5bf3 with SMTP id af79cd13be357-9562dffc72bmr1139517685a.48.1798046125946;
        Wed, 23 Dec 2026 09:15:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm15833218f8f.26.2026.12.23.09.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:15:24 -0800 (PST)
Date: Wed, 23 Dec 2026 18:15:24 +0100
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
Subject: Re: [PATCH RFC net-next v2 07/11] net: stmmac: Support custom XGMAC
 MTL and DMA layouts
Message-ID: <aywBrKz5BFgErESI@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-7-8c0578d96f8a@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="cE/xhcnbV5HpnzaN"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-7-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: QJBYbFrxmx3bi-d7Pd6q317ubS_apWxg
X-Proofpoint-GUID: QJBYbFrxmx3bi-d7Pd6q317ubS_apWxg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NiBTYWx0ZWRfX/x7hBgEcI8O0
 wrvM2aA5cN5lwU/Xi+D6KNk9F5/TBHnu5p95W3oOyQ24gqQl6gZusF+wLht1lXtLPms8h5SJNXT
 Kkv7MkAXKvjYlNHvBPVEq1MSQm3wPmo=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2c01b0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OlDmeYzIEVIJ3hIMvB0A:9 a=CjuIK1q_8ugA:10 a=Qbrs2a8JXpwYRu_Iy0EA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NiBTYWx0ZWRfX2sJpEE2bJo6r
 wchzwds6mPuQaxU3GQqUqMFVWNLtkYH/twkDOTQL2JbOAZl+3fyM8KQxruNXdqCD/0cxECWRRQr
 08Iep/yOJQEidvbWVYcDg2Q1g43ivV2N627cMUOKiHETvTx6RplC/2sS8MYnNzligvdr4bKgP0Y
 Oz3YcbWFV7kisPun1ChjP4JNRtmA1yxJuxe+c19CF0VW6xz3qtojQ9wHKaGHfHfPSkh8p6PeaCk
 EDh6SoGYkgBKFhogq+KGTMBf3QM61i0a4iq9h7R6vS2hzhWncbX16gvJqZHM4Tx2j9+eUszasXw
 KnLozqtjfd1EXcWgopxJb0IpKOMYyS02FGHV75p2+k46lPeoAyuy63wSLjUjh/rhjhAzCBiAT+n
 A/WriPsKnjrGnk0qFOwEGrrwzd8bUetRzPxVQtZpQkCMCVAVU9RbVQ3RAxS0COhaK7CQtUfiK9K
 8cGE97hoV25enyJnIsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230066

--cE/xhcnbV5HpnzaN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Some XGMAC integrations place their MTL queues and DMA channels at
> different offsets from the standard register layout. Allow platform
> data to override these addresses while retaining the standard layout
> by default.
>=20
> Nord uses separate even and odd DMA channel bases. Select the base by
> channel parity and add the absolute channel index times the platform
> stride. Apply the resolved layout to all XGMAC channel accesses,
> including the new DW25GMAC functions.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h       |   1 +
>  drivers/net/ethernet/stmicro/stmmac/dw25gmac.c     |  18 +--
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  79 +++++++++----
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  26 +++--
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c | 127 +++++++++++++--=
------
>  drivers/net/ethernet/stmicro/stmmac/hwif.c         |  32 ++++++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   9 +-
>  include/linux/stmmac.h                             |   5 +
>  8 files changed, 199 insertions(+), 98 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/e=
thernet/stmicro/stmmac/common.h
> index 734e8fdab877..0282a54d354b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -642,6 +642,7 @@ struct mac_device_info {
>  	const struct stmmac_mmc_ops *mmc;
>  	const struct stmmac_est_ops *est;
>  	const struct stmmac_vlan_ops *vlan;
> +	struct dwxgmac_addrs dwxgmac_addrs;
>  	struct dw_xpcs *xpcs;
>  	struct phylink_pcs *phylink_pcs;
>  	struct mii_regs mii;	/* MII register Addresses */
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c b/drivers/net=
/ethernet/stmicro/stmmac/dw25gmac.c
> index e5485aec8448..64bc40482ad5 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dw25gmac.c

This patch does not apply since we do not have dw25gmac.c yet.

> @@ -108,6 +108,7 @@ void dw25gmac_dma_init_tx_chan(struct stmmac_priv *pr=
iv,
>  			       struct stmmac_dma_cfg *dma_cfg,
>  			       dma_addr_t dma_addr, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
>  	int ret;
>  	u32 tc;
> @@ -139,15 +140,15 @@ void dw25gmac_dma_init_tx_chan(struct stmmac_priv *=
priv,
>  		return;
> =20
>  	/* 1-to-1 VDMA to TC mapping */
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
>  	value &=3D ~XXVGMAC_TVDMA2TCMP;
>  	value |=3D FIELD_PREP(XXVGMAC_TVDMA2TCMP, tc);
> -	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
>  	writel(upper_32_bits(dma_addr),
> -	       ioaddr + XGMAC_DMA_CH_TxDESC_HADDR(chan));
> +	       ioaddr + XGMAC_DMA_CH_TxDESC_HADDR(addrs, chan));
>  	writel(lower_32_bits(dma_addr),
> -	       ioaddr + XGMAC_DMA_CH_TxDESC_LADDR(chan));
> +	       ioaddr + XGMAC_DMA_CH_TxDESC_LADDR(addrs, chan));
>  }
> =20
>  void dw25gmac_dma_init_rx_chan(struct stmmac_priv *priv,
> @@ -155,6 +156,7 @@ void dw25gmac_dma_init_rx_chan(struct stmmac_priv *pr=
iv,
>  			       struct stmmac_dma_cfg *dma_cfg,
>  			       dma_addr_t dma_addr, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
>  	int ret;
>  	u32 tc;
> @@ -186,13 +188,13 @@ void dw25gmac_dma_init_rx_chan(struct stmmac_priv *=
priv,
>  		return;
> =20
>  	/* 1-to-1 VDMA to TC mapping */
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  	value &=3D ~XXVGMAC_RVDMA2TCMP;
>  	value |=3D FIELD_PREP(XXVGMAC_RVDMA2TCMP, tc);
> -	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
> =20
>  	writel(upper_32_bits(dma_addr),
> -	       ioaddr + XGMAC_DMA_CH_RxDESC_HADDR(chan));
> +	       ioaddr + XGMAC_DMA_CH_RxDESC_HADDR(addrs, chan));
>  	writel(lower_32_bits(dma_addr),
> -	       ioaddr + XGMAC_DMA_CH_RxDESC_LADDR(chan));
> +	       ioaddr + XGMAC_DMA_CH_RxDESC_LADDR(addrs, chan));
>  }
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index c637ff62d521..cc2f8cc8079d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -292,37 +292,53 @@
>  #define XGMAC_MTL_ECC_INT_STATUS	0x000010cc
>  #define XGMAC_MTL_DPP_CONTROL		0x000010e0
>  #define XGMAC_DPP_DISABLE		BIT(0)
> -#define XGMAC_MTL_TXQ_OPMODE(x)		(0x00001100 + (0x80 * (x)))
> +/* Resolved MTL per-queue layout. */
> +#define XGMAC_MTL_CHAN_BASE_ADDR	0x00001100
> +#define XGMAC_MTL_CHAN_OFFSET		0x80
> +
> +static inline u32
> +xgmac_mtl_chanx_base_addr(const struct dwxgmac_addrs *addrs, u32 x)
> +{
> +	return addrs->mtl_chan_base + x * addrs->mtl_chan_offset;
> +}
> +
> +#define XGMAC_MTL_TXQ_OPMODE(a, x)		xgmac_mtl_chanx_base_addr(a, x)
>  #define XGMAC_TQS			GENMASK(25, 16)
>  #define XGMAC_Q2TCMAP			GENMASK(10, 8)
>  #define XGMAC_TTC			GENMASK(6, 4)
>  #define XGMAC_TXQEN			GENMASK(3, 2)
>  #define XGMAC_TSF			BIT(1)
> -#define XGMAC_MTL_TCx_ETS_CONTROL(x)	(0x00001110 + (0x80 * (x)))
> -#define XGMAC_MTL_TCx_QUANTUM_WEIGHT(x)	(0x00001118 + (0x80 * (x)))
> -#define XGMAC_MTL_TCx_SENDSLOPE(x)	(0x0000111c + (0x80 * (x)))
> -#define XGMAC_MTL_TCx_HICREDIT(x)	(0x00001120 + (0x80 * (x)))
> -#define XGMAC_MTL_TCx_LOCREDIT(x)	(0x00001124 + (0x80 * (x)))
> +#define XGMAC_MTL_TCx_ETS_CONTROL(a, x)	(xgmac_mtl_chanx_base_addr(a, x)=
 + 0x10)
> +#define XGMAC_MTL_TCx_QUANTUM_WEIGHT(a, x)	(xgmac_mtl_chanx_base_addr(a,=
 x) + 0x18)
> +#define XGMAC_MTL_TCx_SENDSLOPE(a, x)		(xgmac_mtl_chanx_base_addr(a, x) =
+ 0x1c)
> +#define XGMAC_MTL_TCx_HICREDIT(a, x)		(xgmac_mtl_chanx_base_addr(a, x) +=
 0x20)
> +#define XGMAC_MTL_TCx_LOCREDIT(a, x)		(xgmac_mtl_chanx_base_addr(a, x) +=
 0x24)
>  #define XGMAC_CC			BIT(3)
>  #define XGMAC_TSA			GENMASK(1, 0)
>  #define XGMAC_SP			(0x0 << 0)
>  #define XGMAC_CBS			(0x1 << 0)
>  #define XGMAC_ETS			(0x2 << 0)
> -#define XGMAC_MTL_RXQ_OPMODE(x)		(0x00001140 + (0x80 * (x)))
> +#define XGMAC_MTL_RXQ_OPMODE(a, x)		(xgmac_mtl_chanx_base_addr(a, x) + 0=
x40)
>  #define XGMAC_RQS			GENMASK(25, 16)
>  #define XGMAC_EHFC			BIT(7)
>  #define XGMAC_RSF			BIT(5)
>  #define XGMAC_RTC			GENMASK(1, 0)
> -#define XGMAC_MTL_RXQ_FLOW_CONTROL(x)	(0x00001150 + (0x80 * (x)))
> +#define XGMAC_MTL_RXQ_FLOW_CONTROL(a, x)	(xgmac_mtl_chanx_base_addr(a, x=
) + 0x50)
>  #define XGMAC_RFD			GENMASK(31, 17)
>  #define XGMAC_RFA			GENMASK(15, 1)
> -#define XGMAC_MTL_QINTEN(x)		(0x00001170 + (0x80 * (x)))
> +#define XGMAC_MTL_QINTEN(a, x)			(xgmac_mtl_chanx_base_addr(a, x) + 0x70)
>  #define XGMAC_RXOIE			BIT(16)
> -#define XGMAC_MTL_QINT_STATUS(x)	(0x00001174 + (0x80 * (x)))
> +#define XGMAC_MTL_QINT_STATUS_OFFSET	0x74
> +#define XGMAC_MTL_QINT_STATUS(a, x)		(xgmac_mtl_chanx_base_addr(a, x) + \
> +						 XGMAC_MTL_QINT_STATUS_OFFSET)
>  #define XGMAC_RXOVFIS			BIT(16)
>  #define XGMAC_ABPSIS			BIT(1)
>  #define XGMAC_TXUNFIS			BIT(0)
> -#define XGMAC_MAC_REGSIZE		(XGMAC_MTL_QINT_STATUS(15) / 4)
> +#define XGMAC_MTL_MAX_QUEUES		16
> +#define XGMAC_MAC_REGSIZE		((XGMAC_MTL_CHAN_BASE_ADDR + \
> +					  XGMAC_MTL_CHAN_OFFSET * \
> +					  (XGMAC_MTL_MAX_QUEUES - 1) + \
> +					  XGMAC_MTL_QINT_STATUS_OFFSET) / 4)
> =20
>  /* DMA Registers */
>  #define XGMAC_DMA_MODE			0x00003000
> @@ -360,28 +376,41 @@
>  #define XGMAC_TCEIE			BIT(0)
>  #define XGMAC_DMA_ECC_INT_STATUS	0x0000306c
>  #define XGMAC_DMA_DPP_INT_STATUS	0x00003074
> -#define XGMAC_DMA_CH_CONTROL(x)		(0x00003100 + (0x80 * (x)))
> +/* DMA per-channel registers */
> +#define XGMAC_DMA_CHAN_BASE_ADDR	0x00003100
> +#define XGMAC_DMA_CHAN_OFFSET		0x80
> +
> +static inline u32
> +xgmac_dma_chanx_base_addr(const struct dwxgmac_addrs *addrs, u32 x)
> +{
> +	u32 base =3D x & 1 ? addrs->dma_odd_chan_base :
> +			   addrs->dma_even_chan_base;
> +
> +	return base + x * addrs->dma_chan_offset;
> +}
> +
> +#define XGMAC_DMA_CH_CONTROL(a, x)		(xgmac_dma_chanx_base_addr(a, x))
>  #define XGMAC_SPH			BIT(24)
>  #define XGMAC_PBLx8			BIT(16)
> -#define XGMAC_DMA_CH_TX_CONTROL(x)	(0x00003104 + (0x80 * (x)))
> +#define XGMAC_DMA_CH_TX_CONTROL(a, x)		(xgmac_dma_chanx_base_addr(a, x) =
+ 0x04)
>  #define XGMAC_EDSE			BIT(28)
>  #define XGMAC_TxPBL			GENMASK(21, 16)
>  #define XGMAC_TSE			BIT(12)
>  #define XGMAC_OSP			BIT(4)
>  #define XGMAC_TXST			BIT(0)
> -#define XGMAC_DMA_CH_RX_CONTROL(x)	(0x00003108 + (0x80 * (x)))
> +#define XGMAC_DMA_CH_RX_CONTROL(a, x)		(xgmac_dma_chanx_base_addr(a, x) =
+ 0x08)
>  #define XGMAC_RxPBL			GENMASK(21, 16)
>  #define XGMAC_RBSZ			GENMASK(14, 1)
>  #define XGMAC_RXST			BIT(0)
> -#define XGMAC_DMA_CH_TxDESC_HADDR(x)	(0x00003110 + (0x80 * (x)))
> -#define XGMAC_DMA_CH_TxDESC_LADDR(x)	(0x00003114 + (0x80 * (x)))
> -#define XGMAC_DMA_CH_RxDESC_HADDR(x)	(0x00003118 + (0x80 * (x)))
> -#define XGMAC_DMA_CH_RxDESC_LADDR(x)	(0x0000311c + (0x80 * (x)))
> -#define XGMAC_DMA_CH_TxDESC_TAIL_LPTR(x)	(0x00003124 + (0x80 * (x)))
> -#define XGMAC_DMA_CH_RxDESC_TAIL_LPTR(x)	(0x0000312c + (0x80 * (x)))
> -#define XGMAC_DMA_CH_TxDESC_RING_LEN(x)		(0x00003130 + (0x80 * (x)))
> -#define XGMAC_DMA_CH_RxDESC_RING_LEN(x)		(0x00003134 + (0x80 * (x)))
> -#define XGMAC_DMA_CH_INT_EN(x)		(0x00003138 + (0x80 * (x)))
> +#define XGMAC_DMA_CH_TxDESC_HADDR(a, x)	(xgmac_dma_chanx_base_addr(a, x)=
 + 0x10)
> +#define XGMAC_DMA_CH_TxDESC_LADDR(a, x)	(xgmac_dma_chanx_base_addr(a, x)=
 + 0x14)
> +#define XGMAC_DMA_CH_RxDESC_HADDR(a, x)	(xgmac_dma_chanx_base_addr(a, x)=
 + 0x18)
> +#define XGMAC_DMA_CH_RxDESC_LADDR(a, x)	(xgmac_dma_chanx_base_addr(a, x)=
 + 0x1c)
> +#define XGMAC_DMA_CH_TxDESC_TAIL_LPTR(a, x)	(xgmac_dma_chanx_base_addr(a=
, x) + 0x24)
> +#define XGMAC_DMA_CH_RxDESC_TAIL_LPTR(a, x)	(xgmac_dma_chanx_base_addr(a=
, x) + 0x2c)
> +#define XGMAC_DMA_CH_TxDESC_RING_LEN(a, x)	(xgmac_dma_chanx_base_addr(a,=
 x) + 0x30)
> +#define XGMAC_DMA_CH_RxDESC_RING_LEN(a, x)	(xgmac_dma_chanx_base_addr(a,=
 x) + 0x34)
> +#define XGMAC_DMA_CH_INT_EN(a, x)		(xgmac_dma_chanx_base_addr(a, x) + 0x=
38)
>  #define XGMAC_NIE			BIT(15)
>  #define XGMAC_AIE			BIT(14)
>  #define XGMAC_RBUE			BIT(7)
> @@ -392,9 +421,9 @@
>  					XGMAC_RIE | XGMAC_TIE)
>  #define XGMAC_DMA_INT_DEFAULT_RX	(XGMAC_RIE)
>  #define XGMAC_DMA_INT_DEFAULT_TX	(XGMAC_TIE)
> -#define XGMAC_DMA_CH_Rx_WATCHDOG(x)	(0x0000313c + (0x80 * (x)))
> +#define XGMAC_DMA_CH_Rx_WATCHDOG(a, x)		(xgmac_dma_chanx_base_addr(a, x)=
 + 0x3c)
>  #define XGMAC_RWT			GENMASK(7, 0)
> -#define XGMAC_DMA_CH_STATUS(x)		(0x00003160 + (0x80 * (x)))
> +#define XGMAC_DMA_CH_STATUS(a, x)		(xgmac_dma_chanx_base_addr(a, x) + 0x=
60)
>  #define XGMAC_NIS			BIT(15)
>  #define XGMAC_AIS			BIT(14)
>  #define XGMAC_FBE			BIT(12)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 672842c360a2..af10db232091 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -218,6 +218,7 @@ static void dwxgmac2_prog_mtl_rx_algorithms(struct ma=
c_device_info *hw,
>  static void dwxgmac2_prog_mtl_tx_algorithms(struct mac_device_info *hw,
>  					    u32 tx_alg)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &hw->dwxgmac_addrs;
>  	void __iomem *ioaddr =3D hw->pcsr;
>  	bool ets =3D true;
>  	u32 value;
> @@ -245,11 +246,11 @@ static void dwxgmac2_prog_mtl_tx_algorithms(struct =
mac_device_info *hw,
> =20
>  	/* Set ETS if desired */
>  	for (i =3D 0; i < MTL_MAX_TX_QUEUES; i++) {
> -		value =3D readl(ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(i));
> +		value =3D readl(ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(addrs, i));
>  		value &=3D ~XGMAC_TSA;
>  		if (ets)
>  			value |=3D XGMAC_ETS;
> -		writel(value, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(i));
> +		writel(value, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(addrs, i));
>  	}
>  }
> =20
> @@ -257,9 +258,10 @@ static void dwxgmac2_set_mtl_tx_queue_weight(struct =
stmmac_priv *priv,
>  					     struct mac_device_info *hw,
>  					     u32 weight, u32 queue)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	void __iomem *ioaddr =3D hw->pcsr;
> =20
> -	writel(weight, ioaddr + XGMAC_MTL_TCx_QUANTUM_WEIGHT(queue));
> +	writel(weight, ioaddr + XGMAC_MTL_TCx_QUANTUM_WEIGHT(addrs, queue));
>  }
> =20
>  static void dwxgmac2_map_mtl_to_dma(struct mac_device_info *hw, u32 queu=
e,
> @@ -284,18 +286,19 @@ static void dwxgmac2_config_cbs(struct stmmac_priv =
*priv,
>  				u32 send_slope, u32 idle_slope,
>  				u32 high_credit, u32 low_credit, u32 queue)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	void __iomem *ioaddr =3D hw->pcsr;
>  	u32 value;
> =20
> -	writel(send_slope, ioaddr + XGMAC_MTL_TCx_SENDSLOPE(queue));
> -	writel(idle_slope, ioaddr + XGMAC_MTL_TCx_QUANTUM_WEIGHT(queue));
> -	writel(high_credit, ioaddr + XGMAC_MTL_TCx_HICREDIT(queue));
> -	writel(low_credit, ioaddr + XGMAC_MTL_TCx_LOCREDIT(queue));
> +	writel(send_slope, ioaddr + XGMAC_MTL_TCx_SENDSLOPE(addrs, queue));
> +	writel(idle_slope, ioaddr + XGMAC_MTL_TCx_QUANTUM_WEIGHT(addrs, queue));
> +	writel(high_credit, ioaddr + XGMAC_MTL_TCx_HICREDIT(addrs, queue));
> +	writel(low_credit, ioaddr + XGMAC_MTL_TCx_LOCREDIT(addrs, queue));
> =20
> -	value =3D readl(ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(queue));
> +	value =3D readl(ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(addrs, queue));
>  	value &=3D ~XGMAC_TSA;
>  	value |=3D XGMAC_CC | XGMAC_CBS;
> -	writel(value, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(queue));
> +	writel(value, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(addrs, queue));
>  }
> =20
>  static void dwxgmac2_dump_regs(struct mac_device_info *hw, u32 *reg_spac=
e)
> @@ -347,18 +350,19 @@ static int dwxgmac2_host_irq_status(struct stmmac_p=
riv *priv,
>  static int dwxgmac2_host_mtl_irq_status(struct stmmac_priv *priv,
>  					struct mac_device_info *hw, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	void __iomem *ioaddr =3D hw->pcsr;
>  	int ret =3D 0;
>  	u32 status;
> =20
>  	status =3D readl(ioaddr + XGMAC_MTL_INT_STATUS);
>  	if (status & BIT(chan)) {
> -		u32 chan_status =3D readl(ioaddr + XGMAC_MTL_QINT_STATUS(chan));
> +		u32 chan_status =3D readl(ioaddr + XGMAC_MTL_QINT_STATUS(addrs, chan));
> =20
>  		if (chan_status & XGMAC_RXOVFIS)
>  			ret |=3D CORE_IRQ_MTL_RX_OVERFLOW;
> =20
> -		writel(~0x0, ioaddr + XGMAC_MTL_QINT_STATUS(chan));
> +		writel(~0x0, ioaddr + XGMAC_MTL_QINT_STATUS(addrs, chan));
>  	}
> =20
>  	return ret;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c b/drivers=
/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> index 078e7c1c58ca..a88b4ec6be19 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> @@ -48,13 +48,14 @@ static void dwxgmac2_dma_init_chan(struct stmmac_priv=
 *priv,
>  				   void __iomem *ioaddr,
>  				   struct stmmac_dma_cfg *dma_cfg, u32 chan)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_CONTROL(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_CONTROL(addrs, chan));
> =20
>  	if (dma_cfg->pblx8)
>  		value |=3D XGMAC_PBLx8;
> =20
> -	writel(value, ioaddr + XGMAC_DMA_CH_CONTROL(chan));
> -	writel(XGMAC_DMA_INT_DEFAULT_EN, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_CONTROL(addrs, chan));
> +	writel(XGMAC_DMA_INT_DEFAULT_EN, ioaddr + XGMAC_DMA_CH_INT_EN(addrs, ch=
an));
>  }
> =20
>  static void dwxgmac2_dma_init_rx_chan(struct stmmac_priv *priv,
> @@ -62,15 +63,16 @@ static void dwxgmac2_dma_init_rx_chan(struct stmmac_p=
riv *priv,
>  				      struct stmmac_dma_cfg *dma_cfg,
>  				      dma_addr_t phy, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 rxpbl =3D dma_cfg->rxpbl ?: dma_cfg->pbl;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  	value =3D u32_replace_bits(value, rxpbl, XGMAC_RxPBL);
> -	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
> =20
> -	writel(upper_32_bits(phy), ioaddr + XGMAC_DMA_CH_RxDESC_HADDR(chan));
> -	writel(lower_32_bits(phy), ioaddr + XGMAC_DMA_CH_RxDESC_LADDR(chan));
> +	writel(upper_32_bits(phy), ioaddr + XGMAC_DMA_CH_RxDESC_HADDR(addrs, ch=
an));
> +	writel(lower_32_bits(phy), ioaddr + XGMAC_DMA_CH_RxDESC_LADDR(addrs, ch=
an));
>  }
> =20
>  static void dwxgmac2_dma_init_tx_chan(struct stmmac_priv *priv,
> @@ -78,15 +80,16 @@ static void dwxgmac2_dma_init_tx_chan(struct stmmac_p=
riv *priv,
>  				      struct stmmac_dma_cfg *dma_cfg,
>  				      dma_addr_t phy, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 txpbl =3D dma_cfg->txpbl ?: dma_cfg->pbl;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
>  	value =3D u32_replace_bits(value, txpbl, XGMAC_TxPBL);
> -	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
> -	writel(upper_32_bits(phy), ioaddr + XGMAC_DMA_CH_TxDESC_HADDR(chan));
> -	writel(lower_32_bits(phy), ioaddr + XGMAC_DMA_CH_TxDESC_LADDR(chan));
> +	writel(upper_32_bits(phy), ioaddr + XGMAC_DMA_CH_TxDESC_HADDR(addrs, ch=
an));
> +	writel(lower_32_bits(phy), ioaddr + XGMAC_DMA_CH_TxDESC_LADDR(addrs, ch=
an));
>  }
> =20
>  static void dwxgmac2_dma_axi(void __iomem *ioaddr, struct stmmac_axi *ax=
i)
> @@ -121,14 +124,15 @@ static void dwxgmac2_dma_dump_regs(struct stmmac_pr=
iv *priv,
>  {
>  	int i;
> =20
> -	for (i =3D (XGMAC_DMA_MODE / 4); i < XGMAC_REGSIZE; i++)
> +	for (i =3D XGMAC_DMA_MODE / 4; i < XGMAC_REGSIZE; i++)
>  		reg_space[i] =3D readl(ioaddr + i * 4);
>  }
> =20
>  static void dwxgmac2_dma_rx_mode(struct stmmac_priv *priv, void __iomem =
*ioaddr,
>  				 int mode, u32 channel, int fifosz, u8 qmode)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_MTL_RXQ_OPMODE(channel));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_MTL_RXQ_OPMODE(addrs, channel));
>  	unsigned int rqs =3D fifosz / 256 - 1;
>  	unsigned int rtc;
> =20
> @@ -150,7 +154,7 @@ static void dwxgmac2_dma_rx_mode(struct stmmac_priv *=
priv, void __iomem *ioaddr,
>  	value =3D u32_replace_bits(value, rqs, XGMAC_RQS);
> =20
>  	if ((fifosz >=3D 4096) && (qmode !=3D MTL_QUEUE_AVB)) {
> -		u32 flow =3D readl(ioaddr + XGMAC_MTL_RXQ_FLOW_CONTROL(channel));
> +		u32 flow =3D readl(ioaddr + XGMAC_MTL_RXQ_FLOW_CONTROL(addrs, channel)=
);
>  		unsigned int rfd, rfa;
> =20
>  		value |=3D XGMAC_EHFC;
> @@ -179,16 +183,17 @@ static void dwxgmac2_dma_rx_mode(struct stmmac_priv=
 *priv, void __iomem *ioaddr,
>  		flow =3D u32_replace_bits(flow, rfd, XGMAC_RFD);
>  		flow =3D u32_replace_bits(flow, rfa, XGMAC_RFA);
> =20
> -		writel(flow, ioaddr + XGMAC_MTL_RXQ_FLOW_CONTROL(channel));
> +		writel(flow, ioaddr + XGMAC_MTL_RXQ_FLOW_CONTROL(addrs, channel));
>  	}
> =20
> -	writel(value, ioaddr + XGMAC_MTL_RXQ_OPMODE(channel));
> +	writel(value, ioaddr + XGMAC_MTL_RXQ_OPMODE(addrs, channel));
>  }
> =20
>  static void dwxgmac2_dma_tx_mode(struct stmmac_priv *priv, void __iomem =
*ioaddr,
>  				 int mode, u32 channel, int fifosz, u8 qmode)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_MTL_TXQ_OPMODE(channel));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_MTL_TXQ_OPMODE(addrs, channel));
>  	unsigned int tqs =3D fifosz / 256 - 1;
>  	unsigned int ttc, txqen;
> =20
> @@ -226,45 +231,48 @@ static void dwxgmac2_dma_tx_mode(struct stmmac_priv=
 *priv, void __iomem *ioaddr,
>  	value =3D u32_replace_bits(value, txqen, XGMAC_TXQEN);
>  	value =3D u32_replace_bits(value, tqs, XGMAC_TQS);
> =20
> -	writel(value, ioaddr +  XGMAC_MTL_TXQ_OPMODE(channel));
> +	writel(value, ioaddr +  XGMAC_MTL_TXQ_OPMODE(addrs, channel));
>  }
> =20
>  static void dwxgmac2_enable_dma_irq(struct stmmac_priv *priv,
>  				    void __iomem *ioaddr, u32 chan,
>  				    bool rx, bool tx)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(addrs, chan));
> =20
>  	if (rx)
>  		value |=3D XGMAC_DMA_INT_DEFAULT_RX;
>  	if (tx)
>  		value |=3D XGMAC_DMA_INT_DEFAULT_TX;
> =20
> -	writel(value, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_INT_EN(addrs, chan));
>  }
> =20
>  static void dwxgmac2_disable_dma_irq(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, u32 chan,
>  				     bool rx, bool tx)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(addrs, chan));
> =20
>  	if (rx)
>  		value &=3D ~XGMAC_DMA_INT_DEFAULT_RX;
>  	if (tx)
>  		value &=3D ~XGMAC_DMA_INT_DEFAULT_TX;
> =20
> -	writel(value, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_INT_EN(addrs, chan));
>  }
> =20
>  static void dwxgmac2_dma_start_tx(struct stmmac_priv *priv,
>  				  void __iomem *ioaddr, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
>  	value |=3D XGMAC_TXST;
> -	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
>  	value =3D readl(ioaddr + XGMAC_TX_CONFIG);
>  	value |=3D XGMAC_CONFIG_TE;
> @@ -274,11 +282,12 @@ static void dwxgmac2_dma_start_tx(struct stmmac_pri=
v *priv,
>  static void dwxgmac2_dma_stop_tx(struct stmmac_priv *priv, void __iomem =
*ioaddr,
>  				 u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
>  	value &=3D ~XGMAC_TXST;
> -	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
>  	value =3D readl(ioaddr + XGMAC_TX_CONFIG);
>  	value &=3D ~XGMAC_CONFIG_TE;
> @@ -288,11 +297,12 @@ static void dwxgmac2_dma_stop_tx(struct stmmac_priv=
 *priv, void __iomem *ioaddr,
>  static void dwxgmac2_dma_start_rx(struct stmmac_priv *priv,
>  				  void __iomem *ioaddr, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  	value |=3D XGMAC_RXST;
> -	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
> =20
>  	value =3D readl(ioaddr + XGMAC_RX_CONFIG);
>  	value |=3D XGMAC_CONFIG_RE;
> @@ -302,11 +312,12 @@ static void dwxgmac2_dma_start_rx(struct stmmac_pri=
v *priv,
>  static void dwxgmac2_dma_stop_rx(struct stmmac_priv *priv, void __iomem =
*ioaddr,
>  				 u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  	value &=3D ~XGMAC_RXST;
> -	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  }
> =20
>  static int dwxgmac2_dma_interrupt(struct stmmac_priv *priv,
> @@ -314,9 +325,10 @@ static int dwxgmac2_dma_interrupt(struct stmmac_priv=
 *priv,
>  				  struct stmmac_extra_stats *x, u32 chan,
>  				  u32 dir)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	struct stmmac_pcpu_stats *stats =3D this_cpu_ptr(priv->xstats.pcpu_stat=
s);
> -	u32 intr_status =3D readl(ioaddr + XGMAC_DMA_CH_STATUS(chan));
> -	u32 intr_en =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +	u32 intr_status =3D readl(ioaddr + XGMAC_DMA_CH_STATUS(addrs, chan));
> +	u32 intr_en =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(addrs, chan));
>  	int ret =3D 0;
> =20
>  	if (dir =3D=3D DMA_DIR_RX)
> @@ -355,7 +367,7 @@ static int dwxgmac2_dma_interrupt(struct stmmac_priv =
*priv,
>  	}
> =20
>  	/* Clear interrupts */
> -	writel(intr_en & intr_status, ioaddr + XGMAC_DMA_CH_STATUS(chan));
> +	writel(intr_en & intr_status, ioaddr + XGMAC_DMA_CH_STATUS(addrs, chan)=
);
> =20
>  	return ret;
>  }
> @@ -504,105 +516,120 @@ static int dw25gmac_get_hw_feature(void __iomem *=
ioaddr,
>  static void dwxgmac2_rx_watchdog(struct stmmac_priv *priv, void __iomem =
*ioaddr,
>  				 u32 riwt, u32 queue)
>  {
> -	writel(riwt & XGMAC_RWT, ioaddr + XGMAC_DMA_CH_Rx_WATCHDOG(queue));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +
> +	writel(riwt & XGMAC_RWT, ioaddr + XGMAC_DMA_CH_Rx_WATCHDOG(addrs, queue=
));
>  }
> =20
>  static void dwxgmac2_set_rx_ring_len(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, u32 len, u32 chan)
>  {
> -	writel(len, ioaddr + XGMAC_DMA_CH_RxDESC_RING_LEN(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +
> +	writel(len, ioaddr + XGMAC_DMA_CH_RxDESC_RING_LEN(addrs, chan));
>  }
> =20
>  static void dwxgmac2_set_tx_ring_len(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, u32 len, u32 chan)
>  {
> -	writel(len, ioaddr + XGMAC_DMA_CH_TxDESC_RING_LEN(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +
> +	writel(len, ioaddr + XGMAC_DMA_CH_TxDESC_RING_LEN(addrs, chan));
>  }
> =20
>  static void dwxgmac2_set_rx_tail_ptr(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, u32 ptr, u32 chan)
>  {
> -	writel(ptr, ioaddr + XGMAC_DMA_CH_RxDESC_TAIL_LPTR(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +
> +	writel(ptr, ioaddr + XGMAC_DMA_CH_RxDESC_TAIL_LPTR(addrs, chan));
>  }
> =20
>  static void dwxgmac2_set_tx_tail_ptr(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, u32 ptr, u32 chan)
>  {
> -	writel(ptr, ioaddr + XGMAC_DMA_CH_TxDESC_TAIL_LPTR(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +
> +	writel(ptr, ioaddr + XGMAC_DMA_CH_TxDESC_TAIL_LPTR(addrs, chan));
>  }
> =20
>  static void dwxgmac2_enable_tso(struct stmmac_priv *priv, void __iomem *=
ioaddr,
>  				bool en, u32 chan)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
>  	if (en)
>  		value |=3D XGMAC_TSE;
>  	else
>  		value &=3D ~XGMAC_TSE;
> =20
> -	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
>  }
> =20
>  static void dwxgmac2_qmode(struct stmmac_priv *priv, void __iomem *ioadd=
r,
>  			   u32 channel, u8 qmode)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_MTL_TXQ_OPMODE(channel));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_MTL_TXQ_OPMODE(addrs, channel));
>  	u32 flow =3D readl(ioaddr + XGMAC_RX_FLOW_CTRL);
>  	unsigned int txqen;
> =20
>  	if (qmode !=3D MTL_QUEUE_AVB) {
>  		txqen =3D 0x2;
> -		writel(0, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(channel));
> +		writel(0, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(addrs, channel));
>  	} else {
>  		txqen =3D 0x1;
>  		writel(flow & (~XGMAC_RFE), ioaddr + XGMAC_RX_FLOW_CTRL);
>  	}
> =20
>  	value =3D u32_replace_bits(value, txqen, XGMAC_TXQEN);
> -	writel(value, ioaddr +  XGMAC_MTL_TXQ_OPMODE(channel));
> +	writel(value, ioaddr +  XGMAC_MTL_TXQ_OPMODE(addrs, channel));
>  }
> =20
>  static void dwxgmac2_set_bfsize(struct stmmac_priv *priv, void __iomem *=
ioaddr,
>  				int bfsize, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value;
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  	value =3D u32_replace_bits(value, bfsize, XGMAC_RBSZ);
> -	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_RX_CONTROL(addrs, chan));
>  }
> =20
>  static void dwxgmac2_enable_sph(struct stmmac_priv *priv, void __iomem *=
ioaddr,
>  				bool en, u32 chan)
>  {
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	u32 value =3D readl(ioaddr + XGMAC_RX_CONFIG);
> =20
>  	value &=3D ~XGMAC_CONFIG_HDSMS;
>  	value |=3D XGMAC_CONFIG_HDSMS_256; /* Segment max 256 bytes */
>  	writel(value, ioaddr + XGMAC_RX_CONFIG);
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_CONTROL(chan));
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_CONTROL(addrs, chan));
>  	if (en)
>  		value |=3D XGMAC_SPH;
>  	else
>  		value &=3D ~XGMAC_SPH;
> -	writel(value, ioaddr + XGMAC_DMA_CH_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_CONTROL(addrs, chan));
>  }
> =20
>  static int dwxgmac2_enable_tbs(struct stmmac_priv *priv, void __iomem *i=
oaddr,
>  			       bool en, u32 chan)
>  {
> -	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
> +	u32 value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
>  	if (en)
>  		value |=3D XGMAC_EDSE;
>  	else
>  		value &=3D ~XGMAC_EDSE;
> =20
> -	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));
> +	writel(value, ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan));
> =20
> -	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan)) & XGMAC_EDSE;
> +	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(addrs, chan)) & XGMAC_=
EDSE;
>  	if (en && !value)
>  		return -EIO;
> =20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/eth=
ernet/stmicro/stmmac/hwif.c
> index 5594fbadf219..f893d6265e76 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -391,6 +391,38 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
>  	mac->est =3D mac->est ? : entry->est;
>  	mac->vlan =3D mac->vlan ? : entry->vlan;
> =20
> +	if (priv->plat->dwmac4_addrs && priv->plat->dwxgmac_addrs) {
> +		dev_err(priv->device,
> +			"GMAC4 and XGMAC address maps cannot both be set\n");
> +		return -EINVAL;
> +	}
> +
> +	if (core_type =3D=3D DWMAC_CORE_XGMAC) {
> +		const struct dwxgmac_addrs *addrs =3D priv->plat->dwxgmac_addrs;
> +
> +		mac->dwxgmac_addrs.dma_even_chan_base =3D
> +			XGMAC_DMA_CHAN_BASE_ADDR;
> +		mac->dwxgmac_addrs.dma_odd_chan_base =3D
> +			XGMAC_DMA_CHAN_BASE_ADDR;
> +		mac->dwxgmac_addrs.dma_chan_offset =3D XGMAC_DMA_CHAN_OFFSET;
> +		mac->dwxgmac_addrs.mtl_chan_base =3D XGMAC_MTL_CHAN_BASE_ADDR;
> +		mac->dwxgmac_addrs.mtl_chan_offset =3D XGMAC_MTL_CHAN_OFFSET;
> +		if (addrs) {
> +			struct dwxgmac_addrs *layout =3D &mac->dwxgmac_addrs;
> +
> +			layout->dma_even_chan_base =3D addrs->dma_even_chan_base ?:
> +				layout->dma_even_chan_base;
> +			layout->dma_odd_chan_base =3D addrs->dma_odd_chan_base ?:
> +				layout->dma_even_chan_base;
> +			layout->dma_chan_offset =3D addrs->dma_chan_offset ?:
> +				layout->dma_chan_offset;
> +			layout->mtl_chan_base =3D addrs->mtl_chan_base ?:
> +				layout->mtl_chan_base;
> +			layout->mtl_chan_offset =3D addrs->mtl_chan_offset ?:
> +				layout->mtl_chan_offset;
> +		}
> +	}
> +
>  	priv->hw =3D mac;
>  	priv->fpe_cfg.reg =3D entry->regs.fpe_reg;
>  	priv->ptpaddr =3D priv->ioaddr + entry->regs.ptp_off;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c b/drivers/n=
et/ethernet/stmicro/stmmac/stmmac_fpe.c
> index b6b5ef7c8fc4..ebd18b26f214 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
> @@ -260,14 +260,15 @@ int dwxgmac3_fpe_map_preemption_class(struct net_de=
vice *ndev,
>  {
>  	u32 val, offset, count, preemptible_txqs =3D 0;
>  	struct stmmac_priv *priv =3D netdev_priv(ndev);
> +	const struct dwxgmac_addrs *addrs =3D &priv->hw->dwxgmac_addrs;
>  	int num_tc =3D netdev_get_num_tc(ndev);
> =20
>  	if (!num_tc) {
>  		/* Restore default TC:Queue mapping */
>  		for (u32 i =3D 0; i < priv->plat->tx_queues_to_use; i++) {
> -			val =3D readl(priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(i));
> +			val =3D readl(priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(addrs, i));
>  			writel(u32_replace_bits(val, i, XGMAC_Q2TCMAP),
> -			       priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(i));
> +			       priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(addrs, i));
>  		}
>  	}
> =20
> @@ -288,9 +289,9 @@ int dwxgmac3_fpe_map_preemption_class(struct net_devi=
ce *ndev,
>  			preemptible_txqs |=3D GENMASK(offset + count - 1, offset);
> =20
>  		for (u32 i =3D 0; i < count; i++) {
> -			val =3D readl(priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(offset + i));
> +			val =3D readl(priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(addrs, offset + i));
>  			writel(u32_replace_bits(val, tc, XGMAC_Q2TCMAP),
> -			       priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(offset + i));
> +			       priv->ioaddr + XGMAC_MTL_TXQ_OPMODE(addrs, offset + i));
>  		}
>  	}
> =20
> diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> index fc7f468b8e10..eef2473e1e8c 100644
> --- a/include/linux/stmmac.h
> +++ b/include/linux/stmmac.h
> @@ -189,6 +189,11 @@ struct dwmac4_addrs {
>  };
> =20
>  struct dwxgmac_addrs {
> +	u32 dma_even_chan_base;
> +	u32 dma_odd_chan_base;
> +	u32 dma_chan_offset;
> +	u32 mtl_chan_base;
> +	u32 mtl_chan_offset;
>  	u32 timestamp_base;
>  };
> =20
>=20
> --=20
> 2.34.1
>=20

--cE/xhcnbV5HpnzaN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywBrAAKCRA6cBh0uS2t
rMPJAP9HgmWtV4sE1o16R7fRAHJCDs0TGOg60J+GqV46bGpqCAEA1pdcHDfpaiwQ
HccH/lysHqNnce9sCj/YyxbAfSzL5g0=
=SU4/
-----END PGP SIGNATURE-----

--cE/xhcnbV5HpnzaN--
