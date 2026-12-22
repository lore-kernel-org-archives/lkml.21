Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942911;
	b=DHuWx8WrH3dm8uyP2T7XnUJmmTx1skUrnvkPPdEey+LYv8lgpFyFToh5G7kO7TreTJsH
	 JiyDim+Pwt4HbULCjpgbvKvwQlayBaj49GNR+Fm1tiJlPe7mQ1Ns/B6eFeZVezDcyb31E
	 CmoDSGWxUotN87JL2g0HScMZwT4i8wqDt1ogQUbRWvvECH2p6kJZEOMOQ0Xi+rLg7VSBY
	 dI/sUSrwXkli2RfX3Ahn4cyX3H6fmRMmRyDCGsmQoVSulS/Hbf327tH6+GRlAOtQMEjSO
	 eO8jsl6zQ83/JwRwQyvg4ybn0LnVQ7C3hYLwkLapo0DGfuTDbET95RMpsamrUt3ExmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
	b=g2JKMkcf0tVALs4U2VOZMIXunugzlu3ncxUS9KmjX9fT/Pywgf5w9zGbCXP4Y6HiOHGZ
	 btkvAYwmuAIPRC9E7pPx7MblLOUCHSvcewcgqWBEiSVXqXe2VD20rQUSra3KsKsntd2Vi
	 WLsdAsmi5VF1zmNL8DXc9j46sBU7dcC2FkxS5WKzJt4yiW8GPYUP46MSVeD7aztdrySpj
	 vzi3ndNuodlfsi3xlqShYEMYelJWiMjvya4HPo7reJtGRt+3K+IF/2P29bR/kv/5EPkQT
	 hyHza/LSnkj3BO8UJ+NLUQoBgymKhBn8X04fhGv2HeBfOuZd1YGrXQ7mJTQuVDYqJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691D4606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ngUl3412211
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:35:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PlPoQK3/zZZqUZwDtuS/i10A
	Z8dIgTWa6HRLuCU+Cn8=; b=R5p13o46B4vna9JWvbs6z4HxvT8Py7fDr7a16AXR
	eBtOKLGovj3HTJjWfnDgnHHmf634vuzSel5K8IyMamncPJht+IVd6jGRVOnUNPhQ
	5T8lsK1ZZWBWjQvlJwE1RpMJSXz/7OUx7f8T435lsAWyVZwSHNnA5+xyF496AhJz
	rj1jEVSRX7tCCge40AN2zMiXEQkHI3mCEI2GRvMTLLU+IZIk6z02KcBpaDvT6h08
	jTYSAkm6YesubSoNomu5aMKnCYYmAyf9lVJxB465jTnYABXux662zCGg97GAWUAE
	hMA1GQVWmWbYUkVLrHm/Exhy0mZSOeyGiXFkLWeoLGTZAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww0gsv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa9241cf0so451578eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942906; x=1798547706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=dbFOA6pQYQs7EkUkLzyNRy99419G1p832WTnWA29R2PHBv3SATlNjpqUjJh2c80WZi
         suSFgm2VcEgX8c2mOojbZGHthQb8Qvv/+Pe0Gm+R/AFSRe6FWVDtoPQqzMtxN5ytLV+l
         g19V6Lkl1t04zB0WS90r64JWUpMtSNwSMTu0V1pJm7RHbl6A2yoQNOoXYRIIWKTNj6H+
         HcQSqzWEKmhokuAirIdYn4u0avdymYVm/o9lHVkmqY26BCK9zPG2RAJ1Jyww48Eoh3zl
         Vss4V9qDMhPIy8mRN5OZgsFRuPVHj3NUlgxoKdbdoUVbHx4ELQr7gXNgmz/BFN3kPjzQ
         Y0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942906; x=1798547706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=FXnbyvfogzaQ3xG4abBrLssz9Yodn5ot3y0ZpSg6VYew8G1zqt2Bc6sHmzTYUs3hIs
         DAmZZCOSML62JispxAtG1Tsm3MsY8nTLFWIi2YeWtmnOozEs9j3m7eMAYmNenAejGGYF
         cjlY9DHZ7sVpu52vPTYhS4RC5GoaQI8biupvsOhHRQvhhkyVLjrLm+QYpe/LIs0OeTC2
         wczKHhzxmTzvNnCHC7lGLSjO406KoXsukr4BWH0hXrC3spIr0NeiGfS01Jm9cMaFWRrH
         yemc/dBbeOw9OwD+zxGdMPyceQaoLnxVtzTAx53hj6yrwC2Tq0uVJj/y1aSQEUvu6Oo5
         OgMg==
