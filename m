Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222898;
	b=1cOqilFL6yTNpYLVUu0ZDrVIg+L6mi705vY0QEdmGaBoXZ3visWj8kjosDh2wVuYMKqo
	 oxfdmz3jouzfq1aEv75sOKdKM9ZDHfYgball1NGEcjde91zLJkYaaqlYKES5N28ifMB7t
	 Z2wtfc58h/mc9abQcDVPw9mWuOO84DrW2Wxpnb9WJWf2Edc3OsJ0YSgsYeacyat5Ju73y
	 vaXDkYkuvES4IDcPnkmbxK6xJ/TAfZfD5ifFlqWo8sG+pg/F9OpMRJWiiYiOtF9OmIkVv
	 OnLqqgap8ja+Ywa9qoRY0WbTUSZQdaWXa6hxQB5j5wWkXTWVpCmqd81dD7xcgEwdgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
	b=BGCRlWYIX+lfynjMH+u9Um3spdB7/eX2Vly7Y+kBjHOKFV4tVAa9zPWFSDCD2kvOo35T
	 eYBJ3fubDnstXtDEar9iMpDXd8Y8z5KdCh9g2nWrw3u1c1lA9zVztf2mIRkfDlxKhkYar
	 F3d+TlyeVUHTdptc8NUf9HXx9oTtQGmr6vIIIcNC9hyF5VfooVseFOpAdqX6QxnPHCsRx
	 aBsYg9TdVdeSaP4EBE0OipJsg6lSfVC/WPFhWYOn0EWnl4F5R27KdFGNIvvHm0qdAOFda
	 OXD2JtEMzD9dd1THbxgq2dErEDrWPTfoYrwHca7ScY1Ri1n4dtkgc/yfeR+n3niRamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu82m7AK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdUlJXLc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8F2606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8F2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu82m7AK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdUlJXLc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQfL92604779
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=; b=iu82m7AKywUyZYHQ
	AsamMxDfEORJC6FJ8L8vvqHsa3SPgLpmbh0W6i2L0tAfOSyR4ZRxQ2ChuoU2eSvC
	Uvl9qvRTD0j8xiPnFMNLQ0IR+NA2TIhF9p2XS958cSxzVtQsJthcsGrYG5M7ZJ6t
	1VHiCIwANVQwzI1lR58yi2MwNdE2VObkKlBtTHf15WS+r+Phr/b+oESnZxqu9UNK
	htQyeYh5ylF6UUCeUqtN6MV7xj1rJCr4NHGNyKq3Bq+mrF23XUTsYW1QaUnU6M0P
	wSR881skuFbvRk7w6pBz0GDPZVSpRa6ZXvM0c3gqjwYcxEbuwuSnJ33tp5BZm5CD
	T1Uplw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56gvcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:48:17 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ca26a454so328259137.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222896; x=1796827696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
        b=kdUlJXLc3aHLi036eWef4KrGydxvD+/uGUP6rfNpa3mtk47GZuDNTPRLTju0fCktRr
         7rtqShsar2331eV54GRumxI1SSBDecuMSIi/HdcZlMnA+TR5JtQlOHEagxe0AgkUXoDh
         3+N14I4PsjI71X1AfgiDp83pz/nA9YeZPoiN9YkkqCPigwTBSClHQuP4STudcaGqumA3
         kDOOOuoiKesgLiaDrbNQ6+/XVoqhAJeLMpUk51lRCPgsjvNSl/A9e+/BWBmjJrvSXYJC
         oSTLEVquiR0afVYdp54G/RXKl3XSS25gWfgropEnyr9U9YbU3bCYhtcWp4xJWAvrgJF9
         Db/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222896; x=1796827696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
        b=aKGD2f5ikLyp06j0V5vuIE7eOOqf8Wy0AC+WMhh9HC6wzNJJR4PQ3+p96lAvgX6aSA
         zQIv9paDdBPTJmR5lIKfI/sVxEy42luGuoDPGPp5uALKvcLv1qcgYp+NqoprFpoNMFzx
         3ZrIr8se/rSgbCl1hid/erWdCKczkiolnpCu5qfPxxC6pnTLNuPlkDaC2JisodBlvWCt
         JeI2gdBab+dSis9A+8gSTKcNKNcPbu5vKtl8feDSlGlrbrwj584ynfO9Bd54DcU35kB7
         FyGpndAF9goxQw7CpqLcewKPSJm/PQQdzkj2FWVROp64pa8BDgT+CtueK+cyyg0mXHJG
         5KgQ==
