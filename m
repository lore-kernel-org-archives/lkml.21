Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658999;
	b=26uyLF0ggu9n6ZGKgoHLfJTEp44wJgRi6E8bHzHU8ctwGKCTO6BqREmVQjs5AS5FfQ3A
	 5zitizJQQEMoliwm9B/wn8eFZBB7C7WrSv4stL3IGDXdkD+MoLHaLzDTLlilNkT3OId6t
	 jZ9WHshZHzXIFNyHqZ94YFxfKQrL73qEHpEzLAFNaOiyvsGaJd9A4hJX6zxpcWh4+aMSj
	 FAqg1nAAzf8DS8+nwDDZTGM5JzqD5b+mSvLM6DB00oA8xHd63rzGc1b5BMhlRcIgEJib6
	 DPuH5m89pSlKnbsN2w6iaWrCFtoa+CSoxJ2CZecxJFEm/271Sv4ZCdwSL4MWk/NQLZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
	b=Z8JjeZaMOEyCXBzUlCje4iSOL4ATRZ6gV6fJhHcSPcJfk7HVTDt4M/i6g1nTs+etZY0m
	 NF0G++3jrhh8mBAmr5ANjmtuyNz0DM0UgJ7phkQCIGFFWkCoC1f9H9mLldM7mLhSg+Rek
	 k/MN9ENUEkqEWDju2akPo/zT1Ng0zrNP/YYQ+npCha3eAHng0s2v2fHqHNKjukUzaWQWO
	 DQbx2GMW8CM0jAq6m8uI9lsZzioPz/auOYEyQlYZTF5j3/+JrTxk5xq8ckxirNeCqrq2u
	 CpJsetQlcJcOBnn9N3rU9ejigExTjqffRUPrPQD4DPBQfMBu5ph6RWNTffvXbSIMFqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNYxNgk6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3309606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3309606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNYxNgk6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuBFc1966984
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=; b=PqnabzkoISnAQbMQ
	ioVjAV0RKA4Yfsf0EonI40P01vZIZzuRXFQAjUzBLOsO81qPJKqoUnzcYnPZOY71
	x/rmxZKfYtqUeuNppun+ccF69eGj9aNVrXRW4UUOInjpJDkE5eI5+jjlYtVF0fOo
	71TWMt0zrirgCzxa9Fzr2dOn+6+9dzIFxIh2ltVUnoKBMug/WD6YHEPAjJ0cM2lF
	/2vB6XlpwQm6qUXgwDgciuTVBY+jUZOsKdnaTual+/F8JNTVqQovmjI/SXk61Omz
	eYKouf6nfKbX/OZbbq+40biODCFUnjwf2yNoWdcDkMBiNIyOOq1+BksLPGec51OJ
	ZkoRSA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpbtx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bcaa0b4972so1982959a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798658997; x=1799263797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
        b=gNYxNgk6mohlCSwe+Bls8paqnZTNeNTnEh7DjAgbeIrtFAf7cemQgw5WLkcjIyeC1n
         ssJg7LCluRbVNb1w/pdf0kikN37hiilZhZCci8Xe9MGUghtV+ya/FmGUIJVwrUiFgaa6
         4maoxkbDSEh5aGo388UzLIFUn5RGxe2z6aFFGLtICmhMuwpIXEybGcDYGXhR3l5pTUFZ
         35f+H3n4nfEXHN5OlJi8p6GCfUfYCGRTbi0lrXaxR0nW6eXznomUlsElLfjaukO9PpJO
         Xx2isRtMmjXQ50Vjp88zMcDDMtDX8J9xPwnCZyct4tgfPiwnLbIAGSRVK66YG0f1i/T7
         XYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658997; x=1799263797;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
        b=22V74WZ8YVuqZAujF0c2fLt7YOG7vXjfrPBWBHJkuSBDbxwocxXW6gI5KlCuk/uZMx
         sq4M+LNposY3z74wWS7skH36CImBeHFCAZ89XV5J6aUSmOTSGs4jLnXoy7ZCQ2J8lf2r
         Se68YvrOvrRKRBl/HM7/AdspLK2866yG3xcMNS5lH3Qdwh7nbVeKHHGe7wAD5oaMDPyT
         galwADJgKALt1SgLgMWXwK/sZb/w5JOBR803SVFSie3HkglpHotzeZCpxFiFHdHevx/N
         vlg7T5tQ1ULAL2e6mWRa0SKelafJb5y9GFimaK55ObBIWvbn+IqnPIfTw0mLEx9umFoe
         7TXQ==
