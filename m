Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585747;
	b=zu3G2UgmU2jIBMsUyCmhrGCJyz5IUcnNZvieen6gAiXamB+82S6MC5xX9Ww2TOLblBzj
	 CcIXhCifuvSdp0ESQ1NsVUGhg8N3SNALeK/9yv3oEAZy0niYV/aWUYLI4ZKYd1L+b4oi8
	 O+75lGoqXDqrNm9dVex/NqZ2vXXrlsrRk2Pm825Lb1xGo4/hTqhCqtBwY1CLLtLkm2yDC
	 PVS3erCkLk0YiH6TTs0S9G5cB0ewiDuYLq9IHe7whKy+ubNPY+ZLjEZAVvuD6IgtZv4Rb
	 2n3Wg3kuqO9O0uDwaHMQWyqnb/lASzS0Qou09HJFc7ATN9qUhylIwUvkA0q2hHTPh5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
	b=zAghiB1SKZ3b6w9uBbUtOKesYa0D0Nupp4XgE2Pq6RiHHwdx8owyP4tqo9UnbZzXBVvO
	 mJ/8ljZcoUibRaWM3yUTEnmuFqake6phZ8uDTq1zX0pTAorIpwR1cDYm0kiEqnjWBR7lF
	 jDZdjer2xEIc7ioggZdL7+o3iQWMPqa3lNxOz6Y0Yr0VDFw6nXtNZK6wQL/amu1qzqaoq
	 yRHSok2tte5Dvu82VZGkCjmq733k+ur2kBiLdEqzTHQkpIiOufAVe1BH+txm0Its5qfus
	 klwABc6soBmWvxCPpEuLgLXF/o2O416Dvt8XAosm3YPA1gYRgM/uGcwERGGwetn2cGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gckvxozG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NSuS8/zo";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE1C606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE1C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gckvxozG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSuS8/zo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6xY479389
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:22:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=; b=gckvxozGScxN1Vfn
	DdzjegSFjgdIvSySF+yZed5VUWkUxq9gFz+7ppBeBcOqER/pGkuArUaLnyE6LSFq
	kT4Zh2xLySoMxPgzpx5XMr0S4yNTL/m/C01ytH7ZuFYWzbIyF+9ws/fKW//PA3Rz
	XLmOtib7sRcnXj54YtIERgfTIou5EzQZGUK+VkvCvE+2ugCusuAEbVaLJM/HO5yw
	x1RRQp3YSjEfdfA02Z80cnpWTA42ruHHVyMMK9XRCqgqZtpRoFT8i1sS3/Mh/+3U
	gvO2qyvOrZcZ1a/Ddagdoj5G7XStvTT8MaWkmlqMjzdkLfWwVm3TlQJBlQYE7RGJ
	Mq9yQQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7haxay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:22:25 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so24445695ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585744; x=1798190544; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
        b=NSuS8/zoEE7iSgIVyu/IMj+/4inWaCLJJ9EcsiNJ4V5Qj9kQnYdGmlDxf6JH/aSi/z
         sYVA4ElgtIzDPziETh+9C85fMNzk0jeaJ93xrYvQsWc6OIWiLcy+rZ6YGRN83S1tJArQ
         mzlJWoYyYxJ5Wo52ZySWXI9dL3rRuoq51ekPYQuU+pxO5g3Z3L4+jr8VdZ2tnPlcu8KK
         Xq9qjzhL6PrnGDuNUV4r2r8jsbUohH8vX+diNYYP09LztWdVO3ubA5gRJr3mBRmEkmEx
         OLYZeEDZ5aF650EQqm8tWvSBDZj4vDRrskJcqYZ2ZuiY7i4poQhrP0oXYFHpaRJ3XOs5
         zC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585744; x=1798190544;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
        b=1UDUOs/6WCm7mAbOxnxceHQfKnzfN0xfIah1Id+alTziMuHAux93JMHO8unCAAS6Hg
         Fe8Qd7o4v7BIFIi2xAUjzNXi1deiEUn9eI2J8zbY03Se+7ty4j8l/crAYnN06jmeHvQH
         IzRjcv660jClf67fgPAOvZY96BeNESF737IP3YK/MLM4k5NY54MhkIgSQBQQtSDD9hCH
         fwb1LXpAWF9Qb5TKOxNQu1rSC1pI6kLHhrxAr6Ml/a3IyWlzsVinALJeM1DDvtOYdZDA
         6XO42kgHLJ7aTxudUy9wxJauzX64lHnohbTpSGByE9AsHmd5DDhjQnWvGRV2eq9Vn6DD
         +xwQ==
