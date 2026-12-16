Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390508;
	b=GpOKc92z3RTSaaxAIZS1oAQfthjhUH5CFblVt1W7Xf2j6q5INRv312XZK5EVQtiY70v6
	 +l+NrnFswD3F5agtQIrGBgqY1DoemYjvBt6tuyWR9X047JJMsQdYIKDb48/CxSK0OSm89
	 PO3e8M9qV8b89Vg5Xb4v6wtx7at7ArMMtzaBHKIqxzdgB1WTGDO0K3Wu741J/x+moJhlk
	 /Z62sHdsECvSvtHnR8UGfT2URkDJooUyMFBY4M9gaIfj5OKyg5iOyHdi9pVyaxY82iny7
	 PSVjj3tGqVExpU1GCEQpCiA3rgoLFWRCBaEOHiKxyd2rppbsuuePMD+9JPNhZdXn5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390508;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EVHP+wfZD+D/XRgTVbvWMRkaEiiTMUmcpPAA0Vy/ats=;
	b=nbt1RFSUT/pysp1SojDhV0/7kHZPNMWiTTTpLalY7qSIDOz8+wvTJ5k9gtT7qrUiRJ+1
	 fWqx3AI0FBhWlrPYYozHa5O5+C66epxzwgI83inJQLhda9CPaVsaiqROByRHFaHNATMvs
	 T6XI/n/K4gYq9Ciq9hvX4kwYTwdtO5mj4tF+3+0iCjYo47p0Y5V3DfYiUybKCmLtJY4it
	 Tf+A5JUpt4GNgEH9RjXFwScs15oTTNaoQtJ+Mb7pjkwBvhRGbEGEZvjcBUy/zxSRrn1Fa
	 wqidAfvZmRYiCz/J/gWj/mECN1cF3BR3bPXuPVG1xeV2YJ7pG4rO+p+e8PBBtGbpbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Iy6fCH34;
	arc=none smtp.remote-ip=160.236.53.61
Received: from mail-m1602365361.xmail.ntesmail.com (mail-m1602365361.xmail.ntesmail.com [160.236.53.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7120F606A31D;
	Wed, 16 Dec 2026 03:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7120F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Iy6fCH34
Received: from [172.16.12.90] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711621132;
	Wed, 16 Dec 2026 11:08:14 +0800 (GMT+08:00)
Message-ID: <de168a09-72db-42e6-aa00-e731ea001815@rock-chips.com>
Date: Wed, 16 Dec 2026 11:08:12 +0800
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
Subject: Re: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net, heiko@sntech.de,
 ogabbay@kernel.org, joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-4-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-4-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cd26b8a03a7kunm4ac26b838d3dae
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGUgdHVZJHUhDS0tKTx
	hNQ0NWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Iy6fCH347o6kPYre1Q9/7HGP8nncst2b72JZK2lNYCRKBjmlUuuxyqsxFWvpZLTGErDjFL2AiBqQ/mp0hilpZ5u7aYgGPzecxRcfWlvUZzmOpfaig4FxduNiqcmTbjnzZV+X6hnU3H2WKwqE03HKtxF9eezGFVgIuDY9LQFd7oI=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=EVHP+wfZD+D/XRgTVbvWMRkaEiiTMUmcpPAA0Vy/ats=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
> The RK3568 has a single core of the same NVDLA-derived NPU IP as the
> RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
> compatible.
> 
> Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
> TF-A via SCMI; start it from an noc_init callback with a real rate change
> (an intermediate rate defeats the clock framework's unchanged-rate
> shortcut).  Powering on and de-idling the NPU NoC are left to the power
> domain (genpd), which performs them when the IOMMU supplier is resumed,
> so the driver does not poke the PMU directly.
> 
> If noc_init fails, unwind through rocket_core_fini() so the core is torn
> down completely rather than leaking the runtime-PM and IOMMU state.
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/accel/rocket/rocket_core.c |  9 +++++++++
>  drivers/accel/rocket/rocket_core.h |  3 +++
>  drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
>  3 files changed, 42 insertions(+)
> 
> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
> index bacd4456d..336354524 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c
> @@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
>  		return err;
>  	}
>  
> +	if (core->soc_data->noc_init) {
> +		err = core->soc_data->noc_init(core);
> +		if (err) {
> +			pm_runtime_put_sync(dev);
> +			rocket_core_fini(core);
> +			return err;
> +		}
> +	}
> +
>  	version = rocket_pc_readl(core, VERSION);
>  	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
>  
> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
> index de71749db..db5f9a8a0 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -18,10 +18,13 @@ struct rocket_core;
>   * struct rocket_soc_data - per-SoC configuration data
>   * @num_cores: Number of NPU cores in this SoC.
>   * @dma_bits: Physical address width reachable by the NPU's AXI master.
> + * @noc_init: Optional callback to bring up the NPU before it is reachable.
> + *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
>   */
>  struct rocket_soc_data {
>  	unsigned int num_cores;
>  	unsigned int dma_bits;
> +	int (*noc_init)(struct rocket_core *core);
>  };
>  
>  #define rocket_pc_readl(core, reg) \
> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
> index 62ca2b209..cb1e16bc9 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -10,6 +10,7 @@
>  #include <linux/err.h>
>  #include <linux/iommu.h>
>  #include <linux/of.h>
> +#include <linux/of_clk.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  
> @@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
>  	}
>  }
>  
> +/*
> + * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
> + * with a real rate change (an intermediate rate defeats the clock
> + * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
> + * NoC are handled by the power domain (genpd) before the NPU is accessed.
> + */
> +static int rk3568_noc_init(struct rocket_core *core)
> +{
> +	struct clk *npu_clk;
> +
> +	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
> +	if (IS_ERR(npu_clk))
> +		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
> +				     "failed to get the NPU SCMI clock\n");
> +
> +	clk_set_rate(npu_clk, 600000000UL);
> +	clk_set_rate(npu_clk, 1000000000UL);
> +	clk_put(npu_clk);
> +

I don't see what this has to do with the noc. It seems to be just
adjusting the frequency. 

Doesn't the NPU work properly when you don't change this frequency?

> +	return 0;
> +}
> +
> +static const struct rocket_soc_data rk3568_soc_data = {
> +	.num_cores = 1,
> +	.dma_bits = 32,
> +	.noc_init = rk3568_noc_init,
> +};
> +
>  static const struct rocket_soc_data rk3588_soc_data = {
>  	.num_cores = 3,
>  	.dma_bits = 40,
>  };
>  
>  static const struct of_device_id dt_match[] = {
> +	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
>  	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
>  	{}
>  };

-- 
Best, 
Chaoyi
