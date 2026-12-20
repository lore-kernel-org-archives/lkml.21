Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769177;
	b=w4pICNdACkBSnGGXYjgtNcFYnuEO/Qd9CLW7R3hhOHAwhPdVwFqLKdqFJYKC43Hsu3Wl
	 TIaDuI8ory65fS/Dqw9hzO61C0HxbsJHkDXKlYI2ZCdzw1JjN6RH75vv7ILH55YNr0d16
	 GXo8XXJw/Q1zYOY7/weNe8AlYu9lENQBwm31K5N8zs1HaSkHLpBlDcS9mYmlvJ6KjwBD9
	 K1FXFBE57Jm7Jz6W/MLOQWCym3XbFH4qHW3l/kHTUGkjDXA6O+Q431iRF8eoGZ4DJLb3q
	 g6qxdfiAT1/cc34AlzzQ5aGdevayNLSOSJUW43K/FzyLSazYr+uwlpovINLtOCDn2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
	b=CdEGVXTecSKhnLIq6siXfRn5j3g/yVQ00+CVToMMUQ269Dci7th/Jne0CefoIWc61+Mv
	 IoxIwOMJ8qWh5YSxpbbveOQCzwluIWuCZXWwYNiunDgDZl2ZyynXIz7q1MrmLprkhte+J
	 EPiV4w7llYGA0OZYfuOiiEB/aH+svKBZGlJVHObzNa49llkNTh5S/2SwMWQeCBmabgn1p
	 CEvVK0iSXhtzmkjeQWB4P4nhq4Pi6Vbs5jdq6RSz9tfrekF48tjeg3C4gD2rw+2QUd7oc
	 ROYvcJyRwfn81HTMVCLXL4lpZqXanHMGMEofX7pUNzdkcqYAEk+vE3vbsms7crxBvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UxAgkhSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD8Eyl2e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081BE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 081BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UxAgkhSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD8Eyl2e
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p0Jx1303783
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=; b=UxAgkhScR3i00TqX
	A38RJkwqb1gzbq4BqB5kDf+m+c6iXowdpVDLls8jK/6psTFG+A+teSM8UKYrkC8k
	Wl9LWFx+NjZbSA4f95wy0cS+yVCo6UVTxHPCuF+6ACIT1d4JY1ZhaRXaPULeFRNy
	Gu7vvEGNKi0rUfocrV2DMwaIZE+dUTdLsiXDWkPYeC3B2s4+v1ApxTyJPq57T2rv
	0H4H+3TJ41Bnto3wTTpjsrO47ml7d+j5CDFPhg2Algc1Uuc/H4OgKNYlgyunoBLt
	LV2e4dtQvuHRb95UZtXhYXXOks12bTCmBLfaWLaLtjF5QVnVSYNtcRvHkQnaMxVI
	1k/+AQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nudbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:19:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3438300eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797769175; x=1798373975; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
        b=aD8Eyl2eva8BcvEM4DQnLLyl3EwpEJrSN7X1sEjpLUC8tnkVNahjY8KOj8DdEBKOD3
         lI2p6OYXPUsGWnD7O9YrzHH9p79eez3XS56ews+oAXgsdZapJlCi8thKK5H5jCNgPr4m
         dcblJx1mHn0cpKan34GHApQtytUrq5b7C5v+3hS18UE6OMSiqrCNlHvKxptITr33Mb7f
         Qlb2+IbQMHCU11F9FSMFe6shw+bxFhNDIYMk0lEHAiNXZenlrb1godBtuR2oULkuEILt
         D3xrXlyToVm7U8DPoGTcJoOanUkYYNZMAb+B2hOC02RCP7ZRynoWG1J5Zo+NSMcshGYl
         ApIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769175; x=1798373975;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
        b=Z+2JE1qsQXsOQKrx4HjVXcwYgLD3g8Dj+XURuTky4lSX8j1iek/+YyAPTMWcac8hPd
         TA566AZicvPp1ImiQOFrUbnSnTwP5ZES6r4MI/PhKDqrRUK+e8zWmrncniOFxzlDfuFH
         9S3X2rZPP9xhhtUsrBhkfUgajSkHCXybFkhLa6JiWHhVAfxPEFVPf4ie/cFGLKOpd6HA
         ZxrCUCbIw1D0UbQA4tyrDBW3j2nT98YZA4CDadLaw4C03Zbnf9FSPrSviha8r2gIP1Ez
         fwffw4B7VWTea1cPT43jPtxakLHNuB3MXdw2vW0DNkZ29KTyI1OnQs1YBhWgmF/zrWeW
         rz3A==
X-Forwarded-Encrypted: i=1; AL+hErFFFWxWEjJD+rt1PO3QuUda1SOcSSMp98v17SYsj5vUWl7RGekOznb4SgoSo49/2A8CUNLunFY1gMMMT/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGer8F8NmU0DOdlTwxT8PitT5qZ4Ok5VkzY067lcP0Pu4a+BTA5
	VC12xHtQN8B2nOvJEu5vuZSI+cad/cFfgmiZ4rBHTgz8bdp2sUQBZgwS0mz904Mq1ZSaIuuavjD
	DkbFD3DS14imUliK4Hcefczjm9bVbTJ5KBUVeA+OBO8twrycs/alIQlMkFR/0byp7Hzk=
