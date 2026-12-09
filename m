Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795756;
	b=vySCXD5bpm3jmmy7iBvqt6TJh6jYmzmbiBBFOwjd+1GylZr5QMDNQ/TzR1FvSKm98T2i
	 o45nE/cOYfgaE/QIigHcmnUXslpObPOlhUGZycvocPpgsPphMTWmnx3hsoqZOwZZlow7T
	 krX6DI6mKo6jVMoyGjY3xqxw9E+O0P6YNz9tIKDElhhJF/rtNmy3ni0u0g8QPzCY3B3pw
	 V4TNOKGBUEBVCYuLkWG6IN4sZnBAR25m+X4PStmGWjY+X3kvvVOGsNLo/GaJziVKKgMy1
	 qd3d/xCE8fDbB1Lzo0q/dfxRnLOVJmLi9Atsp1uZ2UHXytEkNUJOpu2uBZmcc6JLHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
	b=nZhSqQjZGcNvWg+7keiMROg9gBYisWq95y4qAWzEl9z4OeloOR3SDhjbhqI+wV3F9Hac
	 mst15ZzCQuj9V/kHLcbdDR5ci1saChhIEu3A5TC6lOS7Xf0LNkJ1RYg9gtj8xcubvrVhB
	 iMVIYRX9xxf3kzNbgKnLXMxPXMm11/54BlR5wlc6HYql0SbvhNZ9ymKrGOz2IbMpPXzkv
	 gCGoR8WLez0qXwY817cl2Gtkx3SDqo1HGJyrn2A5YMLaJ2DyzYr4O/ZYIMQjEd3VqXNjL
	 2VC5+eeBZXIE4wn8QaJ0W/Ag6WhO8oxJAJMM7rZ7SJKUh57YNloKoqJJLBEGYD+8wfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UH/j/anM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC26606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UH/j/anM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94EpX42796189
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 05:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=; b=UH/j/anM0Ra0nGRZ
	ENEXJe2zYC/1TnutD+NbYZe+pCiE8VEfmbTjtbHEfr1DWioUgCM1IcWMwYMQFwRp
	OyY3qQez2YvNG+OhED2OE+UJSjnfr1UUQa2p2M6AMV5FB9uIQBjW4Mo+mzDyxLOL
	LhwDlNzzOO2qhR1IMH4EptdBUWgDPaoOiPRTa2DLwDV++Nz0Zv7DMx/hkNWdPLnD
	866gZX2FZO7ZZXzxtbzXU7a0ww7KBzodLgND2wTYQFOBJMCbmtlB50TRRgWIt+WX
	w0yFrqPHlM/Xr+qLRBhZrvvIOHwp/KYUQtAUBNFXQ8JvZ9BK/xoMAbdjukWQMpvE
	eTOnKQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv24wb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:55:54 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0a0afb55dso1171745ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795754; x=1797400554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=bA+A1wydypRmjSc9/5+86QF6as0GCuGrCxIPvYlkK+BSRdqA73X4xK5M25HB/SXH/1
         LumcHy4LB62VPmgFUD8R2ZvgVNdNSUSo9nOXVqC7v7HOC/9vaIr5JmFD9l9pmYRaOODu
         b4xI61s+nAN2ycaOkDCm8H0pROtfl2sMZCq/fgSw7O+v16Spx8huOHxLreip4rG4z9Nz
         PKuX+sJSC+zo/vwywEM9k1poBaqjpP4tN+Qh3m4lXojBVKn7xBttC1iwMeGIOdX9b949
         YD0MNCwu/l0F5eg6TlAxkaDtvHP2Hp2ILFIkAJgQYMLDcjq6xrYlTOpOP8rmpyh9l5ao
         ieKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795754; x=1797400554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=nTBOusPiH0+K+turu6l0G6hHgxadYTuDVlcuYjoAVJAd5De20Huji66852qrkzxVgn
         eUtSj96ZZ4gYWmDkmVsc6x56FuP0mEPDT2f2S35YizgoGl8FMray8wXKpy9R1W2ohDfH
         aJevcGaG1MhsVioE8VYGt00rgYformRHykFW0EjmUZ01abKxxbAGS1hSOOPM9DjYPRos
         1R8uZAcnskovRlWDGTf/j/BaF/QYPB5KqKzuxT9PCEhk5OSlfvTClwHQLWJ0i6qnDwBc
         UFlsHpdujkPdvhZUK8BPHtI4FecjTagS7shqPKFyElBTKROC8YGRdq+h31rtNyIXF8EP
         8E8g==
X-Forwarded-Encrypted: i=1; AL+hErGaFnxBZ7GX1D8O8Bi3w4vV4jTghDpfipdUIF/AwCYr8wNRs2KKn9fmxghAyZaqP/VxX/OypyBPc+4ONfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYtuPOH6VfKJlGM40YnP5wYGmVe06w2ExrAmH0D/66QRvfs5kG
	fytXZSgyJeIvz+2FPb56pXBKeKnf4xqpMhr4GEifQERsJZevH6Z1GWGGEV3lRhxRziBQucN2VUN
	UR0AsJE/q9vVpcPV37gi+NIlMKsJkymF7FWaVoy2F2Yb/TTwECPk/IddW1gBPGK7F8eAVniM6SF
	c=
