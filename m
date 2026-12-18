Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588045;
	b=Mza2/NU6YsLp5q+Kjtg3I2kzFr56KH5YejKdfib/Q6Yu+wmVip3F0UsoNZaLk9Xxp2SA
	 hqCyLBOARSxiTFPUnlNU3uQEFXuYF9oeH6/LLvbLoRnMHL4w4VL2rfB3Q4yG2IT8jWNi1
	 tItHgfoir4J67ZWP7MgSIn8IrOAVXViBV327VLvmjHa06VBZ6Yx+IK0M55A5cAWnpU1lc
	 vBLd7hvAu2xTKsbNqkxfCKMh14m+HMWqEXohzkPtQ5oqleH3kseYkhiPoVMV9uF7JdysJ
	 uh/VkdNTO3+MntejXT/iSH1fSM2i7ez4qLIBgFT6yUK5toUUCPWTxWvKZ2ZE/8OQ/Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588045;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=n7C6BFsTx+w4sd9Jnn6nYl5lwi/HrmJdRN8G44shV+M=;
	b=kjbRoMnDmhIGDOL2lsr+IECjPFlVUAzfRGJ737yu56prW1U12L/XNB8WgDaJHHs8Ug0k
	 CAAg3gNHy5uYA2+fa4ZEp1HuKDk1YLdc0sucDqtLRYX6G9zFW/WUdJOSBaxei2ZS09RYY
	 18Dxn7Bk148pFnI146hC3gIpCzNSWeAUc03OPbG4A+v8qCYgG+VSgV69Ih3pyAAY8Ii+p
	 rvD+hfhnI2vLLr7L80X+rlG7dctMdKA+q99BVKrNnRqXDOr8wqyp/ThPHquCub2v5jj2i
	 sqwWyanDWbDPV2dBxkaAMr5PuhlZjvZV/Vy+vccd/2JMWq6qet0DR01xkbnLeJ02hpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=Iq2k7sAi;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b="QL/vvAA5";
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FC3606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FC3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=Iq2k7sAi;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=QL/vvAA5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Content-Language:
 References: Cc: To: From: Subject: MIME-Version: Date: Message-ID:
 CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be; t=1797588038;
 bh=n7C6BFsTx+w4sd9Jnn6nYl5lwi/HrmJdRN8G44shV+M=;
 b=Iq2k7sAiOIsUjZnSQJ0s9S7rXB2e+mxhScVDwk72XkwjIMMrWX4tm+T1gvBmxwZYOlNiDLVnN
 ecd1h4STXq94MRBLRspV2JvSx681vhGdE07EAGznY6DHFw/KLGU5yYnLAZul2tVYeyOf+B0BdL8
 ltM6oUdn4Vg+uw1ZZmIbei1KJ/QABfglVmQb0/Crsgx9jjyKdWo3I21jIITDFVkjSXcC6rkBtVF
 lqdun7kIHYjgLe9jTnR/qJakUtk73DcOzD4sSn1f81/daiTgDlAHBXriUKAfH+iC8ScMLmDsGZ9
 p13bRAfifuARww1MHKUctNCoIU9XxYD52QwEiuM8SUIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Content-Language:
 References: Cc: To: From: Subject: MIME-Version: Date: Message-ID:
 CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default; t=1797588038;
 bh=n7C6BFsTx+w4sd9Jnn6nYl5lwi/HrmJdRN8G44shV+M=;
 b=QL/vvAA50Roe1ZRS5U4oI0a10zslBbS7BkVvASNBfNt2pmkQhBwUpnj1LwnHTla9CUifxxnus
 AbeU6T7sHISsypRf1fn2KPLy48eI6+W+njMApMMsiyyz8mF+cHiCMbpjevX/LAuK0wa0k/ZwrY2
 PvZ9mLeA5T7wszbEQAIvfKA=
CFBL-Feedback-ID: 6b250440df8466ac8c243df2:afc1016b4b48432709a3ad597e6a016e
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b250440df8466ac8c243df2
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <f1f4ddfb-8ae7-47f2-a50a-4855b2d59b3a@kwiboo.se>
Date: Fri, 18 Dec 2026 11:00:28 +0100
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
From: Jonas Karlman <jonas@kwiboo.se>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-14-midgy971@gmail.com>
 <8e786f4f-b64f-4d0a-b365-5411c681bfe4@kwiboo.se>
