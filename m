Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981269;
	b=pONQk+q3bO4pBuC08FK8AA9X4RFgmfbWYVsW3himZbGFlf0DJi4RQGXiTgPj6rDdRTNL
	 TO/A28vBbj0MdNVvRA0OMDX7Z1dhlym//Mm7VuuxAo9r2iW/HZix6zNdFSTnMYv7t4hvV
	 kV05WUvAxbF+GjOTS0qAFgKvfI7AYvjMPAw6oS3nX0EWnKi/7/ZKA8ljcs43ETPc/tm8K
	 uDv57ytOuGFqvL7meZXkxe9TgFIDltUWPhhxG2guYF8Fk7vBeQ9+XIm6VWXeqln0L5Pm3
	 HBFcwyUWCW/ggnlHFvMiuZFqQocrDqAhA2B8zn3rpslJ0+2DgrwzRHUBNuj3HJc7Hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
	b=EHj0DuQJg353QnAYSmU0YRNXSF12U5oX/kmZJKEV5ioLQ1hyQE7t9lnI7xzoTZfrVbYD
	 ss9RfmZNnV/YpKqWM4WKK5canWBa6zDW0HFzzYZnpL63neyfd3e7wKx2yfMioqCgoHKhf
	 BjFOL8hB7xldPewRc6fxH1eqniIukbQLbtrqRbjyczu99p3rVhxWyipNHhQLAgjEZcoZn
	 67uVq333472h7bWnPnA+fBr9y14TlMszmaMTcl8G8md4+DEPAuKN+jSiEuNUJvXvKQocd
	 Z9BOH1OUUu20UZYWVxGwyQXbDLeZrCopCinoDBUjbREeFgiiNenINJFgiAlFbMndACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMYAMnRJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AV66S471;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF139606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF139606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMYAMnRJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AV66S471
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUQp3513016
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=; b=BMYAMnRJOz+P9gbW
	T4P//WAW5nWZWdM3SLqty5iPlsPKw8/F3CoUxgNvugKkEgKUtsWtwbrMMflzLAL0
	1hQLMFuAkpGce9R9zFkRk0k/7ED6BZcAy4zyd2o4hvMopZ/x+nAnWuZzG5WB+v/F
	q7YOlnDm3I7bmJ3v4v4rxsKQKNUlZn9piqzPDbnfwkyu84JpBX/A5kO4sfuSmoCA
	GWALrxEC/PqJxH0VbgrPX4jjatx98dfHslAnhRyiPOmAyykAQ/kgGSzrenU50pOv
	SeAY7zRSYDlvh4rVShnGvJwa4/gX4BXccPLuDZdXUsQ7vct87DTBMK3oqfCe9kRs
	mogWSQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdana5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:27:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so563897a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981267; x=1797586067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
        b=AV66S471dNcSA/Lt8bpIbZJkJxYsDyy7BrcoLEmlIvWB2XZK49S9Ethy8vA+GJbeyM
         tX96GxEmOzdP1tgznUT6WEwvO+3H1tJ6aMX6qGHoDUGi14RApGFKYffMxbHg47W7wyU+
         fNKMzKbjcg8RVx3GkYbxmLrZwuX3g9reVAXnmswzVlmfmFLWv5pstgUsLlWIjdqA0QUM
         tOjJYerXZmowx3YU7SR/dYbsvyfwBCGebugkPhdGfAUqrh86byMYeQl5/LCwOf54GW/c
         GjIU4SI/OzLeQkoIHrPXwqrERIiBvNZLEFZDu0zU1TdZlqXK5NwCW1axcPp38Zr6QSVR
         QR0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981267; x=1797586067;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
        b=RCeKvrGtzlIgABYz6i6NPGMyScLcL2dVk76vNSr9Hym9mEke+8L4AC4oEdklFWsLAX
         uRnQ1oBnav6m3wHG3Xo0xSVt9NnpowfHCknSWmYyHC42rFrq6r7EQN4Xib3tKJ6DOf2u
         RdDaobzetiEX+V4wesrI1JhGyvZThGEGmV4AuYeqoreXGjyZk7HnVkj6UPquy8DEFVx6
         SX8Z/wNuL4koKwAtlTtTtOwsj1MNt67ANSpBCDh4nG2GlBrfOVP2b8lP4d8ybuS0moG4
         Oa0IaumMjocuXwg/XkAjcWozgSGagug7xWqJ2/f58tjRtqeWTXCYU58cJA7Wa+nOFTAo
         LBqg==
X-Forwarded-Encrypted: i=1; AL+hErF7TxkGcYu9LFIFf3sjJKl+FGGYdy1pd3w5YaTQ54q/kVX+V4kRPR7VHhq61KDqHKFd6Qk1DHllbGkFS3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw1HKv0SU8TfU6HUgumDjjEUMvTBQhdCiInfVvltwKjijbZ9jV
	LxHDdFfM4M3SeOzpJjNuwzbrSO5t7EjdIWO9pukWpSMB/6Knwpy3GY1DUZZVFafUEVwWTfIpY4S
	sccyo8BYE5kr8rz7aRzNnJVincfh0IRw4GvWCQAnwTVp1O5wkPAR0bU595B9ZKnysiPg=
