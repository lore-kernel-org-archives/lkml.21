Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349361;
	b=NAzBsB7/K3fwaaGXQ+S5Q5g7oVpt3y2ahYBMD/p6eCGyCbwM2LJhbBz7obZPbUjZJpSA
	 HoFzt333dnkBEkAULRaGu04YRVGhoP68jmrMuY7+95590khYYiigwuWNMe6/sODy2rLPG
	 ynn/vSXCBg9ZDHsLDjhJy4td9BfPFQDvIG+ynAtHcbGrLddQAqbB2F3Srfo5ZNstt39XW
	 HRLl6+Mcvf/tQP/0XLjW6iRnllpS8y+PhDbZIvnFhMV6TUGoIMitmgQmO02BZ4pMAV/07
	 YF43GXRq0IF55/czAqaobYGX8iWLRUivwjLnM3cUHpwJdNO/DKIoujpjV6hqxHDaVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=ckdfP+ry4tJbqpl1hF1XrKEyj71gZW17xs9FQWJicswgWYn0hLAKn1CKCCvyNaT5GORk
	 l8EWOI8+M91QuB56n/RNC4VLf/uV8kvjtg7xklxlR/ijnRKkwiZomBtz39rFMnrI2ovvB
	 m7uP4nOc2+R4owTB4z0m1dIC0gQEh/df/L+E4wxb0ZH+7o3njwLnfXloPi/p/a7HcHih4
	 HdaX0TR4h3amocyu5aP1ki3ceF2ol6Z/HR988o77w8IsL7tnQVXRQzXxLl3KZ5InBbNy2
	 lF9UlUK3iDfklaEXyCR30g3vwW6XqBS0RZb6EVPIrhgdjlX3lXomtfNgAdwFgpLxzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3D5606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3D5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J31iz1hI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpohncGD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3hpA2187554
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=J31iz1hItGzccXpO
	oF27UsPerLzqS6I6S2KgqifM3Yd96IRdeG1VoN35XKt32fEjidzUAfjR4tJRpEsf
	r9/FyYA+CZ5tkC1uoLIEIZQCsuK1fl0MpL51xz0PSDhvSkZOtrLecvtEJpWhGZT/
	J3pfJPRStNgO5mLIUQ6ak6TV/BMoxKGIJTgPWithUzfx+VuROrg006ckaYQhydSJ
	WZ2dITu23kZF4IdDT6IAdXAadMn7Ckr2bKCqnpiFZzX/uiqBiLqD0uMGP3C4NNLC
	l5bI0ilTPoyq3K7bL9jXvc/OsWghCumC9ZRERlt1kL/H7yxfQn9R6aiOGqCNOMsi
	EY999w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8e5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:39 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db02f5350aso16037137.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349359; x=1797954159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=cpohncGDnw+FNkC8Hlx1ungwL+CdvfQ85p8OJavt5dUDTYZ/TZnBGVkQBOQeyS89UD
         ilpOo3rfP5C1GtjXdMZdu6NYbQaDYQyUYizF6sHXhXT4wSTnDCaiYXRw8U9UF+pMQszM
         Cp/iLGRjeISAQVQITj/IF2POoiHuWUOp9ksnwCFdlSb4L/kakr/6DM/hd3vL/TDDAfLx
         thReHf1T+eoC/ZDdIAfdM8ule1k7jl8OzOyxZ+K88ll1uWllDc5i6dK1pBP5K+4MHiYL
         8Uick3Mzo4sENprSoynKTTOr+4JvIG3SQPlnNjOqB7COrKLbw7HLD9K2FOQO0Y55U5bz
         cEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349359; x=1797954159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=cyiB/2CoO5dqB+IAyBWfe1Nbmk+0D88HsW5gI8oLd11x9WqGP/ObwcBC1aDwjGOKIF
         TbwuO0qnxgQOngY6z4Vn4833+G837KKbxS9iVjwUy2rlNHmysBNVIUsZRcedy7dU3tdq
         pzI702O/Jx4W1Bczsp3DJoGVgimHdLJaqIE3LSmYioooDIwtH699t2vim/gzmbgLGZtk
         rHjhHojSjvz0FALCK1xVjoC1NxTYYF4vAAR35fq7jX1OnzunPwZDAIPTSDsCDJcJh1nT
         8/30nuxM3eZJE33anMH5/6Lw6zHPU9pYrZpqPUzMmCC5GLsyqWiDN8B+8Dl+aYy5NNLM
         Q7xg==