X-Forwarded-Encrypted: i=1; AL+hErFrHyBioMlrQCx3/xjTxUHOL1m21xxKyL+QxY7ZfPqeEiIIFXuyf2VK96kIgbkbGrRBSlWi/VNkzoRZsRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUsjkabjL4x9GZpXWiJJfKdKPHSf09964XWBKSC6o4Gf7ZIHYK
	Zz3Y4ePVU6+K6DX0kLRsnIMplw3MNStyahG1Hdv7cuIBIGg+xGatbLehTiVdSdtaMQdNayeBXEH
	KmteHctlBjGHpknLRQo1oEuirkgqblmPvhNklqO2kfaP1XE/hdjqNwU+ykwhRtsdRuTM=
X-Gm-Gg: AZFdTZfYBstqIojPEYfWe09UZOg8bWUqfVTR2ybESE1V+bFmiJhbIkHQhZI+8xcJv33
	I6wAKVPfGciirnRhmkmConX/YuI2s1u3JZAJ6QWmgG6TEGLdJnjJ3TlNFHBne2wzCAQBzYMOwCz
	vs2r73jfcM43PtfO09NxXdcY+O1dNMmiBoPTlWIAjaq4s5zS7JtYxx7rt1V+D360WH/9xoP9p+F
	j2g2pnAsJOZHT7zBnR/Ax2FB+GIe2f/Hmp02X6cccVAArYTdlBMPCdGkcV9QtNYkHxeZ80MuzEZ
	v6Hj0dQF9sJAFnNZ/1yY8ScX6Nphyr7vPZHjwwpzfsiCugS3rqtwcFmu+gWPyV23af+YGZmx/6q
	MWyz12BLgZK+PNcs6UAgPSfxWEN3LgkkX9+3iDEQKTLVpWjTVyS1RNrg4OhN+8+/8vXAxRROT
X-Received: by 2002:a17:90b:28d0:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b98f6b8b32mr1415345a91.49.1797585744225;
        Fri, 18 Dec 2026 01:22:24 -0800 (PST)
X-Received: by 2002:a17:90b:28d0:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b98f6b8b32mr1415284a91.49.1797585743535;
        Fri, 18 Dec 2026 01:22:23 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm20930834a91.2.2026.12.18.01.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:22:23 -0800 (PST)
Date: Fri, 18 Dec 2026 14:52:11 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch,
        hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
        andersson@kernel.org, konradybcio@kernel.org,
        alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
        joabreu@synopsys.com, maxime.chevallier@bootlin.com,
        mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
Message-ID: <ayT7Q5CEspGcgj9b@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
 <179753000402.3147.6549717750969515177@kernel.org>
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
In-Reply-To: <179753000402.3147.6549717750969515177@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXwXliKEAmEPEL
 sUd6Yudm+KYEtxWDnGIJJe6T+uHxomU+wkPpLsBXtY3XVtGuD8oNJ1SYWbHpPr6R8S1LaHUgbOJ
 r9vGDaH+flUQbhDw+KC3BDjbFlRwIdxkaMMWhaqTm8DnFNUSMScQmefrhU4ESaBr7YJeUlqg6dE
 x0Kvfsw8HY+VvOBqC4P7VUXxhgdxi+RbEHc3TFUfcrLDy+YO21QN3JgPwzd6aOZsVvBe7g759s0
 tWzd+LKMN3ekwpE/U7tzHsKRknTOlfeJinkUhM/1cT40afKkZ7LMB+AXxSiYPlkxu6YihhCr8xa
 f+3mGDecgfTUm9sIbmxe+NtKisZ/I/EAYmEtk9EtPR6X7KrNSU+lHCMclMQhCtplsKQU6lFchJe
 bHcnSxhUDpOUdDNSYIdhYOARDqHRK8GWTcKagTwp2P7db5YRJvs9DcOwKounfkVBYFY5DFa6Whz
 QTHihzsdYGR1pATtIXA==
X-Proofpoint-ORIG-GUID: gkXBgN8Vf8Bc9-HHf5CQZPvFM3Y4sHHs
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24fb51 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=gPLMXtZiQuq0WBafkTYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX8s4bRTD69m1Y
 CpdJVBKb/ZyKjznO9uqqcgyRTj97EtlDNvTrSsHlzsBJjiasrx54g4zjNUKL8OBpFppGiVx9R82
 PfJsss800v41p/uLej5ygebJqTwWJ8s=
