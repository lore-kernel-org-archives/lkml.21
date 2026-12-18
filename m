Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586023;
	b=xecIIcK0KLflMwe5XnlQD7ASAnIlOja41vOVap/66mIZpNjCzRJyS5+x8yu9DWUDn8gk
	 k0E2a4ZQqXj9jUYueVIc5ihFNg4OmE0YDBMGnQ+6ESD7jvogBdGkYw/x0d+EBcRwAyTz7
	 oZDIrTgmGtIMY2Sr1BLo1+CSCt6Rh7eT0ZCJ/Byb1eLzTbS0s3/CTEMuvk1H85v2q7mIn
	 GB3jSbrBFkY5ziylNmKIcNnjo7sBUZUCIVWmjJR2F3ZMYW1p7IW1UaNlNrgZVkIR2a8BZ
	 N3yIXGhlMW5ZhhiqznBlWJv7SQMoJ+dlrdiZiS6GtJLMZab1OArALjdNnl2BPMS1aeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586023;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZSFI3RsS3aePQEGWM6QZdCptE8Zx/90iR/sQQO+o8Tc=;
	b=nontkd3LDYrLtCdindpFsm+fsm5s7S0qOOAxdawiKQbb5ANjpxjxlI4cf3+5FQ7uuqhT
	 NHBZKAcwnpgyqaA7XldDVaM30J/P2Lhku7umDhfhfr0Dn4zIBNImMQVLRVRynXQJf6EYq
	 jZEG9v/Dn0hMemQ5HFGqCdp0zDJPRbT88d0JuvBS9ALS+gAoWlrLnYiGfO/wPcxK5sPXf
	 tOibEFVAHeQwangJq4TqTT4h8LW5fiGcxVQIQNzA/3F9NKvdBfvKKCzfZPvOX3+z3Vwie
	 1uT/cOsIRdu3e9eKJ+0tn8GANHUrLV0B5ySsXowPL219HWk6Hf6pu/7qm8hcR0I0UNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=cRvpflEJ;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=LI0pH0cr;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4F9606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=cRvpflEJ;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=LI0pH0cr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1797586014; bh=ZSFI3RsS3aePQEGWM6QZdCptE8Zx/90iR/sQQO+o8Tc=;
 b=cRvpflEJ1fkb6RPYDjrEwRqwwojVjZmrd1XuoX7LF56dHlyIRlVrZq3AS64otODB+TRH4JSN8
 Blj4etQ0uhouTjMvHvkc3P9E1b10MktgClAEyjJHtrjNPfEWO1bGk8OmXzUB0t66Vrvx5pcg6e9
 zcn80nUzlvI5yFX3WFQa5b1w+pHWsm/efj5uDx/yuLeYxARCMa5JWHgeCpkfHFeWrySH21pV4tm
 f+0W18Ct5RDaKEVyjUvL6gAuzxBeB0VEPtZDh4GoG1PSSFoZvKEj9N9s8/WKDK8KhLRPtMhUBC8
 tz0JCWNrQRVI/fwU2DcmjW9HCtD4oWiLuwusK9O8qyJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1797586014; bh=ZSFI3RsS3aePQEGWM6QZdCptE8Zx/90iR/sQQO+o8Tc=;
 b=LI0pH0crwDOkIZqabnW7X+YsRiRZnxHxFpCg97Ei4ejVPIr8/xPxC+JVgsGukOXxciVnWNZRW
 np4MY7Lmtq1mqY+9VWPS0pY5PdAD8j28LSzD5tRkVpRD9bkYXYf5Nc8wxhDoECtm52RhdUrxKtN
 FrU46nyODqnzxMuTANk9VTc=
CFBL-Feedback-ID: 6b24fc59683c95212928beb6:ded536d64ad2593630f0bb370a1e3045
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b24fc59683c95212928beb6
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <8e786f4f-b64f-4d0a-b365-5411c681bfe4@kwiboo.se>
Date: Fri, 18 Dec 2026 10:26:45 +0100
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
Content-Language: en-US
From: Jonas Karlman <jonas@kwiboo.se>
In-Reply-To: <20261217001735.3242899-14-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Midgy,

On 12/17/2026 1:17 AM, Midgy BALON wrote:
> On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
> bus, so the page tables themselves must live below 4 GiB; with the
> generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
> with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
> The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
> allocation and the DMA mask need constraining.

Is this correct?, I recall [1] that rk356x incorporate two IOMMU
revisions. One that does not have this limitation (i.e. VOP) and a
different revision that have this limitation (i.e. NPU).

If I recall correctly there was no issues to use DTE/PT in >4 GiB for
VOP, are you seeing this issue with the VOP IOMMU or only NPU IOMMU?

The rockchip,rk3568-iommu compatible is for the revision that support
40-bit DTE/PT. What you likely want is to add a new compatible to
describe the iommu revision that has the limitation you describe here.

[1] http://lore.kernel.org/linux-rockchip/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Regards,
Jonas

> 
> Select the ops through the match table instead of overriding them in
> probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
> fallback compatible, so an of_device_is_compatible() check in probe
> would downgrade those SoCs to the RK3568 ops as well.  List
> "rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
> v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
> a 32-bit DMA mask): of_match_device() picks the highest-specificity
> compatible, so each SoC gets the right ops.  Matching on the IOMMU
> node's own compatible also covers RK3566 boards, which share the
> rk356x device tree nodes.
> 
> Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
> index 1fa3110b1..53f74fbec 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>  	.gfp_flags = 0,
>  };
>  
> +/*
> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
> + * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
> + * mask is kept at 32 bits for the same reason.  The PTEs themselves can
> + * still carry a 40-bit PA (see rk_mk_pte_v2).
> + */
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
> +	.pt_address = &rk_dte_pt_address_v2,
> +	.mk_dtentries = &rk_mk_dte_v2,
> +	.mk_ptentries = &rk_mk_pte_v2,
> +	.dma_bit_mask = DMA_BIT_MASK(32),
> +	.gfp_flags = GFP_DMA32,
> +};
> +
>  static const struct of_device_id rk_iommu_dt_ids[] = {
>  	{	.compatible = "rockchip,iommu",
>  		.data = &iommu_data_ops_v1,
>  	},
> -	{	.compatible = "rockchip,rk3568-iommu",
> +	/*
> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
> +	 * compatible.  of_match_device() picks the highest-specificity
> +	 * match, so listing the SoC-specific compatibles explicitly keeps
> +	 * them on the plain v2 ops.
> +	 */
> +	{	.compatible = "rockchip,rk3576-iommu",
>  		.data = &iommu_data_ops_v2,
>  	},
> +	{	.compatible = "rockchip,rk3588-iommu",
> +		.data = &iommu_data_ops_v2,
> +	},
> +	{	.compatible = "rockchip,rk3568-iommu",
> +		.data = &iommu_data_ops_v2_rk3568,
> +	},
>  	{ /* sentinel */ }
>  };
>  