X-Forwarded-Encrypted: i=1; AL+hErFov37q4PI8Uh7tBt3A3ElWADRTHl47fINtHfI0ZAuINDV/dN4fBfDON8fd9eZbRIarg5B6tHjRkf0phLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAmSW8nX+o0T4NNZKNSaClSCKV1OXGfLgNz+nEW/nWOCgmKTR6
	aHUu/aqaXxMuhaMFBXkJMwIJzDN1ciSVNf/057C0mteoCcGh0FWXnreJGSir/YmfDJ8vIS6FStQ
	GW9g3ozgFy+C3PKYNDVflgUfch56FeFYAnXuAnQKJtsT6a67lBs7+2HpGBUOL1SJCOk0=
X-Gm-Gg: AZFdTZfHex6PET82YkELToNUhDpK3gTPiX1+jxjw3YNWF+5Hp16VnkSjXfXTrTWptxz
	n165KaKoNphCNBbgHoR8/pt5S+AbczIuF1Oxa/SJUmQTvr9gw8jWqOn5FgFcsCx1zFbTHt5BlMv
	2akTFaWmEVrDBuuuwRS8YU/n+82h9u6EewqzZdXXEp3YyZaljEaScEgOWWV8JjYG3pojKXi+zRa
	DyfSDT8szL6AwH50ns1m8MlLzSHIaOKJdQ+0cVy6IjOpSPWnxEsDOx+2Urpq8nlRleLeMHcKvKM
	c6NGlcv6h3M3+9unZF+7WyI0keQlpS/SD7ODNX7L0xMnv2A/VcY+P+z4Vvh5MVhWgIY1Wl25eQd
	00tHoecrb87bEVJkxo1zcWDmmaKEX2SeZ1PRR/EggYg9Z0rz8Qyiz69BM+xkKiEDv4qKkNXI=
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102379137.3.1797349358608;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
X-Received: by 2002:a05:6102:818d:10b0:7db:bbe5:8ec0 with SMTP id ada2fe7eead31-7dbbf31d6famr1102364137.3.1797349358136;
        Tue, 15 Dec 2026 07:42:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm794696a12.6.2026.12.15.07.42.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:37 -0800 (PST)
Message-ID: <33c75507-a34c-445e-ac41-5159305151cb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:31 +0100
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
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b215fef cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 7nzJDwhT3kL4MPziKKAL8og2NJJmKSFf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX+cVRcOPf/2bx
 9U7/a1D2oLANkxWUoPD0qsc448sxjAauMrcy96F5+8HTMvbvz/p/Cgd96gUTh0Fm3lqmU1izZ8n
 oAYuFaI/RkWWpvNdfxGy6rDllZDauaSQOFGb8yX15Lgbwcds+XHU/pLxJ1RN4kWK4aEnKJzfp23
 vRIWVAmexZhak6gAPvgoQzO7tJoC0dDpNRVyoCEnTseV9QVGQUj3CpE6ogWkiShk8LsB3MNvgjt
 bHcUR23WTqrKx41aYxriFn8AjKcU6AsGpdBPkxXs8rrjjZPzrFWUvj63wERnZbouQcKF+V8DEla
 0yRnh2SqiqP9LAj5Kw8LRL3MeZOvfeYwhzKD9roVdd8Ml9JBGmU/Q/yIu9R/2A2Eaa82MuNzuX1
 xy1+bS8ukClLG3jEj1V9Nid5c+J6X40ocif/k/snRlZOUsT4eiLRS50/Q5VlvdP4hnfx588zIDy
 IAz5QppRSzBodGiQK1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX215A/KCzsesB
 bQBb9LQgSXOgNSYgN+O11opf6iI6E0hhr/Gni3LdspC0ECg3kiHOz5h2w5YNVCJbWBXXHCMIT2e
 2WB2sgtH9zupKoPYewpkUxW3PxtNPXQ=
X-Proofpoint-GUID: 7nzJDwhT3kL4MPziKKAL8og2NJJmKSFf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
