Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920384;
	b=Gpr0Th+WpHBQi/P18E4i/NufVxys8NcGELBj2vFwjMrr9uV9l0D88TNdN4QMcVLbdGyD
	 w1K/UFpkIYtUPXcTi9f/kGvqvq8LFsOpvkgrKabIWNizUoUh6Cu0h0Z4tgVAIad8xulQA
	 CNHxJASOcQdmZT2JwznOa78uahTgMe5S5t2HE6tfsoDdphJN4Ay0HFFazeWvmjxNvTH++
	 R3ROadRm1MP3Tg9tQvk7VvRsheGohiSEbzOzesq3+mx9SoZjmdV/hpFfakTlN34XsEOaB
	 Lzk5gqPvo5bCLyyP8DydJTimMpTa3J4+05HQCA21V89kpYSUDtLgUtj+4ltdKsW4VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
	b=P4IqkdtidANNq14Mc2hg/ONxvlRGryrsFoauiOUqjM4qyIJJ/GathEBT39ldiLBmtSuc
	 PrJWW8MvLKlHXGeHld1OG+h6X3/HKXC8rEaL8HxwQEnRXAGUGIhjgs1mi5tsfvDJ3ubfn
	 1V0jZA7csHK1utWuquSN7tUA3BehcHFnMfydyv1pY4i5EG4KaXW22AOXADrx+yPLMvCew
	 oVw7e2JUVkgUUgJpqbNpH6914n3uOvyLA4PWZ1pwHiqKNqtfPd2T4hxGn163n2KNnfY2o
	 bhHBZRoVe/oSkc1N8RP8rKe3xiOTZe9qidPoMrw7z/mQ5zdmOY3KvVcaqbof8K704Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4149606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4149606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxCHCpS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I22rPNPy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWYrQ3227248
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=; b=dxCHCpS5D1MjeV5y
	Y6hOS1xJ+jkiqSRYCNY+OA9b2ZhyxROygXpctW0JZ8F185i8ApANXjJE2oiVTZF+
	wAfa7lrAKGnr25/xe0/UnAH8QWxSrQcY0Tzy7gIOpyrfNQN5JW/FI9XqKasb2nA/
	091bvDYZqWsxHIlX9Am4uZhm5z0t7j1+FFNBP8411tgggWdaEOYqVQoFbJbR3pOf
	JeMa3vVY6fr/YEBVGqhA3gCGYGwb83hdJa2nwdCd4gT7S9NF7DL3AUl/lDmtjfF/
	chPUjqz9k8azqvlz2/JzUxG/KJ/xXofhY6tNabdFDmLfqsjcCjE4wxX7T81jG6Qx
	NSMJyg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8qpb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:33:02 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0120adf7bso154748e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920382; x=1797525182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=I22rPNPybQgamJh2mKXNXujGGnPXpThuSAo1WrGio4FT7dQcCGPQOix9NfxTAljYIa
         luqqPpkvbOf5JvGb8b+CuwrYripdkrvVJ6C7X3iJf0k1ZIr2c9tgKqffc6NvvH8+P6lV
         JleZsi17IPBJPMNhlUkc/fa3CCOP5aRhh9+qThgKOTvtpFnqRe29TpFAvNmL2HBTqg6R
         bRSdaXJeHwj3YvmWPkhT0kr0LGApVXg8sSe7KP5Kupqo5FnBJ5wePiBSp4dlHcUidT3s
         U7K+cyEzNLWCkwL14S6cowLBHgV16y2yaPGIqwIS6C7v9YqMIa3OdiQZegsqtn4OYNnE
         U13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920382; x=1797525182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Len/g4EPvy/AATwF5XKW/OuRQHby/+JeVysenXiJY=;
        b=ArX+vKoC0EAajTAu/ktiikfS7jX0Sm6oGhAHAF6SizfMiPdhCE2YB4BypSnUGcpNS3
         bR7btKDvj7YvAVqKZjY1HyDpvJK54ZTZu8aBogUrNVnA3vPJUtTAT7N/c0wDy/l04Qj0
         6gN3bwvP0w5qvhYparu/Xijqemb21fUqMjiA2Ugbi/+jx5USQPnUgo1oy8fTxXVrhxao
         ihJIn80QSHgX9+doIl0/eAbSQ7bzTCulkCauGTB/lS82YVH5SHablGbtVTGe9y6xRSQg
         UBkb7qNAAHH8jUZdweu2PtkpIWpY0l+AK8m1Ge4448+IGxowxlrOwil2YMaH8Ug29E1u
         Uwhw==
