Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432046;
	b=KtIcFuxQ4Q1lgRED6Dy0+NnVDng45STNjdj+gwaY2grF4gTXt+P+JlYiAIxccyjC0q7c
	 RCJj/+4wrQEbR65MOh1zWAXYEozptHN/+2EabAoHMkCFRiFmZm7LPsl2i+Kur1CmnOPzL
	 /3uY+9jeVQL5B9vW3TRlVzhdnJ6QbzILM+ZQvRcagLOlZ5rL4v7b+o3YIturjTPcLf6yN
	 R+PGdG/SxeMfOzQpiiZru7UQ9p4Txu0p8qfPPTVe6VF1Ym7E6KBIIsW660BJzyruhcAoi
	 tsdtF3rkN4wKmnnOlurE71UQV3AI3Kq27RwFa3kgXj+HotKY2cOyJmIcgjOMdc8TsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=;
	b=QEhmHaBkwiln9RY6mzrC6GDzifA2jC0Ogdt86oT0ZrbT0/gzk8I9hhrRtO8/jaGn4ekk
	 fJWzisGgl6OyWfiUQWEGgArE+sof6Lq9x3IFC/RZKc8mMERrH/MUiV7Vx7vxVvIWN1UQw
	 oZZe74B4DM/QTiOXweQihtyVhEP2UkGerXEgytQdQLwy6aRdk78+02GFZEUwJPZdaHHhW
	 Pr4CPXzTBPTnszT09AJbK3IvAIwLdPAgXqCDMhnmgBMVqkYOZX0PKVG6HbRil+aHduRg6
	 Id98u19afb3ApXabcZ1nKKff/VK3vYwyGi0vlE2q5uBpSl5RlC972ndghjeSh22UdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JXFIyN4Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GX5+uW4p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26667606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26667606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JXFIyN4Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GX5+uW4p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbL99258930
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:40:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=; b=JXFIyN4ZcdO9mqeQ
	rZaUoceVoPYlN0VYyrnqWWCekyGot1rlQT2KNZeqYzNJ/NIvOhyPpfoKffuwhGsU
	Gv5sdnQkNPNc3t3w3cotNHAaifgIL8oDdEfeRWmfdPPinTwwZguCvUtn7OBrBZNj
	Ubg4AN100lFdqGz1ehO46eDAVFmaPFuN4XJNm8lsP0g8u5cwk/IL0f4js3KKQFzS
	hc7hwO9t1Ed4jVg0rkn3Xkme+Ga9KNCtL+TBy9LiASuUFxf9KF4Yw+dvHSyM8DF6
	zZjSvPqApRxKHHuty/55DX3S6y8thmRGquLhky8jd2BCLBWMaHZOGuE6p5sRxh+r
	wv4HBg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h7nt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:40:45 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01662579cso140569e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432044; x=1798036844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=;
        b=GX5+uW4pr17kVsVYTk7f65fLMrQryKy1bvyWpAq35FF6jCjW46LuEBCL8WyXEIy0K9
         4aU2Mbr4+Fu0RVXKV6PiYgJ/5sduPE5MY/PiIocKRaV3Qi3QHWGHvQc0/4npi4YUXezz
         D5uQB5AY7b4SNEWHVaFgY1ZCqMcRUg9vr4hyxAszxBS9lJ2lIegCxQhBLWCg5k3b3mN1
         yP8S4kNsycJoeXxHtVaYBoR5kdsBfk2vRB7nIlI+HqpLzyFu2n6PeSkWvqCrLJy97VAo
         Y/bJJs0bKsZsZZx3HY3HLJfSH0YcRgi7X1L4Ia3EtGYLeXJ7sadxdhSAn372tyaMjGWo
         6Amw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432044; x=1798036844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=;
        b=Lqa2FnxdvkK6AmGNLF8OQg/F2LOy6jss2iISv6FUP3quR94jrdZa8RntCLLmx91ZbU
         nzcLcTL2xfHmMvQTYwH0lyTxTvie8gIrpMZOuxVwlSbLIBunv8nTab4G6TpVd/QegyrI
         7gjEbk0+EMFypFaHkYqr3LqjXuj7zlQN360owFG/TqupIuPaVXHLdWFX1ixMp4jqx8Uk
         e/2CUP6O/pQpRtfoMCTD3fsmT1lCNuq8pk7pbXn64LAAQdoM+cG7Z+J9YyF+8KnZrwWf
         CnoQJOkhSYRgjyeKDJzgER33DWMPacIUQAGZ5wVnPHTU/3zzCI6UB7wldEM6M5n3w6mR
         H4eA==
X-Forwarded-Encrypted: i=1; AL+hErEI/DMprl3GlmXj4yHRaCNT/rdfsHzmo+LMUr87PnEwCt72k3QBqy9iu+4oc1wJNXjNURf9pWFLmUgaAHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJeG9SgOlbWAxu4QEGuQB+aKRlM9NJeWkLGqMN0+2Z91k+K8L2
	kapp6hldwtbN9ENDkF4GLpLR7SgEU9auMGuf00Aex5HF9SeSWwp45xBnZ4G64u9urG6aCEQd6AE
	u3JRVxF8/Np1LVYk4U5N+oc/KXKVH56HpXr7JHglQ/GVxI9uEucWkQIe/weOrlWKgRKc8pKwijv
	w=
