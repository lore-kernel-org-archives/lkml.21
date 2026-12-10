Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880047;
	b=qC5etMd88exv/MbL6yJxbp9B3cqF0cYXxp7IWKZMXGXf5zoS0lOo9wmg4DnprdCPPw0p
	 TxqonRxj6xeEduGyMkLnx4Ak7cmx7Yrl3my7oz+KiyaljarJIEI9RydbGkaLvDgEZFK+s
	 wZ44GwiFw9XcqzYRYc77t9g8WS6mGh2v3YnJ0K0WfsLeH/ZdSPQyMuhfzgwrYghymC/a8
	 hB84/jo7GKBXrLJ6LITtCbydplzfhUY0wpKPsJbfss+ZXveB5SOfIRcAJW4M9Dvi5CfAX
	 ++R2LiPnop1jppheCLmf/wScAGX2a68kIjrUfN56qXM3O4dolM87h68JLfZatjJuBsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
	b=qQ51j+9HNUN6kp2qW2n0j5UEFRnh6OBqoe4nUyQe10jLkUkMtGapkWjJ7Nm9cZq1xIjo
	 XywG0+KDU1wyP4xS1f8Gj1BvkngsvJiRmlLHKkBfZp3jtfp3p7LX2RNES+Tflu7NvDo3E
	 Dve81z36pOqD0Xy+JM/3e+hhgNV+sE49k5g0xO7JKHkPiMZu838X9hIWy3oydYwCNamEd
	 GDmIisgZTbn+YN5bD4I3CqLgEll5rE6zG42fJ+ehXrpGzOfGm0g/RaKdeBBLVidQA+aNL
	 f8YCGEvgp3t1na4Fz2z0sYbA/57c5FEb4jUo/qvGid/rbA2qB5qc4MwzGkVNnqZgP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE38B606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE38B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2i5QX2019511
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=; b=AHHZBCauWEEtYAMM
	OJhHls+WTKzTsFzvQZvsKrM/mJ6W8LE274q7vu6vS8crNjt6NVJgVOKzkp2mVq1h
	ARVQwJLvNzpZVKrNBY7wFJzth6OJZE1qOVSY9qXN4NuNh1GtCzzwr8EsOR1kECPx
	6lHdlXs08CkQwlp+DEXRydoDTa0zV5R5kBCwTT0jCOyf4DixVOI3o3IKhTWi2FeP
	Y3IoQmAcoMexZLsxeUKVuZRT1hWvjn3gLP2Gfb84To6xCH4uEkrj9GNuDajYgLxA
	gzPGFZqDfx9Cc9r7ZmH95RA1pm6ZwiydnPU5szA80g1co0jgSpYs51Y7A/I+p/ml
	bFylIQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnbdnu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f074b87307so2964975ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880044; x=1797484844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=Ppf94LAilOPlNM4j2zeeTKj7B4N2W1OI822RKP+QRVa2IzSBktjyNY8/fv2qXwCTE2
         h7y4IOBeCeKRMPlQmC9aQMjocRf9y3fDXOjji6GM+yt8ZgnHVTQ0hqwkKbpEJokZ0D+K
         GrgbYXufIXQOZijJuv14X+jaMsbDM8NhKKlexHkSiKgn+nfZ6ZQ0Y5b+9mv3+xyd50ub
         SoKLJT/NI/MBhPRihUSA2UvJxQ6VTGjZOJ0ymqZWmnqI9Mf9VjtSRSgXWy1qXvb3AmsB
         nP9N7V4lT6N6AA8/8m7ShaEjA+sySdTY6BOa7KjjEnvugZO1wFFd9T3XSmTujyprF0hO
         +BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880044; x=1797484844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=ISxqhmuFUV5oK6Lwl6mdxpjrcZ4bDOjX519oJXd/HA9PnyVPAH316o19rDVHJjXz3F
         LOOiifqcKy3MEV0xX9J13+PZNKQGh4G2YstsxuVmh38i3UiJyM0Nc4TRBIaRdcwqVjKm
         ZyLwSouCgl0Ftm1bo9+p28bUjeImACMQzuKBKErvneKZyjToXm59b0PlVm2/noDJVRAG
         L3m91ujd0iyS/y/hEebqH49hRBPTdAZabe2io4uVe8meocycnHg0gG6sO6iB4Ud7jStv
         g+/+DgTf3VEpLAOlPbVgWMcTWIHXDks2mK81i0kRiJn0VVc/3dIIGwY4NqhPpIfEzstt
         Nouw==
X-Forwarded-Encrypted: i=1; AL+hErEfkP3uZIoYxNQ5nRU1b6C7iDgu7UAcTBkM0G3sMvrY467uutn68htMzioG/FTShA8mSQMxeZNDFma55zw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgKisNVprkrlTdV3KxnkzfK2nRrwcwsXq7dYpyFnE+x1354B49
	Y3p/FE/2WHZZGUeLx4H4gMJyK9Qg8E4BSi3qy8T+fWgJcMrfSMd6+Fwo1fHIh+Fj/mUP59P6aoW
	tmAwvW1tp1gYGkxZrxdp8HrfQRZz+ofJ+VgDH9O6WvrCPL/jzyy14eYBSXRM8GOGLrzk=
