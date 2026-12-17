Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508937;
	b=snarodEa6zCOYNefItjmXMZsiasp4YZWx3WBrhOXJO2IPGYwxv6cim34fPp3tEwct0pn
	 Wjk9B1cKwfjJvTRxF22h2R0maptS/wb4/0hzu8q6HT1SIO7MJ8H9BawEubQT/TY02htY2
	 2A7x/uK8o9F8X2lRU+8UJisIPhVrSqOjNvd6oNuowYwEQF6eywH5lP1UDtj3nHkG1Cvx4
	 ufnKGTP22Oa/3tuOktIFJ3IZSS3ukZnoZNoprtSYaiXgXhmTGjjpiAzX7zQJK8vnT8SPA
	 oPtVj33oE3Np2wCY7NYuqoz2W0BbS7sOgrS6lIJhBzHcxt8QEbqsU9bTNO1t1Zb0vlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
	b=FTEGcXhGqm6wXkCaGFe1RDaVwu2rO4o9H118e/vmztDulX5od2OxClipL/ADZx0LaytQ
	 +fdJmqrJdaP4d1IqGA9+VpdVu4FZb6eJN3/FzgLqx2rFiMnZEKfF8PtFVFtmwwepBVLuw
	 qYOrfS5ALwn3tGdbeBNjf5+UMSK3koI8PRL8EVwCvftptsydIpdlTsxvJTUXElYRz8ycb
	 eyya8BlRb4LchwvktNgIbN81wqu8shmezyppQIje0kqZWxWjb7HBeTErtTdpGJg2XsW1V
	 sV97gHu8/8KvucthAKhChMxH1v4IsLAmhKhgnT1q0jttpCOlST1mmyGV82y3WGDpJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1hLpHKt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC124606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC124606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1hLpHKt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQZkG3295461
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=; b=TMcM5AoveiOpCI1c
	UJI+WJadFvTqWjn2/l+0H3R672s1Nn3FIdwzez0V8RL+Y7pEwdm9lN2iClwzQ6jW
	J6Yesk/o+kYMqdNHmEH+8YpIamBPbGC8l7TsxnlaePCTqFXNh2iIFX4jT2S9bNCx
	m4rrWEsm/qH4GXPaGx2T1Yc/LxPk8vIBMe03bJQqN/cSYIg0Yz2W7+m4Y1N60ZsG
	BI05c0VvtoNOU2dum2VjbEmcQ54PTRaZKWmAXSkXq7/qp87Z+SGnr5l128kms6Sn
	mWsEQtTpXtpFaP69XpMaiQ47/HVPUwj9LUEbT/UX5Jt6z2awbox4taTCnxfqMDwF
	2v4b1w==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3sx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57c59d5865eso138346b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508935; x=1798113735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=a1hLpHKtQmJOLR07nOZiijTvHFkIvUby7WZs++qbOBiZRV3WJb12HrW6XY+pIIA0gf
         yLmroGDL/4OmaZn49yGw7Ka/wyfujVZyZDOhW8f2Y4/bDgbK62iRpnSGn4tbxYoYw9LU
         umaSwbFdYE9EbgW1fVgtBqEu6h+fsdwGPpI/NbMEP+5jVNhaE+6cMB1m3YRAKc2Gi9fF
         lI6NFZtoQRFfLB6tVe5u4dBCZdpsHe/i4+ovEClQrs1gEShze2InE6aqhpz0rbRRsL5b
         Lg9uYnPgn1jurBNcj3TcUv3YWR8cP/Q1+mMm3xYMM3RoJzoImm/z2erWoNs0ZiAZKZrq
         3waQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508935; x=1798113735;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=r3vLkCd02y5CS8q1WpbMsxB9g1/XRrqVRcRqypPAwEpVNZCLfwGLwUVf3XxiKOiQFk
         S3JFV5IBKBoyEYqoNVCi0LVCSwYhafR57In6YviUda53+/MR+H8mV13mwMsAkrMFj7Gn
         GXHHFnHR51TL3jOvprmpfE8s7lqBuqqg8mdKxro5QYFhcA8eKPDD3NeYH2kTcYcK35na
         zbAg6e+yBZHCHznm2Hwj60zlCEwQAqZJX+opfYbSlZUQm+BDVvkMN1T+yEuZHRvPC99z
         WRMy6PACNrL0+bULM9RSwV+t50zQM3DoC9sva2me/ZawO0lEP0oKi/3enCw4gfxl+mqZ
         n7OQ==
X-Forwarded-Encrypted: i=1; AL+hErFCUODHlXSS2qUHkAZ5Um2XSGwZKJ81XgLRwsgaY7exxeEJPxKEHem6OA3R3L9X80yKv8oqph5nHSb6aC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH79a8p0/QoCsRWH3pSnswsY/MPwqqVKK0kC41S2fySbwscvQsF
	OPUtCK/hPEo021ZuZh6xc2mmpTXJoG8swyepj/ydWafFR9vzG6HNKc2XqAmtK3TRIfuKiEkBNZ+
	v6geAZZI/qUFeiqcnKq1Vfi9WMcykAUrKoDtBmaEPF5kTCY+6e4JEzca7LHJIWhbzAyk=
