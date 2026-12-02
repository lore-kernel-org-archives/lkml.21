Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222833;
	b=LQtCYf5mFViQ+cNK74FQ3QPXAo1yg4VJmTANKbFDpeBvKSVfxSZHj6ofDYcjOhI7sPDb
	 yn0/nuEoQgCEzsFUDg5uamcELyy9rXnYnnqrSYBTAmQjJcc6fsq+yCdBAoNDhoQX+zMjS
	 SWNYv6mlCJsAiUh3sU+tmRph4OhqZPryMZwDN/KCVXRALEb8jVrj5SN1SCQrtzfcYIdxJ
	 IrmyjvSpGqeE6efC/WuNwRueRq4XUWAI1J+IHHibVGDd3p30xHjh/J39kjDDWrIMWzKgU
	 l+pr3/fi54WEAv8qGBaqvyWUsXVB4CAhG99YY96iK9BfRsHpQcOFhDEms/UQRnHvrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
	b=PovJsLUWA6rJDMDfmv4/egFi0ZzleNLUIoZP4hQbAAUrCrTofzxQeQWFZmoc3ltouWQP
	 DzrFX9YyG9zSbRXMXtXZ26whxMemLZOWSpRNgTGP95Zs+zDXsWfGOu4YHn3aBwdXTMeoV
	 H7bfEuxRGbYWsBhUe8dG8Ixrk3oCn4LrRj6jLri4TrOmc0Uwow5ywHXux8fd9i9mXBlHn
	 48nIfAu2DCheCRVp1CXSQYeI+FAx6Red6ujcpdv++uIeKiNitNVLen8ijEqYi3CrJo3vG
	 T8ooCk+rKAUI5nWXVPsCMzoo3cqxIluvq0sSuRa+//VEGlHWt3uqKYBlZHraPb/UBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBbt5P1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfRXdLPC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B89E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B89E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBbt5P1c;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfRXdLPC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQDK91889705
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:47:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=; b=OBbt5P1chEDQGPlu
	JOeuF7AYrB14yhRlekbPnbbjTDGfvqbeUpAbZE26GAeDD7Nz5kltfDOT8PuMagN1
	nhiW4aRGAzF/1Kz1FD6RCmkgeW6PY0mdJDqcKkj7kFo6brRRS71PEIVSEpiCgdy1
	JE6u7Sr32uvPmdzDwoBlZQXLn+EuOOK8vyc6YysP6E7jVziMZEU9zJJGYriSLQsk
	klTmAfg9HQp7TkOFlwz4v096Km8SUNuQANxdunTDr9AN+aVs+gcORLgOMdNz2G+4
	P/0aYQ6+Mbadwoyv8foOzz/BPOuhmVKMevFjZkJ4b1m6n7Aic28lGOv/3xXbQfZ9
	j+Z9hQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq0qcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:47:11 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ecba171914so702369e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222831; x=1796827631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
        b=gfRXdLPCl39R1I2Hb/lo9avvvCx2p6uEia4OnypjTTsaj8X3tshpSPb/R1apeKucP5
         DNE5u1KpwhfCLl3yxwQAM6JlDUoG4i1kQ/zQDu/h6bO35UNlDSfu+HDTyAZFD7Fa3kLS
         H7i2N8oWmki27O4t6LRIAjbGd9nUnLDYvH4tahVbYotLR1wtj6T9h12s5F9Pqe9jeQXr
         KRJNWcPLfHTd2t7F0ybqX9hEKKF2yC57A++gR8ZplN2H/sQZLf9VGn90v95ocSdXeutF
         cJAybGpmVMsoBYUjOSjMbdjbmHkNKtZNdG+bf81jMUfeuq+baOkqPcP4rGTOMoEpLVk3
         2HiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222831; x=1796827631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
        b=tvVhY8/znQsBRtZevNxUkFCdIlfSll43ouP4/o8U7+Ys9jdgMOwhyemf5xx2mxMINS
         kKlr/CS/ti4gk+FNxg2hdpGWQrwt7IzzDhmJ/2ACgRBYw8q7aqejSVNLFGN+osTMJOEA
         8MinFRPtC8G/BKaY4D0PM3KnzBNSSnF7mxtAuMZFE9pkfIhcspP+EVKUr4bRsAV8Wfh5
         eE+q6VZS401Kz4mC4Yvm5JpxPo67zvap/HnbE0PZ8w9MihyNtHiK2ls5e4lJ6hyb3aCU
         MfFraiyO55RF3FXZBmTxYvDPvZoxQuVPVUdyrSUc7o6yLCVn53ycykUIF8k+gD40JncS
         Wgqg==
X-Forwarded-Encrypted: i=1; AL+hErEfVEFKA2RAFgRnmhoNe9R7yQH76ZrnIREnYlmZppVb2y/nD0ARMJEKPIxz2nTnB4GZYU3TBXIvh2rVf/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gWh0cZ/4iq9FPhR6kcVpcrHnj/t2zfM5OFgUlNgkHzTlz/jqR
	Z31c7awvA0TiERbtA57iFYJ3IRTruikqL3hpOFo21YI8Xxsri+ajCPDGxRM/lG5xZgmPKm7Dl89
	IXh8O6/cYcyvPg1GauX8drzalrS0Gaijwyy96tz0QpAFun0L/I0P8Zvt3GfoOjQ59n0Y=
