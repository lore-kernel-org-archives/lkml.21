Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071534;
	b=iIoQmjkb8Pf9CtM71ZC9yyGsItkEAyC6aOOhS6bAWGC8m8kLhA2VtLSLmmiMbhPHhSkZ
	 ZkWTvl+n432nsGnKJ1NUPdpXz77BLpCgYG0r+Fo9APRsncjPr5DoW+5S6cyeC8pZ4mJS8
	 tbgZH1Dfo/83rbBVpU2J35cE6t/VKZj+8PpjAlUmV5de15VjXH5O1RHtR8oZZVIXtIQry
	 +9JF5lrTltghYtWjwNqkqqc/wnD53el0c2UMV94+5wV9xm2oXAxkFZN/3i8CrbwyLMfPI
	 UjX7PTciqfjrL2CGwauzTINn6D2raOavpsjLDLYJ0eS29p7YSD2jKWw5CPOYtEP0kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=;
	b=ZhR0HFJzeDnoQ2QpEXHCB4zlPihCkBvblNTXvOmNzYt62E6fsORYxiuSkfZzZ5uuHKA7
	 YgLx4iNRUBx7//EUC3WWWtcn6TbAoxopQwoyB67AdBcx2MK/nLfoXStxAFesslM2tAING
	 1SlqbvmnQ4qO0JVzf2vEPc3039RhyzLk0j2YStOnpxk79t97jpnQw/W8AC1H5UhVtB1pz
	 OSSzvWkzHOfrtQzJ17ZTg+A7JFPVRBqRBaRU8ywtONg7wU+Y6ANn72dq1bFx2WmkT2RAy
	 nM1/x3+c6lGVmUlrQIph+WRqQNq2bA1LrrW0MpP6AvZ2SOxFdR8Sn/FqjgAoHFBjF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyIXJOn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H7k++/wj";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3956606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3956606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyIXJOn4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H7k++/wj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDp92032742
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:45:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=; b=nyIXJOn4ihuMe7NH
	3o61r/hg8ktLYxSYkCCHpsK7ahIAQXn9zlnL/CS5njvI7G1FZX4/Xw81vg+SBCJQ
	WYh9vm18eVIcO4ohUOtWnwo/UkylqsFR+d+th9EKyaWosF/p5wr6wajGlxJWt+bb
	DmgYqIURhyj2IfgU323JbUQdK7PAE8BgFOXIzlPbdbiBW44dJnOZSm7qjjua8o5J
	uz21ATrsj4mjzwgBIKNnDpEeM3C5EQdYFVLvd1arV+VEbQjtNBqzkX7N4dAPs2zb
	AF0ISJXAPPY24WcnRaJb/uvwTFrhIapln0iT7Tz8mIXHlq30Chddwx4jmRDmA5O2
	r4z1vw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0dva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:45:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-339628f2bbaso873582eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796071532; x=1796676332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=;
        b=H7k++/wjfUL3cUSYgqi3IY96y/LRXPxaXjruQpJS8OhBlwoFRCELyIEBl4/esK3Z6G
         4Xg8DMCG7kRdZOTA3qspKwVCbqoyEKazLOsrmYBEUCHJZ3ZNykVdbgzyzRgnSIzA4S5b
         tVY2PzWL/OyW/9pi7HlN0VtFDBAzhAsOd+w635Fn+vZ/s/gxFxrCBIymlR/sBINGHjCL
         Ngv8aG8RLcM0GeTOZDDniL76Db2jJWqtxfYBDkUPNeHWW8kRcf1QIbwy5zSCLuIBcgQi
         13UzaTX7UDeHsgx84cSfxieV8W9grn9ZUS+zHZO7qoDiAJxommAZjQoNXVeHOqK252Sr
         R6Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071532; x=1796676332;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=;
        b=L9itrg4PqDyICr43F1ri/JMcDWhJSYv0utH7JDj0KqUbFXoTNW5Dgq16bRUT2xsC+H
         5FuFtuC3w9iV89xJCVEmMy4LnKs9r0PVDo0APpXkDsfHFj3JOvS7viY25mTa5fXxUp6B
         +c6WIHYdx+mkyTN6br3dr2SsK0K+G9NXR0u7Ea+9h+vsxRWarsZFHbFbJWISS+cjpKRn
         adq6h2NM8JnWLsBZntDM37fMkphxmUHUvkhHp2bFZz/ttS5Sg916RWIr5q/jywj9/cEQ
         Fg5RvH5Qkv6qVkmbRcZ2OC1xSYmksgzmL7dT6ar9G/ZUcTYklE4Yc9fEv18AnVXz9ztb
         CsIg==
