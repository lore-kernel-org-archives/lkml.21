Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358977;
	b=O50sPBSDun91FxoVQ/IfYvWLVUXnC8pujF/HhmqDBcBJgpbk+OyTYjTXkp13JD0d6DSo
	 uO6DUG9521rOj64kHUahxLsp1N9CZH6TOOYEvF6nC1EejSIQjlsaFS66wLBAHSQW9hmQJ
	 3XHmuMpJ81w5NQg7O0nYp5pqmYHqEmWgWbtUVjn/B2P4NT37X+PN/z7Ql1/eFYYWboMM6
	 /Vaof10BwWqX2C1Gk2ISY/HGDyI3nu22TtcquwZ7Oqm/GEHofdrAit+KqNlvuJuRTLR16
	 BZ/O2e5EJ2d2Pv5OMPS32TCmIAF33WnWXBPdL4RiSqC3PIgrUUpMXfHTdAjW6de7yAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358977;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6+UF7WNACfLRW0gEHPOFMUlgZEBVwZBsenjoFRnuAY4=;
	b=L5rILZYowrPsOTe9mCBakDnDwgppQ3Q8Jw49r5daz8lwpB9tZ1uH0CuQ7h/3ys6mQ8i/
	 dSVhAa1JuelgGrLK6ZtYGbGBcitu3QO+93/Djpk2u/9K9U6dCNc7Cz4rKXfjzFgVo2h0k
	 Z0RaTMBEKxSrvpIcW6tiiMtW/9pBIDifftierz9X0gk7U6uaaEV97awVsKoDqOUG04xcf
	 tk1y0wtKTPwK6sxVP0++0KFf0rg0PWlEMQ5q0JqvZw1yVGCxDtjXivwvrjRLRQKO3A6S8
	 nk94GMF46E85NjPFH7+74sRC+E8BcDpxu+dRm1KG/J5qESjdgAWTzUmxhlQTK468PgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgKpJnmv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A031606A31A;
	Sun, 27 Dec 2026 08:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgKpJnmv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 654881F000D9;
	Sun, 27 Dec 2026 08:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798358977;
	bh=6+UF7WNACfLRW0gEHPOFMUlgZEBVwZBsenjoFRnuAY4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PgKpJnmvJSRLNDk7c2TmJgiw9auV+WKL1hKElrHMjcmT+eQiorSN9TO38Oxl/5tdk
	 TWtko6/kOw2tIgUP5mC24CzLxOhV5lmSvvS3YBY00sq4oPiASfejDl89EzkKbm8k7z
	 BMt3gMBpDZh6Aa+udjUFF0qsWITQ0G1FXB1qvHKQtYHDlGTeJKBdShrT6WlRd8N1vp
	 r5YdTXHiDXGi+9IuDk0dp0coSPyVDeTfT1r/Dm9gqsXT+1cOX01sKOc6PlY2L0PMzi
	 1N+lytcVIcf2X+pM1/pQo+bmqhAdPsd2QAVR8rsPLkwS7Pm9hMEAb51CdtHAAP7Qxb
	 VYmDkWbXPym+Q==
Subject: Re: [PATCH net] net: altera-tse: fix error unwinding in tse_open()
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: boon.khai.ng@altera.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vbridgers2013@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:09:35 +0000
Message-ID: <179835897592.179043.9062326555727302860@kernel.org>
In-Reply-To: <179801234770.3133253.5674040988662800985@gmail.com>
References: <179801234770.3133253.5674040988662800985@gmail.com>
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

Critical: 0 (1) · High: 0 (4) · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new phy_connect_error path in tse_open() calls
  priv->dmaops->reset_dma(priv) after freeing only tx_irq.
- [Low] The commit message for the tse_open() fix gives a wrong trigger.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  tse_init_rx_buffer() leaves a dangling rxbuffer->skb when…
- [High] This problem wasn't introduced by this patch, but
  sgdma_initialize() unmaps a DMA handle that was never mapped when…
- [High] This problem wasn't introduced by this patch, but
  sgdma_initialize() calls dma_map_single() on the SGDMA descriptor…
- [High] This problem wasn't introduced by this patch, but
  altera_tse_remove() calls altera_tse_mdio_destroy() before…
- [High] This problem wasn't introduced by this patch, but tse_rx() can
  panic the kernel on a short RX completion.
- [Low] This problem wasn't introduced by this patch, but msgdma_reset()
  can print a false timeout warning.

--

net: altera-tse: fix error unwinding in tse_open()

This commit adds a phy_connect_error label to tse_open() so that a
phylink_of_phy_connect() failure disables the DMA interrupts, frees the TX
interrupt and resets the DMA engine. It also calls uninit_dma() on all error
paths that follow a successful init_dma().

> phylink_of_phy_connect() fails for example when the PHY device is not
> bound (PHY or MDIO driver unbound or failed to probe) or is already
> attached to another net_device.

[Severity: Low]
This isn't a bug in the code, but is the PHY driver part of this description
accurate?