X-Forwarded-Encrypted: i=1; AL+hErFO4AKbJIGOZPa2p4BQ4PYAtNs+7kOD3N12kutlUmBCIYQLnbIlJKrVQSfzHLZM4U8XTItG+t6/OzA8BVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeRkWDTv5/NYhM1HV9Jzz/INLCXlM3p0Q4qUsLMJ6wjRVzrlxC
	ckZ3BqTVoogrT/uUrxmgOAFfXTFXqgcKjyp0W4ku+D8fR7EtoTCG/oO06tOlz0R7rSdg6C/dyD0
	t+lzF+IWVQUIXHGezHjuHkYhxPIGI0uU2oi+dLfhKN7SEUEEwZIdYzglizee/DGCG5r8=
X-Gm-Gg: AZFdTZdgfQZP1fkLuyXbdbjo5LOurBqvIvNXRFXK8Oueh1m3w/+q5xuOfVBJPq/GUc+
	jQGXtpzfB+G9Fzij3wLGRebu4q9eArt3P+zhoC4d971hY1UcMfsOSmAxbShSEi8GABRT9pPonNP
	vrmChPWLgFJdGdHQf8lYBNsPTrkTA22khELcKgHmyUBapzz6VqZE3kdcXDxMUq6zszY42AAXnq9
	mDLpAWw+7Mi/9RspDLM00GToQEQYJjXoMyHmpXv5j9h4xe9wsu6NAF1JGw1t0oQIcd4aG69I2GD
	NFDlboXu/GCRGVSQMb4Z5p4xn72MAGDYwUC37/U6rz9iLipjBlHATAlZtewwcnDpHtHs6cvMpXp
	KQTUbTJFFAeNvA5gPIplBRwY+aotxeP2fvbLJMDMHry2/mKfvXBdOhCl9imaPz/ZhHywyNQZ5Gp
	/JcntVnjyOvgyVyUn7X6ogLvYyqw==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580267eec.2.1797942905834;
        Tue, 22 Dec 2026 04:35:05 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580155eec.2.1797942904910;
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm33149700eec.14.2026.12.22.04.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Date: Tue, 22 Dec 2026 20:34:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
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
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypubs34IxORgQzC@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a6e7a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Bd-a4zKhCxC42M69MgAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: boLQSejaJgRJh78yoZwsMnnum_qt-XFK
X-Proofpoint-ORIG-GUID: boLQSejaJgRJh78yoZwsMnnum_qt-XFK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXzDK87OIzamjJ
 UhcUdhAJk5E7yvrWfEnQ91lmf24EwnyYPi5K2+pNTm2+knmzrphDUUDJImcc0/Ns8xnkzf5msBY
 sJI6TIe6khXszzuajtSwjMGhL7VijeQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXxnAsfSuKID+Y
 qkgxXeYvn0gApTo+g3GAAt6/t2VHii9hSjQ2bkVIS2JJ+3DLXJqtfPY1Rxc+RvZ9nEvOuHxiiyT
 zySEkcpG4eOqo0LfPPwF+N9+tpncsu9aXbzUzDaruOccwl9UA7Eowaf63RwiR5ULYBS/AOV8eJR
 g8X6GthXC+Lt8Q1tUHptARW1VcmRPk6o7sjwlMGZY9Ic0mnjcrGhu8nj8paseCMaCKePyajmpvv
 gs+HN06pAM2uYlhxjmQ8zP68t/axf2btU83AMbRPlT/J1MK7xTCGFdeKqgrjAX7uTIDhwYxEYgk
 sP1OBpjtnd8rsUh5J/6tmdZmrLfhICEwY/bIC5i/+1JFI37XZhl5KqRR5SVfuET3nGSg7Cp9wgb
 KQXjeGeeat2AaJyV8fKSH1BuXm67g60MiVVb0CeBHzAXorVP7+/5UwDCjbKbyu7ObdZbFiuaswK
 w6IiBtQDkd5lHDWUMQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.
> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:

Before 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C"), the AQR113C reported no EEE abilities at all, so EEE was
never negotiated on nord-rrd. That commit makes it work, which is what
exposes the problem.

Shawn
