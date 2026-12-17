Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501847;
	b=U9l2/n8/KD/dBmpV34lYvAQSVEABrZoJwb4kEOQp12KyaiwHIhPfcDpnoVnG+GBTT8Dx
	 bt6wRdM4gxuYK30Zu6KKIrR9hl8zfgLnPOL/Jj+VfEMhR7SMmdeqtjxOpzjt/moGrDniT
	 3h6jTdE+kQAiqlbWIIEl+E746PSTOiKnbjQ1phKYEu6fW3Cmt1tdl0iXOSjy1thrVdZCw
	 4Sg7+HHAmWD+e7ADm9CPWspZJrfO3rYdNIiRZfw9LTKuvGkJUqmkB6gc6aul52oTGGqDO
	 OF3ts/fAdHu49axER3DcwGbVvNkI7H1YZIkjTADFMxDZgoc2T0bW6vCpgO+AZIU+gxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
	b=C37U/Z2OxKcXAhp3aVa/m9J+vvO43Mz6dtYCpiZ6Q1MnItoMJv0OY5y3rIQYUBxZ8hX2
	 3ZoLCjHxgrnDIUB6z0IcfYw9uc5G+5hejOIgWJF0MLN5KvNhzM6SJIZb1MvRK5pItRCzr
	 9risT2jhrIz6xMXpk1haxIvn0YH6B4BCMjZJAHut2ivUXzT/Fo1rTw1I4dfo7bTG13WLm
	 rSD64Dk4Fu2BOSTI+5tgLWEofPHwpBZnAoE4UBvn7WPnbqjvtwgo4gtiyEEVYnbUSVIrE
	 5iZZwKEgUqD1H6B94Sc1Qls1VTp5Nwl2Vs1azYBqn88x+FTGBoguopzlzGZ0LemHWaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kBvtAEQS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OZryU5D4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C45606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C45606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kBvtAEQS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OZryU5D4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7brHI1860114
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=; b=kBvtAEQSAx1BFUzF
	KSrI2CotKM8dYSm8+tDA+qTulAgn9KvxYolpxN0BMnB6N26IsMf/YvMCmMnbIPlU
	hKKpyOLHRkV0EX0A8dg7dMuO4cL0WYPTursUge3zWNvIh7i7aQ5azuoMZOEO6J6Z
	ZDtf+UXrYaZM0OWVSmznIm7NdQaJk99Qm//xnkWfcaAcjSy+X2ujV0v8I6qFAMxM
	tOHxdoF837JFUJn/6l2Zv+qZ/pniPBW4Wj54EfOhO3k4l7/a+oQtCt6FQEJbxIC3
	Gla+yreZnD+fd9HQQoQj1T5wQr4+ZXZsVFIZ7oG3+T70Mcbkrs0qG9twhU1pa4n3
	IT0ung==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj359-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1662771cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501844; x=1798106644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
        b=OZryU5D4EyM9Exw3QSTpzmBHTHVct6EJZQ/Jq2W0vycQjevyNCeMAvdVAbtZgU0N2A
         oYfnaycQpa04Po23X2Qht1T+KDqQ2O3eU14iby/lUWFIEZN5ZO3nP9vG/o1pkMV+xl6M
         Z64MNLP7iOXjwLvRjacON+Hflcnxp+qVREpoAA39oHHnsIql7UKy+dX2dVs2KvqvDE7Z
         wwyEHPPfYo0oreaQy0C1mXMkIuBCKxHffZ1YHnWUKm58CR+TMS1lSn+TNr1C9rpTc8Zv
         tYJV22lTeUE7irblOXvGXwIRNOfrrITRlqNa9ol3Zh1ER2BvzqlGFnBiGFbNAlP3iLQl
         +4Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501844; x=1798106644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
        b=A+bRNzpZ2rR9BoNJLVAwhWOROoB4u6UEmv3jILfqrFIHTg+ZQbntiCQZ10SPxNsaD0
         qOSDaYuRb1HWpGN/ymmVwVyBKEr06Y+aDt3rA/iM1Y797r7W1JcsoTY7pw3VtXxBBIis
         yXleR0kWh441fs5wAzR7TgCO3/Wt+ul7yfblFBDl9OG+YAXOTuuo7bK5bJUzWs6lkdzE
         ljUpydqcYQkTNC80KjIYwAwshVvsGO9RneDA2AzoytiyFqwHMK6QKE4PlVUvMsgZ4bri
         1oUtUoJicLoeOT06tb8PZKYQYroIkDR+EOiz98b4T4393EcrSMr4tH1CMxY6JtEg2X59
         n/Ww==
X-Forwarded-Encrypted: i=1; AL+hErEjRrm0WBRLif4oT/UwkocQFtYf/uapNnvGqW2zJDwQ/2xi+rWqanM30PIYWEUoZEOVKGjg16RGqaAmCeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBX0xm2swaxmbotqNjl9I2xZj7OVi/6hk212LVhapzhXauPXAK
	TzTJXbnV4qMzP4tFALH/yDWLh3+M4394xw6eeqpoEb+dinUVT7GOr5szR40k8iduKDeBsrwFM5X
	QKamZt+cKR4drGsrwbC4reYVFEAAZvwAbwIPLgOtDxcZ3xDklvaDbS7guH7j9lGdpaHk=
