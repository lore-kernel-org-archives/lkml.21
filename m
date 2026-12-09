Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778814;
	b=5OrosgcJeR729fblf5BGfCnNGfLXvNTkLk3BQYs9sGBdmwnpvJO0F5YXxYcLeZ2Y33Cx
	 HLocm5TrdY/9Go2DkL9uQAZuMK9vE912utyDaGww6j+bNi+8YvU2VmP/jFpznTcSy67zh
	 h2ryOvtIIoolFtUgC3RQXFxg9vJqNZrR3Ykx/GJeT5tV1ehl/AjtjeZpQOFWl6w9VDhQJ
	 obSeA4nbTRDnxCcs9NxLKsM90y0kh6ur1f/HUYKmugl2nFtx8fUs12a60p5PIzKiQGRoK
	 jcB3wixrTjDPGJM8KTCsUFDXBRlzRwvej+udQ8XRM+hBPTr//5/DCS7UhTaLxKmv6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
	b=Jrs0Zsz3ybdiBEoKiAeYzMRuGZ3qXOAXz4JrrdMwx1KphDG5WEeSB6gSz1+gz8Bx4Qcj
	 8WBtoBPotA8HY6+m3dHk8pQZydQOkjt4R1NnN5QeNCiVmkm5pEQ8dHK3zU9dL+xBQ2/ex
	 ZF9DgZ0Z5xDpHKliJeZUUkmvooF1OGULvvx7rwH87Leh3hQ8zuWegQ8DO/wzNy7wkNnVl
	 KI4b+7xzD1kED+T9mPwyxlfAE1ZyCcXuIQcT4YcwQ3d8AlwaoEJT9w6IVWd7rCjWSgJCk
	 CA6ID19ch/gflRFQq84vk719D9O3eYOQ/U27BbJUARrsjHkUVo730dPW/qtU4E4GdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFRdCmj0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227C5606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227C5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFRdCmj0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk70o1909445
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 01:13:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=; b=jxZTGWrnCtTyIzW+
	sOdPyLTOG5bdVdIRu+GyVAE5wES75ZFQCgU+V+eC0mzWfU0MOYkNxpGUkiL8rv3K
	xgPBoBPI8UgtXXkEBpEL7hjh77LTOFKWxIVGuc+Gpb2Qazf5K95i7gy4zHD/J77R
	WU6QAPX08GBpjPvNIPbRG68zrCc1qDgMGbJ+56sRz6sBHgpzZFPjn8HqcF5YqXbm
	dpJmaCrGz2JruCtRE9Y1lqNy4Q9HA5KlSxQmzs0o8eid/AFuwF8Iet3SZ8mthQwu
	pzfYX0P21DLHH1GVDVfcrFUW3dNIAHvkxTyVf+GfvDmBkPikHn+mcuSbf3hGjlmo
	OVWCIA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf2103x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:13:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso4145205ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778813; x=1797383613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=aFRdCmj07eCTzbZs6/J/gDhE6Y4x28M8TgGpN6Vh52EubBOCrpxFBxdJd6eOCBZNsd
         Gc+SPisF5NhzNX8co8I9TuuXZcppoJjr/AZxQmXrQg7kUwto6PSr/j3NrgJPSCQ/gXsX
         KOJPZm9NoY+gwPIFkIwuiiAyy4NlaKO8Cc8AKzHHmDXc7rwSR65mFgWIVhaNyS0PYAEY
         9IMOaLU10XkdMLC9Eu+4wAgTEo9Xd2Gi2tsEbIeQanKT0452Axgz84vq+0xHh7OpKSyC
         ftKfesFw4pkmoz3z5jdNDmknz2SoutNX8RTVPCzzUH6T0fUle2TvE5UJgO5I+Nn6E9Lj
         J8tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778813; x=1797383613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=JNxKmtWFKWXg3UA8d2PR9RSZbc27+zfIwL8Gcr8DFqQ4OTvEpiOw/bNbFuCzOkuF1U
         xBtuAN9kCbv6G2iCCI2CdRKPOOfmeMg3mrBRZkgj9OwdkB1XxYUgWTFl/59mAdDkd0nb
         ZMBBw3HEFjh0ph7/22N0B6KdpYaBovjVe4noJiZSi15Y8PtvfpG+KDeMo/tL/oaJoOnm
         43eswZYVLzLB+0TnEmxltvJD6VbUwvOg193HsNe0m3JwKLSRmKCJigDXrl84wXe8XXAZ
         VuIvRCfS9vw2CJfSA7KWxVc2DtmRce2Kbhsp3HBxdJEmiAZNXWgUOUOKT5T6efPIb/Yc
         CYjg==
X-Forwarded-Encrypted: i=1; AL+hErHPn35mKycQ6LkvrgUaMcmpzd7yj/J+KkAxic9RpUg44TJnXJ7IlW5HJGS5LX4K7WZrfEBL8MSt4Y2W/9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnsPq15D0f+vS46S3Ud3n3xluWLKdliD8Ze7ecdCfuKkzzza5T
	Ixabdt0cC4EEJr1bcZpgfW4hQnbaLMP/w+mZs0Q0BvzD4dnearZBDIrvssaWMWOQdvekdPyoZr9
	nmcxqKBTZx0T8G6Muc8NU8youD/D8wlDbk6en1yH9E4Ng4bUh6NpDyGgDFKLwkwHVQzgq2fw6UX
	+9qg==