X-Forwarded-Encrypted: i=1; AL+hErHjWLJ3JGMJv1pk9D4AKeIV84ev2J+sDmd4LVzh4VorSe1yrzNObVFy7/nnLivLQ27z9ltMYIZ9jXLeWYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+da/vDMav9QnYfsl/SJR4lG7VFT0TojlFY7uulPjITPzgcaDk
	nIlAy/pvwVTU/5E+MEEEP1NtOLOBedzC7sSq9H9VNOdrsO0sCj3oVaxYN7kO3G1DgSIo7/ztKex
	i2t5cY+OHDgmczJhf049JdRSxCdInSoOOwcu8VtCQV8wR00rvvgehlcHOXqLQtNRmTWo=
X-Gm-Gg: AZFdTZcjAcXbf6TN+Fc8WeBqgkEqIj18pc7M8enCfpxKXZ80McLmMNOwKUweMjhRsQp
	Iiz+vsci7IvBUzKIYq4B4VycGoJTMPA0It5Jfz4ByamGHjou0ndgi0qon1rKQEuvfj4jk9cEc47
	qDpXKDGZIi0JCBVzRt/rDYiDdU6eV+u9QKcy4yQjoOLV7Hs80q9rCnmsV/bSfIj2eeHioQqOQCm
	+aBZuO9uce3XOaq/+nFeQr8ya7QW0u8aNrToZeFl7IYBkX4SNzntFPq9zW6zAQlzrQIboTVtkew
	yHP2ACMYr8+ZahcMhlZsUke1aJSEIpqiOa2h33RoNjk4GSQmjUiBgh419y9FcAcXdbtc1KpvT8F
	42PUBQv/jKowTWWhKa06yiqPCsTxohF+tirl39GO7Tu4u1NsZ6NbKUIF7EYRzxDXfuLckAADFDe
	lbJq+hYoau
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr19473850a91.46.1798658997364;
        Wed, 30 Dec 2026 11:29:57 -0800 (PST)
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr19473812a91.46.1798658996829;
        Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm58093104a91.10.2026.12.30.11.29.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Message-ID: <7d252fa3-7291-4cee-9634-bedc244f2068@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:59:46 +0530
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
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
 <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX5qXKQ8EGBR0o
 Wpz5dd4SxbrSQj8fWUNYJSe0BqPuXYXfnpZ9U8Mq0gaOSJflWOA+FiIP4IeAH2E+nwt7Rtd03dg
 FnFK6q0ISmMapv7E/1/GuLd5CgJSYsk=
X-Proofpoint-ORIG-GUID: Usj30m6PjOd7PYdRuVrC_j6OUfOsyGxO
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b355bb6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=GMqeiC-AThkal4myrkQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX6thNtGthnIP6
 Zkqj+oLXmE6HPZF9W5EIo9r1ix2ugDDGKjBFSqPN2upf3FuFL6dI55v8Z50zqPEuQbr4ZBSV8Ky
 YCcFFx6gG6/jMqMGakOTwH0oRHVaPVlP+T9fapTAg7x5dpZ4QwRJUmh/vbpMopCp4XoWKBwOihV
 0w1WQJ8KEsmpcbcWnRcBUrLgg3KXnhewarcaQbjG0lJ0wdKQwDAV8oFHguXXQkOGdrQvG2igJZM
 b0nqnY3C2Gg+HuDHH+AsP5dxT6nwQgVgtRBYBp0PB80zUj1vInfEf5ePWadvOPNMcS4zxEX11GB
 FY0gaLw6zrIPJPm1PvSVe/nZZVRQwi1UwaQQDAHDh04Fz6cpwXUuBm9Z5ySiW5wfBAZlYr+U5uX
 Oy7/PE5N0KmsfiyluP+jz64hHN0qdl+7NYxcqnQECh6mQpX/hM1uDKFHUXr6H1q+1Km6bEdUYIT
 f2UfF8pBi2635WAHjkQ==
X-Proofpoint-GUID: Usj30m6PjOd7PYdRuVrC_j6OUfOsyGxO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300075



On 12/17/2026 4:43 PM, Konrad Dybcio wrote:
> On 11/18/26 12:00 AM, Akhil P Oommen wrote:
>> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
>>
>> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
>> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
>>
>> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
>> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
>> clocked and powered from GPUCC.
> 
> [...]
> 
> 
>> +&gpu_0 {
>> +	operating-points-v2 = <&gpu_opp_table_0>;
>> +
>> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
>> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +	interconnect-names = "gfx-mem";
>> +
>> +	gpu_opp_table_0: opp-table {
>> +		compatible = "operating-points-v2-adreno",
>> +			     "operating-points-v2";
>> +
>> +		opp-468000000 {
>> +			opp-hz = /bits/ 64 <468000000>;
>> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
>> +			opp-peak-kBps = <781250>;
>> +		};
> 
> No speedbins?

Sorry, I missed this question. Yeah. as of now, there are no SKUs.

-Akhil

> 
> Konrad