phylink_fwnode_phy_connect() returns -ENODEV from the lookup only when
fwnode_phy_find_device() finds no registered PHY device. That lookup does not
check whether a driver is bound.

If no PHY driver is bound, phy_attach_direct() in
drivers/net/phy/phy_device.c falls back to the generic driver and continues:

	if (!d->driver) {
		if (phydev->is_c45)
			d->driver = &genphy_c45_driver.mdiodrv.driver;
		else
			d->driver = &genphy_driver.mdiodrv.driver;

		phydev->is_genphy_driven = 1;
	}

The cases that do seem to reach the new label are:

- the PHY device is not registered, for example because an external MDIO bus
  driver is unbound or has not probed (-ENODEV)
- the PHY is already attached (-EBUSY)
- phy_init_hw() or phylink_bringup_phy() returns an error

Could the unbound PHY driver case be dropped from the commit message?

> diff --git a/drivers/net/ethernet/altera/altera_tse_main.c b/drivers/net/ethernet/altera/altera_tse_main.c
> index ea95fb5c5a027..80738b03493d8 100644
> --- a/drivers/net/ethernet/altera/altera_tse_main.c
> +++ b/drivers/net/ethernet/altera/altera_tse_main.c

[ ... ]

> @@ -968,11 +968,19 @@ static int tse_open(struct net_device *dev)
>  
>  	return 0;
>  
> +phy_connect_error:
> +	spin_lock_irqsave(&priv->rxdma_irq_lock, flags);
> +	priv->dmaops->disable_rxirq(priv);
> +	priv->dmaops->disable_txirq(priv);
> +	spin_unlock_irqrestore(&priv->rxdma_irq_lock, flags);
> +	free_irq(priv->tx_irq, dev);
> +	priv->dmaops->reset_dma(priv);

[Severity: Medium]
Can altera_isr() race with this reset_dma() call in tse_open()?

At this point only tx_irq has been freed. rx_irq is still registered with
IRQF_SHARED and rxdma_irq_lock is not held, so another device on the shared
RX line can cause altera_isr() to run on another CPU during the reset.

On SGDMA, disable_rxirq() and disable_txirq() are empty stubs. The handler
calls sgdma_clear_rxirq() and sgdma_clear_txirq(), which use tse_set_bit() to
do a read-modify-write on the control registers that sgdma_reset() is writing:

CPU0 sgdma_reset()                    CPU1 altera_isr()
  write SGDMA_CTRLREG_RESET
                                        tse_set_bit() reads RESET
  write 0
                                        tse_set_bit() writes RESET | CLRINT

Would that leave the engine with its software reset bit set after the failed
open? The next tse_open() does call reset_dma() again before using the engine.

The commit message also says:

    This matches the teardown order of tse_shutdown().

tse_shutdown() frees both interrupts first, then calls reset_mac(), then
reset_dma(). The new path resets the DMA between the two free_irq() calls and
does not call reset_mac().

Could both interrupts be freed before reset_dma(), with the labels
restructured so that rx_irq is not freed twice?

[Severity: Low]
This is a pre-existing issue, but can msgdma_reset(), which gains another
caller here, print a false timeout warning?

Both polling loops in drivers/net/ethernet/altera/altera_msgdma.c have this
form:

	while (counter++ < ALTERA_TSE_SW_RESET_WATCHDOG_CNTR) {
		if (tse_bit_is_clear(priv->rx_dma_csr, msgdma_csroffs(status),
				     MSGDMA_CSR_STAT_RESETTING))
			break;
		udelay(1);
	}

	if (counter >= ALTERA_TSE_SW_RESET_WATCHDOG_CNTR)
		netif_warn(priv, drv, priv->dev,
			   "TSE Rx mSGDMA resetting bit never cleared!\n");

If the resetting bit clears on the last permitted iteration, counter already
equals ALTERA_TSE_SW_RESET_WATCHDOG_CNTR when the loop breaks. The warning is
then printed for a reset that succeeded.

>  tx_request_irq_error:
>  	free_irq(priv->rx_irq, dev);
>  init_error:
>  	free_skbufs(dev);

[Severity: Critical]
This is a pre-existing issue, but can free_skbufs() and tse_rx() end up using
an skb that tse_init_rx_buffer() has already freed?

When dma_map_single() fails, tse_init_rx_buffer() in altera_tse_main.c frees
the skb but leaves rxbuffer->skb and rxbuffer->dma_addr set:

	if (dma_mapping_error(priv->device, rxbuffer->dma_addr)) {
		netdev_err(priv->dev, "%s: DMA mapping error\n", __func__);
		dev_kfree_skb_any(rxbuffer->skb);
		return -EINVAL;
	}

