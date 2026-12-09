Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810413;
	b=VxRyXzTOrZDgBi8Clelji6xepDM3XV2hHGYnJChzFWBxHw1ooknShVow2mtPXMeItyFt
	 UgS9Lsxj7nOt3Oqg8/Eiv99fw6oBM5OH1RHKrRLmrU4/j3Bh2hjNR1Uzgtj4nnbOTrjsV
	 1d8jz6B7HkHNedJpnfD45evPK3TGettWaRjHtoFqduj8izm+1wofjEmvZIWSc6vV+Gvve
	 ZJxTUgBzo9NdpO+Gbr9cK637YEv7Aq5Z2A+mP60nf5EcczrJvq/p12nLbGP74pHrtOlD2
	 JXf4ihkd5eKXXwgpQ02XSDs6fVafy/zv4d7G8NIKnY0z0+5bicBcz42VHZq/MHZM4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
	b=m9uvR4GMNYM3YeeBiKwSfbcI/6t+B9x4NTDPXQp+KmtoQlmctxfNzsl5IqCF0MUBFH6Q
	 h+qIqlHNqQnX9Rcb6BlNfGyb42q4EnQYXNWtKlQ0odtukzQddS1I89ASNNkCEtnqNZD75
	 Qy0xRbdkBw9KBGsNxpTBPQJqbSzJhKPGex90HBucFJvwPpXQA55FxOXyvoTNxRzso497V
	 k0gylQvNi0M/gIZPLTe7NVCCw3UtSirny5G9eOgNbpcvDeBqVKz+NqpT3+vd2FZGoZgtZ
	 kY1V1ZKXFU5VaEYE8qSjfA3JKZRWxAESjpVy4obpZE5bdeldGOoCWN7TeqNB8iAz2dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZShb743u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5WTshJZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DB0606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZShb743u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5WTshJZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aKvE568919
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=; b=ZShb743u8qlCtUev
	V4HWMF2NjAF6/H6Ib9E0UKLYoYQSWlk5+zXCERHwJpATPdTzfhVPQrraSXfY4gxA
	gGPg7UqqFqTxSyOErXqQwZHsars3By9qY1zS7dfGoymm35+85EswvGEW76qiJr5E
	ePURFnN0ni/LJ6x/FJHYx3hLBrzqgx04ndoYO42nJ6SU6U2TELtONHRCBcdGHivo
	LgCuFOaUA87P1Qm05VAuk6RHPS5MowWujAcwA9ql4HvgCCao69SLOxQ/ZwqrQ/ki
	8Ml2qb0Nf6aVZ93+W81DFBRHtmgXckPNdmu93hkgbFLR2PM2GAEo9B1IiZoaVn7f
	P/lXRg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2ssm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:00:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so1749641cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810411; x=1797415211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
        b=g5WTshJZeLsYN23qgw5kwub952TG3xVW5tURsmBwU6Foug8U/+gu9uGTRKUP6b/3z+
         rK354xnkEkdQhJMsMKvfK7iDjIUbOHi4OXZuLuOQmPgTkGGYDr+iZOYMzKzqjhuSe4vb
         jhQyDK1SwaRpNV5fSz+YD/jVEzcbm79EEYRnBS2fkfHYHhVkBwUhqB7pBBUytrqpEsq+
         j/me2cFsug7TbDSpaCOMOLYOwCf3ZQptIyqAoUKkWpKihh2AgDtRAHZQV1xzN3wkVn0z
         mkDiZYZR6T2EQEq6As8T3H/f1ujWTV6gYw7PaYhOVOUIMfmsQ2O2n64N9xQ2m82TwyDQ
         C6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810411; x=1797415211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
        b=uKNVd4KYu30VJ1/BxsNds9JFpPrLLdBIKzpD+F6jXIctlpBYlWP76ArleOrYXMEyRy
         ykbA+HTd9KQ/VsRYyaMq2SWCQY7S7L6YR1MrZdSdC/J/K9QB5CSCPc8LoUsbIMgOEc41
         g/I6GBaFrqrYPTH4HK+6KgEWLBRTHI1Jcd7I8hDAo3cbwH0Di6Gkgg2V9dfWi7pwh13u
         QA5blYjkzaF3fgYUlXwr4coFJSEbNXm48geMbKbDA7zmhT0oFsTgOfKmMM3gB/xR4LgT
         LbNS8rEavRtdR6vySjYHNSq4p5pv5nixlYtbeveFqSt+2uIIth7VYdBUyZ5/bG5rI/ac
         e6bQ==