X-Forwarded-Encrypted: i=1; AL+hErHK3gBrzUkyUeOZPivqef6aw9f/xwTH5nQylNMho5eWnkLHY8AqLV6wh3KpfHWRS3bM6yD14lwrQOcTqVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Pmy8Gp7WbFQ7/Nj9TwNmb/vkT8YBuYgQgVPnAm9Xm/WS6bhvA
	ivYf9+zWATaAYVPy2dGsAitNF9mMtbDWjZFrxvoneUW55weWTlwrhiUGcCW8+3LcvJJB1J9eg1K
	lZfCRhHl4qP3T31uOGcT3U7ajyEkVs3XZ5EyOzCfmayKnyfO2czIOx6+pSEc+ksqYuJk=
X-Gm-Gg: AZFdTZfKpDsHhu7EBZaiW9B4xKbo47w5ODIJ3JUyPfSopM1dXLosslMGImmnryxllt0
	YcVKYwFQttb2t2ir1dME5ZRChcmab8KgFfwl8NrDxnGaWK+TKMvJWPs7TfzZKS/Tvh44RzLeqii
	d2b0+RsBiNeWUfxF9ULBbr7uzEgjUWgcxDXxTAJjsbT+/jxaTCgU4jPyHx/VKJSNW0vrq0itU8e
	lBsjlsVvEOZp+s2GlwU7ZxjesBYt+4UQnCOsq/TjhVF3mCSQA4/dcvGTPBQwOqyrn/+d+IbOx4D
	nMHRSEt921nHsr3CRiK4r1rpBsoxKhwPtk5yG3xlCE00Bp/4VI4Z+W4vELZbKsSOPz+Oj93vohT
	RtGXgSp52dwDsXdWIkDRDsOoXt9/VGm4oy8kYvV+0K/KxbenMnOEeWmO5mf1IwBIdJxizQkpZHT
	irhkuclzMPnpXcjW7CupRHBIhhTx6sEXZ5uMY=
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr48388974c88.0.1796071532094;
        Mon, 30 Nov 2026 12:45:32 -0800 (PST)
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr48388910c88.0.1796071531319;
        Mon, 30 Nov 2026 12:45:31 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm75450972c88.4.2026.11.30.12.45.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:45:30 -0800 (PST)
Message-ID: <5903b9b7-1ff8-49ea-9434-38a1359b6abb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:45:29 -0800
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
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com>
 <20261123-mahua_iris_enable-v2-1-b1a16b16afca@oss.qualcomm.com>
 <ef6b1405-8354-a6a6-2c5f-344449fd4492@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <ef6b1405-8354-a6a6-2c5f-344449fd4492@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de06d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=G49KJ_XMRW11ds8oWG8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: qWId4FNENQr5i3b54lWKMa00gmiB2rYj
X-Proofpoint-GUID: qWId4FNENQr5i3b54lWKMa00gmiB2rYj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfX7PioOe9U19Po
 nS+gfbGe9w7gSEB45ctHUKodDmm4vReIa56NmgYorQqVX9XbNvUvKRVYNd5DGQMyUmSCnvZI8Zr
 aHRM6WLUo5wDF3tvymktVKtPuZYyE6o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfX64jBAXYqdv8E
 XLlawIjrCX92PjMO/11VDqhlwZ7H5YMcdqWxImQGzy1j9OHWz5PA9G1H2gP8pQXJcQVSANtnG/q
 mbpkg+3H8hQOkrmLZFZt6fMfY/pB/hGHIixjFoX5dC5KrqWmaH4cI2CldCOyb420DfjwIufW9i6
 xxxjVeRwUZl3iXNXVz0OfSGyojhiaTmluFiZvmBMVQaIEv/JCoxP7xIwkgI1vIXpNLUexpdkEDp
 hfSL/mmJyTbAgg5WMU6mRXRTfSApAF/F1rcDiF7mQnkcEqk9MwFTY2osoM0qgykySHGOkEONNNR
 yOSjBS1x9QHcHq48LTtGt9lFtUxN+OBE47O9JYLhJdQ19/MKaE44KU0XbhamRdnOZFvOEKCsr/i
 Fe89aOfdND7rtQi9y9biVWhkr2k7tqtl6nvsDfMneft3HXcZ7+30ukO9veTENV2ND8HqNrodWBw
 V3OXKJ5o+SwhZ0lvaZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300082