X-Gm-Gg: AZFdTZd3ZNyJGJnggUiWpyKyY/octrcPuZ8cTSKIjF6OFA1BBK0RHIKVwE/uJAgExnn
	Qi42Lzk63HnmuFvV4KwmhzTC3atW4JfjCzP7OYQTGmhaQwJOX9ipVG9GxwAg/LYXfx5M10eOobO
	i7WA/D63OZbpwEtOal9O/5i4RHQSl6rPaCvSHwSYQ4ntXnKcdFFc6m4c8P/Aziy3TA03T9Cateb
	sRVKJNnyzkoJ8VNTTEt0zZ6qQsjmdxxGBIXKdvZpHKzJze+X9tuzXSTe3BpWuqTsb+IghlaPQlu
	W02J4A9JTjz/TjC1Ol4dHRzzU4Lc9c16g937CrbYZeE0SYKfCithoGl11CGhnpn7tiHcOKHUYZv
	6XtTJzaHtgfcWTwOHjB1BcR95aQi5obEqb2QHpD/Dhyd1ggUMEDi9gGsoYmzLRnHwni7x/Y8t/c
	flOA==
X-Received: by 2002:a17:90b:4d83:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8ba41fcf4mr1666311a91.6.1796981266730;
        Fri, 11 Dec 2026 01:27:46 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8ba41fcf4mr1666293a91.6.1796981266291;
        Fri, 11 Dec 2026 01:27:46 -0800 (PST)
Received: from [10.218.18.30] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24575b4sm1307346b3a.36.2026.12.11.01.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:27:45 -0800 (PST)
Message-ID: <a2eb7bb0-7e45-4492-8621-2ed7aba4177d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:57:07 +0530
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
Subject: Re: [PATCH] amba: Fix driver_managed_dma check
From: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>, joro@8bytes.org, will@kernel.org,
        Russell King <linux@armlinux.org.uk>, gregkh@linuxfoundation.org,
        rafael@kernel.org
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Will McVicker <willmcvicker@google.com>, driver-core@lists.linux.dev
References: <20250425133929.646493-1-robin.murphy@arm.com>
 <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Mqf8d3r4cfQRyzUtqLTJkUPn4SuCXtym
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bc213 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NDX_3o54rcHsfE9-pOYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Mqf8d3r4cfQRyzUtqLTJkUPn4SuCXtym
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX2caClTuCpb9z
 WfBAGTqzXOwX2do/P+S6S+hre2/jZJNb5ZRq/RoUTYe8NbIw6vCnu4v9tl5ygqx/fC6kn8XcSgx
 HFQsSxg1np2nfXICe0tGZ6AgsybSHnlfF8OZpiZBsVvmDmFvLL9zbnhkTJUIkWn4UrRy4K9t3XM
 uHuM2w216NTfeFBj1KLytxZLiED18iCeyuCVPIMeK34G9F9ChSqPUTI7d1U6/G67AV/66B7Ot5C
 Lo13WDSpqZGWBCwKhNL7kAyIZ6HrQlnNF038g7HYah1XWnLgUoZVojwQ13vyuXvlQwZL0d5pRPA
 pC3gPTZztLtBzmOknWqdNGAsVa8yoMNlcDek89jh/t9Odx21Vmyxn8srG4Ji3sIZ5pdykqFEPCt
 81IgNe+TNe0x0cK6irQGnohzr0XrvyIyE/gtKA0FFR0zYk7c8VcMzfxwZwHa8DDnSqevYRrJyDl
 LWdNkbbCie0OgYrFYVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX5PlPkFYW1WSQ
 yWim1zKglTEraNLj8kOsxSkpnJZS8HTJv7WHqyXdf1pinO0T485xKpPpnX1WqciOqe09G0XGdLr
 B39zVaNWZw3XOy2ynTFlsSYsCliEm40=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037



On 8/27/2026 3:43 PM, Ketan Kishore wrote:

> Hello Robin
> 
> We faced this issue with amba_dma_configure race internally as well:
> Call trace:
>    amba_dma_configure
>    __iommu_probe_device
>    probe_iommu_group
>    bus_for_each_dev
>    iommu_device_register
>    arm_smmu_device_probe
>    platform_probe
>    really_probe
>    __driver_probe_device
>    driver_probe_device
>    __device_attach_driver
>    bus_for_each_drv
>    __device_attach
>    device_initial_probe
>    bus_probe_device
>    deferred_probe_work_func
>    process_scheduled_works
>    worker_thread
>    kthread
>    ret_from_fork
> 
> We raised change for this based on already merged changes that fixed the 
> same TOCTOU race for the platform bus in
> commit 95deee37a123 ("platform: Fix race condition during DMA
> configure at IOMMU probe time") and for fsl-mc in commit 152f33ee30ee
> ("bus: fsl_mc: Fix driver_managed_dma check").
> Link: https://lore.kernel.org/all/20260825-iommu_races- 
> v2-1-49de6de71357@oss.qualcomm.com/
> 
> We later found this change you raised which was never merged.
> Can you please help to revive and take this change forward for merge.
Hello Robin

Can you please help check this or provide some insight on this.
We are able to reproduce this quite often on internal devices.
Would appreciate any comments or feedback in case any improvements
are needed for this patch.

Regards
Ketan

> 
> Reviewed-by: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
> 
> Regards
> Ketan