X-Gm-Gg: AZFdTZfaaXN5pp3hDOmnCGtXkjknDe6DiL+T7DGmlkKc9GoHapUIPK8KQWLPlpYgfJD
	y2zES0pE6KLwegd9Ah9ItJsjGM0LZwdxBuI9pFv7qDamM33dq3P6QFo8c3WLnE4a/wbpspYkd83
	FoIGGxb7bpXmxBVZ5oZ+HRlKXai7filDFY0eKzRFaIVvvBRCtF9fRiM+ZyTs+b4CBmaXJfilTPm
	UVJUcw6Tk0j54uf3MQQaMkPIdnX+KfZMNfZw+dRg0IJNyThe7w7yHzOwyzEFiBWz3kvmblR9qAl
	QM6RNQBXBjRvicMURrUJF8jp7JR5+FVdiRsWgPdivJ3q1HFq6+ISuy6ySmT0457rIFhpXWsnrCH
	UxuV10av9bKO/Z3sflTQg9pz4UYRTJlthjRh8jOxaOLIBt/vov5aaOorP+Zo6Mkl1YBjdkfiRyO
	KxUobKSA==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr20369351cf.3.1797501844515;
        Thu, 17 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr20369041cf.3.1797501844091;
        Thu, 17 Dec 2026 02:04:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm136038266b.51.2026.12.17.02.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:04:03 -0800 (PST)
Message-ID: <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:04:00 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXxksKKqYmRtza
 Bo6p+pho82pyrEe2F+reJRWIhyVm4qwTCpSRh207ONXMEsnPtZo9A0Jk4FFb19m5UL+9M19eTdO
 zWvQ0EAIJhComIfCH7bT6bSZ6RB/hSI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXzGNmj9Jabdy7
 Dlmq6n1/E0K+DIfHQdPHc6+/eD+e66OQEgpLGNY6i3/kwLgVV+BMSBVMZgkcrMgMxC+Qw+BPJmR
 k0OEbRMquITv6O2BZjRNJGY1rG7YsxzLJnXHqZl43qdh0TrXDKik7u7x1Q/srrFP8H8GWHMXcdj
 O3ezKz975xa39OT2b9kTEA0rRE5RspYZwNfdKOEIJTf4mYNGwRfZcc2NL+Tswi2B1TcIuXwXHoH
 zvTRrtsucFn73Seu7YX8Naf2agazyYAOBXYZJdJtEJT1G3JPAE0/4JzbfgkHaK/EyA1HT/QdX7A
 1PeIGQVrNVRfGT9EEo1a+AcNcJjAIYfuE010ugQNn/eGz7T8/X5ryaIoQHVA9hw7YXXtFtjBgCE
 Qiv/qQvA+0WY/uaGIp1WBr6DUyiHR5WDQ/lF0mzUKAIm3iNhO7v+bjjGP7JdJo2vPhyPWxY/nmv
 gy1w88b0rV2Y8yHQlCg==
X-Proofpoint-ORIG-GUID: y6BtTDDRSSTSo2p7ZZAHSIjRzzDgf3eG
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b395 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=v_iMiq4B6vuxTWRpY4kA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: y6BtTDDRSSTSo2p7ZZAHSIjRzzDgf3eG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

On 12/10/26 3:40 PM, Xilin Wu wrote:
> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>> non-secure SMMU global fault during video decode.
>>>>>
>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>
>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>> the SMMU.
>>>>>
>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>
>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>> ---
>>>>
>>>> Any chance you're running into this?
>>>>
>>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
>>>>
>>>> Konrad
>>>
>>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
>>>
>>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
>>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
>>>
>>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.
>>
>> 0x2a00 is the video non-protected stream
>> 0x2a07 is the video non-protected pixel stream
>>
>> I believe the subnodes patch will solve your issue too (and also
>> guard against the iova limitations)
>>
> 
> You are right. I tried it on top of v7: with 0x2a00 in a non-pixel subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no longer resets.
> 
> One question before I send it: SC8280XP still has the "qcom,sm8250-venus" fallback, and Venus binds it when Iris is not enabled. Venus does not handle the subnodes, so it would lose its IOMMU. Is it OK to convert SC8280XP now (and drop the flat-list v2), or should it wait until it is moved off Venus, as the v7 cover letter suggests for VPU2x?

I think we should do something like

0016f9cbcf87 ("media: venus: skip QCM2290 if Iris driver is enabled")

And given Dmitry's semi-recent advancements in gen1 firmware feature
parity, I think we may just drop venus support for newer-than-sdm845
in a cycle or two.

Perhaps someone with enough tokens would be interested to move that
needle even further back one day (+David?)

Konrad
