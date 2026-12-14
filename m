Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241736;
	b=aYAMBaaDRpvGoVnmraEdRQbWFiRECTB/Gbs+dMnBvWUGZo3+eIRFo1GAi99ty+t8tISq
	 qXfyT0MTUs8c2Kndziwcx4Vp7bXRh05e6mtq6BTFZ0QiXJrhCMqN3UltINQXGW+SFisUK
	 tkVJs7dxdZzQBgUQ5BRTwRuCYaidXfaW+B3jjOSDuDLd2moISmplI8Tc/sL3Ao9RCKn5v
	 0glAFCnaJsoi9fwigL/N8C2jxUSxiXGvwO8pG2H39VG2bF3qw4xBJjZ/g/Hab9OZf8gku
	 rw5sSx5g99tSHNRpJl4znmt2ci3QEGvFZwG+S8drhLyjBqWU8KykbKO4Y1rb0kG9xsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
	b=eV8NPlAeZ703VCKTn2YCyaMcT9SRcDD6Mi+ibwvzU+O4f9JZ9uY2Oyli4LIEruFka/63
	 Z95gfn+FdbQfO2mBZ9q0/nsN+rpbDuaXO72x7FP97X8OiUZQfQe57/U7ipEA9YXUePv0+
	 qG/kz686awUMgGrHgK4oxQsXwDf5T4fNn7X4YqWl7yxXmAytynhCl1NmXx58iawA64Fqn
	 9mDEWvt9YHUM/MGOdg1qgDQsKjq4+qIn25x6ghkVTnbCA8psx4bEpqyMTi6UV9QrXlQCw
	 1UCj15tLlTdLNIbVCOq7Iwp197oAM141VD+wf4fHj7dW7ijDS6Vr9xbHO9Ps6E9ppRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF92606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF92606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BZN01569096
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=; b=T4Q9AEFtbyJlAzgq
	s4JuRqZedzH8ZIXcoDT3oCkJYsZ99HmNZX1xJaOP9eSq8vXe89wP/Dyp6tY1rY+x
	mcqrc7CN99o6Z2rSu5ma4ca9z2yGHCQ9kw84bdidn9/TxJgBERRt39LIdIVI9I2S
	1IKYxYjUI3AZhXE4KhadN0Z+87kntBPDVDr/c4fLD7o6uBymrJYdJhI4sHzzkLrl
	qR1jTt0hSHRtM88+kNGBIwqtpFPk0ZoZZjRbxh8/1dQEb1jKWezriwgIXV7GAX6F
	6npF0k0b0md9TF6dvcpmOPf1e94VA7p78pom5dq54f/nh2HEBy6EvKuhwRgKaxN/
	jyKq+Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0cud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so7966771cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241734; x=1797846534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=iKt3OgQLl5dJiV/i0uDtGl1m9utM8WQaz4ECWlUHDOphN0mxCgomBNFFDKtrifuCSK
         WLY+mQlBYzqBt7yM492PJpGSEnxzY1/J6nvzKzqMromqBYfNC9/hwNTg4Ac6wAYee0qT
         gzuLEJcck0wdLfd5ola7NVTEkXMMIKBxW+EdClik1iNFj+VpFuHxSaXGjnDoc/oxgmHD
         2G/RMUILWcRYFcrthdkK6el1KPT4Z5OUX+sRY3zfNtXqm28D48ih3i4g7EXBCYsMFUkb
         ssIimz5+FphjV3y6vsI+1CpYIEeku1kIo9nvl7WEFDx4DlimJIryIcHNygx3zu/TDUGi
         IHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241734; x=1797846534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=zUPIyF35GSEYREYHe4g3WFtcoBH5QrWYyB7QsHHF86uUP6+qktrBBpejf7ZPVfIyEF
         8ug8OWeJkSSXyhHJ59R6lzz1czmlNmnS4iWPrmaB03tW8gns11JgdTyyKEvU4gAagrGX
         p+4RMbFkXjLMeTMa44tkAhENvvfADXkZ7sTViJCS30gis40cyOa5VqGuroJDC5qrnp6/
         D9WznG9bPwi1wPZn+ATevpsN+a+jhyr7Oq6QhK1YqSajF1n5608X4+3cdIzRAsp4RtRq
         ptbaIm9Zmfb2Jx+hZ7jmIrCV4Q7R4U39C8h20WeWi7pDH8Q0On9glyqUiQ0iFKzXZKsY
         /eow==
