Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588351;
	b=1u+d/vXkfVPRfmEy++K9GHuC7XOATVePZQIh7/+EilXvsxUwXbjxsFbZKWVv22dkcebT
	 u+cwxIrzK1jGDIxDQz+3gD3JRmRKCOcscZoHSGe4c4JI00SqgfRFhfkgwLfNydsk6Di7T
	 aqb7Bp60ieeIv8wUZuI3Kx9RhDveANoqbnXyaqazAnoWIAdEwgfd+fLayv3n06KJDIimj
	 1eFSFpyVnSvJ6Jla2GfvkUC65Ye6lw4X60MMo96pHZ15yMnwqz4zQ1f3rybjQaqAIEffd
	 3DLx4Zre2Z3ejoK93I7ld2rrbKVnhMVrC/mCSz/X3WLaraXCqzpkozzRj1SRzSCKxzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
	b=RtPycRFYCTUVWO8bbwBROHHiG80+eAsXly3IlFwNvAVOZe8zLMEHXSTPi3Kk7/6ZW++8
	 H2HiZD5X/PtYo7zua0wN+9jZLu5y3y3RPccJrGbpiV+m6002XoIB1FD2Jz6bGI8OPMwX5
	 L1qV5GNsNSA9eGxssnfrjeDPKJxGAj04TYSR34uV0U1IA1oc7xB13UOnYpuGgcuxbtFua
	 riWLhp/QW1McliNFgMApBFp95cdXmidgnoiNtpBNhiPrgh/+k3IDBgIXV5q7FUsp7Wu63
	 UgEPQkZKcrmDFdh5U8jgvQa1gdSpsUGchw07GDHXTzoQbabo0uPA74U0fusmxxQycEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W41TnGSz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuNNGcdG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9786606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9786606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W41TnGSz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuNNGcdG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0Rs923013
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=; b=W41TnGSzEDlMkKuq
	YDdSaWZ2SYwWqAZAHj5vJZJjJ9KMgono6w4UuuG4Pe6Za9QXufYRwTA64+DCnjk8
	4wWNw8amg126smUQWYdDb+Gv7f74UUJx3cI3parI5l/Li2Cfs3TMR4yb6l6yEA0C
	hqcrXOR4x8W0RErzGL0ezapheEv+FqrZVmkjPp3SPv34lcgTaEskdKBUtjmIvam7
	LDdkl4sT/6F9+IYOQUOSG0DAI4pQXbsT1v5AiD66+3G75/478z1SkXWpRhJyKGyC
	1ICgH9KRu4JTXigfC7ZhuzS9UL8VboSzWjL+QPCNua8wlTO4wsQ4sQVVY6Pr1OfF
	d98Q7g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu2jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1714583a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588350; x=1798193150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
        b=EuNNGcdGa9ta0inzfO3/UEZillM2zz4lPQqGQQ7TnUXehrLUlR4kGZvDwvF7thXOQW
         AfwYKKHyRhr5Is/ez94iqSrc+CaiQWSB92erKgergGVFsTn1eQKZqntdUUzFBfKuyZLd
         sUsBt8CercybM72FCI3KFZIzZrvrHN8V14OimdLF947+YHO5/AFEPLf1hbUS0eJtZfdq
         5oV8qmDzAbXaJd2E946LyYsCfLzvDLquRTr/5d0VvbhFQlfcWiffYqDAh8dwjy7UOrVt
         OdQ1kx+UeKRUp12r/qWuyj8eouzqPFPzOn8AWlnNsdnkzNUa8v4eECipXwFHiGjsolFZ
         t6cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588350; x=1798193150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
        b=e1MFSo5vHpmtMZVBX1K3yt3Uv0DGURClQ/2VHRE76isL9Ck2+zxS23Pj3KqS8M4AJO
         y6Fr2We6n9KnP7bk4u2RlwDyo88idDbT6my1Jgvd1Cs/vS8uAMPK93zaIrCEwJ3BToG5
         LhPcwk3oFoOC3uvfA615QJBKcWE6RxbTocT1bp47Tl4889DOdWUePHPmZUGVWDq9yVmm
         0wD+JbD4qAt6FgmaE/zsO+7MuH3Z5PuTqSp6n7aXm6/wVuslFnb3n9MDNNp3/Mg4UYAr
         xxl2SN3IEgggHX4kYM5cxKTtHNcmVXfspLPzumsdW0XcfBzzVWZ6KiZEKBzDZeBYqosU
         XNVQ==
