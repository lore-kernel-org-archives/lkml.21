Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347329;
	b=uUhf3KkJ7hU8DpCrdKuk4SPOpDwV5yD5enqwV7z9D6StNGbN+6fD3j1vrcxOT28rWt8P
	 6n88OtHSReJzkvctrL85vF9vFkGCYRfG7vVrm3gxiP8Y0bSKOGvaCZcEy+BtV5Pv8H7/S
	 CJi2SNBlgLK7jS1Chk4HVAENuNwXYG/rs9GMRXNjOGA5S7pz6HbmMbRtgeznLhHZvLXu6
	 qYZPDSQa1OComtZhuvNStjuJ+iT+tnXmtLbJtYmPqRv9/U+JcNzIolG3hvsDr57xcWhkN
	 2MH2BEs37I0dBE0PAKXdumpjPUrj1zMngz8vmI1hzZ9tvWm63xITGPnIqjMTyyYYE/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
	b=hdWfLNJ8jGyKnWKRsD9dsX9CBneOYRJIYOxMWwwEFi/ekihfo3yrgbj2RLKLAZ+Jc87g
	 IZf6qV/ex9aatxfZrejOqqruSRiS/2gf71DDHQa8rdvf9JC38gnqJDHykfxzspv/RprY/
	 jbonQtdD2IU5rZYo1juO5lRBZ9B5WnaP9CpIBj0lY2MQ0OcHXaqfzC7yNBXyyNP1Q9LAK
	 RW3yYgO7KAgOp93lVFpCh9MzZoXeU7L0Cwvadsece/b2ssQQBG7B4X/DlYkrT5kTZNp01
	 Y4ILZ/ixvuQyhq4LwgLl2ZVh/AB6EQd5aUFGg26uiWpjKw2v/nHZE2BZW6Esnj0jz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24583606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24583606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rAg3493746
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=; b=j0ueNoXBJhOeC0FG
	bESI//uw07de2n/tLCgOWCdCytbtHj1ViqkuWhb9/bMKXtiPrw8LfUBrcMdjBNIc
	O0yN4mGWmbsH62CnFl4ZdsgpoRYrruC+C3ddxsdzc2r/bl/txgYWupR/I5szQJy/
	rUYczggZtzrV/O3HJ4kEJFD6Qe23SdnVWehBlMa9j7mE5X9CJiabl64M6t5ac3Cn
	vqcXpT/j4LaxONnh1aY7bALRn+JzkJGhN1M27/S42d94w3VF42Cuput6/EHWf9tU
	2QVhIy0tUxNdUSAfdGTvMw1w6ysIL/U+cPOklktyJ4CGAjouM4mb02oKuHCAjs2V
	qSGfQQ==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab2de-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643fa203e8so33186a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347327; x=1797952127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=KO5g2u0SC8GB99ILdEc2cl4C8nBX15livFBcxmWcS1Zn2EDF5K7WClac/v0d6lqAY4
         md5VJcjYiPTN9pDt7Ay1SNZ8eGKp5CrWeD0beQFPCkrXhcNH6r8U8WLPyxpoNST3fTxn
         EkiUtZPDUUqb/wQPvNM2bh019YGElTqnZI64R/5jvWT4wrNeZw4uAXB5edXZ5eEA9Skr
         DMvOrK9HogZLAnn5D4A+HyAIvSAmDs6cgdw2tro8xOUck3lcOf4959ClK+nYCLKFREQm
         P6yYzKz1znSUGJ9ArEWR4msjjH5zFE8ObcpzhNg0glDNJePHGEWJ51k9GcgAkpTIsxJr
         rn7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347327; x=1797952127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=izB5kIoIyep6FUtnyJrKEqA9rVDJUUbIzriANigRbXeDU4MKU7I669CX5IAOox8E06
         orvOOTgg7eZi3h3dia+MnLbUGFAvlR0EBb6rQhL9SODbmtePka7j30AlcVo1u2gMrEla
         q5PuNDngORu8hDJzF7xaaUD+pzTV87xXp5AgYYYkBJjB3MWutVsNnS05tanXFPTqS8t/
         C8ONeqQH5QgL+7BUZb2E/GN6dJXDWV69cTxN8XKiP2cy1B86aDv5WMoAGBIB6YJUEjjt
         mvdDKuaCJqYM+TWw/Y/mqldWU/2ybQJBGCSdvF3XXhWWvMSFeNFKzTOtluzdoTyw+tpK
         prmg==
