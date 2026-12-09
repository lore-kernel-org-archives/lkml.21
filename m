Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829215;
	b=dXanYb9J4R/pB+MjeBQNkzKaMqktIQQ/rD1uObs2JrMYD+9WtZeN2vwEBkiIKKOivtrI
	 UpkhshvS/ahHqZ2HeXsBTkg25kLyWY2rX3iQOmsQ7CLGpNI995+qE78TdVoH/M/IqV0ZO
	 hKYZg1sLdB+k0ZEXWJIxGT3gDYSNQNmBm3OgStqcKR3islF4Rbb/gH0VeHwzJ8faqaPpr
	 SG/mg9/gAVSObb3/0GncWJ+XLDHVEOZoi76T6Eo9gQ3NBihD4syIi3UXsic7JuedRJ6lP
	 ucWFVTDgN3X5YHHNV+P4e6wG+d9SE4pphQaiI0VSuMPtTV2CC36zr2+VHgJ9UlH/pLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
	b=XTDdmzhTvVePhGqzUwVeLyXaA+BNDNNcbSkXrE76fr+HVp8P2vg5JOt5X5DHMV8m9efC
	 29KkDasTmvUCPRNylKS5xeNzrY8jukbkL1IUHviu6XfTHIx0WuWTa+ZFA8yquTfe6pnwX
	 2L+R6Poa/WQLdeJPvjw5/2eTPPpqjfD+FRtulmjBm2lL1DchpGRmK9RCJs4fcMU6knWfr
	 IYJiOimA3SoA3oBNCYhGo8qH4FSHbDlg11TdqZEvWoHumguI/oQRMewkeJhf3GBlofEPw
	 hnEHPu43tw8VyTIzPImGWpZzB3mfKT1JXFRT5meXHLvSmPKS/+fMz8RSWcksHtToEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PmH1jtH/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVVxD1HS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B59606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PmH1jtH/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVVxD1HS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjTU3088203
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:13:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=; b=PmH1jtH/8xLaE0AA
	4Wilt6S0NlepT9LgzlRdSINOwLERCcx8PqwuKBFg8/CJ9tq3JPpZ/R1rocjbJL2M
	ITN5IDHe7CbM/i48z1xxbmLJfOw0BfDTzMvVjOFBjppzwf5N6AV1ghUBhTqNutFt
	YR3zuzNoxmwfnes+IzuZGu4kj6w3gWv84oCNIoB+AClWa5XogXEgTWyAarhy6euw
	vPfC6BWpwOdACxgz/c9Pde8ths3UP0ujoAz9+oRXEem/3n1QXseO3EAiK0Rtljs2
	FsllZ6EwvISZdDfNCbGgFepVn2y6ok/ByHTfPhR/QqthNigUBnCusggc+ZyzthM+
	Mr6xjA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t7yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:13:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so9429915ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829213; x=1797434013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
        b=FVVxD1HSlmaWjjRdMGPHSvKz7BNkLtBHzWnAe4w+Tf3ieEUPmI3KY5rw7vzlDgS9IP
         hJY47J42jpIaoHpSI22RJXuM7Mg5MFRxE4KB+eM2uFBLa+W9RI2mnfZOCRsv9G7rfujJ
         ibuTjGxkWYCaemWcx3DB91Xjx5ryCpeWe5WA5LjMCqcL2vAS623wIU2ybxWBKi6wun7b
         0bJBIN67e8Wivf9qY1s4RFsWIj1Qs9qOivEsTBl9pfW3+lC3ocEgH2LwE38yACt48qAx
         ml2mq+LoHffgKofW7qwfz/UkQiezMycnC7Vx8oKWhriWsXf0J2NqfwZVKZOQBbLox29u
         kkPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829213; x=1797434013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
        b=FTUnKKg0tK3AdkWelz69pBpwMqAGJvU9xCQ2wbvS2KEQfMDZo0bU3H+Apbzh+f9PNn
         1CL80Xq9kZRgU42C6K4Phnlxi0azZ6ErdD+r7A/dYyM7ZOsm0bRq1WnX9l7vWWh9v2rr
         j62cW/DM8d4TdRh7K6pmJXkrbSK8J+malgJcJ5AWRxBE59YrLXxHe/CBHAwcsubJfycX
         1qZhqxJaStQdpFiU29qkWBWY5nrGPZAAKGeIsX1O1/itzM2yrPjKQ9TzYqFjNoczTs/W
         cqw4qPfrFnP9F6RPkDPbKk4elZClH8Z9UTgsqQ+gzWWDkxr0wx4CeVqfLwWmZPh5+H6F
         11sw==