X-Gm-Gg: AZFdTZeIoqHACSVJHBhNbtobCo7IvvEZ1EZLzH9QtzN8RbZHaB3Cq3I0iXii1xM8ZC6
	5eXgsp7lf4+iMl83IGGAcnoRgI0Oid+5pjndI0M/O4lLtO7NqnqbSTQLSFD6UePFRCFTuDxi9L3
	nao/Z1GYJa2H6oHDx3tLqkINWTXfc2eE/VDJ68rrrSKgq4qebLZe3rg93dAn4p5+RmYWv1JuLAu
	TAT5n48CHIZJ0dTY9a6p89WWCJjIcRuBfwdZk1hourDoUyvj39+qP6BcLVE8ofW6hbBDEH80NKO
	x9Bks5YMPygQpt+G9fJqrqSLCRI0F2bKJnkRrYjXAdP5FyjXfLrudN8GLcjJl1HbDt0EzxME+3h
	1hgPddoYjm4l1y7nzs52FUN++Ucdz16ynlhQ71oLvfjUDHDISHXJOCtvUSersqnNaqTuJSbo2so
	0kEcSowis42pku1WlfltC/kDK+0+z6YjY7
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140395ad.0.1796795754369;
        Tue, 08 Dec 2026 21:55:54 -0800 (PST)
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140215ad.0.1796795753914;
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm8357135ad.5.2026.12.08.21.55.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Message-ID: <5993fd9b-4570-4d20-bb9b-980ffee9e785@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:55:51 -0800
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
Subject: Re: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
To: Rob Herring <robh@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
 <20261208154126.GA373793-robh@kernel.org>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261208154126.GA373793-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: T8wQyhCE3Mwnp76U9XV3WdakLHuwjHj1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX4qhvpw+tjKnG
 xQYykdWBv/2i5IkumBlYFdbISUlI8LrFrSFRFYUIF0ldXWCWCgw9QS9YMgzE1FLp3DmlWBCrMu6
 Jr/CnEm8lPcUXOLIF2mSy4R4jj2uQWXe7h6itgQ4xjDr5296k9HqQyjawUhBD9WdkCNWPEajNm0
 JJmBFsrV4LOUK3ZIfA1vxanerjBDNaXYFaZM76/AIGaDxuwbEaoR1uX4ydGE2yl8cgbGxT4vqAg
 yMvGdjG6b7WgRN/2C4zBDbiyDhN8tNPVtQrD3TkabMN51f+KuElAvDkC3ssYJDdvdLNFgnZqDhr
 KTLZ0Y5eAcsh4vtLw9c8dbVlUgntLqH+5Q1peWC7I/iNvrb87Hnb5W3q+afu1rbYJ+aYgMTqRQ0
 Vxtbn0X7BHbJDWBqm86qpxVCSIsUJZKJO0mOzgdvWOJVtlXnPE3oHTN4Zzh9XSeniEk3yuHW6Vq
 NnfvhhixS1zdWDzGUzg==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18ed6b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swvzy3COHgrqm_aUyRwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: T8wQyhCE3Mwnp76U9XV3WdakLHuwjHj1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX3mOruLsZJz37
 wUecuLNdj/Qyf0knv0MagiSCxN4qkYffTq26mmEseAR/Oj6l4Uwd7QRUhLBoqLyp0f36deltN9j
 hF886NV+JG6WsAMqKdtxsMDHXwfOrzk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020

On 12/8/2026 7:41 AM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 04:00:16PM -0800, Deepa Guthyappa Madivalara wrote:
>> Add a devicetree binding for the Iris3.9 video encoder and decoder block
>> found on the Qualcomm Mahua SoC. This is a single core derivative,
>> leveraging most of Glymur data with the clks, resets present only
>> for vcodec0 core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
>>   .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
>>   1 file changed, 200 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> @@ -0,0 +1,200 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm Mahua SoC Iris video encoder and decoder
>> +
>> +maintainers:
>> +  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> +
>> +description:
>> +  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
>> +  decode accelerator.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,mahua-iris
>> +
>> +  clocks:
>> +    maxItems: 6
>> +
>> +  clock-names:
>> +    items:
>> +      - const: core_iface
>> +      - const: core
>> +      - const: vcodec0_core
>> +      - const: vcodec0_iface
>> +      - const: core_freerun
>> +      - const: vcodec0_core_freerun
>> +
>> +  dma-coherent: true
>> +
>> +  interconnects:
>> +    maxItems: 2
>> +
>> +  interconnect-names:
>> +    items:
>> +      - const: cpu-cfg
>> +      - const: video-mem
>> +
>> +  non-pixel:
> Nodes go last in property ordering.
>
>> +    type: object
> blank line
Thanks for the review. Updated in v4.
>> +    properties:
>> +      iommus:
>> +        maxItems: 3
