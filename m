Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287354;
	b=FjkncpKqa1YMksjPM7KiYQKYxxMEU7TuwUKO1jiHmal78V9BuLNRL28ryhJffPg6HJBC
	 caZLi3YwsK6TEsjCtCD5hxsJfsLa+sivXn/9JQLGbLQpLB2J4hjCU6xIFozS1mpNyTPRH
	 STtVWSslIZcE9ju1iKzXtbHHNPLy2dGf/pvSowzWq5Xt74Jr/9ohh/xl3IT+jVI8ZaqIo
	 p7+rlsU66aJXqT2+6NUY9tGCY/YLhX4SiJYWNUUGThl1qX4tLHxLaf76QwxRq7S0WReE/
	 O/AtsS+x5VW0vm2ghte2D92YH9LYlfXcrLtY2LK7AoCFXROtgnQwrMc61mpAdn+Nsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
	b=2jPWNDOaEswo1gNVr6GMNbyV7wdMMbndzl757wma3G0TBp8btFKXddCa3dwdjYVHXgNp
	 ghre2ZPfUvadOZ/0+/7ft13NGGCEyVBGFlEm/nHJvC1Qj0kLO6v+WpZlklH6RX6upQJ0i
	 5ShWcu0BPVz9r0QWEOtCMPR7iPI/RcMZct3bp5S1SfWpgWw2Vfmbe1H690IW2rUvZi5by
	 IKtVjNHpOgkrTcv+PkdxS5l1hXX8h4cl4poqY8PTdysjsyAi1aO4uPp0/87dqewM3zqZ2
	 kxJ3oqr2mYbEWpQ8SDn5HOmn7n2eV+5YeveHVP1BO1hXuhCIIJXQO1niQBTskssoV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Menaqs6p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ONhklz/2";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369F9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Menaqs6p;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ONhklz/2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jqEZ3478803
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=; b=Menaqs6pSIe/u3o5
	YZq9sZCLKsxw4HXgTdVZ4M8B3PjYw4sX9ymwQWUX/IHEpYi4fRVgbtq/brbJN3sk
	PCR7iUnwPBNbjHeBbSpd2R0cRl3cBwa4W3eWixjq1ZY0HDiH/S4wKxvFwYC7+bBu
	FdEwpfFYy2ofqsfotq2KsNtPgDJWORh563Qt3GiFzjVKyl1TEhvaY5psqeIxAKZ/
	1jPlAdSZJaRO76iImqsdy0yC7mDJQyJII1qFYAd0WY5l7s6nqrk/e2pLIwDhwj67
	mPNbQXLtRNr+KEhey4JYZBcBGrzxTmeozZA+w7tYGd3PQeGAFevE9KW5WFW06Q5H
	KSCGTw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395gh6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:42:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so16003402eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287353; x=1796892153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
        b=ONhklz/2RVBeLZ9HX3UOLdFE/OE7qRVixv9AE7aQJPP0vA5kMtlf+Ihfiy6Tg5szsH
         qxoztPhtAMJ/TRPOlc7oac4SSBRMjAzn6Dw47IWqMp0GD42ILad0kzmZmGMOCo31oChZ
         qekk2gB7/GjtWVWF1el9j19R4O/gylYc8jUrlN2qWqNi4Oa3X4bEtqJz1t95mjksdC6K
         kokisqi+tWx3QvPRNY2HYh/t59pZ40GWXUVbdZXuqLbcxrArImGCcunZVOKtNvEWxWD1
         Skt+i1lvw2CLRM1XaqtrX6OzKMcx3TTwEVqiSyqk2nWtnu1gayQ4J4m8WUXlkstwDAYl
         7e6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287353; x=1796892153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
        b=VclDp5WlcAgUD+1vtNvGgZjBEAWEZXA2Dmk5XOflHzzYTJup68Om0xTL1+0DTnK8C3
         MpBiwR9vDpyDMg/N/1flLO4LXQEt7ovEi5QhbkCuDEGVrXF41lO5lvaAVSQn1hHlj8/V
         jEKRpJHBE+xMlC/ZNREpcuJaVbALZJK/qwvRiOb5iabMbQifeQOObaxJOOhMak/9C9Gb
         lBWu3pr+tfoqb2H8kajRE34DeawzcCEGOlhVXjzrdSfcx4Wusfqu2uC8jW7Ja1ZnIFSV
         a2uD7yRTRrqaSLRcq066DLJQnzzXWK8e2AYrfN2KFvV4hX3OCd/Tk8k4Fvd/Gna9MiGe
         DbHg==
