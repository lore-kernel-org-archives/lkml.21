Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050147;
	b=I2WcDsYMmGfNo/MKyNbX4ADGVrjR5qHU1ohCo84mMhVpw4xJyfd7QfphT/0Y1gFQ7CG5
	 3MAhb8A1U6qKd3YThpOMhJzbYiJCfsuL0KGBsx2w/E6Cs60NRofsRGFunvDkCZkglqzs1
	 gtjHxIFOp/frYnim5e5mUlIp5L/YtP5hRsK66rro9VUclPp1EQz9MbZ8OGnbIe/0V4Z6H
	 JdA22o+5Gbhkm2RB2/586Rytzmy0zcrddq3yVSPUczUbzPucwpHUMVShn8xdh5MbKCf/0
	 fhssvZnrZ/9lwRrZaVWtd43N/zemlDoJkh6MefeVfwgLESLkNb1lZY1KunE8a+tKINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050147;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wXT7fqHIR2odrhXJJO5YiXygYvD0ETTCCdKRLeDxBvw=;
	b=p0uOP9NVai2/iKPzQjZgHmJqB/9IrMnnIF1GtEaqYWe5pdvuRKXTJ+NPJmjFmlUFW0RJ
	 0JU5tW1HghcaiIN9VHfOxxty58TVHCkeSE7hWU5eidcFGDeJcYoxiDxVLSIjI7Bx6RcEs
	 Brrac3ul1ErujSEE7GPqAsFrhMV5mhaJlwBXBkC4GuHAuF0WnVmM+X+t2+Ur6aQDAODPx
	 hlV+puqZAAkQxISIlSwigKqO4sTZvcNGyFFn0V+9rnrdLJSBKDrHfrzW+yrnao2XZkv0D
	 90uGcCfD2kAEKVu6TBAumuwyq8QCKysbOfM17EjWYItGaP1MSnUF0ZKlpm9Y6/OAk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km850mov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019AB606A686;
	Sat, 12 Dec 2026 04:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km850mov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75181F01577;
	Sat, 12 Dec 2026 04:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050146;
	bh=wXT7fqHIR2odrhXJJO5YiXygYvD0ETTCCdKRLeDxBvw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=km850movpf4ZR1qck6l9BdwNYlNR3Z/sDZCZ8bur+KtDs1SXe+uNDp+Nw+VXrcURh
	 gNUBBC1lh+DPuakN5TkFfj7OEyp0tsoUmjDtTWfRkTQn0YIZZ116jiH7tHofTO0Uv1
	 zVAya/RcLGjiBiPHSDAcV5l4rF1ki5c2DgiGA8sWFpYw3Od5AOg1hvctdVno+EKs1M
	 fla5onORmuoocQc5/se4HjWDayUYh6bZmLVUnMkrzRyuOM9xhLUDNZ3sLNd94SRwNf
	 uDuARrOS2wI+dxdc/H5y4VtcWsHPf1aZX6AAHkUIbhZT7NENlRgzwhx7HYl9U/LmMJ
	 izEmBgBRyhI8g==
Subject: Re: [PATCH RESEND net-next v7 6/7] net: ftgmac100: Add AST2700 upper
 DMA address support
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:45 +0000
Message-ID: <179705014547.3148.7774098424866845341@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-6-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-6-02c08cf464e5@aspeedtech.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On AST2700, the driver rebuilds the full RX buffer DMA address
  from rxdes2 bits 18:16 after the hardware has completed the descriptor.
- [Low] The header comment for the TX descriptor is out of date.

--

net: ftgmac100: Add AST2700 upper DMA address support

This commit programs the high RX and TX descriptor ring base registers on
AST2700. It also stores DMA address bits 34:32 in bits 18:16 of rxdes2
and txdes2, and rebuilds the full address from the descriptor before
unmapping. A 35-bit DMA mask is requested, and all of this is gated by a
new FTGMAC100_QUIRK_DMA_35BIT match-data quirk.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 5a578a62df673..263594de0e072 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -601,6 +612,9 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
>  
>  	/* Tear down DMA mapping, do necessary cache management */
>  	map = le32_to_cpu(rxdes->rxdes3);
> +	if (priv->quirks & FTGMAC100_QUIRK_DMA_35BIT)
> +		map |= (u64)FIELD_GET(FTGMAC100_RXDES2_RXBUF_BADR_HI,
> +				     le32_to_cpu(rxdes->rxdes2)) << 32;

[Severity: Medium]
Is it safe to rebuild the unmap address from rxdes2 after the hardware
has completed the descriptor?

This read comes after the FTGMAC100_RXDES0_RXPKT_RDY check and dma_rmb(),
so it sees whatever the RX engine wrote back. The header describes rxdes2
as a word the hardware writes:

	__le32	rxdes2; /* length/type on AST2500 */

Before this patch the unmap address came only from rxdes3.

Does the AST2700 RX engine leave bits 18:16 of rxdes2 alone when it
writes the descriptor back? If it rewrites them with status, then
dma_unmap_single() here and in ftgmac100_free_buffers() would get an
address that was never mapped. The real mapping would never be released,
and cache maintenance would run on the wrong range.

The drop path in ftgmac100_rx_packet() is reached by errored, runt or
fragmented frames, and it only rewrites rxdes0:

drop:
	/* Clean rxdes0 (which resets own bit) */
	rxdes->rxdes0 = cpu_to_le32(status & priv->rxdes0_edorr_mask);

A modified rxdes2 would then go back to the hardware. The next frame in
that slot could be DMA'd to an address with different bits 34:32.

AST2700 DRAM starts at 0x4_0000_0000 (memory@400000000 in
ast2700-evb.dts), so bit 34 is set for every buffer. If these bits were
being clobbered, RX would probably have broken right away. That suggests
the hardware keeps them, but nothing in the code or comments confirms
it.

If the bits are kept, could the rxdes2 comment in struct ftgmac100_rxdes
be updated to document the AST2700 upper address field?

Another option would be to keep a software copy of each slot's full
dma_addr_t. Would that remove the dependence on descriptor memory the
device can write? ftgmac100_free_tx_packet() reads txdes2 in the same
way.

[ ... ]

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.h b/drivers/net/ethernet/faraday/ftgmac100.h
> index 8c35c895b1465..0c244b1c0a351 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.h
> +++ b/drivers/net/ethernet/faraday/ftgmac100.h

[ ... ]

> @@ -226,6 +229,7 @@ struct ftgmac100_txdes {
>  #define FTGMAC100_TXDES1_TX2FIC		(1 << 30)
>  #define FTGMAC100_TXDES1_TXIC		(1 << 31)
>  
> +#define FTGMAC100_TXDES2_TXBUF_BADR_HI	GENMASK(18, 16)

[Severity: Low]
This isn't a bug, but struct ftgmac100_txdes earlier in this header still
says:

	__le32	txdes2; /* Reserved */
	__le32	txdes3; /* DMA buffer address */

With FTGMAC100_QUIRK_DMA_35BIT set, txdes2 bits 18:16 now hold buffer
address bits 34:32, and txdes3 holds only the lower 32 bits.
ftgmac100_hard_start_xmit() writes txdes2 for the head and for every
fragment. ftgmac100_free_tx_packet() reads it back to rebuild the
address for unmapping.

Could these comments be updated? They are still unchanged at the end of
the series, in "net: ftgmac100: Allow building on ARM64".

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