X-Forwarded-Encrypted: i=1; AL+hErGBAUhG6E3xcBviRI2A5qKDtxRyMoss500P0LUkUVNtt/xOPi/9+H8lJvYe0nMqQITUjkE9GIBhFmdMeBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7QbdoSTWlLsww4q/P74Vcf7U7YcOxhAyhL9IyAIi2yBs6qulw
	mbZ5+bdvfZgphOo26dAxUqSSY9HUcHg6JEkxI6IrMMErbIlSYup2elHAVI1rUSKrTF8HrlCQrF/
	vp1pTQcMwXabfYFzhWWCIDVkTxJ0tvU69YnJeSQojOgvE+sOJfMm2pjY/VqVZe/Z7cWQ=
X-Gm-Gg: AZFdTZep89RFGltVqPSFKfZ7hwHMOc0KXSTxb/8w4Vj5L9yqeGDzEXFpos1t2thnrDL
	r4dAJbgW/QtT24Q/fMwHSvZ/+FC8T9BAAxL0y+oQzUVM/5xeJLP0CCUCad5d8eiunvYUG4zyAyw
	Rey3QcyYdivpYLBMbHfklOy/dHC6ZXePCzJUXp2nhhpov37xk2rrzSR1zcgIBqF3p8uWj1xryUE
	1AFJF3xGrKxe1Ze0Co0oZSLcMetvN5XPGsdrfwy+xAbLPZHhx0Ap1fHUIJdZGT36DqJtkAsrY+A
	JH3QJbmSQ3nMC1Tu0Ld/OiMetp9Jy6CtzGBI6ksuMrU3xKaW/Mu3kIjoBRaKrlQuxxpYIk2Acf7
	1rGVubsk/zqG/wPnCfZJuCNJDoUChgbHqTkAk9vEL83MKZwMGJrZPpNqfhdlX7rBv8j0hzRCm
X-Received: by 2002:a17:902:e886:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f42c58085fmr30858145ad.34.1796829212626;
        Wed, 09 Dec 2026 07:13:32 -0800 (PST)
X-Received: by 2002:a17:902:e886:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f42c58085fmr30857555ad.34.1796829212031;
        Wed, 09 Dec 2026 07:13:32 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e40e1sm18508545ad.54.2026.12.09.07.13.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:13:31 -0800 (PST)
Message-ID: <8a74ec8c-75d5-4a68-9d07-10cd8220701b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 20:43:23 +0530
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
Subject: Re: [PATCH v2 0/5] drm/msm: Support for GPU in Nord
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Aastha Pandey <aastha.pandey@oss.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <av7SLvRI48ZfOqU7@QCOM-aGQu4IUr3Y.na.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <av7SLvRI48ZfOqU7@QCOM-aGQu4IUr3Y.na.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hm_oM2PGgPWuCc7pUr71-KQTexej3MIo
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19701d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DU9_st1KpjK9hhvE3KsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyEb+HJ47wBHt
 1GM35iSpLpcuxdE02dXi7QNEz5ft9ytgqewZbMj9UkFSFYFbNY589QL+75HFHQ3N/qbBuXfwQmC
 7wYGN3S69mOIQyMrXt2VTN5B+U9iTIU=
