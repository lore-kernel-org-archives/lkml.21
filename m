Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521793;
	b=PXwVK9BhJcOB5zuVnWW80lWCMLmjjYWR8cym7GgBi8neC3sJLVIyNJXBGGGYfgcbYgzo
	 MRQYZSlUjXYyVl3+fWgcJEqk24k+YPhsPFuq5L+EifhVDoa1ZC7ABb3gtRCm/HyAPQPlR
	 gc6JuW1ekSnbrWPpDsDeHlRk4ZIn4qqdLR/FKc5RiqpKXvKEamT9aQidUTUz+Tf7wohwv
	 G7T2TTiUtC/f1Y9t8Oknlk875ALNX5WA5RATZ/o/OqCCh4jMMnYmz4aL9NJv6mWPKLxrQ
	 2/E6pFUmu2ft/yTMCXSjULxp0V4uExR2Aitkq16pn6ayzETjoueDpfADChANwQT9jjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521793;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hzM2ls6vLRPD2RKR1iXRWmpyhxVKzny5TfiYOQvPFdI=;
	b=jzUzh7PkpQHK14Ckj/GZ5HNyv0ZBznm0/v1X0GLlBrs5TR3zmxkBc48p8nVvduGIZpzR
	 jA2LynsFq/gcsKKTdKhNqnSaz251XJ8FeimNuzJ73187E1EcBUAOC4vYJXmxP/xW0o6xc
	 mnLC/iD9yYmJzee3RIK2Q1dBbJAuDvcmNbJ3aC0XbF5IkacTciB5IXU3h9TmE2BK7kc9p
	 KruaZNNmBTVDpjc9Xga3kAmWTepPd8xY6Z5t0dPOk3zuA/SHbV4mW6ff+A9SSPmGjYUth
	 fWu48BwSCU9b00PbVNck+gZIQhLCDFqAsyAglZZ+GyBCcgXuDtqC35AVVU1dt2aBEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlGkDw+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A2B606A31D;
	Thu, 17 Dec 2026 15:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlGkDw+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3EB11F000D9;
	Thu, 17 Dec 2026 15:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521793;
	bh=hzM2ls6vLRPD2RKR1iXRWmpyhxVKzny5TfiYOQvPFdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nlGkDw+9z520q21W/o2wiCUOnqTKJcbZ3PcSiZ4BiQ/uodZ8rV7nF4fxIbJcdMUvu
	 PHoG/w6SYQFk/WLb8M8XWcpyWIGJJRUIWMPFIK4GfQ9Hmr9eSVnMNXxrC/9lX9yqIp
	 TM4TctdkG2HHMVeQQAx68UpI/x6pFSR3ZpXg7cpAdMs4PXWa1I6DaxofLFUkBTXUIC
	 5rXq11rMxtE28y8KjOWFFoEtlEo11fuAGV01MvzGWMpUESuYlIKK/8qqX/0dZnqaQP
	 kb30caZ0aijUZWZOZNv1FdMIfDBtvfi88Q2dN/pAaEiKtLjM/JL8Jm+A6Rmd3P4ZZ1
	 dsgWePjO8wU9g==
Date: Thu, 17 Dec 2026 09:36:31 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-i3c@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	devicetree@vger.kernel.org,
	"Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
Subject: Re: [PATCH v4] dt-bindings: i3c: Document generic bus timing
 properties
Message-ID: <179752179095.334814.13470096058777937695.robh@kernel.org>
References: <20261211-i3c-bus-timing-binding-v4-1-28f730952557@aspeedtech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-i3c-bus-timing-binding-v4-1-28f730952557@aspeedtech.com>


On Fri, 11 Dec 2026 18:54:10 +0800, Billy Tsai wrote:
> The push-pull SCL period is normally derived from i3c-scl-hz, and the
> tCAS/tCBP periods around START and STOP conditions from the SCL low
> period of the applicable bus context. The open-drain SCL period, the
> push-pull SDA output hold time and the clock-stalling SCL low period
> come from controller defaults. Board-level trace length, pull-up
> strength and capacitive loading can require different values than
> these produce for a given board.
> 
> Document properties to override these, naming them after the MIPI I3C
> Basic Specification v1.1.1 timing parameters they adjust:
> 
>  - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
>    tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)
> 
>  - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
>    tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)
> 
>  - i3c-pp-sda-hold-ns
>    tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)
> 
>  - i3c-cas-period-ns, i3c-cbp-period-ns
>    tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
>    Parameters). These carry the protocol minima as constraints.
> 
>  - i3c-sr-p-scl-low-period-ns
>    The SCL low period held while a Controller stalls the clock in
>    the T-Bit phase before a STOP or repeated START, per Section
>    5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
>    specification describes this requirement qualitatively and does
>    not assign it a dedicated timing symbol, unlike the other
>    properties above.
> 
> The SCL high and low periods together define the SCL period and duty
> cycle, so each push-pull or open-drain pair is overridden as a whole:
> setting one property of a pair requires the other. Any property left
> out keeps its default.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
> These board-level I3C timing overrides were posted as part of the
> AST2700 I3C HCI series. The DesignWare I3C master driver needs the same
> properties [1], so the binding is posted on its own here and the
> AST2700 series will be resent on top of it.
> 
> [1] https://lore.kernel.org/r/c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com
> 
> Changes in v4:
> - Post separately from the AST2700 I3C HCI series
> - Use folded block scalars for the new property descriptions
> - State in the commit message where each default comes from and that
>   the SCL high and low period overrides are set in pairs
> - Collect Frank's Reviewed-by
> - Link to v3: https://lore.kernel.org/r/20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com
> ---
>  Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
>  1 file changed, 89 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