X-Forwarded-Encrypted: i=1; AL+hErFriFCoJRwsPZRIP85qYYcl0dOXveMa0WtKFrTMzj5LS5OJBw2viLWJdJmnlYbsEZDGDOtySUV/MrIs3ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUEnerlyNHKXVzsOx014aB2GPDKje/6YES7qHfYDk4ILXM89W2
	kBXcEgDT7mtJ/cBMwRzX+pDjugbljXzutm5dYhiNeAMFO2iX6vF9q5j1yyI9Qneqto/Rokwl8ht
	WYiXdFN3hdFBc/dFs02lgmS/FBLZJ6695wFcNil4gFvEux1L8ETljxm0986lhMyIdSjeZWSTXJo
	Q=
X-Gm-Gg: AZFdTZe2+xNxLQQA6plpS5wbzzJG1iL8KqLfgOn6DvI4Sk+uLt177rjW5ZxiLD9s3nh
	DLZbwBtYhApZU1WA5Pi6ih/svGKBudJtebgUJ3EDwIRneagx1PWeYRBys52wN2qLzwgpk30X4zu
	p+RfnTe2oge79qKyxAHAKyJsE4WjcZ8AC0WOCzmTRD/kQoVl9pBtmgA38BwBzWzpm8fM4Pr+u50
	kUGNg18HOb6rDMXFm7k80PgJ9V1FO+xoTCzFuqZHPMul6imOGOkiEW2Nh5/Bc/tebjmXKd6EGg4
	IaL8efzYTo7jirKjbU6nHpplaApZx2AbMGwEvgjvbNhgjA0c48fhPHQINWR06L5tKX684jRfkSF
	++J5QNxzkhEVm/F80niR1OQcSvvpb6V80cVRTpA2m8hNamvo9UjTWi1DK927CbiF6f52BPJc=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770091137.0.1796920381722;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3770041137.0.1796920381038;
        Thu, 10 Dec 2026 08:33:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm5674a12.15.2026.12.10.08.32.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:32:59 -0800 (PST)
Message-ID: <5c997b78-d50a-4452-856c-ec232f2a9d92@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:32:56 +0100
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
 <cddfdf41-0590-48d6-b424-6e978b03e6da@oss.qualcomm.com>
 <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f6207128-6cfe-464d-a2d5-5af42ad24e3f@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX+YGI15jrZoGD
 uIGxMr3Yx4QukRBN5A97vAf8Md+zEFWfUh+j2z1eH/VjkvlRD1sBJSOA9Mb/cERgInmgZdMZd+q
 GeucnXglJYSdm6AWsclvnJMM2kvMUX2moKj5FF0cAhmiiRtzo+/j0x4dLiBrqmkW53hzlXP8/Dg
 mG/51IkMA5JL62m1C01bX5PiUYcJIVy4oVOWWx8TnAd3gaDTyIyENOtpW9/FaNfl0XNEjPfETQY
 cXT0AZjF23pjVDylCZvBDOZgEbZuw8pRcrU0yNFYP0GGfPZjC1kR66Kgxo2wpoLQjdW092j82o7
 Lz3rt4ZfNUNuRu0L0sMRC3yqsdjpZOQSORJI20QWil/OjLirWBCJOMccxc8uN6iOqG559fhTOB5
 4sk++UUjAnKGmM5tuYy1LMJmYtONsWERBzr/juzlqCPTMsqcjpYqw213QYH7MC9p6sJ42uC6EW4
 SaZH/rQ75oL6ddb3qZQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ad43e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=A79u8XSGfmBFf3qZagAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: KdJkSksBPWsCGmvJ12YTPvrJ3QobCEuD