X-Gm-Gg: AZFdTZda84cYyfj6uxS+RsltH+q8U2WQ3UBlHF721PhX4r87f+c/17lrHrXrWCdPOOb
	fU/qiYgCD7ppmY9VIaghHWTe7z5JQzb2SWyLcpL24KKzWKdsUBUiGSC2XbV8eLFb30uPeeSkIwP
	ipk7yA9p+3BKIaCVpvsYedx4rrFjYm/FxFTY7MjLHWGfURRyCWWp8mOhm50xdrt4z5F9LaHex1J
	eEmzKZ64J26Ufqj4NnkUTy8UMLZl189f2pK6LZmwkEwASdIIE8Cj3NS1SSAvtHSVPaUxXSxgQim
	UDf/tZ8OSrNRUMjfIo0JzmVB6j9apwKrT3jjllTBJsMXtSHyu5az1KEraBCH6scGci7SmRrQRi/
	Tvj5gKCFz3ANAeczf7PNVUG56I8z0nmKLV2pu8oH7viBPHs9A+vP7lYvsysfsyZ/wo9Zkfw==
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33437262e0c.2.1796222830768;
        Wed, 02 Dec 2026 06:47:10 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33437188e0c.2.1796222830232;
        Wed, 02 Dec 2026 06:47:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm15875495a12.3.2026.12.02.06.47.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:47:09 -0800 (PST)
Message-ID: <1f30ec8f-add1-444f-b358-a6dd2be3fc79@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:47:07 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: seca: Enable Seca Ride board
 support
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
 <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b102f6f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Rp8XkGNd6ay4YFfWdmgA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxX04PB45KVSW
 7wEcCoYQfAkv0uj7zixvvNzYebGcVOT2PD4LS5qOk0udg1LUl+sG9bEwSutaXGu7pNpLuW6nZOo
 XvCrJVaIS5GsSaUtWEqUm0E5cbFC+0U=
X-Proofpoint-ORIG-GUID: 9eflXkshfjNYuj9R_Y0kJOdetu-8Nld6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX9UJ+cP4sleAL
 UqBQsc/1CBGjTRhvox5ep9TFhLcxOg31beqR7A+R7MI3UvFdxnfqb4eLk94sFWeoyt3G+TDQtAr
 gOPGrfGw2MwWINcqnUCD94OyM+C9f2b2sZTyoZ562f1eld3Xzc28Xt969Qb4KZrNbiiyUwV3YQW
 AZEhrCfb4/VCm/DYwDdNnZPTBLp9MOTDfMzyXygiHDrB1/GEN6Ty+KnFP7+C4d9wj8FziPG1Jvf
 x+G8q+eczB/BexuVeSdvdqqCykgQG7ZyBN31srDWQcHoiJi+TnRMiu66iOGeKZfP/c3WLCHBq38
 vEDi5OQh1NAFej4Z69ZIHfmxesU9gxBVjnpAjCjPApjP0H+v/P1xydZxszgkfFh3xmsekgxrkxO
 4xxO6hl+kCkMmnunfNhSDsTkvcUG1UZQ2eXMMlo3GRwYUCw+7OhWSSvEpyS//X45YQfRYOfz8Xj
 NER2GAkfaq2bX0g4pQQ==
X-Proofpoint-GUID: 9eflXkshfjNYuj9R_Y0kJOdetu-8Nld6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 12/2/26 3:46 PM, Konrad Dybcio wrote:
> On 11/24/26 11:55 AM, Yadu M G wrote:
>> Add SoC-level device tree include (seca-gearvm.dtsi) for the Seca
>> GearVM variant, where a VM controls platform resources (clocks,
>> regulators, power domains, etc.) as SCMI server. Each client gets a
>> dedicated SCMI channel and Tx/Rx doorbell, so resource requests can be
>> issued in parallel and aggregated by the SCMI server. Communication
>> uses the Qualcomm SMC/HVC SCMI transport. It currently covers:
>>
>>  - 64 SCMI channels using power domain, performance and reset
>>    protocols, backed by 64 shared memory regions reserved at
>>    0xd7600000-0xd763f000
>>  - Four QUPv3 GENI SE QUP blocks (qupv3_0/1/2/3) with I2C, SPI and
>>    UART controllers using SCMI power and performance domains via
>>    scmi9 (I2C), scmi10 (SPI) and scmi11 (UART)
>>  - UFS host controller with SCMI power domain via scmi3
>>
>> Add initial device tree for the Seca Ride board, built on the Seca
>> GearVM variant, to boot to shell:
>>
>>  - Configure UART15 as the primary console
>>  - Enable I2C18, SPI16 and UFS storage
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> @@ -0,0 +1,81 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +
>> +#include "seca-gearvm.dtsi"
>> +
>> +/ {
>> +	model = "Qualcomm Technologies, Inc. SECA RIDE";
> 
> "Seca Ride"

Correction, "RIDE" all-uppercase, Seca sentence-case

Konrad
