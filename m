Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106140;
	b=MiCxGMLXGQKjfT061oQeO5ifj6+e8SidOXLZK6+zeJCZVQ5czTTg2RFqOa9zq6QNnEmh
	 ZzSigEotrkCeyqDBL1unWtQfnWZhNvSSA8vKunlVcmi5WMBhGKuqy39ZeFTMfweao0wRJ
	 NsxmXd7NqN57BizCw+xxYF+5/IdmUGQ30a8dJV0TB5caNCTXSY2NTMxWywdfiSQpnbiIS
	 1IyjBwkH20JPr2cTH963kGFEj6pV0R+9D+8ejC4XMpqFfRCgTi3VvFE4Fb0Kbs2tmI9kM
	 bxg1KT1hBCxDKX+rYMMbjNgYkVrEGcdgGDMqTPUoQScqOAYBu4skqbpWl2wtH21YgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
	b=Xf1fLnr6DEuzLthDPILYjxRNYSSILMMmqwqUoLprYYlBln2Ia3tBxpzOY7J/suAdK2zG
	 rbnBGDHa3MAXVedlHRG9HQvPgMj0uu/D8+9mTpNdWqWgz7Pnjkt2d9KAXIVqrDXOq61nk
	 0T79wwNLPb3NyvGi8C8CAZVQPp+VWh40FFDXcNCGbWdur0igMabif4M8PfCJGVJQwuTlC
	 iDFk8rpXDz18bFJehUMGG3EaTFT3c3VoVA/bZk24bCu77lWoVSiIzEqgRBdHnI3ydQCMA
	 /L2vZsNorUWJFdT+BoD1kRR64QOCCSr7yE+0TbIe9fJ8yTblCAd0XvQhn2NEDXJod0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E9A606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E9A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93bJJ3847152
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
	9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
	xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
	PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
	5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
	FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
	2lB8TA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0uyep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso3409626a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=KzPBQGcSALRH7PBBXTNDxq7W3tP3qNp9IxDvTDjobgS8bAkG9WZ6dzs2pEA1ksuOlm
         8CBBB8MUcVTgdDS92BjRBd2teDW2PUmyhtR29HXxI2Fq6Kd16jPH36sj+gFb+KLTYxbU
         AUTH/nmNYsglNEFrvvNqkRGhPOA1uUM2mh8S20UZ8eQjdaVI/0wDKUbASFF21Jkm1Bhw
         Sr3P8djQ4T6TVRXxA/VEqkAYhtAAao3tAWCdzAiV9lKvduYqf43BiPmUIPieW1QRYONk
         I0fvJQcfmTehli874KQMymeGQj+8s94MAtel30KYpNoURh8RJbS2Irx7X1m8FEq+Iuqk
         pEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106139; x=1798710939;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=pPdIWO0OFtHJ+m+zaexCUqIrg/2QZ/PRgnrEwDoIsxqumC5mvODDDemqFafJ4JjMHn
         lkogixBJSi7vKFRYh+CEIzStnEg6yQ4LeV7L+WqJoKkYoI0oQDHBriFkTxbl0nynqYfc
         7feWq1EiiOHYBeF871cGRwAq+F7Q8alsfqheUaQ7oxOr1+PMNAFBFdl+ZotFXlIzxem2
         iXX3c1fsXXMYnfkkudJ5o89iTUjocZVxvx2uRT2XaGU3ptm+LYVIbbeGlr6K+9+CG/2D
         8CqPeyqo1xLQ3SjSnc403DwKLiefNXL/XrK3jE1j0zWr95bqfVq5dRz7/kCVFziHpJFU
         dW8w==
X-Forwarded-Encrypted: i=1; AL+hErFbcnC1aGSGVYji6FOBupa0rDB/jZDa392iF0wbhkAw+bkIH1CAkybSmT7XRT/wcOLD90L3m1lI2w6Ybxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8a9qHDkJfraA1MmbeQFWaCuTyrptLDYDnO85A8onNO/I83ePs
	2POn2nicVdvR/odyHNLd2a1riX3bzR2xKty6WVtWlaJ4t/MwBVB4FxusG2HCIN+poPMnoSkujGZ
	6RZQHay6K1WTCTfewiPLHUo1IPIDSzzMeBGyOTGidkhS8mU8dzerRKgRisu8NxaGhHPw=
X-Gm-Gg: AZFdTZdSzh0ijCMZhKOKGqGDgkCtxdB8FGoicDf7QGOhopg98Pu/K9efneg9RzcWjO0
	BXLDXJ37PsOo0ZO5k0p7fs1TP2kJq+LQMVjqr1oPWUQQ4H9u8k+aSI1+ru3ptBvGCpW9wQp/RZG
	i2twlZFVHI/lPCyGnvxMP6lXqHoGxS8NW/Bngs3ejs23oSXJxKoYfV/In//DEzkJBgBhkEm6QD4
	f9/+h2cJ/HBOzgck0zcVMvnXxaNdTSxK3AalL/x/3ql4J01IbJM8ewnKxYO3hkyd8AgMw9kyNE6
	SXJfBZXnb+nSVPa/DfojrOtCDYlKSumBkQqZbrm3KGDRluCNWVHCYbAZ0KGy6RSX3WpTgk5xlgS
	sIsWiJGt9FCFoFWoYWL1TDekFJ3EtSavHBdLgpeKXMkM5IyyHKXHkrm4xBMdpZF7VaYThqTwNF2
	SomCLAwV2hxx/4/Q5/2wo=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283426a91.49.1798106138728;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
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
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX7Zv/wmW4Go+f
 qmdrcIG6EWuVriFb96qc8qkZKOJm9BnRFBgMUZA7lI2EFA++Hqd3EG4fHuSNjXSmp+oaryzVpg/
 scHVsBZGDYcZGvZw85v509SMpr2E6ycHwMruwrOu/G9MSBLWYj39x16XHMRfu7HxbA/yt+gZs5b
 4tPza2TIfjpJagdp4q6UDGyhSDK8igYZkddQ6aLpYQw7dzYvRmCNTEN/zLC07bAmJTkc9Zyz4z5
 9beFj7iv5iU9ioZqDZVwrb623nw+wRVy5kiPQ437ig4GsRlY2wNtjYmbBI2QhBzKbBl8m3W/nAr
 TWoSUlOr00E5y8Pjw66arIee58g6Fg3qge60C43MWVrzP+Z9bERoP5nQxfKkTW2LUBalSy2Lt/y
 cj3ZnWxvbnLPS1nwshkNEzT2iHV+BzzAoEcsMM7XTFb9Vdq6TM8THjcf1BfeA48dyxDpYIaX2rD
 4BzhkXBLvjX8oNFvRMw==
X-Proofpoint-ORIG-GUID: vFrgWM-aNNrGkkmcAMgrdeJ3MzZHliU7
X-Proofpoint-GUID: vFrgWM-aNNrGkkmcAMgrdeJ3MzZHliU7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX+oaDAbhEAB92
 GaDrE9bsN4tjVp1h+3r7jZIiI09uPb2EyDlOHy3KceqD6G3AAcqy+TQ+UKJ8ihd/BSgj2uYxkUy
 sCJHwFLXqzhwPBLi5wPVr2xA+ptfcGc=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240039


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
