Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599242;
	b=w5oqXlBk1bul6WaIAeYMYVzAYuV7ynkeEKl7QlTFOnzpYaKv7+u35eSd+fxGGXgtbg4o
	 f1fFPQnpbDeEzjokANsmk8oyFk8s+xBrMlmJXKakt0awi8HfP6XoXOBP7NUS1qnEZj3rw
	 M1Zj3fiJIoxxTBSsoQR4fxh21/4qg/aCq1jrupso6uqD1fhmRcLS2SIp7Tu+pkaooFicu
	 khnGfnWAc9pG9Aq43bLEfXeNLe8StgyZIFhongZIlPM5jVUbssmprO+60N1pXeLqSwMDN
	 WTkwBo1VoRxzboaIap8KnA4uUfvCq7CyLYbT5Ywm7H8TvDX5bkPPGpLeqApKOdzNnLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599242;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=nCpFFXWCrsiZL6gqiSjdmGmlOUOcslPf+orAAhfUJfQ=;
	b=yaFZpuzhv7bUD3rsFrXAV87Y81wcvksMytGhQOv6/Gn6JQYaZP2goJh5htZI185nCTsF
	 izHySKAS8v+asnBr6lF5XgNCuLg/kPzraAxvMWarLhWIagiGsAcx981hmzc5fv/hg8cC3
	 gwBafNq57X+EuZoychWaxy/sMHY6bmWc9sw6Ux8uXp8kjJ/GucKANrF0qK6ZLSJ26NZx3
	 C9c9HE2xctUEZV03xBl4ZZocUmciUWLXbx9X5Vh2LlvMM+iIUYcjWT8SggE7al4t4Kvrp
	 kJgRjHAxP/EJVhpeV368XrKFVkONDB4BONkKJGd5H7J5qAT1DtTFEPF/x6DCtWjbCTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Zx7d6PHF;
	arc=none smtp.remote-ip=160.236.52.138
