Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879649;
	b=SlJ6GZvZTJBhMsgjKTvi9FxprWc1S8S09rGMiWGeHBzDuaCEfsOpZiLqDoZE1Gam9H/9
	 OBVuvvXAcKFEGaQ41rzK3AQE6v+sgHizjX6ZVhmsos/WvOmNyWX61lgwXCNZtsSUCIall
	 Nj/TIVcZGiE6ELiauNkB4+O1U6RcNuhS8KWnHodkIU0zSk+Lz+NqKulNIfVrKVrrE5mP7
	 rqRPM5c2s0Va72A+PIlqguAWzhvs/Ee9nuX3AKTGA6MzFAI9iMtm0doZA4TPn1Ijt+JBv
	 fzabNGhue8zoZV+O+zyV0ZQcORbEShOc8DYp6ronphu9thId1A06GGVr9JF21G8qknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879649;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FCaFvsNJ0G9vssVQKSQNDlNK3tJ7i8z9ili+f98iuIE=;
	b=A4z3KpSfBmfp74+5FgOn21xQi9iVGDj20ipfj9574WRkyKQabhuESdhRvqLYqoksQGiJ
	 smBNubMnrhLCvWVogEHiHB13eEppU0vqngZJqFzPpsWiQoMB4yAajxHvPBk2RPPPJ9dQz
	 BiMcwqR4nNvfT04joWXYgBIfgyJJ3ZYIzjM70POTNnr0yQ2ixqvwQLDpee+50eUWvgWUd
	 in7ET8DxDC+6j+4twzFVeiORLN3hi8E6yT9XN/0K7lEJCsL41+SAtwTzM2Q3b8hNyx//K
	 7ISsH3kVfwaJDg1NEBZGSDfPyUJ1MTS/MiNqwJHEFTknQsP3i75dOzNgAFqrWhBzRdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Brqx/OaY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5516074FA9;
	Mon, 21 Dec 2026 19:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Brqx/OaY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266281F0181B;
	Mon, 21 Dec 2026 19:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879649;
	bh=FCaFvsNJ0G9vssVQKSQNDlNK3tJ7i8z9ili+f98iuIE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Brqx/OaYtl6+QQo2iAZvAJEn4EGXUb/3yBeZmvzfFBkAPY/A//J+Pe9dqKYzdNc0B
	 /9lGByP14LBxm/V1uWJa5WvWxcX7K3ZE/Oka2FZHwDLAuDuF6vGwYQ1qAx88Qd9x1C
	 +qchHbRxrN7VKcut+TNrMmyIgjzGpBXIuOhi3i0TWfxk/SEgfd9G5CzwSG70DQXc1E
	 KzI3sWcaniLa0BIC2agDDZalTeQquX/nY5MLNtRtKwFg2gk5Le3FVAD5ttnuJzmck5
	 PY90Avbv7SQcRQKJCdpUC4aIwlnkDwnIFBhVWSm7KHIDDhXjt1qzFHD+VlAxRZU2HG
	 0LtBMbqW3KCgw==
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 ratbert@faraday-tech.com, marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 georg.hackel@9elements.com
Date: Mon, 21 Dec 2026 19:00:47 +0000
Message-ID: <179787964766.3147.16663954144813611385@kernel.org>
In-Reply-To: <20261217-umac-v4-5-5b09ed224277@9elements.com>
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Resetting the NC-SI UMAC may silently break the SGMII PCS that
  the other UMAC instance depends on.
- [Medium] The lockless TX ring handoff between umac_start_xmit() and
  umac_tx_done() has no SMP memory barriers.

--

net: ethernet: add HPE GXP UMAC driver

This adds an Ethernet MAC driver for the two UMAC instances on the HPE GXP
BMC SoC. One instance connects to an external PHY through an internal
SGMII PCS, and the other is used for NC-SI. The driver uses phylink and
NAPI with a page_pool based RX ring, and supports multicast hash
filtering and promiscuous mode.

> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/hpe/gxp_umac.c
> new file mode 100644
> index 0000000000000..40cb5de17981c
> --- /dev/null
> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
> @@ -0,0 +1,1409 @@

[ ... ]

