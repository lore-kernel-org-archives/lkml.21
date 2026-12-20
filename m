Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728123;
	b=UAi4TsZUnoA3M4Im7biDEua2W34/AYXUEClvbVGejYclPflHxvJm3UlTWU1av+pws4ng
	 OXEO4c0ropGjxEpDBskHD0irklSRAb2g2Kkx5Z/ncB0uAiTaFBjnUYfkSwjFkvXpNKaDF
	 ZpccE1gAqGCRkbfm00emreRrSQOj4UWl/QrZlQgPWZKzLd1XW6WyDI3jyBoIrdaYh9UYo
	 fBJ/uGE6z4rF6KOFwG1JddXIOA/uqUnIOc4vNOE/PXucwmqanxH0XEemS07GNY9eB88vl
	 bUFtOafTOO/5iSRxyKeLsFyi4T1A6Xyo7tiS46NMjY8W44kU9x9DRi14NFAdaHD6esw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728123;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PTMAs4EXX2scuOJzbpa6bEoyLl2eCiGYd1L7h5sY40c=;
	b=o2NfJPAzNFXYiuHTrFbjBWwKX1NNKHGtuTMql8+t9a2ERuYnNF2i/3FqXSj6ijYJR91U
	 Vw/G5ffHyM2QtouGxA6zvD29E5JRxgfnvD674D2es3uwYs92sLFoI503D0W95tZoQ+eAC
	 fhFROtQ8dSzaLZOfGnnIUtdtSgAtqgyecEfWudHr6jr778HSu4lIekinUT/CpJ9b44zoP
	 az7r9jnBdqV/e1LWHPh02+EUOgZwi1RAD68bz6Tpf+LJU5286aBEDwdodqA+8gkdrXxvS
	 r5Yenhq1wGTBLIHIGPSHZJ9qHj6NIeu9ete3N/0lMly3DtrvIKGr6jRQ2+iqJJ1Anrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeUksQSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0688606A33A;
	Sun, 20 Dec 2026 00:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeUksQSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324FC1F000E4;
	Sun, 20 Dec 2026 00:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728122;
	bh=PTMAs4EXX2scuOJzbpa6bEoyLl2eCiGYd1L7h5sY40c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IeUksQStVTo/FzugspHtowu8r/lkj9vOIb8XnhK3aCpf3Nf/G2JMhet5NC2WHJSTO
	 z03KwjDYlxrFsshPpDQt8565lX65D66pqr9+pVn9b98sJMkQJc3JyYb0QUoi3L6ApX
	 rIoSUcqz/i84YsMcrnuuSrJmRhx9CMFrNKkU2THA4MQ80/WzuIHwINoKuALw8c4VcA
	 8cw4AtDjLeHVC7KiwvYQ0zorJHt4OBWmROgKW/yVZbtJ93RZ+l3aG/rRpq9PjRSzgZ
	 v5jZgGlZBWsycrTa2lw5pzMqAO73Vo/sMi2Ql0OaGlo8gFN3Fw2w0p2nFrt780nciI
	 OB82LfRNJYZZA==
Subject: Re: [PATCH net-next v6 08/10] net: stmmac: qcom-ethqos: add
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
Date: Sun, 20 Dec 2026 00:55:20 +0000
Message-ID: <179772812077.3147.7136277062070432947@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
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
> @@ -725,18 +730,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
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
On Shikra, which is added later in this series, noc_clk_names
includes stmmaceth. That is the same clock the stmmac core takes as
plat_dat->stmmac_clk and enables and disables on its own, outside
ethqos_clks_config(). Because of that, the voltage-before-frequency
ordering this patch tries to set up does not hold.

Runtime resume: stmmac_bus_clks_config() enables
plat_dat->stmmac_clk before it calls ->clks_config(). Enabling
gcc_emac0_axi_clk goes through clk_rcg2_shared_enable(), which
unparks gcc_emac0_axi_clk_src straight back to the cached high OPP
rate. That happens before qcom_ethqos_set_opp() has voted VDD_CX.

genpd does not cover this either. ethqos_clks_config(false) has
already dropped the vote with dev_pm_opp_set_rate(dev, 0) inside the
runtime suspend callback. genpd_runtime_suspend() therefore records
rpm_pstate as 0 and restores 0 on resume. The noirq resume path via
pm_runtime_force_resume() behaves the same way.

The other places stmmaceth is toggled have the same problem:

 - devm_stmmac_probe_config_dt() enables stmmac_clk before
   ethqos_hlos_setup() has created the OPP table. On a rebind this
   unparks the RCG to the old rate with no CX vote.

 - On remove, devres runs ethqos_clks_disable() before
   devm_stmmac_remove_config_dt(). The vote drops to 0 while
   stmmac_clk is still enabled at the OPP rate.

 - In ethqos_clks_config(true), the error paths after
   qcom_ethqos_set_opp() call dev_pm_opp_set_rate(dev, 0) while the
   core still holds stmmac_clk enabled.

Whether this bites in practice depends on no other consumer keeping
VDD_CX at SVS or above after rpmpd_sync_state(). We should not rely
on that.

How do you want to handle the shared stmmaceth clock? Two options I
can see:

 - Hold the OPP vote for the lifetime of the binding and only drop
   it once the core has released stmmac_clk.

 - Make sure the core does not toggle stmmaceth independently of the
   OPP-managed set.

Which one fits depends on what the hardware actually requires, so
I'd like to hear from you on that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com
