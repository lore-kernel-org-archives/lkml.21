Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632583;
	b=im10f1FDl8Znh6/Y5HyoCZu7pQCZxkIklSMv9QdzntFGY3fpVDj4Nl3FuD4168IuMJlR
	 Xr50rM85C7E//Uc0owm6qJXddns7WnMtHvIjMbC3VbiqyzwoyK3qcUwyGIFFJLEe9hXCW
	 gl9tr7wMkAfXA+XIAjvZLqCi7BDYyCbxMMScjVgpvGDXHgD6bWHaRz8g2YhFObDYO4iw+
	 GuGxjwzp22sMS+8nikU3koOeM+/INsKbSIgghSMez2tFXsHA9W7icJ2c2Ra0gxbdYBa1a
	 4s2ez+qhFEmCUYYm/tL5BmZ3//aidIohrBImQHA+WkaeP6Lr76Yh663w86lIxnNYFlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
	b=NvxNgF74fz9swQSKen+vY0Ik5+o/oRIjpXQt1zBlhc4OL9j/LdeIdIlEy2iEZGiDW1Ha
	 vqscOII20VcMid9VUZi5tmgvxn7r/NDtcecM+UEeJTAzt1E6Kd5+BWBTqY3jCBIKi/dUc
	 LmiPeHHGFtaRkd3lYjXUmjk9he0gjo2hf/ikloEPtTGXDnI8RMRjF44dON1apksayf6jD
	 FOLeawh9qTjneAakuIFM+dVIP7NanLSGR+kVNDn2MjwY/ollnSwd75x+0xIg7w4ScKg7e
	 sMQ5GD+XSG8Tv+0u+Tm8mf16HxJSJYqaIwl/sHUAPiR1lrdzoF2cowqShviVXnvwGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErHIuM9e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAh5dGZt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B17606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B17606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErHIuM9e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAh5dGZt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kR8Z333850
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:36:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=; b=ErHIuM9eNhPSVTlV
	vy2SSjaWajEyDXcSKMPF40/aaRrzg/H8BRvIZg7ISUL1p2QDKlvPUmC9OpQZZNXL
	NWqhLBxPUvkxedqJksNwNinDEiQ7wUKHf9i5kENPGluD/RyudlzwsccB09Qc7+5J
	nm3TmerMOd3hSstVibutAW8V+wY7ElQCIcUUnF4/i6O1MmMbGCKdF8WBAM5/MepT
	KbJbrCucmsvW+jQhIckOD2qvdYsKCVO5PZkPxgeRUIkb0XlQZogRC1pYnJjtTdHv
	zCc2N5uL5yvAivczvuOSVTgK4q9/vZAAMzBqp4uHyZJMCUA99MQveFOqqXidz8wS
	7Pf7Pw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gksq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:36:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so3753459a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632581; x=1797237381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
        b=QAh5dGZthj7WMedNwmMIdnQ8maSAfljfLgSYDXl26tv6M6PZrBd4DXtYX5ulD9/e82
         CkODx6K4NrZhb1cWsNGD687KO3MuB9YicxXJWhDuRh3hTjxWBsLDAIlSD715UHDo5GPS
         jH3HUs/TIAYiYG5R0XsU2IBcbKs+5xpHbfB+waJAg3ICJD98Xnm8+LKPUGJ+DwcZnKBH
         sjKXWo89xBW5TcFbYTd3m5tZAWFuInJC3oJTngakwTn0hJ9+10mOxEp01XXqjRVh/Sk2
         4TNxpMnlxj+YdZsMQHaC4eLgPYXJFsvI1k65S/BJKApS3zBA3JoPxyp7lMIzvmvL1LCM
         Ab9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632581; x=1797237381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qXjHc0uo2jyCe6k/K0+qsGh6/Gy342hLZIPyGEJFdw=;
        b=IoUkDOaRit+NQFG0uVzoMafrwhWGQhyR9Ecq86IAFb/aE9AFLUDug+ozkjtxVMA/RK
         VvTHra7CmS04Gc0COcIkXxMDidmo/cRTxH6pjzPCYx5jDwHJPg7aQeSEUEgDQWNRcefZ
         6kOhJ7l1vOYBo9ryI3PL2cD1fs0k+V1F1JuOx2Bebjh+SfcmbGOxcGz6FjCZyt00WGjl
         YZunvYPy4ipzTkRVyCUbrZT+T40Yb1r7emqnKX6l22BPNAC3Kp0y0Nbp7HIndaLorUlv
         RqbE1vwzRhK2A1WAnx0h8j6NFTTnwqsp7lnydjdXxyeYgNzplR6prNmANqG4IejH/80l
         WY0g==
X-Forwarded-Encrypted: i=1; AL+hErGJgfvBCzeIWVn0sn4jlzbv25fwWvkV8y9Yr/Mqpcd0MyJRRjP2sTw8cJ58+c2Bnan+IoIxt+3yWXheKa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhfyS6bGOTrosgqKd8xb1W3fEs46M/Y+trc+ZFBcoI96rUbQ4d
	WgvIT9EX2viwgdXL6XhQ/T40vUGQWzPlyf9TuqyDVmFsgue+YgDOZ7KJGK6GxmVUdqb9hHwBUME
	IDcWeWU4u+xBPCw3EmQHcj+9oQG6BNZrKqMNlDTMrfrRyrAIlVK2NV3dS/y7gTdjoIrM=