Received: from mail-m16023652138.xmail.ntesmail.com (mail-m16023652138.xmail.ntesmail.com [160.236.52.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DEC606A332;
	Fri, 18 Dec 2026 13:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DEC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Zx7d6PHF
Received: from [172.16.12.90] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 717493ef4;
	Fri, 18 Dec 2026 21:06:55 +0800 (GMT+08:00)
Message-ID: <1086c77a-b254-44e2-9564-f967c5cbc565@rock-chips.com>
Date: Fri, 18 Dec 2026 21:06:53 +0800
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
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page
 tables below 4 GiB
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Jonas Karlman <jonas@kwiboo.se>, Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <f1f4ddfb-8ae7-47f2-a50a-4855b2d59b3a@kwiboo.se>
 <fd4e087a-982e-414f-89b0-96505ca2878a@rock-chips.com>
 <V6ZesB4FTjmLuOPm_l4JjQ@sntech.de>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <V6ZesB4FTjmLuOPm_l4JjQ@sntech.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa289433e0403a7kunm7254680e12030e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQx8YT1ZKHh1OHkJIGU
	5OGEtWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Zx7d6PHFQe37lDms/sKxyJqrayYcqbVyUE7RNvUc7f1yg2o67gBpeELj66otjhClBL9tvsezNb/2dV0Y4oWR8wGN7cFy2Sk5HOCTZzWT5afZOB3zPf8m7EtqdkvyJD9zprmsmv25IOC03Sfw+ky2ck0/lDyCyFWjkAq+RgS5fK0=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=nCpFFXWCrsiZL6gqiSjdmGmlOUOcslPf+orAAhfUJfQ=;
	h=date:mime-version:subject:message-id:from;

Hi Heiko,

On 12/18/2026 7:18 PM, Heiko Stübner wrote:
> Am Freitag, 18. Dezember 2026, 11:22:47 Mitteleuropäische Normalzeit schrieb Chaoyi Chen:
>> Hi Jonas, Midgy,
>>
>> On 12/18/2026 6:00 PM, Jonas Karlman wrote:
>>> Hi again,
>>>
>>> On 12/18/2026 10:26 AM, Jonas Karlman wrote:
>>>> Hi Midgy,
>>>>
>>>> On 12/17/2026 1:17 AM, Midgy BALON wrote:
>>>>> On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
>>>>> bus, so the page tables themselves must live below 4 GiB; with the
>>>>> generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
>>>>> with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
>>>>> The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
>>>>> allocation and the DMA mask need constraining.
>>>>
>>>> Is this correct?, I recall [1] that rk356x incorporate two IOMMU
>>>> revisions. One that does not have this limitation (i.e. VOP) and a
>>>> different revision that have this limitation (i.e. NPU).
>>>>
>>>> If I recall correctly there was no issues to use DTE/PT in >4 GiB for
>>>> VOP, are you seeing this issue with the VOP IOMMU or only NPU IOMMU?
>>>
>>> I just run a video decoding test on my 8 GiB RK3568 and the VPU IOMMU
>>> does not seem to have the issue you describe here.
>>>
>>>   IOMMU			DMA addr	DTE reg
>>>   fe043e00 (VOP)	0x1_05a1_6000	0x05a16101
>>>   fdea0800 (VPU)	0x1_059f_d000	0x059fd101
>>>
>>> Fluster video decoding test suites all come back as expected, e.g.
>>> JVT-AVC_V1 (129/135) so all IOMMUs does not seem to be affected by the
>>> limitation.
>>>
>>> A new compatible for the IOMMUs that have the 32-bit DTE limit should
>>> likely be added, and current rockchip,rk3568-iommu should stay as-is.
>>>
>>
>> It appears that only the IOMMUs for the NPU and ISP are unique (i.e. version 1.0).
>> The IOMMUs for the VOP/VPU and other components are the same[2].
>>
>> So, yes, it is necessary to add a new compatible.
> 
> But then I guess it isn't necessary to limit all iommus of the rk3568
> to that? I.e. this patch right now assigns this constraint to all rk3568
> iommus.
> 
> I guess the "most interesting" part will be the naming here, as we'll
> need two iommu types.
> 
> @Chaoyi is the "v1", v2" part of the Rockchip-naming of the iommu block?
> If so, I guess all the already used iommus on rk3568 are of the 40bit v2
> type, so the way forward would be to introduce a new
> "rockchip,rk3568-iommu-v1" compatible for the "old" ones.
> 

I've seen that the downstream kernel tends to use v1, v2, v3 for naming[3].

In short, I think the biggest difference is that mainline uses
"rockchip,rk3568-iommu" to refer to iommu_data_op_v2, while 
downstream tends to use "rockchip,iommu-v2" to refer to
iommu_data_op_v2.

Based on Simon's reply in[2], the NPU IOMMU here seems to be some kind of 
v1 + v2 hybrid. For compatibility reasons, I think use "rockchip-rk3568-iommu-v1"
for "old" ones makes sense.

[3]: https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/iommu/rockchip-iommu.c#L1853

> A reasoning then being:
> "Most IOMMUs on the RK3568 use the newer v2-type of the IOMMU block,
>  while a few still use the older v1 type with 32bit address mask"
> 
> 
> Heiko
> 
> 
>>
>> [2]: https://lore.kernel.org/all/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/
>>
>>
>>> Regards,
>>> Jonas
>>>
>>>>
>>>> The rockchip,rk3568-iommu compatible is for the revision that support
>>>> 40-bit DTE/PT. What you likely want is to add a new compatible to
>>>> describe the iommu revision that has the limitation you describe here.
>>>>
>>>> [1] http://lore.kernel.org/linux-rockchip/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/
>>>>
>>>> Regards,
>>>> Jonas
>>>>
>>>>>
>>>>> Select the ops through the match table instead of overriding them in
>>>>> probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
>>>>> fallback compatible, so an of_device_is_compatible() check in probe
>>>>> would downgrade those SoCs to the RK3568 ops as well.  List
>>>>> "rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
>>>>> v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
>>>>> a 32-bit DMA mask): of_match_device() picks the highest-specificity
>>>>> compatible, so each SoC gets the right ops.  Matching on the IOMMU
>>>>> node's own compatible also covers RK3566 boards, which share the
>>>>> rk356x device tree nodes.
>>>>>
>>>>> Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
>>>>> Signed-off-by: Midgy BALON <midgy971@gmail.com>
>>>>> ---
>>>>>  drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
>>>>>  1 file changed, 27 insertions(+), 1 deletion(-)
>>>>>
>>>>> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
>>>>> index 1fa3110b1..53f74fbec 100644
>>>>> --- a/drivers/iommu/rockchip-iommu.c
>>>>> +++ b/drivers/iommu/rockchip-iommu.c
>>>>> @@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>>>>>  	.gfp_flags = 0,
>>>>>  };
>>>>>  
>>>>> +/*
>>>>> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
>>>>> + * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
>>>>> + * mask is kept at 32 bits for the same reason.  The PTEs themselves can
>>>>> + * still carry a 40-bit PA (see rk_mk_pte_v2).
>>>>> + */
>>>>> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
>>>>> +	.pt_address = &rk_dte_pt_address_v2,
>>>>> +	.mk_dtentries = &rk_mk_dte_v2,
>>>>> +	.mk_ptentries = &rk_mk_pte_v2,
>>>>> +	.dma_bit_mask = DMA_BIT_MASK(32),
>>>>> +	.gfp_flags = GFP_DMA32,
>>>>> +};
>>>>> +
>>>>>  static const struct of_device_id rk_iommu_dt_ids[] = {
>>>>>  	{	.compatible = "rockchip,iommu",
>>>>>  		.data = &iommu_data_ops_v1,
>>>>>  	},
>>>>> -	{	.compatible = "rockchip,rk3568-iommu",
>>>>> +	/*
>>>>> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
>>>>> +	 * compatible.  of_match_device() picks the highest-specificity
>>>>> +	 * match, so listing the SoC-specific compatibles explicitly keeps
>>>>> +	 * them on the plain v2 ops.
>>>>> +	 */
>>>>> +	{	.compatible = "rockchip,rk3576-iommu",
>>>>>  		.data = &iommu_data_ops_v2,
>>>>>  	},
>>>>> +	{	.compatible = "rockchip,rk3588-iommu",
>>>>> +		.data = &iommu_data_ops_v2,
>>>>> +	},
>>>>> +	{	.compatible = "rockchip,rk3568-iommu",
>>>>> +		.data = &iommu_data_ops_v2_rk3568,
>>>>> +	},
>>>>>  	{ /* sentinel */ }
>>>>>  };
>>>>>  
>>>
>>
>>
> 

-- 
Best, 
Chaoyi
