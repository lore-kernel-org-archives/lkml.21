Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304665;
	b=jt3qQXZrUEViMxNRBjoYiAbq86W1Qt/8S69bNvXhT7QWcMZMCN+8P6QN8iGqVvLr8pl8
	 zJ8+IPsTC1zPRUWyE4cprY4gr1xKEHl+ctWyNjxr6mmQJvKo2Zpat2EAmLSM2Z2wER00C
	 IY0L+kBdIyXg5ua+AWulkCyrH/aPpEasJ9Yh97aXiQBmG1r+Cr3KmEj1J4GUOc56xATv0
	 VDRKVSchAU7YcxWTuc7q+jx1SK6WwfPhpmqVemFCmwvHetovU1SqTp1MG9AZLvnofINwJ
	 oOXOwrG2HBMCwXHDeaIWY2bII5StLA8gqPZUQopGh3VCL1qL+6QIDm9fc71+DTfoVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304665;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GNcLax67tTX76jl0ozSFHO/lcT5UZaj9iQd0n7Atxv4=;
	b=kNK8k2U1mLE+jDzQxFMT9jVMKxWS/VqSDJHmVVBiZzmdMgsbe3u/gXlXJsC039mR4Zek
	 8O/johs4/OMFVGxnF9+ijRhE3YXkg2BklSt/GIvX4Nm8/s9XalIrh/Ovtpz6m11ooTwZo
	 oTpkX3RulSyutY7tn7wqbf72m8v9WYs+8HkF9IQr4MxAD2bwMw4xO2AFTlw6/ER3k/PYf
	 mRCwztE+Q/SGa+jUrW+A/t8SETKl0ir3BlwTnIPPUkyqMhGHJU2+ANFC4T7ttkEhMf6Aw
	 dxVF2v6cvMCeoursoQlEUelKlc8giktj61AYewihTkrnlbUeWBbA1+U0OHegZTxewRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/nrTN/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEE0606A31D;
	Tue, 15 Dec 2026 03:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/nrTN/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C43661F01564;
	Tue, 15 Dec 2026 03:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304665;
	bh=GNcLax67tTX76jl0ozSFHO/lcT5UZaj9iQd0n7Atxv4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A/nrTN/gEKfolCW/NnMvzif/PXB//SDN/ptuH83dc+dOWHyZEK02AEqD0nmULN16t
	 BpI/aUpcUg+60k5Wpzy7eS+4pljWmAVg+2OoI20n77BX1GXjIJwr70rkE59GG5cZ2X
	 rx7bknWz02+y3wI48Xiy/f6Zx+1oZ8nAndb+k6rPdUT8O8C/9rgnAeF+S2lPLD08RR
	 tOIlo7ae78dmvlLQ/n9hmf8JRFQ313/68F8ZRxVk05GfJiGgtK4R0/Vwel7ydY5xYq
	 BtIySKFoem4S2blIHZXaanSSRsDhEhR//C0umHGagPLM5pBr4yCH9PcpfIQ1JZFSRr
	 aIyCsUxEaOazg==
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
From: netdev-bot+sashiko@kernel.org
To: Tristram.Ha@microchip.com
Cc: theo.lebrun@bootlin.com, conor.dooley@microchip.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 03:17:44 +0000
Message-ID: <179730466432.3136.17687671273707612824@kernel.org>
In-Reply-To: <20261211025047.12777-1-Tristram.Ha@microchip.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In macb_mii_probe()
  (drivers/net/ethernet/cadence/macb_main.c:1128-1129), MAC_SYM_PAUSE is…
- [Medium] The patch goes against the documented phylink guidance for
  MAC_SYM_PAUSE.
- [Low] The new comment in macb_mii_probe() and the commit message
  misstate the hardware and the pause semantics.

--

net: macb: Fix MAC phylink capabilities so that it can activate rx flow control

This commit adds MAC_SYM_PAUSE to the phylink mac_capabilities that
macb_mii_probe() sets, next to the existing MAC_ASYM_PAUSE. The goal is to
let phylink resolve rx_pause to true, so that macb_mac_link_up() sets the
PAE bit and the MAC honours received PAUSE frames.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index 5ad0e32e2b400..4677e436c9097 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -1122,7 +1122,10 @@ static int macb_mii_probe(struct net_device *netdev)
>  		bp->phylink_config.default_an_inband = true;
>  	}
>  
> -	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE |
> +	/* MAC cannot send PAUSE frames so the correct advertisement is
> +	 * MAC_SYM_PAUSE | MAC_ASYM_PAUSE.
> +	 */