X-Gm-Gg: AZFdTZeuDzjkknAukaL7ArKPO4HpX3/747V09ZbmMaLryQNIyG8/03BJ/7O3+7BfjQ6
	UeAHTiPOrSpb/GTImlvqrcb2FylGwA1nMY38VaTV33smtz/Zdd/CYK9AYv6bowaGQEhYoWBgK81
	g9MhQfqFKLj4JjH2UwWPSM6/Z02753eeA7eWWN8GO1TGZOMJ2MGBfV5kFTvUdOg6p4dn1tyenvs
	/4+a+tVnxF4j3GcjFLdeGpvMMVKzL+SAKpTEGyIid+Nwl3GoxhOj4Yez8E/TcO6K7G39M99yzlh
	N6W/EEOLSQgP5/D40frCHmpj4YMSQJpoY3LHdM46xypbHu1qJkig5m57Ol9YmCd2Lecl2lAhipM
	GzqT9qeondKnpUNAM+k6tm7Jha87faLkzpek22ij53A1Gh2nKbN44SAvo/2mL9ivJZTsa/wjNau
	kjuZyfhUmMckXd1ZVSUg8=
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52256055ad.6.1796880044463;
        Wed, 09 Dec 2026 21:20:44 -0800 (PST)
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52255685ad.6.1796880043919;
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Received: from [10.152.195.205] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5872sm30478945ad.25.2026.12.09.21.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Message-ID: <41947093-5fd4-434d-9e4c-6b0d2f77fe23@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:50:38 +0530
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
Subject: Re: [PATCH 0/4] arm64: dts: qcom: ipq9650: add and enable various
 devices
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <axM8i9ZuPp2m0Bef@zenbook>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <axM8i9ZuPp2m0Bef@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9G_iX6XT161FFFqUWUlSEk6nP1Ja1cwV
X-Proofpoint-ORIG-GUID: 9G_iX6XT161FFFqUWUlSEk6nP1Ja1cwV
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a36ad cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pquNMGYyqBtphdk21qYA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX7h56Qo5VqQUg
 3iEES+72F5uwqUoOUkX87M3AsMp2KV2+kuEv7ot4UZK0qZ2DCdS5em73QarqDRST7VkitCPB6wG
 ABeBHWjqlSl6EuhvBIhXqjieidsc97g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX+vB31k4BMI5O
 dLam7bzY5vIzDsk8EKw0c3G67deEhNt9fXfi1fqW+6hY8toAGPHfrN87cG0A3rHOKX8uI8e39Eg
 /a0LbpxKAQFX0WU4jX2AKABho0gnz6SskWnIFvtFYfge6k4YEUQQjqWvTg688jp1Xb/NLn/uct+
 4CyFV3dIQlPO50XzFtEhm8JmOp3/UUVKS3+kBK7a2qZv7jBg20YNxCQ2NeQtwDEHzsBQK3Fv3sY
 /SwvAZnugE4lQ3Ye609OyRh7DySTr/g6yCuUEp2iOQcRcIO+2choeOlk39lzGpS3IwAqXjAXEgF
 7iC8NjYlwqDwYZrBQSt9DztRdMYa6DIhdPRBqEYfNuxefrLYonW4gAIBZeB7HpYtuecQZhlauQS
 zSl6/ipMcz7ACS3NtaD2JCzGMjgmEaLLJJVXmj/wX7n4mA23n0YYUIYWcHR9/E1m9vKSNs4A7/5
 SyMV0EMcmDgR6PJl0bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021



On 12/5/2026 3:50 AM, Bjorn Andersson wrote:
> On Fri, Nov 20, 2026 at 02:29:05PM +0530, Kathiravan Thirumoorthy wrote:
>> This series adds device tree support for various IPQ9650 peripherals
>> and extends the RDP488 board support.
>>
>> It adds QUPv3, download mode, QSPI NAND, BAM, CPU idle states, USB,
>> DSU PMU, LLCC, SMMU, and eMMC ICE support. It also introduces a common
>> RDP488 DT file shared by the eMMC and NAND variants and adds the RDP488
>> NAND variant.
>>
>> Additionally, fix the incorrect TCSR mutex address range.
>>
>> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> 
> This would add a bunch of dt-validation warnings, please check.

Thanks Bjorn. dt-validation warning is due to the prerequisite patch is 
not merged. But it is available in linux-next now and no more 
dt-validation warnings in this series. However, Sashiko has some review 
comments. Let me go through that and post the V2.

> 
> Thanks,
> Bjorn
> 
>> ---
>> Kathiravan Thirumoorthy (4):
>>        arm64: dts: qcom: ipq9650: fix the TCSR mutex address range
>>        arm64: dts: qcom: ipq9650: add RDP488 common DT file
>>        arm64: dts: qcom: ipq9650: add and enable various device nodes
>>        arm64: dts: qcom: ipq9650: Add RDP488 NAND variant
>>
>>   arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
>>   .../arm64/boot/dts/qcom/ipq9650-rdp488-common.dtsi | 376 +++++++++++++++++++
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488-nand.dts   |  17 +
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488.dts        | 183 +--------
>>   arch/arm64/boot/dts/qcom/ipq9650.dtsi              | 411 ++++++++++++++++++++-
>>   5 files changed, 806 insertions(+), 183 deletions(-)
>> ---
>> base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
>> change-id: 20261012-ipq9650_various_devices-fcd1e358cd1e
>> prerequisite-change-id: 20260820-ctrl-6015e1503b24:v2
>> prerequisite-patch-id: 648145477ef49e49ea4eac0423acb592882281ce
>>
>> Best regards,
>> --
>> Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
>>