> +static int umac_drop_tx(struct umac_priv *umac)
> +{
> +	int ret;
> +
> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
> +
> +	/*
> +	 * With MAC stopped under load, and rings are re-initialised
> +	 * afterwards, the first frame after re-enabling may be lost.
> +	 * Thus reset on every path that drops the rings.
> +	 */
> +	mutex_lock(&umac->reset_lock);
> +	ret = reset_control_assert(umac->rst);
> +	if (!ret) {
> +		usleep_range(10000, 20000);
> +		ret = reset_control_deassert(umac->rst);
> +	}
> +	mutex_unlock(&umac->reset_lock);

[Severity: Medium]
Can this reset break the SGMII PCS that the other UMAC instance uses?

The hpe,gxp-umac binding says the reset line "also includes UMAC's MDIO
controller". It also says "The internal SGMII PCS used by the
PHY-connected UMAC sits on the NC-SI UMAC's MDIO bus, which shares that
UMAC's reset."

umac_drop_tx() runs from umac_stop(), from the umac_open() error paths
and from umac_tx_timeout_task(). So a normal "ip link set <ncsi-if>
down", or a TX timeout on the NC-SI interface, pulses the reset that
covers the bus hosting the peer's PCS.

Nothing tells the PHY-connected instance that the reset happened. That
instance writes its PCS (BMCR, advertisement, forced speed/duplex) only
from umac_pcs_enable(), umac_pcs_config() and umac_pcs_link_up().
umac_pcs_inband_caps() returns LINK_INBAND_DISABLE and pcs.poll isn't
set, so phylink runs those again only when the external PHY link changes.

umac_setup_phy() adds a device link, but it only covers bind/unbind
ordering:

	if (umac->pcs_phy->bus != umac->mii_bus &&
	    !device_link_add(&umac->pdev->dev,
			     umac->pcs_phy->bus->parent,
			     DL_FLAG_AUTOREMOVE_CONSUMER)) {

If the reset also clears the PCS registers, would the management port
keep reporting carrier at the old speed? Its PCS would stay at reset
defaults until the external PHY link flaps.

reset_lock does serialize MDIO cycles against the reset, so MDIO access
itself looks safe. The question is only about the PCS register state,
and I couldn't confirm that from the binding or the code.

The commit message describes the two instances as independent and
doesn't mention this coupling. Only the binding patch mentions the
shared reset.

The GXP_UMAC Kconfig help also doesn't say that the PHY-connected port
needs the NC-SI instance to probe first. Without it, umac_setup_phy()
keeps returning -EPROBE_DEFER when of_mdio_find_device() fails. Should
both of these be documented?

[ ... ]

> +	skb_tx_timestamp(skb);
> +	netdev_tx_sent_queue(txq, skb->len);
> +
> +	dma_wmb();
> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
> +
> +	WRITE_ONCE(umac->tx_cur, cur + 1);

[ ... ]

> +static void umac_tx_done(struct net_device *ndev, int budget)
> +{
> +	struct netdev_queue *txq = netdev_get_tx_queue(ndev, 0);
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	unsigned int cur = READ_ONCE(umac->tx_cur);
> +	struct umac_tx_desc_entry *ptxdesc;
> +	unsigned int done = umac->tx_done;
> +	unsigned int pkts = 0, bytes = 0;
> +	struct sk_buff *skb;
> +	unsigned int idx;
> +
> +	while (done != cur) {
> +		idx = done % UMAC_MAX_TX_DESC_ENTRIES;
> +		ptxdesc = &umac->tx_descs->entrylist[idx];
> +
> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
> +		    UMAC_RING_ENTRY_HW_OWN)
> +			break;
> +
> +		dma_rmb();
> +		skb = umac->tx_skb[idx];
> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
> +				 DMA_TO_DEVICE);
> +		pkts++;
> +		bytes += skb->len;
> +		napi_consume_skb(skb, budget);

[Severity: Medium]
Does anything order the tx_cur load against the descriptor status load?

In umac_start_xmit(), the dma_wmb() comes before both the HW_OWN status
store and the tx_cur store, so nothing orders those two stores against
each other.

Here, the READ_ONCE() of tx_cur and the READ_ONCE() of ptxdesc->status
are separated only by the loop condition. That is a control dependency,
and it doesn't order a later load.

On a weakly ordered SMP system, umac_tx_done() could run in NAPI on
another CPU, see the new tx_cur, and still read the old status of that
slot. HW_OWN would be clear from the previous lap or from the memset in
umac_init_ring_descriptors().

Would it then unmap and free the skb that was just queued, while the MAC
is about to DMA from it?

Would smp_store_release() in umac_start_xmit() paired with
smp_load_acquire() here, or smp_wmb()/smp_rmb(), close this?

The in-tree hpe-gxp.dtsi describes a single Cortex-A9, so this can only
happen on an SMP configuration of this IP.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-umac-v4-0-5b09ed224277%409elements.com
