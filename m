Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499751;
	b=cS2c+OcTnkZDOtf3K6ryMCzwfcvNvH7PJPv9DW8//QzQ2tczDmyH5igY+a7MUBGDKN9e
	 2llAlPFfmfl5Kj3edg+SnmLHlCY0LNWAoNh0XXr3SYPrO7e5JVlxL1Y+L8qSqkq4ejoCl
	 nl4/sF/hxDjXGQmc836kHSDcTqYCa0j+LXdUJnVcwT/hwatIOk7jHhq0N1vgxP7YXxZtk
	 wn5MuYvjXOzBywpJHgR8m/zrpQaeHf9sZfTp/qgPj0x0FuuC7F4UPkkDF585UATak9tNe
	 fn/hQOR6e88c1YFbJuLm79o1FVQbwR3DG+PeSuIaKY3mV1hx3JdRPWtN2NO+w6vfscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499751;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MXO7+/z/g24PAbIvAdAAqtKwEr1gFP6loxtbStSRAXs=;
	b=bJNSgt+ZLF4ATRlS+j9uP61VQvDFNUoSpv34rXtznme3Ok5O9wkQdslM1StnDJsxso1W
	 HmpsK6nYPefJru50mJjtI3snFp4OVUsolFx4p4xL3W01FnH/uxj39RZ6zaGMxlQMnPqwI
	 DCIRTG54siIEEYDqnPk8DTnbx8CW8dMNH6FbC6J3wAkYx0NmH9QbZi2/pX2Zhi5PzwVZ1
	 ZNebGvcCaq0zSYScfrGlZuEs+TvTQ5+84MFsYzp4JuwEG2/m6tcZKALUnpS2OUEKdmw1z
	 vgTrG5arAkrEFV0fMo37C9mnXQbhJUoznvA75gutEBb+5j6IPJrrl9QP+cGnX1wBFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkdOf+6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583AE606A685;
	Thu, 17 Dec 2026 09:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkdOf+6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71B781F01568;
	Thu, 17 Dec 2026 09:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499751;
	bh=MXO7+/z/g24PAbIvAdAAqtKwEr1gFP6loxtbStSRAXs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XkdOf+6LrFC0EBwe54p+0roiD4fP0+611plhTmAYoYA1K8DTJ5DLTUftopf5w8aMv
	 qfuD/PqcTm5eD/298lwewjq2+3ylZqlnjnpMsPRV0CNaMJfKWySXIR1oR2YmTFgC53
	 0G/IrvkJDx0MFjwVkvCsuI2Qu0R1shp1WVZHk59H7n0Vf9VwM2qC8yKhP8o6wyBuBB
	 aeFnRgVurp45JW3CDDKhO5iGPz+YWTUl7F8/L1dBEJoO0JO5WYEwr49kuikWy4YOO3
	 ybnEwMYQQV9f7qZhKBWnCO2eYw/jyzP54I1iT/41QLfiBe3q+eJ9hPYYKMBJMOHj6O
	 uI5JOfqYmH2ZQ==
Subject: Re: [net-next v3 3/7] net: z87: add hardware access helpers
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:10 +0000
Message-ID: <179749975000.3147.17827616937853985935@kernel.org>
In-Reply-To: <20261214152855.68066-4-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-4-dev-josejavier.rodriguez@duagon.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The MMIO helpers in men_z87_hw.h, z87_read32() and
  z87_write32(), get the register window from the legacy…
- [Low] The descriptor location documented in men_z87_main.h contradicts
  what the series implements.
- [Low] Several definitions added by this patch are still dead code at
  the end of the series.
- [Low] Concern: the RX/TX ownership bit shares the flags word with
  length and status, so the split read-modify-write helpers…
- [Low] The accessor layer describes RX descriptor ownership in a way the
  hardware model does not use.
- [Low] Concern: z87_set_mode_flags()/z87_clear_mode_flags()/z87_enable_i
  rqs()/z87_disable_irqs() do an unprotected read-modify-write of MODER…

--

net: z87: add hardware access helpers

This commit adds men_z87_hw.h. It provides inline helpers that read and
write the Z87 MMIO registers through dev->base_addr. It also adds
accessors for the address, flags and length fields of the TX and RX
buffer descriptors.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_hw.h b/drivers/net/ethernet/men/z87/men_z87_hw.h
> new file mode 100644
> index 0000000000000..b52a6068ac7a2
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_hw.h
> @@ -0,0 +1,217 @@

[ ... ]

> +#define Z087_TBD_FLAGS_MASK   GENMASK(15, 0)
> +#define Z087_TBD_LEN_MASK     GENMASK(31, 16)
> +#define Z087_TBD_LEN_SHIFT    16

[Severity: Low]
This isn't a bug, but is Z087_TBD_LEN_SHIFT used anywhere? The length
helpers use FIELD_PREP() and FIELD_GET() with Z087_TBD_LEN_MASK.

