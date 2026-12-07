Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645677;
	b=qRobMYvJGaU/+jPxijuFG3r+51kyRvjCx6vGc3izSmAsTR/aAmwZJR+tWsG0g23ysdnr
	 UbItD8FA7m0tLmi29TCInG3M+ixW38ufIVPTjrlY8DayKfjuctqetbLGzu8D8VI45AyBZ
	 6k8euy2CHb5s3T01lxxdNhkP1s4J3+dfxVkwwDcoYm0qrsnDl19W+5+cSIV55y4//QCLw
	 9cIg24CxxnUGYocZhbxp4y9mi1nizbxYrN0KgzaoK92t3ycGBV/zyrH3xn39S+T0Dhosd
	 cBNmerY48sWUkiyfivbquvCbZj66AFlDZjYiEns/ElAe5U7FRlqDr4doKxqqtTAtZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=;
	b=uouSgi0Tq4bXMRX+7UjSXN5j3/1WwEETmAaOKfO0DtHx8nS2uiT8k1RQrHZ7qJnQUEQV
	 xsrwyyN0YxXywxtRshMw27Q2le+u/F1WWfw1vSaVCfRvewuC4twWupuyTzmKPsBRwgwLk
	 VcqGFvoVvDS3+Z4jy8WlTDYlZOWsIu9NBy3ntmZaka74u1z3nOSS79jgIsVuKbjvCvzyY
	 e54jTgI/o5u+7eLDSCUYkGH0cfTIH3cuDz58jdhDVIZYqHGZ55emWBiLV/CqqOVXKHWnk
	 PTyuCDLOqpHlvt942/fx2PTbaFiPiSls1xSqnjKvt3nEPhy9OnF8pxam6ro3lugnyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JHU6S/74";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve6B3iKg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07147606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHU6S/74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve6B3iKg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQFln3347603
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:14:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=; b=JHU6S/74eIrIdcVQ
	Xpte68VwMN6T0ld5lvAhZs5Jy2WuaAyryuWorL+hO/b2RNf3IvFd9vdT4AHYoglG
	5rLFxAOWzMs6M+FHLa2iCu22XDaW83yr0mR9rJpkwWXRfB9YQfRVtNLpXEbWGYp0
	seIxAaJJOhn48eztJjJHCDIlahWBn9bLvbXiFnXcsJ8ax0lxEWFQLY6Ji+SRglZ4
	uuuRn8Os1OWQEjPEI6LMuPCN6912NfZ1rBKq+d0HVQ3RAzSQpyfGR2WYR1aglrOU
	DzKFhPunkcJcQs/AbkPsP5E5seb4UvzoLlfP6QThla3Yp0U9G8YwPKms0xuWAQJc
	16aQeQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk57a0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:14:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so5854751cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645675; x=1797250475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=;
        b=Ve6B3iKg/dPOpD3EuKKDm8rZvSHgsUm8OtNL9OsHPp9eOICc+1HtVM2pyYlmMTEGwT
         OraoEBtp4m0z1d2zqUSL6tOPOlWSOARKKu1/SGUAkAnDCB81n+EKph5gWwPLjPZhknEB
         Zbn4PP58qQSWyRlYD7tFcOzk2IA6x9uXUAihXHKWVLcm6X3yA7Z+nec2RqsSvuh12x2x
         HNkIgQQQRmat0MTpSNNlFNFwX3+cJShSPM7EBufxyzVhvgslOft2weseUj153zSSJuiq
         3G3WK0sk55ofPGR4yniBYBRB+QSFkqLa3QqDMbBU7qjWblWebmWJwvvJ+k5mMlmp9+rD
         m4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645675; x=1797250475;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYq8LBng4XdF6azOHSIbpOT0117MY7gNQtq/Vbt2HF0=;
        b=fo0XTrBslsa4UbkLiQYttOhmXIYhlhpXnKukxJ/1JxHtXhCfEzl6MKXl08MkJmhSdk
         cAu9XyBYdpfSobqFJ2AldgqNf5NU7Y2Tr047MNZxUoUeKWXacM2aywsebYnq6tE584AD
         uf0mtNO82w8QYhpSI49wSGhPqvcMJiByu6TRdOl/fAnPw7RFRTG3EDZjxCVzJZ3kIhtT
         X7X8nEMY1aUKwfaBAH8z+ZBBudn0dElz/cIiK8EDZ4s+a1ZONuAwIENbDVdfI4VX53cw
         LUUN0YMboYUVon+M+avLhbqWdbNkw0huKPdlAXqP9yqPP6vXMCVS/FQnivTtdj9AkOrK
         wLBQ==
X-Forwarded-Encrypted: i=1; AL+hErED2MkqRpi/HagXlxPBMrN8Pg+s4vmiDCe7wiEurzpwUqaenYZ+JA1JUJsHQoE7Cgne4yoaPky5Xzk1RQk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JxDwQjQBEqFbG66f+6DPQ+/OgVDYWaSfwPZ1JnvgR+Q7BM+Cm
	6KxV6iTrb5nlS8/Uo9pDJH9Ma/WXxvsmLb6nxLmff721BDvHmYhE/4eJ2kiaXxw0yu9YKiifFSo
	s1XNs4D0HT0MQSoVDvq3PJVbZGJQyFhXCc3TuVdsjCe6T4hqEyfoWgJ3XaNWbZJi5+y4=
