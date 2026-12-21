Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826796;
	b=TDJf72wRm4TeOHHzlTOaKLVBusrd2goO+3IcyC283htFnBS40JS2NaTUn6afRhMWSiBs
	 qelatCtpjFoiOC/npFx/0TuBG4P44rwQcwtN6RpOXpO41OXP/zCEmwyCWaiJP3yyOUfCU
	 glEnZhCuUeKIrmf5sYLXmLRkrFdIIL/XkDk6jFJdAAkSlRSesTWyAWybeHj3Zzckh84OQ
	 Nnz1jUbN3DMRlhxjcM1OpLA3hcOXHCbHTm413Dhp+MOXUjiVvJ1t7sC65WPrRUF6a9KRz
	 1AnaxrgLWP9H8ZZI97LOYX7YM+FnszxAnZ2dH0B1rQIfqFpzMPAAzQjSbjhqEZlYgKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
	b=qyuRaZR9Uo7pqi36CnXJJ/thE95a3cNtfoSOvnYfO8RP1uBaD/icZ1l49qsVEtYaRVBL
	 TDKntrZMO31/8cFM13IQ2oIl1OgIn9Pgr074K+/ilT8HZw2NaXjbST6i9K5cD+jRLHni4
	 ad4731+rKuA+jsD1wrGDXRyPKvOq+whPNcjnUW+JmqvSx7QS8f/M7zcHsGXGLF42QfwpR
	 EgmX54PRVj6dpC+jJdHh8YMIsLY7hS1XWiNCIxNI2XvW0WNY5CtnEmDRTw5FIN67hqd2D
	 4yV7a/Si6wvRaTfjt0tDyWjgZ/0+ArG14u5VNfaCztRtj75yYXqF4Wa1e7SXjUa1bJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iXgg/4tC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E899E606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E899E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXgg/4tC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0w0iC2050835
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=; b=iXgg/4tC1oIrfiC3
	CR4SDcB9gztXJMHD8gZ++byfpiIj9fNY7s/9/9Boi/0HtAr53RrB58jifRwkaYIP
	9gCYgvkeiUUajQvsAhS1L9u1XHm9qvrhF+AS9N8gtglkIMhIN6IVJV8kJF/t0r+8
	+S+5Ukckn6eo3QSMAh9/86oCN+hLlEv0kHlktg6+fMbIwq5Bk+vsXfoimhuKjWAT
	wnBYdyh6KQrhTKDTbNjRVL6c/ySmLSEQHMs2MGgTKxl/r9R3pWS3auev68yGwh0t
	Ckr6FDGpaa9Llx8rV5tBJGzFOhdx3fBVuO0vEWRGQYZZJaXJu+6FKtBUmmONHVmS
	PGz/AA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hvpb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:19:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f55dc6138cso22400145ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826789; x=1798431589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=FDB8Ob6bpKxfoVa94uoTmRHCph8hXXrKRKUpQjw7jt5e6E22XHaQoKMZrHH0yWI8aa
         1HXqWVgjZoBG5436SY9Q0yV39p2iDW6e8LFmSYkwTuf6TM3ZUJg/ynK943coXICtOxbh
         gYniJToDOu2DVPRFxHmm3S2BGRkvOzZz4IIECFRXYfDb+jFtDiQ9ZUtNgdO6YrqUBD4r
         WRT+Ic7TOsxzxRtZYKxuLNThKmICp2sjdtj6EkkAn+yw1t/T+he7jWSZlfKVlRBuQD+c
         np04IXmPpDuGP3uKm9FXgahcCZqLWUDG4HWswj9yHEDzp+0EH5bBBOu0NP+PVXR2Vj2F
         cdDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826789; x=1798431589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=qR7jHSCWHlkvVeCMhKGTMox0Fv56LXFM1P4I8POw2X9626w9WW4FbhyKICBStfMzjT
         zhjNWgS8RnMzVgXWQRys8q5t6pSjOhdvrqn6gElxoJgdhCm6jESREO/aZ9cCUTDgJNdu
         +W/AKjJqRTHvzcP3YnoARfNW2XPRDcQRehu6xmWETKDczJx26vRV02K5Hy6Da95HWKeb
         0V0z09qTNSHfusVFafSn8GAPpX6Ore6pYP2q/gbRVh1GheQ19KiO13WOHbcWkq025qCV
         TKjaKhXC9B3h1ZN5Scxd0Q+GiOixF69fovwYOV25wCR84RrC87rio/PKV7UqyLEdhQo5
         Hv1Q==