At the end of the series, a grep of drivers/net/ethernet/men/z87/ finds
only the definitions of several helpers added here:

  z87_bd_clear_len()
  z87_tbd_get_addr()
  z87_tbd_set_flags()
  z87_tbd_get_len()
  z87_rbd_get_addr()
  z87_rbd_set_flags()
  z87_rbd_clear_len()
  z87_rbd_is_empty()

Could these be dropped, or added in the patch that first uses them?

Every z87_bd_* helper also takes a const struct z87_private *np that it
never uses. Is that parameter needed?

> +
> +static inline u32 z87_mmio_read32(unsigned long base, u32 reg)
> +{
> +	return readl((void __iomem *)(base + reg));
> +}
> +
> +static inline void z87_mmio_write32(unsigned long base, u32 reg, u32 val)
> +{
> +	writel(val, (void __iomem *)(base + reg));
> +}
> +
> +static inline u32 z87_read32(const struct net_device *dev, u32 reg)
> +{
> +	return z87_mmio_read32(dev->base_addr, reg);
> +}
> +
> +static inline void z87_write32(const struct net_device *dev, u32 reg, u32 val)
> +{
> +	z87_mmio_write32(dev->base_addr, reg, val);
> +}

[Severity: High]
Does storing the ioremap() cookie in dev->base_addr leak a kernel virtual
address to userspace?

These helpers only work if dev->base_addr holds the mapped MMIO pointer.
z87_probe(), added later in the series, stores it there:

    dev->base_addr = (unsigned long)devm_ioremap(&mdev->dev, mem->start, Z087_CFGREG_SIZE);

The core networking code reports this field to unprivileged users. On
RTM_GETLINK (for example "ip link show"):

net/core/rtnetlink.c:rtnl_fill_link_ifmap() {
    ...
	map.base_addr = READ_ONCE(dev->base_addr);
    ...
}

This puts the full 64-bit value into IFLA_MAP. SIOCGIFMAP also returns
it, truncated to an unsigned short, via dev_getifmap():

	ifmap->base_addr  = dev->base_addr;

Passing the pointer through unsigned long also drops the __iomem
annotation, so sparse cannot check any register access in the driver.
struct z87_i2c does the same with its own unsigned long base_addr, which
z87_probe() fills from dev->base_addr.

Would it work to keep a void __iomem * in struct z87_private (and in
struct z87_i2c), have these helpers take np or that pointer, and leave
dev->base_addr unset?

[ ... ]

> +/* BD offset helpers */
> +static inline struct z87_desc *z87_tbd_base(const struct z87_private *np, u32 n)
> +{
> +	return np->tx_desc + n;
> +}
> +
> +static inline struct z87_desc *z87_rbd_base(const struct z87_private *np, u32 n)
> +{
> +	return np->rx_desc + n;
> +}

[Severity: Low]
This isn't a bug, but the descriptor location documented in
men_z87_main.h doesn't match how these helpers access the descriptors.
The BDDEF comment says:

 * (0x80) BD location = base + 0x400 - base + 0x7ff ( =0x400 )

The comments above struct z87_bd and struct z87_desc both say:

 * located between z87_base+0x400 and z87_base+0x800

These accessors treat np->tx_desc and np->rx_desc as normal memory
through READ_ONCE()/WRITE_ONCE(). Later in the series, z87_probe()
allocates the descriptor area with dma_alloc_coherent(), and
z87_chipset_init() writes np->bd_hw to Z087_REG_BDSTART. So the
accessors look correct and the comments look stale.

The Z087_CFGREG_SIZE comment in men_z87_main.c ("all from MODER to last
Rx BD") is stale in the same way. Also, struct z87_bd is a software
bookkeeping struct (cpu address, dma handle, skb), not a hardware
descriptor.

Could these comments be updated to describe the RAM-backed descriptors?

[ ... ]

> +static inline void z87_rbd_clear_len(const struct z87_private *np, u32 n)
> +{
> +	z87_bd_set_len(np, z87_rbd_base(np, n), 0);
> +}
> +
> +static inline bool z87_rbd_is_empty(const struct z87_private *np, u32 n)
> +{
> +	return z87_rbd_get_flags(np, n, OETH_RX_BD_EMPTY) != 0;
> +}

[Severity: Low]
This isn't a bug, but z87_rbd_is_empty() tests RX ownership through
OETH_RX_BD_EMPTY in the descriptor flags word. Does the driver rely on
that bit at all?

Later patches in the series track ownership through the
Z087_REG_RXEMPTY0/1 and Z087_REG_TXEMPTY0/1 bitmap registers.
men_z87_main.c accesses them directly in z87_process_rx(),
z87_rx_complete(), z87_tx_full(), z87_tx_doorbell() and
z87_reclaim_tx(). This header has no helpers for those registers, and
z87_rbd_is_empty() never gets a caller.

The wrapper set is also uneven:

- z87_rbd_clear_len() duplicates z87_bd_clear_len() by calling
  z87_bd_set_len(..., 0).
- z87_bd_clear_len() has no wrapper of its own.
- There is no z87_rbd_set_len() or z87_tbd_clear_len().

The TX-named Z087_TBD_FLAGS_MASK and Z087_TBD_LEN_MASK are also applied
to RX descriptors.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
