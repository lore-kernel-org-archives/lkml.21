Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032291;
	b=Uf6uzlx4p2xqkjauDS7Pc5k/uezSmF3H7QAkcGAoIo83T17jV7yjRKhSoYHoMbiJcedF
	 p1fbs1BVBqVUgpzbCQtguZz+G9sumDsf2Ek2O7VIRDgEPmcwX+hqg45Fp6d7hSuYByqaD
	 4figwTuXhl/Qiof5WtZcZjVyc7XKQGPtlADSSwKSP5G3+8+YYk/Oi4Z2pZbwCWgGiE0cG
	 ePWhSFFk4QjFdTrO1tveLhEXJ4J+Mrp2X4yUtYN3LCgq93AS4s1LYntN8F4tP4Fg+tj8/
	 vYjVxPsuu+OuoV6mrBH8OEwi02VI0P6Ho1nl9Uz4Mmi1O6Ripo4paHDIHCBSql0bd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
	b=diiDVxi+QsMZ4uZN6fttARSZqzz0VGVLG0r7SQJeA7dZcjdkytU71txSt/me0oi2RfxV
	 fGmQnhXscqRX4eS7RhCMjmvD+cpWO7G/4onikuzmzemQUGuv96oKxTySrmyMg4eMWwe28
	 opmwawKUeYEc4cTalNVSEeraPK9oS5ANqQwtNwaxJcQ9RlfJdB59QtT7glg8tvea5aXwR
	 38fEhZq+Ad/2PQnCapzo0gezIepuERlWID97tCXPediQQ5KAdgNznNi2/wdpQAKrJ9aZr
	 igEfNJTf8joBtRchMz27GPKmuezMExxlm5D4R9cWsVnls+sh+6bHN2DQlyCmAHxHt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hrX6z/Hx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0E3606A6A9
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0E3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrX6z/Hx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xf8e3935104
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=; b=kTlXfqADwrSy422J
	Nj8xDugsIBXkkC6LIAiVqm4hqK61cbiDrF6Vhr0A0LR3d+oqOQOZFTC2JxhpZDzX
	IKFcjCfs46EXUNPjz/OoW0MyLgcVeJ4u8CQpqTWz0jMRsARaSK625pH+5FTROK+F
	JV5cCO3/zLqHdMfvvhh8sdO/xrzlSf+j/ouXP1u8oEBSjBpyF2cgOyOUVf1TgDVV
	d9p2Irt+6PlzMAHhYeL3r5OUCdvd8aLEACkvRY0KcbzL2zzGs3v2XJ5Q75UDK9BS
	JGVa+i2wJ1XZukVRPIJF4LAnmwLMAbIPLm9f3AhXolzdCrmwAYNNPbhJoz4mm43S
	mWN83g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so23952531cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032290; x=1796637090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=hrX6z/HxGk3OHChEPgQWd7Mhzt6iPHH6PFNlEBKDZjNYajHfTlsfAAhiVsBurprhWy
         djYPAkdwv/TPIlls+FwwIKXnhi6I7MCEMrWH2DLPAvsLWJL8dV/QjdRy5473HSFKmD4Y
         CIGl8ZoVVGTN8xsrhnWIyTTUt8Cvie2Ae74UwzEl8QrmRxwxgddnh+x+fo6zgWgFAEvP
         o/vCQewqfROndqWo2kl4FBld3jC1YpZ/XyTIgSK2DghL6nO/gc4OPJov9tjaGeWMQSJk
         BoKiByNKp7n0jd2V3AFHwmZdi8L+Tu5+PKlv3CdyhKSQi00tUi61YmSsV2EPWUaMpw3F
         VpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032290; x=1796637090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=t98ZExfIfRcNql2LRyqQZGHd0JbXiEQiRCo326UusYXLlHHcrA83A3lCwK621vn9X9
         di7ouj4Q0AILKqV8F+ZAGmMyvwwq96mbakZGowP1p1ST9wcnYB7bPb4cUkdfTVQUrhAy
         9G2tG4Di/6AAhZNwSAWOHQ78K69H+Iyvz9U40B6yWyoRjLnEVZbNZeAZqteMfItkL+Ec
         /AC+2akmmvxT9pXGePqt+83QWfkevSQhBBN2hCJNIlKsiAvpzbfhKQ78rq+ZwvJByUud
         iWU9v6PiPPqNxni0cYqyahOjbFVH7q2zFCxXBJwzb+OYufBUiu4WfqyGWATTvCiSE1/o
         1scA==