X-Forwarded-Encrypted: i=1; AL+hErGRmMPkADDoaf1OjZvLkOc1bgpCLVKPqoHRpB1f/W9UJrBsxkZttZvDB1v3J2ET3qCOrDkExnM6oOllF4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/57mBa45094qcm66r+bMKjjMZf1F9tLyzstUvMoVbZUihTugyE
	UMNNK16u3cizHYzNzkEMQ2aCvyViP6M46OEpbpx5qG9PBTcf08DgrmrFBZ1rZe3MyD0cyNbB20h
	rhw9WnQuyerDuZaroqLcQ19q0l33YhGxZK4MUkhhP0cT2lLpU/jiUesIZ/rl3UIYjLeQ=
X-Gm-Gg: AZFdTZeW94eYSjJYjIbvb93LAkb515md2jqulK1ZIOepEw5eUHuWzxSpAlYqhPOkT00
	BqnE0k6NfNSbxyTOc5FVcF0/ZUId2s9S1v7AhPhgfyqdSKz5753BFRwVYkpSHTqluy55p+EE6qx
	3ekcI5Ol6I+wtUgABTBO8G7E1cRdB8zT+rZxpY6joK5AYevCr5Tog8xrHJw+7/uVb4LL2cb8SFY
	B+AthJ2ByoBMWdSGv386DGD0ZF3WI7klCvqn5ENf5VCM14r0UfoFaBSEiqHSeZxD7/VoLVywLAD
	PdNz7UYBb540qZoaSNNP5YdFXwGbe4n/mr3vvyJ7NmZLbVW2ikoKqognm9m6FPOAzLzDLYmRSAc
	AFEXf67fCKac0MgqKaT7KP/rpQyPKR/6RIrdu83o8aRErqQ4cmK/i4vvaZJWat3/Hflr6Noki0D
	RZYcEYag==
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27532188eec.40.1796287352591;
        Thu, 03 Dec 2026 00:42:32 -0800 (PST)
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27532178eec.40.1796287352093;
        Thu, 03 Dec 2026 00:42:32 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38747a7067asm3673807eec.12.2026.12.03.00.42.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:42:31 -0800 (PST)
Message-ID: <9964cc3c-d12a-45df-8693-5614bc8578a9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:12:25 +0530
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
Subject: Re: [PATCH v11 3/5] media: iris: Add ROI delta QP control support for
 HFI Gen2 encoders
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-3-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-3-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b112b79 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Fcvis6eYKNI3zUu7-0UA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX7pyeYmcQmOm9
 2zTdFnXyLBq4aFmo/iEOD3ofvb30IP7V0MA/06KBizXy8Q+AqdbyizKmzKrx77wb59a6mc5rGmg
 DKiaKaNQ1A3aFOi2DHTQSO8slySnSvj1IvV50jPhIGceT1n/o6r++F/dIXh1MfT4c/74Df/LcKk
 EoqQxzXLcMqGefuPgw1u1NLGaOFR/mPkeuYao4h9ftM9kxZxPNEJktiGDLzhfSeFEsbu0FMKHgy
 1mIrEYAumWWoSSAeRJblivjZE7FXNAzRpojsi3FB471Fs/fKcJ52e/vTbJW3q6TWKcVB08NOUrt
 YYY3adjNNXOu1Kv8mLnOoRxrdsvIJpIm6IJNJIs59VV8vG8cpimrarBkD42/ZTBzGwQnFoA7UBT
 uIwbeXxST5kpeRMmN1hfjEbXYvCTIfbj1a2kZ7ZqJTttfsv4Wd8sC7Liph/yLKfycgcdDUp9aPj
 xm82xAO1hqMe4dJqPCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX3R9xulKiqvYf
 LRECYRqCndOVBqhO5ZPsXez5ggnoeVCRdRjjphRHKYRC6miKT0NDE9GBioDe9J1ivAsSzwnleWY
 ANu7/Hci/2z3XDvAx72luqfD3R6T/q0=
X-Proofpoint-ORIG-GUID: BRNwqe0fDPwlZHSZ-xskyQPn3wJC_5_Q
X-Proofpoint-GUID: BRNwqe0fDPwlZHSZ-xskyQPn3wJC_5_Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> Add ROI support to the Iris encoder driver for HFI Gen2 based targets.
> 
> - Add control infrastructure, ROI_PARAMS and MB_SIZE capability IDs to
>    platform_inst_fw_cap_type. Extend struct platform_inst_fw_cap with
>    p_array and elems fields to hold a pointer to the per-frame
>    delta QP array and its element count, set during s_ctrl.
> - Register V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP as a dynamic S8
>    array control (max dims = 139264 entries, supporting resolution of
>    8192x4352 at 16x16 MB granularity).
>    Register V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE as a read-only U8
>    control; g_volatile_ctrl returns 32 for HEVC and 16 for H.264.
> - Define HFI_PROP_ROI_INFO and hook ROI_PARAMS to iris_set_roi_params().
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_ctrls.c      | 70 +++++++++++++++++++++-
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 13 ++++
>   .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
>   .../platform/qcom/iris/iris_platform_common.h      |  5 ++
>   4 files changed, 88 insertions(+), 1 deletion(-)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>

