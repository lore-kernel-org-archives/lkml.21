Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854155;
	b=t42/9KB0uNtUuf69DRap2QlRV1dA3uj5toynnYVNwHolagwQWNIVp3AiAuQcCaaTJrZU
	 DBndaMgzC3BmDDUIap0BxyfVpfXYvZp8PxtYOv9jigMvgEoBdHeqiKgPlKsYPTLXOMD3d
	 psrPLHjmUZ11cnYlPZb/QAEOQXc3A1axwLSLNqTl7BIRj4GAb4yH9E3Hep1NnY29HyzZf
	 WKkjAH+Nphel/12S3ys8QRDMzaWuw3S76QVNbmlMjg8GRjx0TWcufylBtVaAOpnBEFmc9
	 Jb1nUGHuogmZtHnkBcz8X6DnZQjYkLEZOaVhVw7ZVqgFyVuzf3otkEAEOHcGGqctzCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
	b=PBmakOyjfB0dHUMhzK4qLfh1yljRB4ZBxQ4Z4aikv+gAvwAIaMfZgQYrXqYaNeXCKQS4
	 DL7QMD8ADYh7JowvPDkS0Reu77xC5Ja2xomA2AcNDphkkuEKVWtUJV053nV6XxoTfqPrK
	 IYGEluw3XtzvzIYh9RuXGMSWvhdLid3CHCIeUCfRLD9CL8fLcCKT3xFFyrpF6vtN0lofF
	 HXi8Rk85CTP/ME36K/nJFx0T0XXssHAAEk5GJpDVnMsHPU+2+CVcUfvXQMx/88ET/TrKH
	 FX6qlVk3DLbi5bUHQdkyJDCK5rCGTdFBqQQb07O3pIgnhQ3tsGBZ+YH8i/ZZ36LjP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3dyOxfb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fW0sYTxw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30533606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30533606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3dyOxfb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fW0sYTxw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV3k23247341
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:55:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=; b=T3dyOxfbP38mEu+b
	+Vj2BAh1e7I51egvuLwlcEnVnhH48vgj7XEjUAhuz0gs1cYBa8kL0McXJIyTAJ8C
	jZj0TVK42hRLL+lpIIt8jhL9n83VwxWT/8Ws0enXmRo8B5R6YvmjMXyhi8/vHu74
	r6KEQhFn2186SkJnKgn9nZnSJadipbdvqCSkxgKxiag31XtGjnPjOqEStVwsDBGp
	Lz4P4lLIfCbg/K+5S7iDNZGLMYAxmPEWc9CnVjdlQCndz1k56VGZeA292WqRZWnx
	37vQHodXAATHWDZ87WsTPM68KPXK2lTK9i8vbOh7Uk05YF6z7kmvR2Y4+Ffaaex3
	M2TAeA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189388-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:55:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso3369324a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854154; x=1798458954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
        b=fW0sYTxwMERqLPvOB7vwohz0MJoZjdCLL+W7xon4E7L79lzNdFbuRzrhPkT1Wci3LV
         /hs7c3lTA3nlV9N2WccPaQfFyIGsp+LyGoYC8NE3JQDqWlvCIvEtJ/5SPyMqV8CYwZoZ
         3KsRHkuKbGBHXGoEc7Mn54uveDT/ZCbBkK7dPIFn1Jk4s8Vn1O2d3f5RijCU5zWWqJL2
         CVuTTHYvRqWxZE+/kqMFwEP4sT9qXUyDeUGVjrVYL5iGcCTVbN26X042WH019s7gdHDR
         Ihonf8lOpylxUwgEoBt+C6qDhNld9QJWfgzxijIgCbf6D84FuMZEVTowwADd9EpLEcH6
         /bHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854154; x=1798458954;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
        b=IrE5uZn5KZ1es5hYPN6oT+8SWqK7R/DjozPi1+TweWbZNozGtAurLYS5+v9DAmXsOs
         GT0debfxEoN7zt0t5/v+AVvc22FSmhMmEAMmv9XnjLMlrhKZrVEFycdTIFGf475tb+03
         qNXJwd1H04jwZs6bu+wWryaTvG+HxGzsHh6U+KolmQlf0B5YPptwsuYgHB4Eaxl/vqgk
         eIaC8TgDp4gkwg/1ucHV+KAXBANLo6vz3IExsJcAwBJejYI+blYhJGqkBug4Sr0A14UX
         tFJHGjL5gOwpYxD7BRQQD7iPmwp8DszhW+k4d6yvcFq3/SqP+p/FuDUjpGZ5n+9dYz08
         AQ1g==
X-Forwarded-Encrypted: i=1; AL+hErEe0+rcQx7jGy3jIBmfIQb8w1ITWoSbHAVoaBSSwlBMQklgqz5J1KrXyPUrCGoq4AFLaCtv28vT8PVU4vU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUriFuJKHkX+zVKWtahO66faT3z5pWemV4J2xSq8VI3rR0VnUP
	cew4toka/a5lElb6iPxgLJ1dTymx8zaUn2+h7eJnXfLcMMsvu9ibOdm370ULjD+y6+TSfm38blv
	ZXPMrmDAAAjsqHJjUs0aP4O3s9ouSC0WE6l11dnshF+U9hxblleLUSLwP1r8hJ6beA4U=