Content-Language: en-US
In-Reply-To: <8e786f4f-b64f-4d0a-b365-5411c681bfe4@kwiboo.se>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi again,

On 12/18/2026 10:26 AM, Jonas Karlman wrote:
> Hi Midgy,
> 
> On 12/17/2026 1:17 AM, Midgy BALON wrote:
>> On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
>> bus, so the page tables themselves must live below 4 GiB; with the
>> generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
>> with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
>> The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
>> allocation and the DMA mask need constraining.
> 
> Is this correct?, I recall [1] that rk356x incorporate two IOMMU
> revisions. One that does not have this limitation (i.e. VOP) and a
> different revision that have this limitation (i.e. NPU).
> 
> If I recall correctly there was no issues to use DTE/PT in >4 GiB for
> VOP, are you seeing this issue with the VOP IOMMU or only NPU IOMMU?

I just run a video decoding test on my 8 GiB RK3568 and the VPU IOMMU
does not seem to have the issue you describe here.

  IOMMU			DMA addr	DTE reg
  fe043e00 (VOP)	0x1_05a1_6000	0x05a16101
  fdea0800 (VPU)	0x1_059f_d000	0x059fd101

Fluster video decoding test suites all come back as expected, e.g.
JVT-AVC_V1 (129/135) so all IOMMUs does not seem to be affected by the
limitation.

A new compatible for the IOMMUs that have the 32-bit DTE limit should
likely be added, and current rockchip,rk3568-iommu should stay as-is.

Regards,
Jonas

> 
> The rockchip,rk3568-iommu compatible is for the revision that support
> 40-bit DTE/PT. What you likely want is to add a new compatible to
> describe the iommu revision that has the limitation you describe here.
> 
> [1] http://lore.kernel.org/linux-rockchip/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/
> 
> Regards,
> Jonas
> 
>>
>> Select the ops through the match table instead of overriding them in
>> probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
>> fallback compatible, so an of_device_is_compatible() check in probe
>> would downgrade those SoCs to the RK3568 ops as well.  List
>> "rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
>> v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
>> a 32-bit DMA mask): of_match_device() picks the highest-specificity
>> compatible, so each SoC gets the right ops.  Matching on the IOMMU
>> node's own compatible also covers RK3566 boards, which share the
>> rk356x device tree nodes.
>>
>> Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
>> Signed-off-by: Midgy BALON <midgy971@gmail.com>
>> ---
>>  drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
>>  1 file changed, 27 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
>> index 1fa3110b1..53f74fbec 100644
>> --- a/drivers/iommu/rockchip-iommu.c
>> +++ b/drivers/iommu/rockchip-iommu.c
>> @@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>>  	.gfp_flags = 0,
>>  };
>>  
>> +/*
>> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
>> + * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
>> + * mask is kept at 32 bits for the same reason.  The PTEs themselves can
>> + * still carry a 40-bit PA (see rk_mk_pte_v2).
>> + */
>> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
>> +	.pt_address = &rk_dte_pt_address_v2,
>> +	.mk_dtentries = &rk_mk_dte_v2,
>> +	.mk_ptentries = &rk_mk_pte_v2,
>> +	.dma_bit_mask = DMA_BIT_MASK(32),
>> +	.gfp_flags = GFP_DMA32,
>> +};
>> +
>>  static const struct of_device_id rk_iommu_dt_ids[] = {
>>  	{	.compatible = "rockchip,iommu",
>>  		.data = &iommu_data_ops_v1,
>>  	},
>> -	{	.compatible = "rockchip,rk3568-iommu",
>> +	/*
>> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
>> +	 * compatible.  of_match_device() picks the highest-specificity
>> +	 * match, so listing the SoC-specific compatibles explicitly keeps
>> +	 * them on the plain v2 ops.
>> +	 */
>> +	{	.compatible = "rockchip,rk3576-iommu",
>>  		.data = &iommu_data_ops_v2,
>>  	},
>> +	{	.compatible = "rockchip,rk3588-iommu",
>> +		.data = &iommu_data_ops_v2,
>> +	},
>> +	{	.compatible = "rockchip,rk3568-iommu",
>> +		.data = &iommu_data_ops_v2_rk3568,
>> +	},
>>  	{ /* sentinel */ }
>>  };
>>  