X-Forwarded-Encrypted: i=1; AL+hErFz1TaAdbV+FxHhmSATJEuaADj8a9dyh5vxDh7Dvehn9sCqGoylJUTRcgufZpMDAIjxw/hLo7Md9rGNbAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Up3JaeruzukJNVu6WOP7TenySdCFqvpQiLZOE5pfuK9Y9243g
	3yAVNGnSRd4Z8ldl7GzDpgxgdt0iOpIWyxhNQHpbxghPLZNp80nDMBQCH6Be8dHFDbaAr2JM2ia
	xlH1tX8AB0B0I4UHEjnxk6Jl3xm1eC87hEZGlGIIEnw18yy6eGMwfgL38dIVAm2oZwoM=
X-Gm-Gg: AZFdTZc8h+S0k+RK4jDXKEeBpJ1Xxr3SsyWrECqURqW3Mhj1sOKRznMrqxHXDLi70Zc
	bhhp64mJyxAXZj8fpFsUTuMLLcCXLL9OcQX5mDjnqLAuskppSbTfaPE+7b5uGCVj9k5NyS1KuQy
	rJ+Ax/71bpvX443Y//zkmb5EzI4xqfR5GpKxW23fW3dJ38I0+ECoRznRuy+aAUB+Vf/YNPLvW8i
	GJQa1kdt0E6OgRqaAAxyLU5NnAfVKLfN1PgDYemZVNlLR7dbbOQrHedzCpE2KTdu84l5HBOgkfF
	tpP/ugndg2VEGM8qvYW1e9Juibrna3fJlE/MITe7Lq1yR7xi+gwJNUajgwi7xFmu4YuIukgNfL2
	JasOxjcN7uiIIwUhs4Rn/IeHfcZPmQAhQGU8sO2nSdlSBIw0pGP2WQuJzw3dVRQZGHIvg3p7+bM
	4b1N+HbDQ=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210581cf.1.1797241734222;
        Mon, 14 Dec 2026 01:48:54 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210281cf.1.1797241733757;
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b681esm153475066b.53.2026.12.14.01.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Message-ID: <57f4ac2b-fbf3-4288-adb1-4950470956f0@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:48:51 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in>
 <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3H86U4bv6aykwOp_ueQz9oz91fXP76Kt
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbb87 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=YIRO4eJe_6PGzu_dSmoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 3H86U4bv6aykwOp_ueQz9oz91fXP76Kt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX6Sy4GKC7QQ4l
 /SHs+f8KE3sPJg/Uygj8XPTES5H83urYLg6U/ZZlHztZGRZ5OkQagRG1UnvYN/XXBbSrNFi/pXz
 zU3n/BkaxNPgIlaL+W8jwrKcRbY+z2ZhE+70o4iB3MVW63DCF/L/nKjfX9fP3cg8I7cuGEpEIVd
 7JDdAE/Aia/83Xu+5viYcfKmMuJqqKxj90X9BdVp8c7SXOroVTz8JZiJT0tcdJB2BmwZdR1aqE/
 H7vKQ2ipIzNGcT492wlTKJAOhKgAhQbcGS/oYYTO3mJe0wBAvONfcPCuzEeWL71GqmHfYngeXUC
 1Nzsbhs7nwpwh/F2G0IU1uYsU96FGj/zInwLwPrnpXTP1RFHjWY3PmdY6UKj2SE+41KbDpi4QZl
 wY3Niqw18SpAwhk8l/dhlWOnweXG2U1gc4A3X+65NIYjCxHu4BHYgbac6eQVBBjQu6ERsU/sNvt
 VZAd1JwmEUFpasrzVow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX5TrI+KoJamb0
 qGH0vE3hSkv6R+YbUW2zohtWwgGuynfxZhmhnsYeidpWgxtxbrimVlHP2Sj5/3/x39bCxdRibjo
 EXR5inmEs5d2j1OMWb5PaA0lR4H4VvY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038



On 14-Dec-26 08:06, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Feedback from my doc-reading LLM regarding missing funcs:

+-------------+--------------------------+---------------+
| Function    | GPIO route               | Mux slot      |
+-------------+--------------------------+---------------+
| rffe        | 101-110 (rffe0-4 pairs)  | 1             |
| grfc        | 100:grfc12; 101-112:     | 2 for 100-112 |
|             | grfc0-11; 113:grfc0_mira | 1 for 113     |
| gp_pdm_mira | 19, 20, 21               | 5, 3, 3       |
| gp_pdm_mirb | 43, 44, 45               | 3, 2, 2       |
| gp_mn       | 22                       | 3             |
+-------------+--------------------------+---------------+

Konrad
