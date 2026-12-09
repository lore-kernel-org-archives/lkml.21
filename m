Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806654;
	b=hVNm0y7vzvwLCm8grFkkKmu4lya8qlE+z0r/gG4lXHxlg6+UoJf5dhO2R1Zpr6WeLxBj
	 mxg8GJDtdlnJyB9rwg7XrWlkhX3ZdL90eA0M5J86FSciwyHY59/YHyLrPTz94h6Xt817N
	 oGjRXeid+btYRJc8Xt311p/o+K12cvezFIoi7STu4g9zC9td+N6LABXn06MEkFX/D6InP
	 r6r1zBCBABSDJqqKY8GYDOj3kdO2gdy3dmV4NbeduPIsW+SOwbE+a+MPZn4Lj3UR32RcN
	 UmuqCfcRDBRHVo69ZWK++KgVk0mY0gKPp4pqmpIG0OScGWk2eDI7R7FaLA8LtQtTa1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
	b=El8DOMrU18+whZtPqsbBHWt9AUmCbrWduPcRFM9QYpKTrvne3S1OETbvHpb0YGcUyTjK
	 1ktoQ6aAvlv1Q6FCDkYGo6uG06peXHh5IPuhfWK6G45pwnrNNUSwH6IziXYzqPefEqvS9
	 s1XjitAcenJCLKdjvTCSFY0hMVMh3+i7SXlJ0qSa3d4yGDpbsNkFlKPVnMyZyLQkxfd8+
	 y6ACDftUuOKIEou00uTJ4bThbhVqbVcmsEqngRmW2DxNB+ePgLL1mK2QfIu/+XZGE2CpN
	 MLOGuVai5C8e53k1Iz7pRk1aPjSIIEUdORizxawAk1Aeal9fY+5ymoHog8mI1dNstkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6X8yYuy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA43606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA43606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6u7g2pC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6X8yYuy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRhn3334506
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 08:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dq2yCYfQaq4XiJ2dLNYnMgGM
	4wjznDx8Lo2P8c+68h0=; b=K6u7g2pCWKawdDPFbYta4Phacl5DvJAmmIVEtZHu
	wdGOasGFa0yLM/K1FeymzK0h7B72KZP01x7DXkljkX8BeZLZ7hhkQdlAO6ItFap7
	M4a15T0GASK5FZmGC/5sXdAMoD6B8SnR3x9/Vkcbo4HV8tf23CiiS7iFxt2bjSDK
	xD3tfwHQEgNPMXASNl8/XeLhRro1s/dV4jf059pjKcqlnyKONXG2k33f9pifm6Cz
	OIu6+KF3+Ze0YaSlnTl5zOCpHblZyTc858I78nov6ierk9MEiGMAy6F07Zl10rU7
	4ttHaIeezP4lq+LSE5sWauF5Qggp0vomVaTn8S7RRh3IPw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22h0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:57:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0df40762dso93606b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806653; x=1797411453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=W6X8yYuyFt/8e8KX6/NG0dUGHfTYeybz6KE5XeRnPQbYLPq+c8YuzJ1t2IEI0yTUN6
         Plj9Y5Mm5uXl/vOyhdo0948xEJomxthgDz8zR24+RyfmonF8rCvy6Xzxfob+ta+wdCwh
         QgML6uLrkbDyd9jNFKZ/6tEn9bm2LCDapwHeDe/rFV8wvRhK1Z7elH9WKmERPBBia51s
         G65C9RYnmgBxHcHXmm5KFmzO4AuAdWEzZo1+4giRLQhWDSQ2bavuNa6O3bqBg3tr5NuE
         e8q1efq1WQaWvk9QcCthHWIt20e6cHLbukOiwXoViBm7kK18is4q+Xn6RK2nu85/egiX
         uprw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806653; x=1797411453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dq2yCYfQaq4XiJ2dLNYnMgGM4wjznDx8Lo2P8c+68h0=;
        b=utrKsEIfqV4+s/sF0rm8ZOwNzIXjfdvJMxo3IqnJKcp/B2HDTxvqMeCWW55sCZ3D17
         SvBSZ/qm3REVim73jTWEOStL449MiTfoMYtvFNwqcnoMMLlnQY6Ma08M3D4eib3adbGY
         abfvrDZLIy5qLowEPit8DFuSr9F/6OYkKPyE50qa/fYRtvirqLQNnOqI7DLQD+YSj0y7
         GsI3DKj5XXb+gK9IZnNpHePd02P95ipg2LFnx6hM6o0giMC/ZMMTyz/bSzFaQ5mtmPlT
         wCgMMyZTdqJNBsDDYWzvTC/FwTmTD/eLxgAgx+Kav5BTbAW5S2o5i93mocOIQWe6/mMm
         lkTw==
X-Forwarded-Encrypted: i=1; AL+hErHrql4MYHrCFY493pWGM3FMu+R9I1U7O2J2bhQtz6WNux1UNc1XlXMzh8J/YNnopHws+DIf+JaFc4nWqq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmmcRKtDOU+/sIDaHZWS6UdZih23ZIgKJaXzCl9IcPYwSlc7yP
	UCWioboWr1iv+OwtaonOTQP8Oyi/1JUtT29MJ+JQ8vaG64kp9xhHRyAKMvPCXIBiddv9Q6BzoxC
	+EVzbz70ivH0W84xUu1sngQZNDsUODAYI8Y2ZlPuj7gIo4dYFJAC+lIWGrAjpPsORJvI=