X-Gm-Gg: AZFdTZfOJirqtIW7J/NoIcsnTblNDgjYlBN/xXVGlGDiZBcjwNI1b5h4uUx+OSGR48N
	kpcF/Hp//og1EzXt/pxbTSeT0sDDA++EodzcQHJediTHCm8dTUH9SRwVgWPIqenfNdGGTX12dJo
	WT6WCYgvWeLkQjpMXUeml5wd3lDl9y9yPtM10NxHTMykMZ1y1v0OzG1MPCWx7bMQRXNwaowadB+
	1QolOhIenekQFu8m5VAWWHxm0h6iaECewYlFneC/QQ/bqE+HtNoO5Lx7G6geIE499JOUv7Qt37t
	kMI8TAMccvo2DVUlYJKiBuCWTXRcqBcgtCAsLNkTUNspqbuFSR6bhKHEcs7Wcd7CXzLElYFNn28
	hpXZSfZM/IHC2YHFeKIf5Z+6u0JHbLlq34McmjJN7VI6aIQtbC2LEiypUJA4gz+JkH+0OqSyT
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr6527018eec.3.1797769174467;
        Sun, 20 Dec 2026 04:19:34 -0800 (PST)
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr6526991eec.3.1797769173894;
        Sun, 20 Dec 2026 04:19:33 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm15108103eec.19.2026.12.20.04.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:19:33 -0800 (PST)
Date: Sun, 20 Dec 2026 17:49:23 +0530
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
Subject: Re: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayfHy1jzb3B7QiQo@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
 <179772812273.3147.18286591281008801475@kernel.org>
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
In-Reply-To: <179772812273.3147.18286591281008801475@kernel.org>
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b27c7d7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=X_FeRXDPelLZ_-Y3G_kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 6WOEvCaeqZBbGPD8lPX3Y2gbRjV-Zts1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNSBTYWx0ZWRfX0z3k850GXg3f
 ytGKPsrB7vUwk/Xt1VsDN8+UCwXMdNcOlWQcWLuwJj4SCDKypdPTlwDKfXJ/UM3JRujNL+YnLzB
 oab+Y5b9Qigz1Opo4dWkYeuz3Caan40TfB+JGjtUe/HhitigSJgVdKt9FR1FipuSSBSO+42oEeL
 ZJail4s5U6Xgp2YDPhFlMGGVG682ASxjgLfEJu5GGl+dFM+Agc0DCUw+aOAC6cRJuo5xT3UOdEv
 e2sK4aNak3X+jaGU1wswfT1t7iVxM7vYExboTiImTN4tj+2y1iLmMKaodt59kAJNRrbesQy7Li2
 hf8aKpo5CmR0JpGPFxyuth6NrZmzUjGZeGwT3LsFStXGo69x4VMXQfrEV/LfzSw0BCKRRVGnQIZ
 X3rjbCBHkGSAs33Fkb3DNg1b6Ilk8xzSzTm7UvF/W3GJRWeMsJ4EPtJwm8216XbYyDgfCcjZqJC
 M9atuNF7bNPOX5NtgHw==
X-Proofpoint-ORIG-GUID: 6WOEvCaeqZBbGPD8lPX3Y2gbRjV-Zts1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNSBTYWx0ZWRfX2+AUC9jvAnPr
 ZvrmQKdFIMuT4A6MU/OftRLXovc1ZA9N6auhDvshMUV2cwrgDWArz3TjJmaWPAdX1F4Uz6llJyZ
 5FIeZI487q1fWk0lL2DgpH1fifhyTrM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200035

On Sun, Dec 20, 2026 at 12:55:22AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says "Other RGMII modes produce the shared
>   probe warning and are not supported by this descriptor", but no such…
> - [Medium] shikra_noc_clk_names puts "stmmaceth" in the multi-clock OPP
>   whose required-opps vote VDD_CX.
> - [Medium] Shikra is the first descriptor that enables phy_managed_delays
>   with no rgmii_por table ("no POR table is needed for that bypass…
> 
> --
> 
> net: stmmac: qcom-ethqos: add Shikra EMAC support
> 
> This adds a qcom,shikra-ethqos compatible backed by a new shikra_data
> descriptor. The descriptor enables three NOC clocks (stmmaceth, axi-noc,
> pcie-tile-axi-noc) whose rates are voted through an OPP table, and sets a
> 36-bit DMA address width. It also sets phy_managed_delays so rgmii-id uses
> the DLL-bypass sequence.
> 
> > Shikra's rgmii-id configuration supplies both TX and RX delays in the
> > PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> > sequence. This descriptor supports RGMII_ID; no POR table is needed
> > for that bypass operation. Other RGMII modes produce the shared probe
> > warning and are not supported by this descriptor.
> 
> [Severity: Medium]
> Which probe warning does this refer to? qcom_ethqos_probe() accepts every
> RGMII variant and logs nothing:
> 
> 	switch (ethqos->phy_mode) {
> 	case PHY_INTERFACE_MODE_RGMII:
> 	case PHY_INTERFACE_MODE_RGMII_ID:
> 	case PHY_INTERFACE_MODE_RGMII_RXID:
> 	case PHY_INTERFACE_MODE_RGMII_TXID:
> 		break;
> 
> The only WARN_ON() in probe checks for a missing data->setup.
> 
> After that, ethqos_hlos_setup() installs ethqos_fix_mac_speed_rgmii() for
> all four modes. With phy_managed_delays set, that function always goes to
> ethqos_configure_rgmii_bypass(), and ethqos_set_clk_tx_rate() always picks
> the bypass rates, whatever the mode.
> 
> So a Shikra DT with phy-mode = "rgmii", "rgmii-rxid" or "rgmii-txid" looks
> like it probes silently in DLL-bypass mode. Should these modes get a
> warning or be rejected, or should the commit message be reworded?
> 
> The follow-up commit "net: stmmac: qcom-ethqos: add QCS615 EMAC support"
> makes the same claim and doesn't add a warning either.
> 

My bad, I did not touch the last two commits since they had no change
since v5. However, patch 5 removed the warning the commit messages are
talking about. I will fix that in v6.

	Ayaan

pw-bot: cr