X-Proofpoint-GUID: KdJkSksBPWsCGmvJ12YTPvrJ3QobCEuD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX/1/tPdb99v4c
 ogJRCF9GGV3HmsUvwASXd6lkLSANncYGeFrex2G0pax0GssRbvFXnBg1hgXAtpqf2/fCf/2lsyQ
 8Gdvk3KmGpmk9nSyD41DZor/9LGKgcU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:07 PM, David Heidelberg wrote:
> On 10/12/2026 16:37, Konrad Dybcio wrote:
>> On 12/9/26 10:53 PM, David Heidelberg wrote:
>>> On 09/12/2026 15:13, Konrad Dybcio wrote:
>>>> On 11/25/26 8:38 PM, David Heidelberg wrote:
>>>>> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>>>>>> On 17/09/2026 12:25, David Heidelberg wrote:
>>>>
>>>> [...]
>>>>
>>>>> The change would be such as:
>>>>>
>>>>>          - description: Xiaomi Mi 8 family
>>>>>            items:
>>>>>              - enum:
>>>>>                  - xiaomi,dipper
>>>>>                  - xiaomi,equuleus
>>>>>                  - xiaomi,ursa
>>>>> -          - const: xiaomi,dipper-common
>>>>> +          - const: xiaomi,mi8-family
>>>>>              - const: qcom,sdm845
>>>>>
>>>>>
>>>>> The files like (because the dipper doesn't imply shared base):
>>>>>
>>>>> -#include "sdm845-xiaomi-dipper-common.dtsi"
>>>>> +#include "sdm845-xiaomi-mi8-common.dtsi"
>>>>>
>>>>> firmwares would be:
>>>>>
>>>>> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
>>>>> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
>>>>>
>>>>> but for specific devices inside dipper/equuleus/ursa.
>>>>>
>>>>> Would be that reasonable from your POV?
>>>>
>>>> Why do you need to show this lineage in the compatible string in
>>>> the first place?
>>>
>>> Heya,
>>>
>>> I would say for userspace, e.g. mostly the middle name (e.g. xiaomi,mi8-family) is here to relief userspace from listing 3 codenames for almost identical phones (maybe some fancy fine-tuning of haptics, firmwares interaction etc.)
>>
>> But one of them has a 3D IR camera, and others don't
>>
>> What if one of them has a different fancy-tune of haptics, firmware
>> interaction etc.?
> 
> Not saying impossible, it depends I guess. I'm fine with adding the middle compatible only when explicitly needed for something.
> 
>>
>> I think it's a pointless exercise to be frank
>>
>>> The facts:
>>> 1. all sdm845 using Android codenames (thus introduce one or two different doesn't make that much sense IMHO)
>>> 2. I would prefer product market names (thou maybe for new generations of devices? but only when it will be enforced for the majority of devices)
>>
>> I think codenames make more sense for the individual devices. As
>> stated above, I also think that the family codename is an
>> attractively-looking tech debt
>>
>> i.e. I would just expect:
>>
>> - enum:
>>      - xiaomi,dipper
>>      - xiaomi,equuleus
>>      - xiaomi,ursa
>> - const: qcom,sdm845
> 
> I'm fine with that.
> 
> So I would propose the main (shared) firmware folder would be Xiaomi/dipper in that case as usual? I guess people would expect it's going to be.

Might be. But do check if the MBNs are actually identical. If
some but not all match, you can create unique subdirs and add
symlinks to the binaries themselves

Konrad