X-Gm-Gg: AZFdTZeCBhFlHCeQjcRpqbDZo9x1DFKUxajeFgTmzUgi8bmvVvO2q2V2F7yn1JS/j7o
	OoH2DQInDLJXNjqYmNd4yYzkBh5KLIa90OMsEAsKAzs76ulRO1Ryx08lnUPSjUNl0EseR6ZLVvc
	pAIIyzhlFkb6rxXwERowt+XCXVB48d4Yj51IEahvF3Bc4//5as+hlqgsLQwFRUYik6kO6tB9+YJ
	BIpPD89oTYb5Pc2MjtVSmgovsEeqlf629eNc0Gy7gLkb9q95TRqMNsU8Nnw3Bo3qoa5ycegr2/V
	BaaH+IO93PCgfDh52KLuTwb7IMH0Nb4GdB0zhShf07ILZiENrWyvVplDBCHWnpNhVqTJCRCdIh8
	bIqeCpOE0fj+U25mTZ0bx0jV+k22uc8+A3b6X0IOdslVzNPnRwcKRDYCCkpX+b0pSOT7OA5m+00
	wOiL3OLbiyRnkUP358EFzHWh/StROW4iOwUhogeehQ/i8PV8pe4DlwvCv6p+k3f3BqsKqlflWvj
	OdaVXCNWkR/WIKtR1WioGLKK40=
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486896a91.1.1796806652576;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr1486859a91.1.1796806652122;
        Wed, 09 Dec 2026 00:57:32 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b882891d32sm1255848a91.1.2026.12.09.00.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:57:31 -0800 (PST)
Date: Wed, 9 Dec 2026 14:27:24 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
Message-ID: <axkX9BGO93WYlIag@hu-vishsain-blr.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
 <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
X-Proofpoint-GUID: dZISPGJ8m_Jr_dp71hF2iapFyytQ0vhv
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1917fd cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_V-EUoJA3_w75XqE080A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: dZISPGJ8m_Jr_dp71hF2iapFyytQ0vhv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX1I30W5y23Wg/
 XBuz01NxLpCDUFZmgkGZzyBdV3AIID6vE1SLazPRdZDoxITr1ovT1sOYpub6892js4dfqNRXFJA
 WDBQhZTNhlgiFuAbUutlTIb8b69zuSrgs3lBpGpxYbl2X5EDpqEoSOO80m8ZbRIb8tkBkYC2cui
 1UnabP4VqIzBRpLO4E5s5f+y6O0hMPmRc0V0ok43ABCg95IkCJjHfTZyeHSyj8Zm1fE8rX6DT7V
 eVwxMA9mloH4UMNIPEDPS9s7Px1VlEYSip0dBfdQAb5dZFdJ3KYUXLu6jb5mL4WXgV/PcuxaEhi
 17mSgi2SVOIe8vMMzCpPEgigtWJsfhw/LSCkGONG3FjlBygHsVnI2TCVPuveEaQMkpG9PLdJRyb
 FVqnvv0bmIABZgkrWzcve4Kt7shcoRUfKhDzsDWTK+35L3AZyMNBysrzCRg6cwsSYqR4g2orLHW
 KVqKx7l/4gTN49c0bLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX8py0jx1I1mmO
 4jp4cAOsI/WYuregtAAAD1qVdBOQ9jTrNEmqZqx3Z4B3CaDxBwXJP9nLfUUvYHXCdLt3g0MIm2T
 Adv0IpSnptqrDSBqrapJVx+iJWk6QsA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

On Mon, Nov 30, 2026 at 12:36:54PM +0100, Konrad Dybcio wrote:
> On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> > Add the device tree for the LeMans Draco EVK platform which combines
> > the LeMans Draco EVK SoM and Draco carrier board.
> > 
> > This device tree adds board-specific peripheral configuration on top
> > of the SoM, including:
> > 
> > - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> > - EEPROM with MAC address nvmem layout on i2c18
> > - Native DisplayPort output (DP0-DP3)
> > - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> > - ST33HTPM TPM over SPI16
> > - AMC6821 fan controller on i2c4
> > - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
> >   or M.2 M-key depending on dip switch configuration)
> > - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
> >   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> > - Audio playback and capture via max98091 codec (Tertiary MI2S) and
> >   VA macro for DMIC capture
> 
> Sashiko has a number of valid concerns
> 
> https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com
> 
> On top of  that:
> 
> [...]
> 
> > +&tlmm {
> > +
> > +	dp2_hot_plug_det: dp2-hot-plug-det-state {
> 
> nit: stray line above
stray line after tlmm node will be removed in next revision. 
> > +		pins = "gpio104";
> > +		function = "edp2_hot";
> > +		bias-disable;
> > +	};
> > +
> > +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> > +		pins = "gpio103";
> 
> Please re-sort the TLMM subnodes by their pin index
TLMM subnodes order will be corrected in next revision.
> Konrad
