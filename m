Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530008;
	b=09U8eKVtEGisOufIQDz/SRRMsDwTPVAdiB5R+2lOGxqE5RJ5mM7t+GvQlVIghvsplYMN
	 kvSy6LD+MtlF5wFFsZ/Ot3PQzW7Vb2R9YzbWAgVJpcL8CkFMaTP4+72mBMa8G/NW/51P8
	 EZTdJ4P9brnO8aIOWvxlstms+7ZPgUADAYVHDXedwLilPnlkxCNA21s9wWPxKjHhea2J/
	 3YcXLYSUVgSlMBSufjNHSTIG7zcT7hHZ3Pu2ePeeavA6DNdr9zjk2eKz5EWvdAr3BqyEC
	 JBHe35zhTtEosmAQuoqzxJOe0BCrQjiW7sLH5YXsMGmUYxr4wYvJSJrmjxLYXA/w3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530008;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=10CJRQvRDuDhrQlVL90FLG2cDWDaKc/zuPcFDLhOmNE=;
	b=F6g2pLDZ5/1n8/GFpO8ipfMlAPy5VQCuPcfIzyNQt7apt85ZMywXamqd5wYcVYp2g8Lo
	 /bdTBCfv22Xb3UCH5Pj0DTedY6XTDSadrlme9mGMb2e5g00pBgkPs3xxlO9SOtaqMbpTq
	 Vi4mrXZte0wpNbGyiY71QTJl+jXimrgxDOClUp1EtgKiTGbVh4Mv3cnDIdJZT77Xye9+M
	 keGAf53gDFWG0S1T07f0wtHcVca4d7xYGX+deAq9W6gkJwG+QENv6I6FrrVvwUxkhHvYk
	 8bwUFJUsd6FqaVskerbtBuNJ1iOlDaFMrKEIo6qK5UEnUKLBOED9rkuOqRNwFCzeN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQNT0qEk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4C0606A33B;
	Thu, 17 Dec 2026 17:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQNT0qEk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53361F000D9;
	Thu, 17 Dec 2026 17:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530008;
	bh=10CJRQvRDuDhrQlVL90FLG2cDWDaKc/zuPcFDLhOmNE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PQNT0qEks7Z+bYbzQHdBs6J4qErSYy841Yj6J0CEBkrtn7ZJN2ns0k2Bqd9vA+0zY
	 gMw/Eu/sP/MGk+uJvq/Iw/hBCN0OKmu5DmUdJ859IcD/46P4ASBk0YiCoJDvyWZPkT
	 TsuK9JoBE4sZvcz+gca9UB/8QReqJZDfRoK5AJJndJe+yLKfnY05LWVOIQd5U/Xdl9
	 +K4f19HiZsKx6wq6lkCBjTuVpDbG0TcjPgbbEdlv5RQEs0kjndIu4QXzGDREGGIUM+
	 JQ9VjKLWAkF/kTkPZZn04O9lGJ0SqA7fo6LUB0JO33FmyKMXwNop3vobTkhSWkvQsd
	 8bdPxw7HMOy/A==
Subject: Re: [PATCH net-next v5 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
From: netdev-bot+sashiko@kernel.org
To: mohd.anwar@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, richardcochran@gmail.com, andersson@kernel.org,
 konradybcio@kernel.org, alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
 joabreu@synopsys.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 17 Dec 2026 17:53:26 +0000
Message-ID: <179753000635.3147.3852298589653309021@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: stmmac: qcom-ethqos: stmmaceth clocked without VDD_CX OPP
  vote

--

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -726,18 +731,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
>  	return ret;
>  }
>  
> +static int qcom_ethqos_set_opp(struct qcom_ethqos *ethqos,
> +			       unsigned long requested_freq)
> +{
> +	struct device *dev = &ethqos->pdev->dev;
> +	unsigned long freq = requested_freq;
> +	struct dev_pm_opp *opp;
> +	int ret;
> +
> +	opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
> +	if (IS_ERR(opp)) {
> +		ret = PTR_ERR(opp);
> +		dev_err(dev, "Failed to find AXI NOC OPP: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = dev_pm_opp_set_opp(dev, opp);
> +	dev_pm_opp_put(opp);
> +
> +	return ret;
> +}
> +
>  static int ethqos_clks_config(void *priv, bool enabled)
>  {
>  	struct qcom_ethqos *ethqos = priv;
>  	int ret = 0;
>  
>  	if (enabled) {
> +		if (ethqos->num_noc_clks) {
> +			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);
> +			if (ret) {
> +				dev_err(&ethqos->pdev->dev,
> +					"NOC OPP set failed: %d\n", ret);
> +				return ret;
> +			}
> +		}
> +
>  		ret = clk_prepare_enable(ethqos->link_clk);
>  		if (ret) {
>  			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
> +			if (ethqos->num_noc_clks)
> +				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
>  			return ret;
>  		}
>  
> +		if (ethqos->num_noc_clks) {
> +			ret = clk_bulk_prepare_enable(ethqos->num_noc_clks,
> +						      ethqos->noc_clks);
> +			if (ret) {
> +				dev_err(&ethqos->pdev->dev,
> +					"NOC clocks enable failed: %d\n", ret);
> +				clk_disable_unprepare(ethqos->link_clk);
> +				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
> +				return ret;
> +			}
> +		}
> +
>  		/* Enable functional clock to prevent DMA reset to timeout due
>  		 * to lacking PHY clock after the hardware block has been power
>  		 * cycled. The actual configuration will be adjusted once

[Severity: Medium]
The VDD_CX vote here only covers the clocks that ethqos_clks_config()
toggles itself. The Shikra follow-up puts "stmmaceth" in
noc_clk_names. The stmmac core already owns that clock as
plat_dat->stmmac_clk and enables and disables it on its own schedule.
So gcc_emac0_axi_clk can run at the OPP rate with no voltage vote in
place.

The orderings I can see:

- Runtime and noirq resume: stmmac_bus_clks_config(priv, true)
  enables plat_dat->stmmac_clk before it calls
  plat_dat->clks_config(). On the previous suspend,
  ethqos_clks_config(false) dropped the vote with
  dev_pm_opp_set_rate(dev, 0) inside __genpd_runtime_suspend(). That
  means genpd saved rpm_pstate as 0 and restores 0 on resume.
  gcc_emac0_axi_clk_src uses clk_rcg2_shared_ops, so enabling
  stmmac_clk unparks the RCG straight back to the cached high rate in
  parked_cfg. This happens before qcom_ethqos_set_opp() raises CX.

- Remove: devm teardown runs ethqos_clks_disable() before
  devm_stmmac_remove_config_dt(). The bulk disable only drops the
  stmmaceth enable count to 1, and then the OPP vote goes to 0 while
  the clock is still running.

- Error unwind in this function: if clk_prepare_enable(link_clk) or
  clk_bulk_prepare_enable() fails, dev_pm_opp_set_rate(dev, 0) runs
  while the caller still has plat_dat->stmmac_clk enabled.

- Probe: devm_stmmac_probe_config_dt() enables plat->stmmac_clk
  before ethqos_hlos_setup() has even created the OPP table.

Whether this actually hangs the bus depends on some other consumer
holding CX at SVS or above. After rpmpd sync_state that is not
guaranteed.

How do you want to deal with the shared stmmaceth clock? One option is
to keep it out of the NOC list. Another is to make sure the
performance state is in place before the stmmac core touches
stmmac_clk, and is only dropped after the core lets go of it. I am not
sure which fits Shikra better, so I would like to hear your view.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com