[Severity: Low]
Is "MAC cannot send PAUSE frames" accurate for this controller? The
register map in macb.h has PAUSE transmit controls and a transmit counter:

#define GEM_TXPAUSECNT		0x0114 /* Pause Frames Transmitted Counter */
#define MACB_NCR_TPF_OFFSET	11 /* Transmit pause frame */
#define MACB_TZQ_OFFSET		12 /* Transmit zero quantum pause frame */

GEM_TXPAUSECNT is also exported as the tx_pause_frames ethtool stat.

The commit message itself says "It can send PAUSE but it won't". Would it
be more accurate to say that the driver never generates PAUSE frames and
ignores tx_pause?

The commit message also says:

  Having both symmetric pause and asymmetric pause means the MAC only
  receives PAUSE.

When the local side advertises PAUSE|ASM_DIR, linkmode_resolve_pause()
turns on both tx and rx whenever the partner also advertises PAUSE:

	linkmode_and(m, local_adv, partner_adv);
	if (linkmode_test_bit(ETHTOOL_LINK_MODE_Pause_BIT, m)) {
		*tx_pause = true;
		*rx_pause = true;

You only get rx-only when the partner advertises ASM_DIR without PAUSE.

About the Fixes tag:

  Fixes: cc0a75eb0375 ("net: macb: convert to phylink_generic_validate()")

The macb_validate() that this commit removed already allowed only
Asym_Pause:

	phylink_set(mask, Asym_Pause);

So cc0a75eb0375 seems to have kept the existing behavior rather than
introduced it. Is this the right commit for backporters to use?

> +	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
>  		MAC_10 | MAC_100;

[Severity: Medium]
Does this also change the advertisement for the AT91RM9200 EMAC, which
can't act on rx_pause? emac_config reaches this code through
macb_probe()->macb_mii_init()->macb_mii_probe() with:

	.caps = MACB_CAPS_NEEDS_RSTONUBR | MACB_CAPS_MACB_IS_EMAC |
		MACB_CAPS_USRIO_HAS_MII,

But macb_mac_link_up() only applies rx_pause on non-EMAC parts:

	if (!(bp->caps & MACB_CAPS_MACB_IS_EMAC)) {
		ctrl &= ~MACB_BIT(PAE);
		...
		if (rx_pause)
			ctrl |= MACB_BIT(PAE);

On the EMAC, NCFGR bit 13 selects RMII and is not pause enable:

#define MACB_PAE_OFFSET		13 /* Pause enable */
...
#define MACB_RM9200_RMII_OFFSET	13 /* AT91RM9200 only */

Before this patch the EMAC advertised only ASM_DIR, so a link partner
never resolved tx_pause towards it. Now it advertises PAUSE|ASM_DIR. A
partner that advertises PAUSE will start sending PAUSE frames, and phylink
will report flow control as active. The EMAC hardware is never set up to
honour those frames.

Should MAC_SYM_PAUSE be left out when MACB_CAPS_MACB_IS_EMAC is set?

[Severity: Medium]
Does setting MAC_SYM_PAUSE here go against the guidance in
include/linux/phylink.h?

	 * However, you should support combinations of tx_pause and rx_pause
	 * which might be the result of autonegotation. For example, don't set
	 * MAC_SYM_PAUSE unless your device can support tx_pause and rx_pause
	 * at the same time.

The table above that comment lists 0/0, 0/1 and 1/1 as possible results
for SYM=1, ASYM=1 with MLO_PAUSE_AN. macb_mac_link_up() takes a tx_pause
argument but never uses it. It only programs NCFGR.PAE from rx_pause.

Against a partner that advertises PAUSE, which is the common case, phylink
now resolves tx_pause=1/rx_pause=1 and reports rx/tx flow control. The
partner enables PAUSE reception, but this MAC never sends PAUSE frames
when its receive side is congested. Before this patch only 0/0 or 1/0
could be resolved, so this 1/1 state, with tx pause never actually
performed, is new.

The driver also has no get_pauseparam/set_pauseparam ethtool ops. Pause
therefore always follows phylink's default MLO_PAUSE_AN, and the user
can't turn off the new PAUSE advertisement.

How should the resolved 1/1 case be handled, given that the MAC won't
transmit PAUSE frames?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211025047.12777-1-Tristram.Ha%40microchip.com