X-Forwarded-Encrypted: i=1; AL+hErHj00SijWgojXNJaUwhtYPnzF+JauFdvZ957pJsTWaq3j/NMYzvLlMB+6iGNNMOEtuQd+r7a2w5lCFUYzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Eyxp6ezkYW9eC/cx0RBNmehhWi8pF+JmrnV8CuKqRks5X1SO
	hxYeEVtSb52M0jAlIz+3EQKU1ZeFCii+qDMyJqoTqdQIJqmi7RR5w5Pm5m1kxoPHSqYES+Bm8Jk
	WEDSKhbKd7h/9/OQja3pFJkCX6uTdWBu3uSDNP4+KrAfc3dh2J9VKZffUwCov7XLdQwc=
X-Gm-Gg: AZFdTZc7THB3mmjFOIpUtwkCtRexZ1vtzMpiVIPo++4ZFzQaNrFElQuYC6RdLMqblk7
	GZLzI93r8wS9M4AvdQwoG8LdPNiyP5ZaTowo1WXQQSjFkdk7C0ScQdWPM7n4fKk/zozzftavxWm
	J6B/Vx3JN5I0EiCXKnVlSuFBtTmtXBhAbYjDgp8qEuzjvQjGmC7lM+91deQBpQ2XD+ZEzBFnBqD
	6FcTTztNBoJi/oKfvW8ehxY/+nnSO2SjpnS/F+ShuDfBwj4pbdTlJLNZl/KA2AvKU+wDDP+PlBa
	18TKE1hYomAY3DV4ODnuzasELLNbj7WqDDZrFi/mtEQS6I+XHRMl6PHiS733MUNHIFVV6wl6gcw
	xC83b9W3exyt7NUkffmjZlc7uhycT8pRwOH8/q4rPyr4NN1fHlD0SHVGx++zkJ54mtoH58lE=
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352468eaf.1.1797347327280;
        Tue, 15 Dec 2026 07:08:47 -0800 (PST)
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352399eaf.1.1797347326782;
        Tue, 15 Dec 2026 07:08:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893123sm70835666b.61.2026.12.15.07.08.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:08:45 -0800 (PST)
Message-ID: <45912bfa-feb5-45bd-a5ab-3797c777da7c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:08:41 +0100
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
Subject: Re: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8XmoPg8BqaGE
 9t+WXaiQuoOhyefNKa4OTTzMvjf6OQW9Etkfm66WK7OIGCig2zSzC928XLJzUMqmcRtglRgsGFO
 sh1u34KBiJjAm8HHzdryGXs+UE3kgNo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215800 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RGxDf7idCGiR7t-Ynk8A:9 a=QEXdDO2ut3YA:10
 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-ORIG-GUID: ax27MzuprxbQUvXod6VsHSRb3Comj9HV
X-Proofpoint-GUID: ax27MzuprxbQUvXod6VsHSRb3Comj9HV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0RsFxFHqLm4u
 PvYueW+8nHUiOlXNnIQaC2/JNKXxjv5wCvI/mz82izU4OLNrjgXRNHh6OdmrDltdRntsVsOtjbX
 arr+XFohqGF+JhYHL5uUAYCqpf5j23ImqQT0yqkrGe2PiwxIZDsgfaXmLd36uZcWB4rkNSZeYxR
 khjdkUKopM/fQafVIxZrIFp9LWYXW4tkbDD12ak9keLgaCtd+na4uhlL8jFOyFT6yNWbYmz+012
 CarQDFA+JYzw2Jf2gvJTLsIs+9v0EyaKEAuPtHbD8YW65LM1hcFiSxaqFaLsJpJAKdUcjIX3mbd
 YdEUj4hgwb43ZOrLGPswQV6QgpUUjSHpDkLCjkLimHNbBljqRTPcWKycIZ45GJaLYgjWPFWEdsr
 5/m8W1L7dnEn2I59TzULQK+DlkFAUoUbKQZQDIwKBWcXGtznbMH1C/litlPXArUjYku1o3mkbpc
 B9koEq7wShbyDY8E5kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A850 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 850.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]

> +			.sid = 0xC,

nit: please use lowercase hex

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
