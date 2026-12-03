Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313228;
	b=E2gTC1CoNhBl3LPhnRUrJsD6mNz2JTEesrRwFgHVE9LiQpU7WGZuKtSbaBSjZuRn+Zjg
	 WHsHf9akvmI/n6GL4ivdeG9xx42GCE5GUJw8eSc7a7t7bAdmSf6MnwUA+Xo6sezuzc4jF
	 eRuGJiKXEO3R1DfQMtaL+jN+TpbCO/8AA/QMdV/2+CQPCOIf6rUBd6lGaAo/D2hCR/Ug/
	 OVb9zJFS1yihmeom0IdhHCouiq2IXb8sI3az3QlbNK6bj4rLuwAEzyUfwHvwMU0OcFg/k
	 cWh0pO4il5YqWCXEatDSPJyE5UlKMleygpKpVffBK6VkH0IAjMQo75JDGmiqrAzBsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
	b=zIvX1lVeZ5C/N9t959EDpO+s1RYiiruM/4Of2IACRQ1oaINH2Q1rNAU32F9CtC3XbVNf
	 6uGxV9KDEA2skvBlhEwEb6jglh6qB2i1vCIv29xV+I6/opedyEuguFwAYLCIRV5o+Eajy
	 UOfja+z2gwuMGM6j6kqGLIUpL2COcPaNjFa/Csq3saTmaaZyM0352Bzl79LLThwfcthLl
	 4KMJSUjnTINfRaLuerzx3lY2PDXxN2S/fzn5EcHcqzl7+7fVCoc7udXbYEhiQ1kBhJboV
	 LLiSWvXpnrqhM3vuo4nYYi0W4+FVRI9QmjgG0vmUqdpoeyzBKyhFbSPfdB4bVA+62Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+KBTqHJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A333606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A333606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+KBTqHJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmRhf4074274
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 15:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=; b=ViUrK+mX0Zmrx/am
	syqnBASB2OH/Ir+6cS6UFWTA9OIDLZl7XBsHqHeVD78/3sXSQy4gmiK1X4etarvf
	zjVnSMba5Efw21v68UKRuRuXv39N6hWl5GBl+JuqklvTuBHnftfWgdJUr8ESQCls
	hmx6e5Snb7lyWPxhu03h90gFU+2o0KXRE7O3pcpg6ATc4LRHb/43cuWmWxU297yO
	HApbSZUUOltHTczrlwr9eQ99Ei63F6csObd/uh0C74qDn/DeHmJiCylxA0uAGW72
	bu7OVo8H63WbfYaqp1Tb+kdHTyddJuD4lky2mrFkuHnmeQNc8vVBG8SyVXO4k564
	L+IKGQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7apbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:53:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08196b148so39945ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313225; x=1796918025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=Z+KBTqHJ0a2zXigtr1lebFZ13VZBbK7YNBmsFoz55vnoyW58jgu35JUloLLHlRZpEV
         OBFsSSm1BVGnqxXH/cwDbmbL09WOQjFsDJwYbj7MyXyZQfo7PB5yJ3KrV9x97k2khqBN
         IYwiZPWIKErK2MJAhmlcyuoDJAQHJgvNwy1fUOG/tGPm/rddKqnNEd64c3i1CHA0Xj1H
         +hnaL5si1cjcZFihsuVU9pb4UptFMkogWK+n75lWxqRB84sXN4ms0bR0GXCAdJmqCgt5
         5t8Hw3ERXLCbOyfNQZsAxUdZ7qMpogb9soAQIDfSY2CPNW1Ebf70jz1CxC+CFt6snhin
         /AYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313225; x=1796918025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=hthfY8Ud5Qjy0JfKTs0ITVdM5OLe6ntN/7lqLH9wgmpBVaUAkB0QYxR9p1ywjXtdSt
         nA+embme9ttY1durkMccSn78quYgLDRpRlODoxl7hXqox2/krLW8m/pZ9m48+a6b9How
         HPZXVqyfmTsAq0gRMeIKtcWYItSzPPLE4dC1t1uWhIzwhzlS1sjSHuz2DYAKpACDISyA
         kdplBsQPDNePkd/sCNBPwdrtwKw9RYfSGdxO6VdJhDrhDvsXZLh8tG6aM90QfnG2LnRc
         9WVw1lgUhgFrVniNQegclJovbcRdLvATwTdQNr3PDe9umSW50Rkq7tt1h1hcIRR1sPAv
         piDA==