X-Gm-Gg: AZFdTZfIQ5xu70JJOWJqb4YxrDt8NQ07cB5Oh7sRpliALTGUCivgtt0YDNYOPTXhgji
	iVGN7sqB6yIWXhs9yaJ7D8cV1EvX2Yt2wntekmAMW1zfrBwfy+HPwfVezCjnHSSQb4wO3yxu/FV
	qpWFBhBBwxjyoTzDGMZjjombqOUw+qEi4duY3sdvVVNkE0gqUM3k77lmc3axSpeE+78mQujgAP3
	wRNc1D4PC3vw3qAS2CFNUcv3DaiXdnUOG/D25Kubxb9x1IOmLRfjMxMnxRNDOSignz8DnQMTKSd
	ZLDnBCcROROvmkqqSOn4Qh3t1dBVBPQwoHsuekWtHdv3Qd41Q+iXc2A/BpaaO8jcRRkW0tWhmoK
	Pg48fIYl3Sb0KtF+XXgkHLX3K72IMPimNAvz3yMQLe4mj3aJN1y6d25WhdTi7oJSH1Dmw
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921465ad.61.1796778812563;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921225ad.61.1796778812133;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f66a0sm4353065ad.65.2026.12.08.17.13.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:13:31 -0800 (PST)
Message-ID: <fa5b83d6-0d9d-4bcc-b0b1-c4d18b5cda21@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:13:24 +0800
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
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
To: Rob Herring <robh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
 <20261208141734.GA3785387-robh@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261208141734.GA3785387-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wYrFj9tsxEbprrGtwwTzj4RjjWAxscCg
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18ab3d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=c3QgR8uPNum78HvK2d8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: wYrFj9tsxEbprrGtwwTzj4RjjWAxscCg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX4m8ZWZ/mgkQq
 SiuA9+Bj2gnOH8gFFXLXoS0F1nriLuK3jpK4ymFs1V2ZFVU1jvjkuS1TnyVX+REEqXUrSXM8mMu
 N3r0FNp+agh9dvYQRNktufUelrn2pLuQNODj2zBzBoTlgeq/drMkKDuKFtkY+0ln5jToP7ueSrA
 mapvVN0q4ECvYE+wJ1Bzod8+x8O8VLrzZS0PB7RdnTDeSXTtmJ+lcy7l+oHe+PRKmTkT4sHYy5E
 1NWPezfbTFDm4Rvy5PtxRlJcCTJoJorZjFuVeBjaYxqB0jlcjKdC0oBH8YCWtwgab6qU5fIgjek
 MnRGAr/NM0fML8t90L0hvhwy0lnGdECg/4N+Kccuae2isTeOfT6sNrkmcsZ8Jic7N1lmj02AiWi
 TcoXAcxWUGp1IsapLEBU1VzeDtZjMTXabk6/8BJkZdTU8H6SuLSLLjRiMLgbORkPHzmoszBxTwM
 eVFiUqLn3/I4fQCOXLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX7t0Keo1Z+2oa
 DGk/R0VUTJaEU0YZk1I1jBbtT0CpuSKRt7Xs2ksLV76JocWqmmGrDjZG3V2xGoCQvlMVVvSfqpU
 C2DcuqSQgoApPV9hWdlU2MIvPzKb+sI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090004



On 12/8/2026 10:17 PM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 03:11:33PM +0800, Jie Gan wrote:
>> On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
>> (STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
>> registers are only accessible from the QECP, which configures, enables
>> and disables the STM on request of the operating system. The stimulus
>> ports remain accessible to the operating system for writing trace data.
>>
>> Add a binding for this STM. Both the control register region and the
>> stimulus port region are described, as for the generic CoreSight STM.
>> The control registers are only accessible from the QECP, whose firmware
>> identifies the STM by their base address. The firmware service used to
>> control the STM is fixed for each SoC, so it is implied by the SoC
>> specific compatible rather than described in the devicetree.
>>
>> The Maili STM is compatible with the Hawi one and uses the Hawi
>> compatible as fallback.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
>>   1 file changed, 76 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> new file mode 100644
>> index 000000000000..1461ee294739
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> @@ -0,0 +1,76 @@
>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm QECP owned CoreSight STM
>> +
>> +maintainers:
>> +  - Jie Gan <jie.gan@oss.qualcomm.com>
>> +
>> +description: |
>> +  The System Trace Macrocell (STM) is a CoreSight trace source for software
>> +  instrumentation, made up of memory mapped writes to its stimulus ports.
>> +
>> +  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
>> +  Co-Processor (QECP). Its control registers are only accessible from the
>> +  QECP, which configures, enables and disables the STM on request of the
>> +  operating system. The stimulus ports remain accessible to the operating
>> +  system for writing trace data.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: qcom,hawi-qecp-stm
>> +      - items:
>> +          - enum:
>> +              - qcom,maili-qecp-stm
>> +          - const: qcom,hawi-qecp-stm
>> +
>> +  reg:
>> +    items:
>> +      - description:
>> +          STM control register region. The registers are only accessible
>> +          from the QECP.
>> +      - description: STM stimulus port region.
>> +
>> +  reg-names:
>> +    items:
>> +      - const: stm-base
>> +      - const: stm-stimulus-base
> 
> 'stm' and 'base' are redundant. Perhaps 'ctrl' and 'stimulus'.

Thanks for the comment, Will update it in next version.

Jie


