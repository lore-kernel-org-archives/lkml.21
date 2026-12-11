Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987029;
	b=k4T5fAsgqLGH5AROvCiXK85io+XZF1UOqmjLUBzcXmJzCnldxvfaMVLSZTupTNCr4Wke
	 MjR16P81MQTvY1PwrTI6o1IC5zql6L9oidBY9+wlYkzuWpEH6+6QGJ+xYsti9C5Bo/SnF
	 4XVgql0sF8c+/DHpXoHVig1cRtwcKOIGEoCOUfPvIEpeFKCWX0hDDMro9ETxjxj8gr/XU
	 xNdm/BGH94jZxgNcNSFMel5+yf5qE/2f6OawwjKv720/+YG4pZfBYP6un/KJpaX3w1cnV
	 ruMjpsvXJH7iAcuPgGCKQjrkrFrHfC8Ulid6R2zG5vLQS9TkjbmfS3FCHFZWB6+1RxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987029;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3X0c9QPFhVxyUIDQYgP/p9HAXzxeZgp6qWnVfpQvvmM=;
	b=vSievC0WOjnGUScTwc7w6E05n0oFrRbzN1ZXmcHXM2xLqSEImMaojAXYNJbchulM4ZlL
	 FZ5eh+SoDuvzihT9quIOjO6pP0FNfQwvpXisbR1YKnZiPBNOyRoL5W5Xz7eYr4qArRquj
	 Qy6CCMYOHtC1jKeg2GrhbZ2OOCAFkmIq1B9g0QPu0hy4dTIKwjRaIEbCJHJlwwgnK5V0H
	 Z7noC21LNHWMwncwN1tOk9lVRnOLE8dHnHb03gtSKO95Txooq29JlJvcrtNnRSS1aTzmu
	 B4ppZ4uDt4v8fDJA82CYmAcJOwn0YX/2iVCz+vLsB2HWx+Yp6lkORxT5Pzaj6i0bOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CQLlX8lt;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C3E606A31A;
	Fri, 11 Dec 2026 11:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CQLlX8lt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2FD4D4E41968;
	Fri, 11 Dec 2026 11:03:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 00C4160223;
	Fri, 11 Dec 2026 11:03:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1648111ED1046;
	Fri, 11 Dec 2026 12:03:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796987021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=3X0c9QPFhVxyUIDQYgP/p9HAXzxeZgp6qWnVfpQvvmM=;
	b=CQLlX8ltedC01k275oNllSb8TMofudnBEWLC8BAk3uUSFGqamCs22dw8FQVKpecdsimK6z
	4i5SShMGbNtlsdvAgjZjdbRA+Vr0+Gt8gmhkcDv9mtRp+yc/uCrrh1Zl3fpZvqtkRAnFMg
	Cgg87VRKUCPvVZW4yCQ4u9R0twIOIhm+q/dskRZcEUN/LiIRRUSgr74gw+j9Ssa01qbhRY
	2XFNxsEckwB/L1zanKUA0cFuCUah/SsBCKfDoMOe2vQWywFYL7IwUKa3Zb6wBOnfrNmV73
	+/u9onj03t23RBXOkaY3jNwYAL/YSF38cPoJajks1DmZOV/Nu5um2auzRq1WWA==
Message-ID: <03a1d1e8-374b-4ba1-97e8-29c01f9024c7@bootlin.com>
Date: Fri, 11 Dec 2026 12:03:36 +0100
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
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
To: shyckless@gmail.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
 p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org,
 davem@davemloft.net, alexandre.torgue@foss.st.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 james.hilliard1@gmail.com, netdev@vger.kernel.org
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/10/26 15:14, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> tegra_mgbe_resume() enables the MGBE clocks first and then deasserts
> the MAC reset. If reset_control_deassert() fails, the function returns
> without disabling the clocks again:
> 
> 	err = reset_control_deassert(mgbe->rst_mac);
> 	if (err < 0)
> 		return err;
> 
> The later error paths in the same function (the TX lane timeout and a
> failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
> the clocks stay enabled only on this one path.
> 
> Disable the clocks on this error path too.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: d8ca113724e7 ("net: stmmac: tegra: Add MGBE support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> The same reset-deassert cleanup is part of a larger change in James
> Hilliard's stmmac series, which is deferred in net-next:
> https://lore.kernel.org/all/20260927-submit-stmmac-reset-fixes-v1-v5-13-feec6c14dd06@gmail.com/
> 
> This patch sends just this cleanup separately for net.
> 
> Compile tested on arm64 (W=1). I don't have the hardware.

Thanks for the patch

This isn't a bug that's been seen, reproduced or reported, this needs
to go to net-next then.

Thanks,

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> index f786b6ce4480..102faa960d0c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct device *dev)
>  		return err;
>  
>  	err = reset_control_deassert(mgbe->rst_mac);
> -	if (err < 0)
> +	if (err < 0) {
> +		clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>  		return err;
> +	}
>  
>  	/* Enable common interrupt at wrapper level */
>  	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);