X-Forwarded-Encrypted: i=1; AL+hErH+JrJ9/ewVEjmAKwDnIR2R/xLAP57WeELvPzCwbnSAQQg+kcMav+Mw2m7RtOLzmC5gQ/WIXvuqPuGndcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkeGh91TnMSvuM9uRpFUqZeEVCyUT8+duOIgfAasiFdZnV3GQw
	EPN8A/diOdvu2d6P4EX9qNnT+FV9hnv1tPRYjGp3bhr5C7Z4MfaOcFBWzX5XCwLsn2fXa/adMbi
	/ybqVdlDaLZO+gXJEtfVFPSY6xekU1cyFP/y6zr9GdKdZW26vsdHxq8EtkQOdh3/V9zw=
X-Gm-Gg: AZFdTZczFUf4696f/T5zDCW9IEujZg2G4/XGphtdKQGVNohgDpnp0ypHvZmpU+n8HIM
	VRZu7nAxLWu+1Yr6kZ71REuWY7MN3xJq1A5uBWUQdWUoO6R37SxeOl9e15i4qv/wtCr93nA14ML
	cTX0tztMGTCnZCOWaUDRNIftrUXZFBklEoq0OEeRrD+G6BAPAGtZhy0bmQ5LLEwVKuXC3FtwVlz
	1opHjk/z4IKZ1oVN4I1vEpz5qTksOlRCP2+01539VmgCIhb+8f3COojxgnroUI9qNg/yYWKMWXR
	1uvXyWZKyrbCW15lzE4Qf4zBOgfrwkL83a4RYJQ9kh04y/sRKiHS9z1uG2w9kzUIchD01nt413E
	kc9xKPqLKFLB3zV3ecei9K+F4MZEsN9EFdG+dVe7Iy1/t7JwRrtEQLiGgM05f3TL3n+ydjA==
X-Received: by 2002:a05:6214:5011:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923ca205f0cmr13958716d6.2.1796810408933;
        Wed, 09 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:a05:6214:5011:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923ca205f0cmr13956136d6.2.1796810407694;
        Wed, 09 Dec 2026 02:00:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm63709966b.22.2026.12.09.02.00.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:00:06 -0800 (PST)
Message-ID: <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:00:03 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX/NzA7oKhSbLA
 UbaePq+B8Qy41UdljBwDdOpNOKwxMpfBRa0DUGCZE/Ob9aweDMqm6mYoIAc9he0G05P00uhDhi6
 R/QSoKGU0GrddGdM1Cn3d7IguJYqKdKYIdIFE8el4plAq17Ggg7G+R1EuLAo+XNiyuExJt/b4An
 7ZMD2BHU+bI+MS7A29BGyJMFXyLlbfBEJazjSGG3ryOXxYS6KUKzOUUK/1S5W7wXqqBHG3fBUaw
 zZEDfyK70z4UCVIXXzKHN4oXe2aX4EcCdLIzinTfx9HOiuD78k6tT3LvYBQHROVoX0uajmfKAnd
 TW0ZncHc7dG7Fe+vEiiepWu6MZBFHKIMSuwPfLP3DH67Na1NmNY9Izq1K3gahNDhNtJa9Fy1eSW
 bNFUr7F7loS72yoL0VAtNmoKCHkS87LsXDrngNxxl9jV39JLOuMgsScWCWiCO6La8jogTXgVvv4
 GNtDY+se8YMCT1RDX+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX5hKPam59Ncf8
 zz69SItEJyQm0S5skc8nV9N1dZXs63wnAk8mjxHNCPHEjUxE9SH21h0x7rMROONyv60Uaa+P3qo
 3Kh1IaUebbzM/Woqxv9Y0wHZcsH7OlA=
X-Proofpoint-GUID: ftcs9z58hfS1S2CN-Ef24rWCn8XIGSij
X-Proofpoint-ORIG-GUID: ftcs9z58hfS1S2CN-Ef24rWCn8XIGSij
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b1926ac cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vQGs5hWm7UeeEqlAeOsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

On 12/8/26 11:01 AM, Zijun Hu wrote:
> Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
> the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
> topology.
> 
> Assisted-by: Claude:claude-sonnet-5-5
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dts         |  1 +
>  arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi | 75 +++++++++++++++++++++++++
>  2 files changed, 76 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> index 439838e8a27e..cb22a6c3e0a5 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> @@ -2,13 +2,14 @@
>  /*
>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>   */
>  
>  /dts-v1/;
>  
>  #include "glymur-cob.dtsi"
>  #include "glymur-crd.dtsi"
> +#include "glymur-m2-wifi-bt.dtsi"
>  
>  / {
>  	model = "Qualcomm Technologies, Inc. Glymur CRD";
>  	compatible = "qcom,glymur-crd", "qcom,glymur";
>  };
> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> new file mode 100644
> index 000000000000..f1a689761993
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> @@ -0,0 +1,75 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/*
> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
> + * the dedicated "pcie-m2-e-connector". Include this file if more types of
> + * M.2 cards may be attached.

I see why you'd want to do this, but let's just contain this to the
CRD DTSI, as deleting and rewriting nodes like this is very fragile
and the savings aren't great

Konrad