X-Gm-Gg: AZFdTZe18mQW4rdQX1nEpku38Hq94vnocoHCEny86JrDI+W4Lwv0aGcYKAqC56TRE63
	HiqV+duq9+LDT2RBR/dmH1mxlQTAuqlDMlglm3NKhsMNRd0Yvv6ipjQDkRPLBE136jeoKrNN6Im
	JZpRh5M0JEEZL12zforyeh9kckbMt58mG4h/EOI/Ss1k97RN+pyTAoLDDaGE0yIXdS9wPNNey2J
	Q7+WtWHJsEbB9b5i8qHxPPDOQgS33XYmuhV7SyBGBDVHBovOtR/ntufPiueD7y4bOxL1OC71FAW
	SMuuqGNMU7CAUjM8VNTzfi9c3Luetw6pKcyJ/wWau8rqSHs7upvJlaZTFt1N7VD1gH9qMjk91dF
	hy+f/HO+gFyr3MZZGTl0RLc+NpsGOp6lQ1tLS0LbsTPVbwUfxx0EJUizHaMjb3TR1PoWI69mZ5f
	0sazgK7Q==
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101349b6e.4.1797508934994;
        Thu, 17 Dec 2026 04:02:14 -0800 (PST)
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101207b6e.4.1797508933573;
        Thu, 17 Dec 2026 04:02:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm170053966b.0.2026.12.17.04.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:02:12 -0800 (PST)
Message-ID: <bfb4e80a-284a-4c47-a2ec-b127744e6c4f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:02:09 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Guenter Roeck <linux@roeck-us.net>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
 <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
 <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23cf47 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=DBlh3qYbkfOjP6_FUZ4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: wpOxweePKROtHpCN852IZXK61Zotti8e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX3i+uo4pPYHZr
 UEhGh+a2ByD9469yi2rEDe2Tkul5GdHhkwMTG7V2Qfo3x7xA09LkbIs1qHZo0vjhl5+1zCdZvFG
 6HO2d/QLe2KB9yuLU2bYqOPoyptgHn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX33jq8PfHfFH9
 bwGjD+8hFAnbO1jAdKkTAwACuS1quNZdiyQYYhnLlIsrCvizr5xZiDpurLF1kq3fLFtsQ5H1KMw
 P3lTUM0TpUW/BLMS7anv9ZnCVjEdRgzwy0b+mk7LHeSsGdr2yrWKyb08OeVO+DIqTrBHDBPjEFY
 +8qpCrpIthGKqPPzlbpvwETRPo3vPS/TGQBavtwu4WAVWPHDoyogZdBXRYufp3KBHJr5naGe2oo
 FMxhy8PVCadFkAzzww+apc/uRjQEbN/tXodlhir5eW9j1GBsrOx591THPJ6CmcG5ZiszwiIvSGk
 GTUj+6Pn0kzPzm+0R5u0zAAu/2S96G9o+UHFA/BAmMm2pSeLz1bm6v7Fu0DNADMK2RToPv69Npq
 iq9xEuXjOIMBN+581RDsu6SIytGFPnQn4GxXk0wfMgeP0Tv8Umy3lNz70hS6lFM+om5LfiGm+A6
 SSFC54c9+XzyzZz21cg==
X-Proofpoint-ORIG-GUID: wpOxweePKROtHpCN852IZXK61Zotti8e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170047

On 12/17/26 12:42 PM, Guenter Roeck wrote:
> On 12/17/26 03:02, Konrad Dybcio wrote:
>> On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Hi Konrad,
>>>
>>>
>>> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>>>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>>>> hardware monitor. The driver exposes battery voltage and current
>>>>> monitoring through hwmon interface.
>>
>> [...]
>>
>>>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>>>> +               u32 attr, int channel, long val)
>>>>
>>>> Do we expect userland to program these, or are the default limits
>>>> sensible?
>>>
>>> There are some usecases where userspace needs to modify these settings
>>> like in different ambient condition.
>>
>> Can you elaborate more? You're adding an interface to let one
>> completely reshuffle these settings, so it'd make sense to give
>> some background
>>
> Opposite question: Unless I am missing something, those are standard
> hardware monitoring attributes, which are traditionally writeable if
> supported by the chip. Why would this chip be different ?
> 
> In other words, this is not an "added interface", this is expected
> functionality for a hardware monitoring driver. If writing the attributes
> is supported by the chip, it is expected to be implemented and does not
> require explanation. _Not_ implementing those attributes as writeable
> attributes would require explanation.

Right, my point here is questioning the in-driver presets to make
sure that this hardware is reasonably configured OOTB without a
need to defer that to some bespoke userspace daemon.

Konrad