X-Gm-Gg: AZFdTZeYeS9N2MhlMkhx8RU2TXqLgFoyT977wsO6Nv0jtgaM1GntRaFvPLFlcgP6dqb
	cVQTBeJDRxpRkhRORQ6Owe7RdtRy9p2Rz2LTwFfY1sUYC3DYS+WNigR3R87SXEIApNcNOriHTVa
	CayMLbe0t/U2YhRpoMx62buU/VCPIGuhjTWugyo/YF39bMNtwwGX9vHjtdpw/+C/IMUJT/EB4AL
	B88aAJNwe/JX7/pzh5Y+mwXLVRVGJB1y8YkFaBmdc4l33+2aLIZXwtOeorKGpQi0mI3oSjHgCoz
	PYeDSdUTbDVeFcSpXWf9HKvEpAsx34KAunnSfVwMsEWP19kdDlBUYk7bICJeR20YFv2Pa5TA/eF
	ztibh0Zxe5St1c6bV1zE1X2FcqLjGgv3FUwDSx5mzV+WuyzXC5qPSdWJdFBvcmq4n7LBp7A==
X-Received: by 2002:a05:622a:e404:10b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e464cd34cmr101461241cf.4.1796645675107;
        Mon, 07 Dec 2026 04:14:35 -0800 (PST)
X-Received: by 2002:a05:622a:e404:10b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e464cd34cmr101460761cf.4.1796645674481;
        Mon, 07 Dec 2026 04:14:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c52646b37bcsm380656566b.85.2026.12.07.04.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:14:33 -0800 (PST)
Message-ID: <6da2fa7e-0952-4908-8445-33e0b6720417@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:14:31 +0100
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
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe
 camera PMIC inputs
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, abelvesa@kernel.org
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX9pBY3fdxZNMz
 qjrsB2RMeiAUKdyeI6QUUfZvwE6ATKb4N0dl1XIAokO/iiINsYahvtK0EWG+wVLlkSS84pyEYUF
 Pi+CiBd1Se7labXzkuhybS9NqW4lW3E=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16a32c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=MCt5JSOtfpyEulQ8ezUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: hiqehrPC_NozNJgMon2Di5xzXjsbFrDb
X-Proofpoint-ORIG-GUID: hiqehrPC_NozNJgMon2Di5xzXjsbFrDb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX8gSEX2+yqMgs
 RRE9pkAc4vrv4hIWln0Rh/geWt6/oFGSEuwW6RBwd1q1zweq0n41zJXpRuMkpHP1dFrpHydcr4z
 w6gAggKkpKdEQPodst934MtzI3HmBqPZa60gSb5CIBoRCFsbjla7nyj1q3JlYf5AD/4+6UoWG5K
 A1iVKQHXW221XhtwPG4YVEWxGRx3HuYFGByTh/WN5md36m3R+XbKsRSRDY/xu74UodmTlQ3vpwR
 QiEzCBJF3fApKwBE7HARfH3Rk0dE9rQn2aXfzvCq6q+FDuQ/4ZEXSeW54m2cPNqAmr+JOkpkByj
 Cxo8tzAVFKlwtofl+sMNNRbaY8LCR0cYUi0T8tTBVRsnIiU1Au/McOKZOBGg+p+CmlOakLHT9SH
 zDotGsmzlaI9/gx5iT0QI/UET2T36K9kF9Ta45nXf3Njn7fuQNB6BANyHc8B93L2vQdRiXm/CXJ
 +A2eusMrRyjlErbxyCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/6/26 3:04 PM, Qianhui Xu wrote:
> Commit ca0eb21c2777 ("arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
> Legion Y700 Gen4") added the WL2868C camera PMIC with only its VSYS input
> described.  The binding keeps vin12/vin34/vin5/vin7-supply optional, but
> only because a board need not describe an input whose outputs it does not
> use; this board uses LDO1, LDO2, LDO3, LDO4, LDO5 and LDO7, so VIN12,
> VIN34, VIN5 and VIN7 are now declared.  They all point at the always-on
> system rail that vsys-supply already used, since the SPMI PMICs that
> generate it are not described yet.  The comment on that regulator now says
> which pins it feeds.  VIN6 is left out together with LDO6, which is not
> wired out on this board.
> 
> Reported against v9 2/2: "missing vin*-supply properties on pmic@2f for
> active LDOs".
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> index 73f4452..5fb094d 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
> @@ -46,9 +46,12 @@
>  	};
>  
>  	/*
> -	 * VSYS of the camera PMIC is the always-on system rail of the tablet.
> -	 * The SPMI PMICs that generate it are not described yet, so it is
> -	 * modelled as a fixed regulator without a voltage constraint.
> +	 * Always-on input rail of the camera PMIC: VSYS (control logic and
> +	 * I2C) and the four LDO inputs.  The SPMI PMICs that generate it are
> +	 * not described yet, so it is modelled as one fixed regulator without
> +	 * a voltage constraint, standing in for those rails; the board's
> +	 * actual input wiring is not documented in the sources this file
> +	 * derives from.
>  	 */

Your LLM keeps generating overly chatty comments again and again.
Please tune it. I don't know, grab last 10_000 messages from LKML
and ask it to follow the style and keep that as a skill/memory.

Konrad