X-Gm-Gg: AZFdTZfNd8yKf3Ko9HAtLU0vqAOU+E97iGM3fuaBk6JubEbXLzaYtVi4QdjbAjFrGqb
	oc+xw1LKbD8QWYO3npcMruapJoBEYzoKAsSOEOV8W6KK/BpoXTHXo0Xav9Ew9IatSPQq/J1ptot
	1NkSMOremf3IgZn3aGf//yLNmE41kPv3atMgM7u4uHNfkUomJkUmLWi/NTbGjtLRwl7SJn9QA33
	Ffald7P4NCutRTuyOD2UG+wX4xtkIBYxjksb5v5f6eli5Brd/TaCnFKudA2pp6Gp9XE/XTTdstI
	PzSyBMZMQCdcNU5NyCKspCu33H66rIN4+awPT9mcz/a2KY7/H7Ab+rYcnpK4+MfkMG7y0/PS9JV
	mSryQQWHGuw/Rj0alqsOSVv6rcMc0y1vRXrYJapenPMyneN/LcRvipFaNbpDhyCwKR8QkVvrGjK
	sJvi22ib9CUbnx
X-Received: by 2002:a17:90b:4f:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bba7c0078bmr328838a91.38.1797854153671;
        Mon, 21 Dec 2026 03:55:53 -0800 (PST)
X-Received: by 2002:a17:90b:4f:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bba7c0078bmr328808a91.38.1797854153076;
        Mon, 21 Dec 2026 03:55:53 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm4967216a91.1.2026.12.21.03.55.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:55:52 -0800 (PST)
Message-ID: <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:25:46 +0530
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xudsEpNFg_eG1uksJ1oJm-6afuLpKubO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX0atgXiiFfw6c
 GdIWqtbB5KATeTw52aIW3j+8y2DELpIHIxXklRDV6RKyIl/qwX6vwxJZUMYVRo7DfYornvE6ymY
 lxyTiZVUPjPUGh/YfjLo5gInTNmYRa8=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2913ca cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cHuVoQywFmDqXmExK7AA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: xudsEpNFg_eG1uksJ1oJm-6afuLpKubO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXy5crSiJhjk00
 dRTTXK6pHEjAgWVX5verpuQLgOP3w9rfTrKwC1sOovut/6RusfqTyreW0HstWC9UvOxj/crrg7x
 8X+MCk3PEW04flnGinshoBH80qj8tuPnZmyldME2wllHgymJcc9qgdPqlMJvY5J9Xwd/KaHWqb9
 b7KiKYPN0ZD2fQmdnXFjOhQ1bhFA+99c/tL0Gdt5L1HbbpDJaJR3DnZSqCEV+vsMdUVa+M4zHMv
 iP8iP8TL4dY2dmibw5kIioYAKtDhyyqr0G8DHqNyADXpRbQeG0jZPcKKo7ZJHNt4BYfS73y43KW
 jYTc8r5N3cVViT0lDBbd4CBdR89YDu7+ultz25hIAEAYVx9JZFnw3aVwlKVgpf7HRNcKi6xMZf8
 jlcViv9UeNPmU10i0BlWp4eKU/Kvnv5vNCzinvg7bD/kGZP5okM/71EmbzTmhQxBt40UbKhpz3U
 TVYPh5KX9N9D1gyGAKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

Hi Tyler,

On 19-12-2026 06:46, Tyler Baker wrote:
>> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
>> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
> It sits on QUP i2c9 (gpio4/gpio5).
> 

Yes, agreed.

Hawi MTP has S5KJN5 on QUP i2c9 by default, not CCI. As mentioned in
cover letter, Hawi needs rework w.r.t. to CCI.
I will move the sensor node under &i2c9 and also keep CCI use as an 
overlay path, similar to Kaanapali.

>> +&cci0_i2c1 {
>> +	camera@10 {
> This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
> strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
> pinctrl-hawi does not describe yet:
> 
> https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com
> 

We did not hit the strong-pull issue in our testing. Could you share how
you reproduced it?

For the 1 MHz QUP i2c9 bus, I will add bias-pull-up = <2200> on the
i2c9 pins in the next revision.

> With both, the sensor probes and streams RAW10 4096x3072 on
> next-20261218.
> 
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> Outside streaming, runtime resume of the sensor fails with MCLK2
> stuck off. The MCLK branches need TITAN_TOP powered, but the
> cambistmclkcc node only votes for MMCX and MX. Should it also take
> the camcc TITAN_TOP GDSC as a power domain?

w.r.t. MCLK2, this will be handled as part of the QUP i2c9 patch.
The issue is that CAM_BIST_MCLK_CC only votes MMCX/MX today, but it also
needs the CAMCC/TITAN_TOP vote, similar to Maili.

This is not needed for the CCI use case, where the CCI path already
has its own TITAN_TOP GDSC vote.

-- 
Regards,
Nihal Kumar Gupta