X-Proofpoint-GUID: gkXBgN8Vf8Bc9-HHf5CQZPvFM3Y4sHHs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On Thu, Dec 17, 2026 at 05:53:24PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] After this patch, the first 1G link-up after probe runs the
>   RGMII DLL lock and DDR calibration while link_clk is still at 5 MHz…
> 
> --
> 
> net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
> 
> At probe, this patch sets the RGMII link clock using SPEED_10 instead of
> SPEED_1000, so the source clock is not left at 250 MHz before a link
> comes up. The commit message says that set_clk_tx_rate raises the rate
> once a link is up, and that DLL locking does not depend on the current
> clock rate.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d14bfbcabbdff..3c5b0acbb2dd4 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
> >  	if (ret)
> >  		return ret;
> >  
> > -	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
> > +	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
> 
> [Severity: Medium]
> After this change, does the first 1G link-up after probe lock and
> calibrate the RGMII DLL while link_clk is still at 5 MHz instead of
> 250 MHz?
> 
> In stmmac_mac_link_up(), fix_mac_speed() runs before set_clk_tx_rate():
> 
> stmmac_mac_link_up() {
>     ...
> 	if (priv->plat->fix_mac_speed)
> 		priv->plat->fix_mac_speed(priv->plat->bsp_priv, interface,
> 					  speed, mode);
>     ...
> 	if (priv->plat->set_clk_tx_rate) {
> 		ret = priv->plat->set_clk_tx_rate(priv->plat->bsp_priv,
>     ...
> }
> 
> For SPEED_1000, ethqos_fix_mac_speed_rgmii() resets the DLL, sets DLL_EN
> and CK_OUT_EN, and polls for lock:
> 
> 		if (read_poll_timeout_atomic(rgmii_readl, val,
> 					     val & SDC4_STATUS_DLL_LOCK,
> 					     1000, 1000000, true,
> 					     ethqos, SDC4_STATUS))
> 			dev_err(dev, "Timeout while waiting for DLL lock\n");
> 	}
> 
> 	if (speed == SPEED_1000)
> 		ethqos_dll_configure(ethqos);
> 
> ethqos_dll_configure() enables CDR, polls CK_OUT_EN twice and sets
> DDR_CAL_EN. On non-GE3 parts it also hard-codes MCLK_FREQ_CALC to 26.
> With a 19.2 MHz XO, that value corresponds to an mclk of about 125 MHz:
> 
> 	rgmii_updatel(ethqos, SDCC_DLL_CONFIG2_MCLK_FREQ_CALC,
> 		      FIELD_PREP(SDCC_DLL_CONFIG2_MCLK_FREQ_CALC, 26),
> 		      SDCC_HC_REG_DLL_CONFIG2);
> 
> The clock only moves to 250 MHz afterwards, in set_clk_tx_rate(). Nothing
> resets, re-locks or recalibrates the DLL after that.
> 
> Before this patch the probe rate was 250 MHz, so the normal boot to 1G
> path locked the DLL at the rate it then runs at. Only a runtime 10/100 to
> 1G change went through the low-clock path.
> 
> The commit message says:
> 
>     The DLL locking is not affected by the current clock rate. This has
>     been confirmed with actual hardware testing as well as the fact that
>     the existing code performs the DLL lock first before changing the clock
>     rate when the link speed changes.
> 
> The ordering it relies on seems fairly recent. Commit 9192320a65b7 ("net:
> stmmac: qcom-ethqos: convert to set_clk_tx_rate() method") removed
> ethqos_update_link_clk() from ethqos_fix_mac_speed(). Before that commit
> the link clock was set before ethqos_configure() ran the DLL init.
> 
> Which platforms did the hardware testing cover? The existing RGMII users
> (qcs404 emac_v2_3_0, sm8150 emac_v2_1_0, sc8280xp emac_v3_0_0 and sa8775p
> emac_v4_0_0) all run the full DLL lock sequence. The new QCS615 and
> Shikra entries later in this series set phy_managed_delays. In RGMII_ID
> mode they skip the DLL entirely through ethqos_configure_rgmii_id().
> 
> No later patch in the series appears to change this. SPEED_10 stays the
> probe rate, and fix_mac_speed() still runs before set_clk_tx_rate().
> 
> If a variant's DLL runs from link_clk and cannot lock at 5 MHz, each
> read_poll_timeout_atomic() call could busy-wait for up to 1 s and then
> only log an error. That is up to about 3 s per link-up. The DLL and CDR
> could also end up tuned for the wrong frequency at 1G.
> 
> Would it be safer to set link_clk to the target rate before the DLL init
> in fix_mac_speed(), as the driver did before commit 9192320a65b7? Another
> option would be to re-run the DLL init after the rate change.
> 
> >  	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> >  	ethqos_set_func_clk_en(ethqos);
> >
> 

This ordering is not introduced by this patch. The stmmac core calls
fix_mac_speed() before set_clk_tx_rate() on every link-speed
transition. Consequently, an existing platform switching from 10 Mbps
to 1 Gbps already performs the 1 Gbps DLL lock and calibration while
link_clk is still at the previous 10 Mbps rate.

Initialising the probe-time clock at SPEED_10 merely makes the first 1
Gbps link-up follow that existing transition path. The DLL locking
sequence does not require link_clk to have already been changed to the
final 1 Gbps rate, so no reordering or second DLL initialization is
needed.

	Ayaan
