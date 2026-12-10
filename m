Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917040;
	b=n3P1DJy6Bfy6XiihWUTDW4gwWAwF95QXeSU7aVDa8R9Z//vBEOSwLmOYctb9Tuv4/gAn
	 WoohgIvF3Vw5sciKt2zKtiRWEkTQjRgL2Izo7vI+Mw4FSI0EmJhos/DN9s8k6mJ9OZdHG
	 mhgNh6jv3s3imQIa27GcIW6KXNlOB3PTQz2rx+IVxpZzTqmZfiWE4K5w8aV5BjO1xR/pu
	 HqKdDXnvso0NpIRpsimTXAc15/2wnsIW0ryy4WX5uCAqUWofhgGzYtVBmhtI7cpYFPCz8
	 HEqKkc9hpyp3O7SWc81T+HLm4xptiDYtBGtqa6tbV7ABkfJGOvN0YWZf5dkHx/OXS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
	b=G8+5g8Pslc1+LsKLWvOZH51uMn4Brij6ppslP7xd+Smj1SHP9mh94LEcTLH9gYe0QJCA
	 hhKQ2XG7wE5H1tkFxWVRVaXMMVdqJajb+rTfOFubaeyqjblxVl8KRvLHRnnqgSIt4+mtU
	 b5A/orfeLfdu0p++06SBRJ+/kNFXInlFxNoiuTlYjbCN4zrQ1SkD5C6S5haJAIi+Gsn/0
	 AQPFuL3VVhLBxWdQ07pbxDleWoQs1NEHadFPuvZgD76fyxBin2ANXOhCkAydsHYeqrGlx
	 rsQSfsJi4TQa0fU19a5SEC24ZPNruQ1tQtaHJ/TW2QC13yU8TG2g4gdhk+lJdr+3Dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sk34Smig;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahxMjpZE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5947C606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5947C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sk34Smig;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahxMjpZE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWdnu3227590
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=; b=Sk34Smig0/PmrpgH
	8uEnZbwHDR90Jpa2g9YBoZtCa1VG1pd44UjzqeVp9L3sF0we1yEcIyXJeOWisEVs
	NCmLp7rr5X0H1vadL4//NFEtIyghSNadFiYzjgzciXPFbTDUOEqm0Vjim6Z1yAgr
	BgG3ZmyGCsXY0R2iUM/5bGh5ufJ9AdYW9wlXO0a8Cn4zOORNWdjVFNy+m7BeLv4c
	oDSMipxxeV0MaPqrKTOd3QT2a4O7Qa7HDLV6wJW+U+SE0J9XQKzFkb5dPgsG03cu
	mI+rXq1WFYRtq94oQ13uNgox5Yunxj39k6cu8L1yhBkFqrnFuVaFo0ilMGA4fs3U
	UvlQGg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8a5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:37:19 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc2c798d76so1063137.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917038; x=1797521838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
        b=ahxMjpZEpGX+FDQW/pN2ncAdHhgs0kx0ROGdOGrX5TnraGZfp//16ma/L2dWL+LEER
         ZviPwq8VrxmGREfL12NZBTbYTqPigeZXPqNs7SVG1MX5bopNTrPSsLtAtimtA1twsWHF
         HUbX5J/bpOWNf8XjebYkWW3nki7l5X++pcWurQ8ts8mniB7xQcYKzWnkLiKhCD4V2KH9
         2KYLKAsutddxPdN0UXPMQGx3ntY4zzY40OEj9M/+N8+O3bbp5XSZBQVyixlcXF/naqNH
         1HbaWWCQOWQlXCKdLt3nWrU5UzuPWTEwcdQhBuk0XL3oxKtE5phYo6yjtioeHdGRtpQU
         2+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917038; x=1797521838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FNbUXZYbMSxARCJGgNmsI5XXZ4F/UTQygSnmVABT2Lg=;
        b=nCkk7hW0zRJy+TxVzTN0AqSUl+u08ZVwbFR0T1nf4axNkV/FuthxvO3852dI3xL1ry
         dbnqnh1anPfXpZK8kjCDCAVWGKD6jKqF6pUaYiOTXFEeDJQxx3emayaKPsY1CorAcq8s
         T4T5amHKEbM8FOd5U4KvnCh19E9X6/1Nsmefp+wD/J0QHiSf4IxWECzAXcXgTvw3sHWH
         bcKgoNpVqO6OECcwtb42f1bnzap6Bmrbl09UFR7tkAtvVS39Qe/J1y4NJSAploHRQZeF
         8Hz4gujSDk7Fi6luSyA/acdFmOKPeDOAg6W+PtcrGLjAnXJ1AXoNbYKuv9kfQJHjQp1J
         p8Rw==
