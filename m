Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415907;
	b=5A3ZQ+VZr6UlZkImTPbCyZoJvvrSjtbL42viuRCcwRmI90/Dho1H0X8UuPYhJ/VEVlyM
	 5ZmXIjgZuTfE6shQTQ5ljDEo81x4PTQzVNVudbgkMGCgfus4u/N/gJtgJm8TB5WEXZTXv
	 VtncMPtXCpZMCpTZvQQ39cdfKbzckRs/8yXH228CZ/DobpsmkWNuNeql06eYzPt7JTK8S
	 1bnT/bH01IfIwin7JcRVSsfuCKHVgu6Zmh9wvpZnjtixx346Dbv4c80Ioq+D2cjZXu00U
	 KAupuLSiF7v9TgGo1iF1VGZPRKflRi7JomiOPGLQE0JDPGcWiNYTcilLwboHeHiBmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
	b=XXIHknCK1RWDmP999nho9/rY429ARPJ2jwgAKUonDE+yoGQ5szk1fZaoahj+XSLQHVIL
	 YPeGVBQ4cNs1VLNo+Hqrl9evBMSU82MkCL2+p+wkHKYvKg5QFeuCdqrrU1CCPpYqWoUBb
	 86YaOq/x9hbIDmqckBpOnuHZOWFCTE7EcpTD/Zp8Vl/H3HBXAjsmmRTtRSPuTd+O3HT6+
	 0uab8eKHvVv2EKMfCVR0EgUAC6BN7Bx7Y6KFs6SlNevnY4Wjtos2HEm9ZOBN05+XCFMj/
	 ISQNPiK4PtmkdBckdQut/SXz1zUGmI3iSICuICkgbUSukFFfLRAv26aurApQo1Vzs7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I00X38bw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kk8R6Xkn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B988606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B988606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I00X38bw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kk8R6Xkn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLZb3034858
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yxTofipjck0BgkvEq4MWRl3A
	NKYaa4/3w5TZlmlhErk=; b=I00X38bwIM5z3COphDq+9Z4eIqE/wZOxjyapYSOd
	mcWwAn3MRBvwpUkJR1Z97z2VerqjFA27ep2zo3+U/P07SoSp255bwfAjmCYMC8/D
	+cfMCb/GXz24mjF76jx5PT8zO2uvz0opjQ0QTtwSnnEWGpXkAYf890oz5aL/+7zZ
	lYCrDeT+BP/lQyDEMJr9ZwQUbr0/oW5fHwLOViG71DYuK49ernPfq1x23nccw7Gv
	tA+MK3N3aCPLrGeyBfZ+V4aA0nGBt+22ggjl8qs7JEVfEbSQg6Ty7hjHhcwLE7M7
	VhTO46CcAcOl3uLvqm7fd91iTzlqw/0YcXVzaKJB3oQbDQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tb41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:11:46 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so4597470c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415905; x=1798020705; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
        b=Kk8R6XknRLznOJ0sHO4GtCTY9NqYW+Sk2RomMJxHMB+pn0hYK1B4hmQBG0mk8zJS6p
         YFYBJeLYCvcBRdH654iBbDoBmLaH2os2+skBPI8qYPQuQ+ZDC3CwP8qU4/xkwlXDPNJD
         eidGfwb+6thgK7oqG97rIVrniunSkdehvDO/WUitT7Ewc+RXUpcDvZuyLqZh8j6TtYt5
         HNsozpjTcHQ3Z/bul+2jtkt8W4cGp7/oSnG2MWtqOwL+og0p7b4dkJJbvSAScvQTV+HT
         3jhx3vk8H6B3yZ4ReBRmE0Da1wenA7Ae6wpR/xBUjCannFg3kDqC5RhP9VKTj9EVf/Hd
         dKEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415905; x=1798020705;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
        b=0/TP0Q78Nz9pqq5lmG3rykrb7NdEMwp5jtUKipwthCJU76sseXr/1C/DWwn2dVtt/f
         a3aIqx5mjzIf/dvO9x5DKDQ3hoAJNed8xhXOsz1Liaqef+QD8Y806NE0tA+kzDvo36iN
         dOMedb+6QF/rva/VqtdmDqzLSpGNajuVtNq9fNMlzwOLdiMYXi4EpfjCn17UBKLp5iZ2
         vZh7CfHdxtzplY2QEwypR3zyfkGQLnQAklf91NxDcLjDMqXJ2BXBjJWmPWXKVaEk7ad2
         ZO1FQN/BRBuAQR9hBdFzZ/MObo+/XyG0+4Uyn7Xr4JfkEj9vchOt9WIA0LA46evU5P0J
         qRXQ==
X-Forwarded-Encrypted: i=1; AL+hErEalvfQbDLGG6IhpU/oCffRZ/Vr73HMvbrzN5pZXH8+nRctZl5Q7pjwOEpdIEPbr7xJs+TCXwqUKo/UszE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuFnJAuil2LHrzhA/Poy8Hugiz+P49bsj+/Kj5WyzA621ewZhR
	ZzUSEJQhonezdeearsg/amTGGRylV4XXO3tFITJrz2MfmlhBRrWXFukI3Iveizy1r8cOawrkNxR
	hmnW6tufdJCaJlq/l66t6AcYoJDeeLuRyUc0rBgf+RIKMq6uxLIcfh+WPehvprVxzLKw=