X-Proofpoint-ORIG-GUID: hm_oM2PGgPWuCc7pUr71-KQTexej3MIo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+SDdF5Jkfort
 eGk0/D9X+peuRzv8IhjENK1mXkWGXpOnWYwiO0leYfvuMel+bGYdp4ZwA6RxS2T7y4z8J8uL7iB
 VRxzusaNcT50Wukbg3AVdvqTaqsus5cm/b5qUmq7oMdMUs0rJNu9ZcHvLJD77AZSVJw8PLsBodr
 XBYeqQENptE9sxPq53tCiDJiN3ItnQr5/tFj6lhjyjWUoS3U4s5/7y3a6+JENBRI44X1WuRGXfn
 fc1GVM4vbP5xPlEIx1wOk7GZn/M0rAfhNVVyCUg80MDw/BtAY3RMb//tadwI9xfYHJPl/2jbyQ6
 hJ8q1TEasZRgN0Pf2kTD0IzNHTkJv+sTha0zjFYrbAl7nU++j+H5k+S1yyE4ICT38LxPR/jxj2I
 BO5LZsAwA2PKHwVewjMZhKKv8/3jczmvpXhDj8n9usB72YDxf7BtXnjNC0O4nIzmNcPK3wLMV7s
 fHjR8XvBc9lFx0sr4Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057



On 11/19/2026 4:10 PM, Shawn Guo wrote:
> On Wed, Nov 18, 2026 at 04:30:03AM +0530, Akhil P Oommen wrote:
>> Nord is the first Snapdragon chipset with 2 integrated GPUs. It has
>> an Adreno 753 GPU which is very similar to the existing A750 (SM8650
>> chipset) and an Adreno A735 which is similar to the Adreno X1-45 GPU.
>> This series adds support for the A753 GPU. A735 support will come later
>> in a separate series.
>>
>> The driver and dt-bindings patches are for Rob Clark and the devicetree
>> bits are for Bjorn to pick up.
>>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> ---
>> Changes in v2:
>> - Rebased on next-20261116
>> - Collect trailers
>> - Split the GPU and GMU nodes between nord.dtsi and nord-embedded.dtsi to
>>   match the existing Nord layout (Shawn)
>> - Moved the GPU cooling maps into nord.dtsi alongside the thermal zones (Shawn)
>> - Fixed the GMU OPP table to match the clock plan (Konrad)
>> - Link to v1: https://lore.kernel.org/r/20261009-nord-gpu1-v1-0-a06a6c57bde7@oss.qualcomm.com
>>
>> ---
>> Aastha Pandey (1):
>>       arm64: dts: qcom: nord: Add GPU cooling
>>
>> Shivam Rawat (4):
>>       drm/msm/a6xx: Add Adreno 753 support
>>       dt-bindings: display/msm: Document Adreno 753 GPU/GMU
>>       arm64: dts: qcom: nord: Add GPU and GMU nodes
>>       arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
> 
> Akhil,
> 
> For the future posting, can we split driver and DTS changes?

Shawn, for leaf drivers like GPU, isn't it better to post both driver and dt bits
together? I try to combine them whenever possible as it is easier for reviewers
to see the whole picture. Also, personally, it allows me to track fewer series in
the mailing list.

Bjorn, the driver/dt-binding-doc patches are now available in next-20261208.
The DT patches are ready to get picked up into your tree. fyi.

-Akhil.
> 
> Shawn
> 
>>
>>  .../devicetree/bindings/display/msm/gmu.yaml       |  33 ++++
>>  .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
>>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |  79 ++++++++
>>  arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 ++
>>  arch/arm64/boot/dts/qcom/nord.dtsi                 | 220 ++++++++++++++++++---
>>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |   6 +-
>>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |   5 +-
>>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  35 ++++
>>  drivers/gpu/drm/msm/adreno/adreno_gpu.h            |   5 +
>>  9 files changed, 361 insertions(+), 35 deletions(-)
>> ---
>> base-commit: 38c8be16846f10f3a710351357e4f4ace7254c8e
>> change-id: 20261008-nord-gpu1-7e71a91ae653
>>
>> Best regards,
>> -- 
>> Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>>