On 11/27/2026 2:36 AM, Vishnu Reddy wrote:
> On 11/24/2026 12:14 PM, Deepa Guthyappa Madivalara wrote:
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
>> +    type: object
>> +    properties:
>> +      iommus:
>> +        maxItems: 3
>> +
>> +  operating-points-v2: true
>> +  opp-table:
>> +    type: object
>> +
>> +  power-domains:
>> +    maxItems: 4
>> +
>> +  power-domain-names:
>> +    items:
>> +      - const: venus
>> +      - const: vcodec0
>> +      - const: mxc
>> +      - const: mmcx
>> +
>> +  resets:
>> +    maxItems: 4
>> +
>> +  reset-names:
>> +    items:
>> +      - const: core_bus
>> +      - const: vcodec0_bus
>> +      - const: core
>> +      - const: vcodec0_core
>> +
>> +required:
>> +  - clocks
>> +  - clock-names
>> +  - compatible
>> +  - dma-coherent
>> +  - interconnects
>> +  - interconnect-names
>> +  - power-domains
>> +  - power-domain-names
>> +  - resets
>> +  - reset-names
> clocks, clock-names and power-domain can be dropped from required list as
> this can be already present in required list in qcom,venus-common.yaml which
> this schema is $ref.
I would prefer to keep this for clarity and consistency with other bindings.
Let me know if this a must remove.
>> +
>> +allOf:
>> +  - $ref: qcom,venus-common.yaml#
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/power/qcom,rpmhpd.h>
>> +
>> +    video-codec@aa00000 {
>> +        compatible = "qcom,mahua-iris";
>> +        reg = <0x0aa00000 0xf0000>;
>> +
>> +        clocks = <&gcc_video_axi0c_clk>,
>> +                 <&videocc_mvs0c_clk>,
>> +                 <&videocc_mvs0_clk>,
>> +                 <&gcc_video_axi0_clk>,
>> +                 <&videocc_mvs0c_freerun_clk>,
>> +                 <&videocc_mvs0_freerun_clk>;
>> +        clock-names = "core_iface",
>> +                      "core",
>> +                      "vcodec0_core",
>> +                      "vcodec0_iface",
>> +                      "core_freerun",
>> +                      "vcodec0_core_freerun";
>> +
>> +        dma-coherent;
>> +
>> +        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
>> +                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
>> +        interconnect-names = "cpu-cfg",
>> +                             "video-mem";
>> +
>> +        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +        memory-region = <&video_mem>;
>> +
>> +        operating-points-v2 = <&iris_opp_table>;
>> +
>> +        power-domains = <&videocc_mvs0c_gdsc>,
>> +                        <&videocc_mvs0_gdsc>,
>> +                        <&rpmhpd RPMHPD_MXC>,
>> +                        <&rpmhpd RPMHPD_MMCX>;
>> +        power-domain-names = "venus",
>> +                             "vcodec0",
>> +                             "mxc",
>> +                             "mmcx";
>> +
>> +        resets = <&gcc_video_axi0c_clk_ares>,
>> +                 <&gcc_video_axi0_clk_ares>,
>> +                 <&videocc_mvs0c_freerun_clk_ares>,
>> +                 <&videocc_mvs0_freerun_clk_ares>;
>> +        reset-names = "core_bus",
>> +                      "vcodec0_bus",
>> +                      "core",
>> +                      "vcodec0_core";
>> +
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        dma-ranges = <0x0 0x0 0xffe00000>;
>> +
>> +        non-pixel {
>> +            iommus = <&apps_smmu 0x1940 0x0000>,
>> +                     <&apps_smmu 0x1944 0x0000>,
>> +                     <&apps_smmu 0x19e0 0x0000>;
>> +            iommu-ranges = <0x25800000 0xda600000>;
>> +        };
>> +
>> +        pixel {
>> +            iommus = <&apps_smmu 0x1943 0x0000>;
>> +        };
>> +
>> +        video-firmware {
>> +            iommus = <&apps_smmu 0x19e2 0x0000>;
>> +        };
>> +
>> +        iris_opp_table: opp-table {
>> +            compatible = "operating-points-v2";
>> +
>> +            opp-240000000 {
>> +                opp-hz = /bits/ 64 <240000000 360000000>;
>> +                required-opps = <&rpmhpd_opp_svs>,
>> +                                <&rpmhpd_opp_low_svs>;
>> +            };
>> +
>> +            opp-338000000 {
>> +                opp-hz = /bits/ 64 <338000000 507000000>;
>> +                required-opps = <&rpmhpd_opp_svs>,
>> +                                <&rpmhpd_opp_svs>;
>> +            };
>> +
>> +            opp-366000000 {
>> +                opp-hz = /bits/ 64 <366000000 549000000>;
>> +                required-opps = <&rpmhpd_opp_svs_l1>,
>> +                                <&rpmhpd_opp_svs_l1>;
>> +            };
>> +
>> +            opp-444000000 {
>> +                opp-hz = /bits/ 64 <444000000 666000000>;
>> +                required-opps = <&rpmhpd_opp_svs_l1>,
>> +                                <&rpmhpd_opp_nom>;
>> +            };
>> +
>> +            opp-533333334 {
>> +                opp-hz = /bits/ 64 <533333334 800000000>;
>> +                required-opps = <&rpmhpd_opp_svs_l1>,
>> +                                <&rpmhpd_opp_turbo>;
>> +            };
>> +
>> +            opp-655000000 {
>> +                opp-hz = /bits/ 64 <655000000 982000000>;
>> +                required-opps = <&rpmhpd_opp_nom>,
>> +                                <&rpmhpd_opp_turbo_l1>;
>> +            };
>> +        };
>> +    };
>>