X-Forwarded-Encrypted: i=1; AL+hErF0TNiGZCRvLMiwVvIrF5q1Qhqd0yg6YEOyK6VNUnrxjf9k/M7XHbM5qQ7WnH7+hUc8gDWTFD1xhvNmSI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uERXC0+RFqaqRcreRYwrQP/nYt4Yvck+82xnAxA6+dayVX0E4Nl
	yJLA1X57L+U6kaWIn0ggJV0NVxghLuhZ/W6vjez+1Injvwji3ijAVsTw3T5RYtGhaZ8J2u2Nn8K
	z+pq+84fCYvxZFqEAqLuGs++s8gAV+XBXwnK/DxeCu/AI4gILgrxmJEVS6fb3HDdzw00=
X-Gm-Gg: AZFdTZeU6LFdcXXuEaediPdXcDao+N3Jm9mvpjAeb82x9E7jFBHV47w+0vGrg8TkzHX
	I03fxvh2Ufx+rXJmneJanwd6cTC1VkPg+A7jjjHKbjWkcYHVNA3/sTHdqfbWc1iUyo7hiGo0wsD
	0uRj/BBOG/BcAda4u7P3TZ2q7CA9H3evUi2IeXmk0DE7j2avfsj1vHaBi3lhfGF4g0EkqXRP2Ks
	AjQmI9SUpyHZfRYo2uzDfEEaBo0SQZbt4IqAYVQfhMBpvpTkTzINX4SeVlZT0k12m6Z/f/c5mNg
	yUBMCgRI18oZFNfWtnV9zXScmIFGFXN3KZ9eAACRwvw3vIGbi5orIAbkQrJr3jBrlGaFfZmfXzM
	ftP7h9LR1XcKWbeVzZZQKz7sCjIoKPJTkqJ6V45hJVhECl6bbpgv3oEXNepdDM3SRQ1Dbpmo=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3266941e0c.5.1796917038444;
        Thu, 10 Dec 2026 07:37:18 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3266915e0c.5.1796917037951;
        Thu, 10 Dec 2026 07:37:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm203137366b.52.2026.12.10.07.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:17 -0800 (PST)
Message-ID: <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:14 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
 <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
 <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e5349413-8d9e-4675-8932-d874937c1e53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXy7HeIrVrzMo3
 +FmecpvYP5ewQpWHiIYt5p9lem2PbGqEgxnkIwX5FPNgPL7+xsQHsGt7csvjBs8F2CoYKHpnUiw
 pMBnlb9czlILjoFaWjRzZKc1SePiI1ojQSv+52RDYtGo8FDKa/cTCtYs5Ga5vGbhVHzqLCDaVaW
 0JJLxKzyYFXxuHoT+OMVua5fcuJ+cjc0wrgzhw7T9iPfAQX2ZGaWejcZYL7mBaD1mDwPuhuPX+C
 H+aTZmKkPcQ8aGIOk8uklsxBzX14UWz2GxPu7F3+CjGX0xDcK1GFXDXtQbPztoUmjuLp9A6cT0U
 kBzvtg02Am4bvbpdXDm/o4UV22JEKNQK2EuJAohZA0d35n0Nw6e6jtWtVJMAY+bDEX/exdmRtFI
 Jfx4w75ztkkA4/V8afH6EeGPto1F0/zWXYo6KPAI9k8zmOWXF5KTUPCRMYGnnvRv4W3is1B2CJK
 ZGj/QxPzFHwJqf003/A==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac72f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=HjORF-uA023Pm5YzAOwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: WwtcTdtZXShLHsLFlHqfyp1KsE7OpTpV
X-Proofpoint-GUID: WwtcTdtZXShLHsLFlHqfyp1KsE7OpTpV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX6jXnI3Mh5qrg
 iDI6B+x/EwCdaGekBmluuHaitvgQD/7xrk3xuJbkN0+v6ORqPqX/5ku0eFo66lD/rNZPXggLDQ5
 F/DCOnF40Zb9dr4giFEQ6dftGMRYBdo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:53 PM, David Heidelberg wrote:
> On 09/12/2026 15:13, Konrad Dybcio wrote:
>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>
>> [...]
>>
>>> The change would be such as:
>>>
>>>         - description: Xiaomi Mi 8 family
>>>           items:
>>>             - enum:
>>>                 - xiaomi,dipper
>>>                 - xiaomi,equuleus
>>>                 - xiaomi,ursa
>>> -          - const: xiaomi,dipper-common
>>> +          - const: xiaomi,mi8-family
>>>             - const: qcom,sdm845
>>>
>>>
>>> The files like (because the dipper doesn't imply shared base):
>>>
>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>
>>> firmwares would be:
>>>
>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>
>>> but for specific devices inside dipper/equuleus/ursa.
>>>
>>> Would be that reasonable from your POV?
>>
>> Why do you need to show this lineage in the compatible string in
>> the first place?
> 
> Heya,
> 
> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)

But one of them has a 3D IR camera, and others don't

What if one of them has a different fancy-tune of haptics, firmware
interaction etc.?

I think it's a pointless exercise to be frank

> The facts:
> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)

I think codenames make more sense for the individual devices. As
stated above, I also think that the family codename is an
attractively-looking tech debt

i.e. I would just expect:

- enum:
    - xiaomi,dipper
    - xiaomi,equuleus
    - xiaomi,ursa
- const: qcom,sdm845

Konrad