X-Forwarded-Encrypted: i=1; AL+hErFVdK+IuY1veBhCMGAPXrKIkTwB9NMs3u22XY7rbDkJHT9hJXFo4q+MmIHzl6E5adXV6stwHFztrI2VRb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aj1KqEF85wzO+/SD+yi52ATUTnUcDu1PKMsAg7pgF2aJQvqVq
	49rf8RWnaICyShtfVNIyyzGTAVD2gXufyB4mb+4j1jsNsA2JnYu3HtWccp5gfQldbRaHLN8xDK2
	ibQDKvIP15uasrqX0j6/fCcfyWxYnE4KI5DuCzjTVNCBq9VUqxX/Ds6cfdmfdvqTROpU=
X-Gm-Gg: AZFdTZckXNXV4r1+Cbsu8sA3J2r4g4sWZwqm9DYTgIsYgM3ZzB/rEz5/BJdVCS8hm8R
	o1q24MVzNTrM8T68GMWH6lD5ho05SftmxyE6ZDxmM2abpXan+VBzN6VHUxJd6I5a5o1oOxHyL73
	fBKiHSvQyl5zkK74r5iFFkfMs6hcsgPoC620qV2tPSt51SB+09ye+w3FqHq5wfQmxnm3DTjUm9l
	aCbGEk6MKLOC+ZM06+njyGrM5j4iEZgm+vrZ/mC1E8mx7GQfBia2jwSQSQin55vc7ApCFSVgfP8
	hyPr4p1O64RWqTivi8hYXN2C3PN74zXMARbG8mib+PeDjR0MEnGhj7pWnLJ5zd7dwPG48G9Ttdf
	U8ctNQ82lE+UkXG9I4Hxtvy/ksERKJI943cAiSnniGsM9J0zommbnavu7rUbeB7mYMbuJBZRoC1
	cx0pW2kg8=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917457a91.40.1796313225286;
        Thu, 03 Dec 2026 07:53:45 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917420a91.40.1796313224718;
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm4926819a91.6.2026.12.03.07.53.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Message-ID: <e674cc25-756c-4c99-b5a1-8bfaa6dc4406@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:36 +0530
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
Subject: Re: [PATCH v5 3/7] regulator: pm8008: Add mode voting support for
 PM8010
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-3-5626ba17c0fb@oss.qualcomm.com>
 <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXyUKbNIg4Ftau
 WSnc/LYw6k1Wiz9tYv3AdfeyP/OEbT1nvh0nH9KxZwbobEKT7TuNYN6fAI4DvW+OzBHQQGs27QT
 VNiBsmkqJbv0/un5MdMmCyw1yNrCYJYFQvh9Opc1Z8z9WL/w5ILXxXewnYdqJEwCqTZxCBDHwqx
 lxEJD8pxthT4dcDqS8DycDPadh3le8CgMdTovXFr07dCydlISgmiZqo10xyH0ttqLlJ9uCUiIe9
 DnkoZLMn3xBLlZ9v1SYPUx8PdAgmjww+D7WyVLW77hes+ZgAaMM6oMKoNQ9xqk50V5CExl5Lr5c
 qeAu3/1HnX/pO3t0e36yDoOirmItMz+R8XtSVMxfai2xNl5GrvW0/18OXaYqvGfwLWy76v0Wddz
 tYJkt/ayUuB4fdxQwY4ZAXJLJOKeakq3z9HlTeYFbaRplC0k4wLXI4eiOhovGP9laJNOO7NcW+I
 rHTQXl3JLuS0W35oxQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX/cvArODZMYxl
 tVNw9cOzrPKK2xfvhDNVdJH7g2ZZ6jKG7c3ooTJX4o7jECmrT9HcwV6D4xFDDN72VZ97mr6gfex
 svfGUOX8tTv2QR5wK2A6lhMrCKYDi1g=
X-Proofpoint-ORIG-GUID: 4zIF80efYOt_IPEMbfrm1e3JGStpVlln
X-Proofpoint-GUID: 4zIF80efYOt_IPEMbfrm1e3JGStpVlln
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b11908a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KEgvAH4nosCLr4WuvhoA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
>> using the mode control and status registers to allow clients to vote
>> for LDO modes. Mode voting is supported for L1 and L2 alone of PM8010
>> LDOs and not supported for any of the PM8008 LDOs.
> 
>> +static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
>> +{
>> +	switch (mode) {
>> +	case REGULATOR_MODE_NORMAL:
>> +	case REGULATOR_MODE_IDLE:
>> +		return mode;
> 
> These values would need documenting in the binding (or use the existing
> HPM and LPM values and map them, LPM at least looks appropriate).

Yes, I'll add a patch to add new dt-binding macros for PM8010 modes
and document them.

Thanks,
Jishnu


> 