X-Gm-Gg: AZFdTZenGG9nW2hq2riPHuxh/ztBAOntWJ/jv5IyaZI78+UlOk0O6eFlB78lwLW/v/4
	J0ZfesICciQQGsGI1nSZOineBTG1nijV+UIrnwyP2tNDCglPrs5NCgun6g6N2+cRI09jIKaxbL2
	TrHqd/tLm/HnHbj6P7z334bl0BECPn+4i3NS4HP6cl+N3gvpGQVJvFZ9Tlr/pZsyno+RDW7YIj0
	kmKExiokjo1mLjBYK62Cd6kropVz+0vKV8JbfWmgSoLcOcY7ZNUHADuCZYpEe73ZztRTaicm/jH
	2tRSuL6vAufVygxGALyHyspwrIO4rPpQIy3moS7QaTInmIUjfXLJakX6e/LBTt/Eys1J2XnqGpM
	LfVlCMYzvLLZs/y3iqJuhFR6Xde015QjTJIoc1j+OQuqVggqCgCj/0A76hQv++0MI7x/WIwU8ZW
	Qonayycw==
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1622858e0c.4.1797432044081;
        Wed, 16 Dec 2026 06:40:44 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1622847e0c.4.1797432043689;
        Wed, 16 Dec 2026 06:40:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e934f3sm84543366b.21.2026.12.16.06.40.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:40:42 -0800 (PST)
Message-ID: <282f437b-7072-4e94-bc45-11797b254f71@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:40:41 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201070615.3115855-1-shunsheng1218@gmail.com>
 <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
 <179730043802.1585171.5132603990452092294@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179730043802.1585171.5132603990452092294@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: BHaZi4vjABSdI1daQACviSoVixemIuwp
X-Proofpoint-GUID: BHaZi4vjABSdI1daQACviSoVixemIuwp
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22a2ed cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=CodXhbswZwCHeWpB5fEA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfXzUcVrTU4cmqR
 BvIdPlgBlGXYGXQN3SO8QyTr1BJLVGX/xBa1/MIFiaL/Yk6NodM5yhqWkSpFg8R5LWW3riE4W5P
 T8KCKCDolMS2ehKi/TtkCDeMkObQW20=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX9ogcGCaCxW8m
 kgJAE4wwzDo5FvgDekVhURs5ER+PmBHk4cqS/Z7ge9zPF+Cl01j3Z9xvL9HATBZ2sfKyTl9ar14
 SB8fGfQBVghchHD13ey2lsRDeUxxi+VJsx9dwRfDcRD4aoXDFiIeMR5A+gRUn6ltapPilLg7i11
 eET9tD5KWBZax4IT68lAGWLxvywk2aoFv4J6G5x/zA1xqu0qfgNRwXR1Y/2ycDunicv/bqKRVOM
 Z9vksSVueIUcZFWM5WkGiV3PTWL97culoZp1TC77X8JobTPm82scxSe+lo+DjV1z91iTaVBIqQQ
 8L5DZXSkKNtF23ORKvq+vn60IUtYoL/XIjV/vYQdbttLkh8R+C/cCaKSVmNL5aW60E5Qe7kL971
 drRcVjpuxtRdkD/0lxICZs2U6pql0+2moA/ZrYgqG/YTA4jh/fWzZsoklZiWKcW3NUscTVcq9UQ
 RvD0iUpvvqhRKqPtzYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On 12/15/26 3:07 AM, Yaohan Li wrote:
> On Mon, Dec 14, 2026 at 12:19:37PM +0100, Konrad Dybcio wrote:
>>> +	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
>>> +	switch (vreg->type) {
>>> +	case QCOM_LAB_TYPE:
>>> +		irq_flags |= IRQF_TRIGGER_LOW;
>>> +		break;
>>> +	case QCOM_IBB_TYPE:
>>> +		irq_flags |= IRQF_TRIGGER_HIGH;
>>> +		break;
>>> +	default:
>>
>> I guess we can drop this entire hunk (as a preciding patch) to trust
>> the trigger type provided by the fw
> 
> Will split that out as patch 1/2.  Before I send v2, could you clarify
> two details I noticed in the driver and DTS?
> 
> 1. qcom_labibb_set_ocp() also manually writes REG_LABIBB_INT_SET_TYPE
>    and REG_LABIBB_INT_POLARITY_{HIGH,LOW} (0x11..0x13), which are the
>    same QPNPINT registers that spmi-pmic-arb's qpnpint_irq_set_type()
>    programs from DT once IRQF_TRIGGER_* is dropped.  Should patch 1/2
>    keep or drop that manual polarity setup in qcom_labibb_set_ocp()?
> 
> 2. pmi8998.dtsi defines ibb "ocp" as IRQ_TYPE_LEVEL_HIGH, whereas
>    pmi8950.dtsi (and qcom-labibb-regulator.yaml) uses IRQ_TYPE_LEVEL_LOW.
>    Does LEVEL_LOW on pmi8950 IBB match the hardware design?

Hm, it may be better to keep them then..

I *think* ibb should be high on pmi8950

Konrad