X-Forwarded-Encrypted: i=1; AL+hErHNnb8AhMdk5XWI2dl+mynGPNDwLEMt0QlWck6zWloKWvzZFZ7CDOGLoE6hwlmbavGqiWqDG/MB6zmcjo8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p/Q5If9ba0EJdoVPER4jQ0p3MzjYU2gHnTaXTfx9dU8Gil0he
	Q3LPrCxKLKcDQrCqyzi9BuEQr73Ml5juyr5nq5PuyhSQZk67oVxM5tEqTDOAFqu/6LNe0ZBvKWj
	+jIOT4J+6XVFLmUNcJro3+w4lPZvZTCM6VNNkj+jt336AhuQ0LXM4ty1iZ03qed6JUJV3wjzzq2
	I=
X-Gm-Gg: AZFdTZfePg0FquArwuYfvJejNzQU9SZ1KwF2wcElWUlhiqu6H55eblPzrlitgXBeRCQ
	/QOuYsQa81G+LsF0xPosMaXmrpwTieGZvACkQEvBFwrXEQWWY1kZ73qoc7CXNAVNv4AyPyCsZCJ
	SHZ/UbdiueNC9sCMv1Hbzb40Rg8FWk6HvqnPzG+xa/sI0q9umqgxfomAUiQ4irSH+kd0rXF4Dko
	tSnMwBRC5DkDuvyolHdTwj3bv/MGFkQkmS+RBMyBuykXC/WXIwISQCiVKlgau9qx3RzxdeuGdve
	7Ef/d4okoXB0qulswZnIbX/QfEV/KcVt9CCi0bFQaW2gZwquzMGpC+/X1VETLE8ljabafIh9pma
	HAOo/SHABW/krBKQuYXerGbP2jhIfJD6qGW5n7lqQK+5G380Ci4HQfJdIb9zrIK0wpf91HQ==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15544525e0c.0.1796222896374;
        Wed, 02 Dec 2026 06:48:16 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15544483e0c.0.1796222895757;
        Wed, 02 Dec 2026 06:48:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm16157150a12.25.2026.12.02.06.48.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:48:14 -0800 (PST)
Message-ID: <e16f2dbd-b7c3-454b-bd0b-42985ae66432@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:48:11 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX8bOG3QkkdzX8
 qCAqFox4KKFz4IjUItlce2owK2LDSbnb6vZtd55GFb1SjF0OcDlQ94OYvyXxm4gWpSVnLn782N+
 scDwlIPCX6tTsDDXeIT+Vah0tvQ+NxZnaHSCa5LdW1yhtyefM5zLZ10L7io4kG1/CWTlFTM8UQv
 Ue6Cy5a8o/dDzVFrZ3Lh7NVaG+zPdVPK5qjM7VQZmT63/d8+NdHwlA9e62gieM3xSrvQSjrY8Mj
 IvaMfWBb0VkIrjx10jmdqyvEd74Blm79gGbnqqUXMJlGqTCt1gM+9A32nQ3vepOVa1n1Lo+PnR2
 zpVasQTrZeo+ILpdPE0Uk/ln53u+fK+7PXlGzk43qCeAKA5I2mjNXmnRG2zEAOjCKHo4Ooh+4FZ
 tKHVvZdWiCdJ3uqkMDv7cnDjW2grDOGlv7MY9gX/Ib8gT0cjZoSWrKBnHIM0gkEP5P6wVibNnpa
 2WCcpcQu+ijFfMoqXmA==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b102fb1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=y6ohNTB4ITQ3M9P_CM0A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: rqwwW7Lity3_CvwnO3DbTKpiVswsGdlH
X-Proofpoint-ORIG-GUID: rqwwW7Lity3_CvwnO3DbTKpiVswsGdlH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxl+UuvdskPep
 iTCPNgkiChq1a4XqeJGCl3+pD+k3RG2+GQBfoBjKw2rc8ml4miGId4/CXT18EiwoLXEokBmh4Na
 Ut76rqaoG85Ah9jZd/JrIPwyb6qp4ew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> +			uart19: serial@894000 {
> +				compatible = "qcom,geni-uart";
> +				reg = <0x0 0x00894000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 584 IRQ_TYPE_LEVEL_HIGH>;

This should be 587

Konrad