X-Gm-Gg: AZFdTZdqmGuo9TbhnGsMOJysHgqhTmpE4ivvYdCltmXFe7NryokZmZF5BWPkAoGHIO9
	naxyctVpNPqQ7E4V1HMOs7uL+VyA16wiWkiCZfn/cghHYBB238IjC9IwbcmUno08c2hkyhZZJyN
	1wLLN2ocASaJM5bwr4BXfyfAZHtFuVbkxSlgLPbDmr1yJQdZVyoSPQInEGyAoOahNouWUAhDCLW
	AdbdslQJFrPN0khGadreB4JB/0qeFORzr67alSda0/I3YrQGp2hAKiYHWG5ftjVqXaw/ZUj7NBm
	ynXgbcM95yhBwacVdkFOWCbb8V1pee5RhySxztvJu+1hVXS6t2cFBKU3ZD5hO/3j8cfoyFLq2Q+
	vRVaZafLAlK2n083lF5SNku3VyMxD+M+8rMypr0VYWmrKUGjbJGTBGTSJmB7hEXCQN5LvfNUXlq
	sNbp6QTHUGV3OiQdLduZGJcaTiew==
X-Received: by 2002:a05:701a:cc1b:10b0:1b6:2eff:95c with SMTP id a92af1059eb24-1b85a0a6961mr2363495c88.29.1797415905088;
        Wed, 16 Dec 2026 02:11:45 -0800 (PST)
X-Received: by 2002:a05:701a:cc1b:10b0:1b6:2eff:95c with SMTP id a92af1059eb24-1b85a0a6961mr2363472c88.29.1797415904555;
        Wed, 16 Dec 2026 02:11:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm10158191c88.7.2026.12.16.02.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:11:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:11:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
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
In-Reply-To: <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX60TGp1Lb4JMl
 Xadlwa+gIvI4KMBdOrnBi5+1TOIyEu5zPEpe3KsOs1HSfqYsHDJB4StZgK0mvQSPOf1lU9R7Jpu
 pYEpiF9PTc7nBCFHtmrKbunlYFmA62py2rZgZd/atC81bcsfbL9wTId6XYOl+FG/qDixO+5XErf
 jdh+V9KvoPMAdyUPD+yO94deZMYLiWg6Uob3pyTcN0oUNZk8o0oh6GSpvRud8JnT99/u9Tto0FN
 Sd3OkHzNWf3S1LlU3zd4LCIgmGYgqM8cx2FOR02h7h2VEQX+cvMkMw4PzV9anOWTI5ERJakZYVb
 53GniHTmI94pRU6DwxicyqHc5uGXTwnHuYpPbW3OnZ74kDelraBpEF91Kjg/kzcf9AngJA00CY9
 P9mb0aTLyqjRH2TUEwS7YpaD6EvvmN8h8b6t8g6qn1RUsRlElss6Pxw371QaGmftybSEUhcEYZT
 o98QT0m0OpF75s7DW8Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2263e2 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=-yMIN_lSK6ypswCGlfsA:9 a=CjuIK1q_8ugA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX9Rf/z8OjvvKB
 R6v0bnYlgWr9K4Ro0KDEy0PSSP8xBoHMt4kyiNyGhOStmFnvYQIbTQ52TQKqIa+KZX1TmvKI4I5
 wi/TjPwurdXtgof6fgDrJG+N494m2ic=
X-Proofpoint-ORIG-GUID: paJWC7W7iP1ekLTUzQ11CvMUaHubKDXJ
X-Proofpoint-GUID: paJWC7W7iP1ekLTUzQ11CvMUaHubKDXJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> On 11/12/2026 08:43, Shawn Guo wrote:
> > +/dts-v1/;
> > +/plugin/;
> > +
> > +&remoteproc_adsp {
> > +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> > +};
> > +
> > +&remoteproc_cdsp0 {
> > +	iommus = <&apps_smmu_2 0x0360 0x0>;
> > +};
> > +
> > +&remoteproc_cdsp1 {
> > +	iommus = <&apps_smmu_2 0x0760 0x0>;
> > +};
> 
> I don't understand what does this overlay represent.

To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
we cannot apply this full version overlay but a reduced one with SMMU
mapping for remoteprocs present on SKU-AD only.

> > diff --git a/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
> > new file mode 100644
> > index 000000000000..be1048f90379
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
> > @@ -0,0 +1,7 @@
> > +// SPDX-License-Identifier: BSD-3-Clause
> > +/*
> > + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> > + */
> > +
> > +#include "nord-rrd.dts"
> > +#include "nord-lite.dtsi"
> > diff --git a/arch/arm64/boot/dts/qcom/nord-lite.dtsi b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
> > new file mode 100644
> > index 000000000000..72988aad5fb9
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
> 
> So this is rather nord-sku-ad.dtsi, not nord-lite. IIUC, there is no
> such thing as nord lite, thus if this is accepted, next commit will be
> "nord-lighter" or "nord-lite-but-differently".

Fair point! I will rename, and we will have these dts/dtb names:

  nord-sku-ad.dtsi
  nord-sku-ad-el2.dtso
  nord-sku-ad-rrd.dts
  nord-sku-ad-rrd-el2.dtb

Shawn