X-Forwarded-Encrypted: i=1; AL+hErFYvM6YHonS2wFPmBJ0J5ioRXTeXXm3eWgtIpVQQAoFheZmk9KWYAM1PxuZM4c9uEw5jloaoLPvQhlYfLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/noJsOMsaIZ14DDe1hEolTaqEu3U/8FQ8JKYkFvH2X7HNuKm6a
	Va/TO3/eJmN/wE0AmymLfpFvCHUeF/VJNYOkCwuaXBKPT29i5dFqH8hE8GJZ63vwWyfjRj15LzE
	xBtTo2wvn2BEqIy2gLwqVLZw+KnkYGFmxHwwHgggkkFNgk+RztQ/jiKf6MCAFbnnXqJU=
X-Gm-Gg: AZFdTZe01V0U1Nm5eo4QTLbye9kweQQf/SqmqaLZDTvbK4dPXDaGhSx7nQwkjFxef2j
	lZVTi8GZeBbsKIrwFhzqdx2b+J3FUffojRc86XwR2BdzHnD0Sx1R+v+nVwiqKz9RBVQHXZ83nT+
	sJNPrkJ3uu5iUYOSa/JVlGP52CmIa7kcJ7f5k7PgDV+yQafAaPQOc2y1/pGiuoOxP/oCjOGu2xI
	4lWgS7gmllk5qpxjOb22GJO0w2igZem1I5J5J3RwdjsiBamvDmbSXdGObMosjaHFdIh4mbgCkLf
	lBTfIVhJ5NYR4//+wlIvs/NxYK/+6GFYjYjkElCxvU/yYGrGZHBwYWY1h47nnDV8toj0cfqBg+I
	fZpZGT4j23uxRoXl7Kp+qjpFJKfMZm3h3xXKXGHXcGZO+7YFOy5yZwLm+PvGBQk4lYUwNpgc=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586480001cf.2.1796032289789;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479641cf.2.1796032289321;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:28 -0800 (PST)
Message-ID: <33a24c41-d552-444a-a67b-9ee3a2469ac5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:27 +0100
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
Subject: Re: [PATCH RESEND v4 17/20] arm64: dts: qcom: glymur: Add HSC_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzOKGTM7cCYZH
 lL5HgnRduqFVAw8B6sgWc3WP+Rc5RtYe4FM4GEAFc8qBGRm3FNqBUULaQ6hGMTsMOaTtVGpEaLE
 A9mfGhWg79ZiKsC0JFsrHqpu7EZNgbGVA1pv67sk2MIcj1GcnZAPH6kIsDzk6MOcwHqIsYmYf0K
 yMXtq7G2F1lhV/WtxkicaFc7VTeNIsJ2nvU/46VnqO4lqAB8QzQo5dI7skkTve/ZMiNtI/6v3Uc
 vwtJjQmvdGKXU/qUcxaz9X8+4ie5m3LQZpfOY7FDMt+9eAwnwOjdD5brtlR/UMOjZ+Fg7zvutNv
 XA5j1ght8QyoVEOG504lNVIiC8svmOf7+XP/uhFEF8QN+Pb8iR6EHy1inSqnq6C5X1ZJdUKjbuZ
 3YrH7GYdrFHT/zbRrKYC4ar0B028Z+LvgLrngO7/IXvI8q1o6PrqNPXnoqljEKm+Sgj/B0tuolK
 tkCtnqqEiBPdA3ES2tg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5m68Y6dlbEzW
 kr98KmGdft/Qh4GVyPJEPLZcm2DypsmA+G+oEWs26fKQF0Bl/2qJequrc13SNdKBc9qlEqH6XJl
 Szs7+WwAylAO2cyP8nHJXBcog+pXjfM=
X-Proofpoint-ORIG-GUID: 9PrCEvgtsniuAuWgsu4H2tTzFnViiyrG
X-Proofpoint-GUID: 9PrCEvgtsniuAuWgsu4H2tTzFnViiyrG
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4722 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ql_0gD-Md5tm3pNnaqUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
> interconnect bandwidth vote, the HSC_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