X-Forwarded-Encrypted: i=1; AL+hErHRRlWl+FFWP5ABMd3Poke/XaFVD3noLVDW4n5Y9WdrTwdyE8EYDv60pVU4MSJDnRRB19pMaH/sd/+wnBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGBe2bxHvywE+FlOe23KWQSbmrKOMmy2A1UMul3l00hangfFl/
	qfyBd5hhEaUXm4d6I/M2wW4C4mOJdf9sit6kpB7FBwz0iRDRtL4MR2BdLjVtkR2lC/+I72ICEM5
	TM/js2QSwWdO8I2cmlNK7yxz1uPwdQhXrT1vp/coLq0ua6ofQVEvmok5c710GjOVzI6U=
X-Gm-Gg: AZFdTZc7O0Xh7aaf/7Mv4VqpOXvcg2tLEzygF7sAI3ecmALiJl4ZCC9gr0sfyhApwTV
	ELpqyybJ77NkL0jVR6FA3Q8K4AOQy2nTa01IgQmN/leERrETHWRQjN8xjjj6zIrFR3layMsbFgo
	6Qcw6TH4REM/DxULbp/ue3I7UiPj8BHBj5iraxGxlMXVtI1k3ijzCiETW7GOgnhyE5Xq84dq2Bg
	PiSiAuU5W3UrTuimsA4tY0f4y72k5ykEfZbyHh+X0ydDzq5H14hFzoZJsGGcJAQiETeWj0E9BM5
	5XggtlC7Mxu5+QYTBFvkQl2+V9nffzTsT3w2iTucB0SGe4w+OIFa6YUE0Gd+fRw54DftbW2j9Ge
	vHn+DULu91WO6LJnThGC24TegKaakMcOrezJbYIznj19GAk6PogaClShdChUnOy6IaEs4O50FeT
	3WV05iW0kr2rCfYMo=
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875405ad.38.1797826788810;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875195ad.38.1797826788349;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Received: from [192.168.1.7] ([103.148.20.28])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212979sm34903245ad.18.2026.12.20.20.19.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Message-ID: <31b897d5-6fed-4f52-8654-dbaa49aef68c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:49:41 +0530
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
Subject: Re: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
 <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JdCS9EHZQm4-krlcf7b1aUTwkBFk-80Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX5J/gOMRToGn2
 Z5zM3AXXctsE+/wDhkBO2Y+K7Tno1xFHPvKkxVMNG6xaXz3cdVY61TbGxtQmSNBumFhlG7dqbIj
 BH/ZE3IoaPAMYU0oumdSggxe14Pb6FI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXyGy1beOVG+XW
 cUlTM/GyB4ho7ZwYsrk7YDhUqUUVwYLLN/k/2cWRQ4nVAXZPKgr+WUsF8SmHqubK4tFn1aFfTS3
 uQC6F/XymNr69vIljXGoVUmKMGAihqAuBb8ZtrHib/kkSzjrxiZ1C8zN0hO5NjgFCPhXDQ06lwI
 y7+1GTiXxFiXv2oSI+FvLS9o2g4IoE2JdvqOZzuyGY3HO2EZaUXdKEYMvx0qSuGa6WITaQBFBdJ
 BbPhfJ2JzNJplbFlBXH/QMmNP78aLurhURnGAEwJ2qGoMs0m7hiyXRDeq1Y8wkIpiH0wtFCcmvH
 txXj65EnNVTYUWgCjuB8M5TkwgbEdvqkq90jh9nD6CAE2c9jFQOZ82qC548H37wtLO2ODPTsTr5
 zc3fZanJ66zIkGGrWk8O2+JE5oRobISbsmF86VHNB/EVhh8uYjDhXHfja/mIr5ll9B1XG+ibGHt
 vQ5qZrXUp2Z8c1Jvm8g==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28a8e5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=HJR4uFQtxy9D55A7dzNBSA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4_LuPZwGUm5YN7tYVFoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: JdCS9EHZQm4-krlcf7b1aUTwkBFk-80Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Hi Vinod, Rob,

On 09-12-2026 01:22 pm, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 10:23:03AM +0530, Vishnu Santhosh wrote:
>> Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
>> domain, preventing it from accessing BAM descriptor FIFOs allocated from
>> arbitrary host memory.
>>
>> Add an optional memory-region property to constrain DMA allocations made
>> by the BAM DMA controller to a restricted DMA pool. The pool is allocated
>> dynamically by the kernel, so it is referenced through memory-region
>> rather than described with dma-ranges. Access permissions for the remote
>> execution environment are managed separately.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Explain in the commit message why memory-region is used instead of
>>    dma-ranges (Rob)
>> - Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> Best regards,
> Krzysztof

Gentle ping on this patch. Now that Krzysztof has given his Acked-by, if there
are no further concerns, could this please be picked up?

Thanks,
Vishnu