If this happens during a runtime refill, tse_rx_refill() breaks out without
advancing rx_prod. On the next received packet, this check is false for that
slot, so the freed skb is treated as a valid buffer:

	if (likely(priv->rx_ring[entry].skb == NULL)) {

When rx_cons reaches the slot, tse_rx() passes the freed skb to skb_put(),
eth_type_trans() and napi_gro_receive().

If the interface is closed first, free_skbufs()->tse_free_rx_buffer() unmaps
the error address and frees the skb a second time.

The new phy_connect_error path is not affected, since no refill has run by
then.

Should the mapping error path set rxbuffer->skb to NULL and
rxbuffer->dma_addr to 0?

[Severity: High]
This isn't a bug introduced by this patch, but can tse_rx() in
altera_tse_main.c hit skb_over_panic() on a short RX completion?

pktlength is a u16. The error case is logged, but the buffer is not dropped:

	if ((pktstatus & 0xFF) || (pktlength == 0))
		netdev_err(priv->dev,
			   "RCV pktstatus %08X pktlength %08X\n",
			   pktstatus, pktlength);
	...
	pktlength -= 2;
	...
	skb_put(skb, pktlength);

The loop runs whenever rxstatus is non-zero, so a completion with error bits
set and a length of 0 reaches the subtraction. A length of 0 or 1 wraps to
65534 or 65535, which is larger than the roughly 2 KB receive buffer.

It was not established whether the hardware can be made to report such a
completion by a remote peer.

Should the buffer be dropped when the status reports an error or the length is
out of range?

>  alloc_skbuf_error:
> +	priv->dmaops->uninit_dma(priv);

[Severity: High]
This is a pre-existing issue, but does sgdma_initialize() unmap a DMA handle
that was never mapped?

Skipping uninit_dma() here when init_dma() fails looks right, but the failure
branches inside sgdma_initialize() in altera_sgdma.c already call
sgdma_uninitialize():

	if (dma_mapping_error(priv->device, priv->rxdescphys)) {
		sgdma_uninitialize(priv);

At that point rxdescphys still holds DMA_MAPPING_ERROR, which is all ones. The
txdescphys branch does the same. sgdma_uninitialize() only checks for a
non-zero handle:

	if (priv->rxdescphys)
		dma_unmap_single(priv->device, priv->rxdescphys,
				 priv->rxdescmem, DMA_BIDIRECTIONAL);

On a non-coherent dma-direct device, this can run cache maintenance on a bogus
address. On 32-bit ARM, the outer_inv_range(paddr, paddr + size) call in
arch_sync_dma_for_cpu() would wrap, and could invalidate L2 lines for
unrelated low physical memory without writing them back.

Could the failed handle be reset to 0 before sgdma_uninitialize() is called,
or only the successful mappings be unmapped?

[Severity: High]
This isn't a bug introduced by this patch, but is the mapping that this
uninit_dma() call balances valid in the first place?

sgdma_initialize() in altera_sgdma.c calls dma_map_single() on descriptor
memory that altera_tse_probe()->request_and_map() obtained from
devm_ioremap(), with the __iomem annotation cast away:

	priv->rxdescphys = dma_map_single(priv->device,
					  (void __force *)priv->rx_dma_desc,
					  priv->rxdescmem, DMA_BIDIRECTIONAL);

Where ioremap() returns vmalloc-range addresses, as on ARM,
dma_map_single_attrs() rejects the mapping:

	if (dev_WARN_ONCE(dev, is_vmalloc_addr(ptr),
			  "rejecting DMA map of vmalloc memory\n"))
		return DMA_MAPPING_ERROR;

init_dma() then returns -EINVAL. Does that mean an SGDMA-based interface can
never be opened on those architectures?

On nios2, ioremap() returns a direct I/O region address for low physical
addresses, so the open is not blocked, but virt_to_page() is applied to an I/O
address.

The hardware does not appear to use these handles, since the descriptor
addresses are derived from txdescmem_busaddr and rxdescmem_busaddr. Could the
map, unmap and sync calls be dropped for this memory?

>  phy_error:
>  	return ret;
>  }

[Severity: High]
This is a pre-existing issue in the driver removal path rather than in
tse_open(), but can altera_tse_remove() in altera_tse_main.c cause a
use-after-free of the mii_bus?

The MDIO bus is unregistered and freed before the netdev is unregistered:

	altera_tse_mdio_destroy(ndev);
	unregister_netdev(ndev);
	phylink_destroy(priv->phylink);

If the driver is unbound while the interface is up and attached to a PHY on
the driver's own MDIO bus, the PHY is detached after the bus is gone:

altera_tse_remove()
  altera_tse_mdio_destroy()
    mdiobus_unregister()
    mdiobus_free()
  unregister_netdev()
    tse_shutdown()
      phylink_disconnect_phy()
        phy_disconnect()
          phy_detach_internal()

phy_detach_internal() in drivers/net/phy/phy_device.c then dereferences
phydev->mdio.bus:

	if (notify_bus && phydev->mdio.bus->notify_phy_detach)
		phydev->mdio.bus->notify_phy_detach(phydev);
	...
	if (ndev_owner != bus->owner)
		module_put(bus->owner);

phy_attach_direct() takes a reference on the PHY device, but that does not
appear to keep the mii_bus alive once mdiobus_unregister() has removed the PHY
device from the bus.

Should altera_tse_mdio_destroy() be called after unregister_netdev() and
phylink_destroy()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179801234770.3133253.5674040988662800985%40gmail.com