X-Forwarded-Encrypted: i=1; AL+hErFC9zPhMqjYlAlro2wBh/0XcnBKYrEMcw4GmVrK1/nuPZTJeg79ZA90Gtu44FBvlcCm2PiIjmo/28UvhDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzh5/W4RpzcMpMpYoYUHmkcxENLcC1iXQjEFbYUaN2BOSfFh4M
	w0pKalBJI0KBtx+Di53oZ1G7TJZ5j0HVGUCDMRR7bxsRqE3Pbp3QGmYIp6OAsxolKttfq3jQ8WF
	YeQtHeWIbJCXpQhWh6f6ibijGsQBDmmrboj9gIMehG8pxyH3iyHnLOD+flE5kmiNdV9E=
X-Gm-Gg: AZFdTZfknWNw/EtjKOr2MWeKQ79wmB1Q4JZqXzABnw1vKNEHdRRUBN3F0LoVjDzozFh
	J1Mzc3gbg1jaQi8cHRNswpU3jF76ITZ6xPlHRR9thrOG72uuowlT3qmdtnNDw2pQ/5A+g0LTb6t
	qFd9e1s3VA0hAJ8twFsivV2hBY8L9FzC1paPo0f/tFXllmjJUncJZUH5DO65ydgWeuaYrM3XmGL
	e//aC2+hzJFmf3z/DTGmZ/UC7u+NN0ie8kA+Pagu1keBwVTMtlocft5HxAJJiL+xlRiOqxZanwm
	e4Q/cQoU53HAC4bcXJWJX05PvUQGxTsQpkQnz4dG8itJi2MmQJ0xOZ11w+/jwT77smNagHeKPbH
	8enkZjVJsFwtXNmjMP0qN6CkZQED9TkpBbo80dPYp5LjlE630oMWHysSO/HpZ9QPhJb1DhioiRy
	MzleND+kq/mQ==
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b96faddf39mr3847797a91.3.1797588349570;
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b96faddf39mr3847779a91.3.1797588349066;
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm21066768a91.1.2026.12.18.02.05.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:05:48 -0800 (PST)
Message-ID: <87679c9f-7e22-47cc-b60e-57de9bbda4e5@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:35:36 +0530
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
Subject: Re: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
 <20261216-enchanted-taupe-finch-ba0ea1@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-enchanted-taupe-finch-ba0ea1@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b25057e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=c9U245X7f-HVncaA38YA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: m3FixLSbE5uE4mIqxRDTWC4V_IiHhGND
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8zvJ073HOjT9
 p/trT93LPhEE2nJTUuQHT8rzx3ZLxqBuDPBYgS1DPcmGUyfM014ixpT2NLuMoIO+cmpWoY5yJXU
 cNkMfPQuI9JlTYro9nOUID9+e99zrZevE5kfWOy0tYYNsq74yyocy4YVkD0ffuX9Fu91icL1ioM
 1LMPys/YxM4FtUyWNfyPKBG2/VXyvEwkwVH6sZC7lTQ81/chSG263+8zPmi0zGB9Ur6Bm3A5bwI
 aN0z1G/9wx8Bas3Acx3wld0Mvwb1nBjETbt07tPsoiV6APh0VdpSgtH48MwyfAuAJ9r/oyk+3xf
 lBkb1zNNkKDSTIY7G+o0YPds7p4YiplPHgBkXWrsZnRl5wUGBejBQc6wvBy/QI4Bv82BwzmD4dt
 jc/V/2+BPOmdpzSt3u8YBhk+n2jzh+H3/rY32sKsTE7IOVkJaZX+MqGy1jBUIKCNRQpynqpvd2j
 o8qqSYEZYkaa1zaRMjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxaMUCBtezuRJ
 yA2aqRVFB4wlb+gw54BD+zNGAn0Tr3VPph0HhWx2doVka3p//UbrvmBuqZC953csN19mqd4xH49
 s8fIgXSORidkYdf+uzIJi8LC+7SPW+Y=
X-Proofpoint-GUID: m3FixLSbE5uE4mIqxRDTWC4V_IiHhGND
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040



On 12/16/2026 2:32 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:26PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Subject - everything is update, be specific.
> 

Sure, will take care in next patch.

>>
>> Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
>> use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
>> compatible as standalone and add its GX Malu power-domain ID.
>>
>> Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> 
> ...
> 
>>    power-domains:
>> diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> index f32dade67cf2..1d7de06fa0c5 100644
>> --- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> +++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> @@ -9,5 +9,6 @@
>>  /* GX_CLKCTL power domains */
>>  #define GX_CLKCTL_GX_GDSC				0
>>  #define GX_CLKCTL_GX_SLICE_GDSC				1
>> +#define GX_CLKCTL_GX_MALU_GDSC				2
> 
> So you should have a new header for hawi.
> 

Sure.

-- 
Thanks,
Taniya Das