X-Gm-Gg: AZFdTZcRtBpC+6fxolVC6BiANi/tgxCWNzATSyz0/1Dy/PBwmMcGwxNMaSURxI3t2YH
	wJCvhIqHkf9UMvcXBmvDcOS2abtZZk3oAZm3e0AlBQRu2lUx2oNN4zc2HXWp0Fd2RYCbm19nruc
	wZcpu7EhnF2JlDnLCVp+zXmGHzD4t4nPDi6BK53g9R/K0gzT37dXdsdygyINCvdMk43P+9By1f6
	0TV4K1UTJVSHmoFurTTOvX64npLXDCW4qL9jRlrpFK+33lXDm2qU+ynmkYpXbB7kXljAdOcxnJH
	qoTKQ7RlJUnbtrwosKXXBSXWHJIsfyc3sFHDYgjqkX+ZMYWHcn/c01AojUgUlaeLtkYh6ZnyXtb
	P6bDta4U68Pf+VOepwmlTEfzIWCI57UmlXalTc86RxX2wN7kg39X2v8NzyRBG5kl0s2Dd50m2N5
	ud4oEt
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr9278376a91.60.1796632580640;
        Mon, 07 Dec 2026 00:36:20 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr9278352a91.60.1796632580081;
        Mon, 07 Dec 2026 00:36:20 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm45382305ad.7.2026.12.07.00.36.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:36:19 -0800 (PST)
Message-ID: <b9dbac95-9d72-4ed6-9fa7-351ecefa998a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:06:13 +0530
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
Subject: Re: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
To: Nickolay Goppen <setotau@mainlining.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
 <axKRmSq4vQwAlrgM@linaro.org>
 <a5cf7ec4-95b9-474d-9000-dbf533f2ec31@mainlining.org>
 <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <b817687b-c211-455d-bdd6-74b5741b84e1@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX7gQrxdkDdLXz
 E43FsL2FPWa3CcsW5bO+BeEw/4PPVGF/0EpDjLvuL4NVwDtTPpB71pAjKJ9ZMlEkBtqFZgRiTu4
 Xkjiwj6TlmjIcedPZubD9U30uQReHAd5KUstmBq7HZI1b+NXulH+mXtcbkHQe6wTk10YPdx9eTZ
 a291qMv6O8xm14ZNWX6hejnsZXMDjN/n9mWYAhw85K9l8mpktCOvtIdZPsrqDDh7QfimSUr66mj
 DgCEzaSFvpIDsbzC4WZcy2z8Ls1/h85z5OM9gQrG96xLCTWx/Ft3tubKpNK33i3TyXQGZ7VtvPn
 Zw24W+3ryRwYrUViSGT0ND1n7jD4OGTyzzvGF1TpPqSnTTfLQPsrOio8AkjH7Yp24mruy0pSdGU
 oBU2cKwnXBf2u+P0AUxSLLpAU0i5q9Xt/NFbxX7x2Xphu6S4v1Dg6LTzvfvVqv35YRMhHgdtO+q
 FH1Q/D3UrohPHnQyiAw==
X-Proofpoint-ORIG-GUID: uTkHs-YLB5a_jP9sf9K5F8EKqNaX5xzK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXwpw3ame6z4qH
 UK8wcf3VYpGJMqstEA8NF8udXKIbEvpmB5ota3UZ0bqRaagE/LD+zNsT0eqnXhywx9hKB83BmLg
 X7juDgZ2f1EwHbIgbtbXdDhnuqKnAjc=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b167005 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=4ueA97hp-WJQcxOwlEEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: uTkHs-YLB5a_jP9sf9K5F8EKqNaX5xzK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024


On 06-12-2026 07:00 pm, Nickolay Goppen wrote:
>
> 04.12.2026 14:31, Nickolay Goppen пишет:
>>
>> 04.12.2026 13:10, Stephan Gerhold пишет:
>>> On Thu, Dec 03, 2026 at 09:40:52PM +0530, Vishnu Santhosh wrote:
>>>> For device-to-memory transfers, the BAM writes the number of bytes it
>>>> transferred back into the size field of each completed descriptor 
>>>> in the
>>>> FIFO. The driver ignores this and always reports a residue of zero, so
>>>> clients cannot tell how much data was received.
>>>>
>>>> BAM-DMUX needs this, because the modem can send packets whose 
>>>> length is
>>>> only given by the size of the transfer.
>>>>
>>>> Read the written-back sizes when a transfer completes, and report the
>>>> unused part of the buffers as residue through callback_result. If the
>>>> BAM reports more bytes than were queued, mark the transfer as
>>>> DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
>>>> short, the received data is not contiguous and cannot be described 
>>>> by a
>>>> residue, so mark the transfer as DMA_TRANS_ABORTED.
>>>>
>>>> All existing users set the plain callback, which does not receive the
>>>> result, so they are not affected.
>>>>
>>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>>> I think you should coordinate this patch with Nickolay, there is a
>>> similar patch already on the list. (I haven't checked if any of the
>>> patches is preferable, I suggest you both cross-review/test and pick
>>> your favorite for Vinod to apply). :-)
>> I need to test a patch from here
> Replaced my metadata patch with this residue patch and ipa2 still 
> working, so I'll use this patch
>>> https://lore.kernel.org/r/20261116-qcom-bam-dma-metadata-v2-1-aade3a42fcb4@mainlining.org/ 
>>>
>>>
>>> Thanks,
>>> Stephan
>>
Thanks for testing the residue patch with ipa2, Nickolay.

Vishnu

