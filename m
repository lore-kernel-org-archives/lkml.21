Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499748;
	b=h2A/wnnuRBih+2GK+nGMq+kNp1mk1HiBvbNhUeQegn92jM4csxWDqQuC0K0RnLPZfSOg
	 3tmPScAH0ymTwCcULd8R3uBjHYaFCtuCOTKEqzk+Zjgzq4BrEdffHPhZjPRw2nJyIanNr
	 zcRIksxTEHQTY6xs3nSEWgz7Og6Y3AoO2AyahbY4JIi2ujmkflJndBmHIqJIYiS0kxRK+
	 J+aWxFNtzgdIqEd3d0LjYZ453JRBTPznW3CnCUBXTsp8SCV6gDd7dlLAi0BuUP/pDZ7i+
	 gytR3isACSTxDHGy6lYJBxP5dezwiykclAJcT9pCWcxemXokBeMPyehA0q+i+YiRKOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499748;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sJBviM1aNV0FRmQA/blP3KweD7Z5YlEB3BeFuHH9nUg=;
	b=qFDOkESLE4f4u/EctNRDXlb0Zp12LL7zWatF6352TAwKRAAjsW2Xj+VcffyBP6kJxMlB
	 ACiX1wmK/XDjPxwcS9Isl0UdN+WCtSUCb7fTEGbpSjh7y/mV/+HadZZNiQROvSyzvG3Nq
	 ujB3SF8uh19pfhN5LA908c8qguK92GYVf4Z+vsdqF6mJ6EZSn+T9TqLXzFYWrsdmjW7aO
	 mYGmjjy10aaa7hdXhJUs9Z+zcGnB1C6++B5TX+/tucM0J1/Mp+DpAUbYa9HfQbgYTX1SJ
	 KAcCkI7t8S9gTMfa1xzhoW8uuMXKjDdptx9Ygiul/oRG1TzXbMIvu/IZBLb8ZOZdMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5DoZ1cA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47E2606A329;
	Thu, 17 Dec 2026 09:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5DoZ1cA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D0E1F01565;
	Thu, 17 Dec 2026 09:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499748;
	bh=sJBviM1aNV0FRmQA/blP3KweD7Z5YlEB3BeFuHH9nUg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G5DoZ1cAnUBmS5v5evmKJQ8PW7vjy5Viax/d8zFWDdjx0Y5tqwWEQYgF/uRoEenIE
	 Z45+ZxZly4nTJIVfbKewb2uEMkx0TvVUfEdPxuooInv+0P70+l0PaZ5pPMBDCWagxq
	 kBlvtPeh/uExmJ1fc1eMrDRHdZXigxD5KAY08BwQLpaNYw+yGDo2sAgeeq8qn6w9UY
	 X3qKT6AYMCKmIOXD7+TKroz147NZUaveNETIMc9zSgFeaYlgfWnEg8HJpUUCO2BkjX
	 VT7z0KQIntAwj08Ys+5vZTV/qarqlgnzLwkHT9+DKnmGUrZuiD6dBJbVZJAfDOjCKS
	 GZg2QlE3ot9eA==
Subject: Re: [net-next v3 1/7] net: z87: add the driver header
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:07 +0000
Message-ID: <179749974771.3147.17683619464708503299@kernel.org>
In-Reply-To: <20261214152855.68066-2-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-2-dev-josejavier.rodriguez@duagon.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comments in drivers/net/ethernet/men/z87/men_z87_main.h give
  the wrong location for the buffer descriptors.
- [Low] In drivers/net/ethernet/men/z87/men_z87_main.h, the base
  addresses are typed as plain integers.
- [Low] The comment above the main private structure in
  drivers/net/ethernet/men/z87/men_z87_main.h (line 79) names it…
- [Low] net: z87: unnecessary raw_spinlock_t for np->lock hurts
  PREEMPT_RT latency

--

net: z87: add the driver header

This commit adds men_z87_main.h, the shared header for the MEN Z087
ethernet driver. It defines the buffer descriptor structures, the I2C and
PHY helper structures, and struct z87_private. The source files later in
the series use these definitions.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_main.h b/drivers/net/ethernet/men/z87/men_z87_main.h
> new file mode 100644
> index 0000000000000..d4c859a2a5ac6
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_main.h
> @@ -0,0 +1,108 @@

[ ... ]

> +/* BDDEF Buffer Descriptor defines
> + * Buffer Descriptor defines. ETH MAC can maintain up to 128 BDs in total.
> + * (0x80) BD location = base + 0x400 - base + 0x7ff ( =0x400 )
> + */

[ ... ]

> +/*
> + * TX/RX Buffer Descriptors
> + * located between z87_base+0x400 and z87_base+0x800
> + */
> +struct z87_bd {
> +	void *addr;		/* pointer to buffer (cpu addr) */
> +	dma_addr_t dma;		/* dma handle from dma_map_single or dma_alloc_coherent */
> +	struct sk_buff *skb;	/* pointer to skb for this BD */
> +};

[Severity: Low]
Are these location comments accurate? Three comments put the descriptors
in the device register window: the BDDEF comment, the comment above
struct z87_bd, and the comment above struct z87_desc ("They are located
between z87_base+0x400 and z87_base+0x800.").

Later in the series, the probe path in men_z87_main.c allocates the
descriptor table in host memory:

	mem_virt_dma = dma_alloc_coherent(mdev->dma_dev,
					  Z087_BD_AREA_SIZE, &mem_hw_dma, GFP_KERNEL);

z87_chipset_init() then gives the core the table's DMA address:

	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);

This matches the "BDs in RAM" comments on bd_base and bd_hw in struct
z87_private. It does not match the three base+0x400 comments.

Also, struct z87_bd only holds driver bookkeeping: a CPU pointer, a
dma_addr_t and an skb pointer. It never lives at a device offset, whatever
the memory model is.

Could these comments be changed to describe the coherent host memory
layout?

> +
> +/*
> + * z87_i2c: structure for i2c core
> + */
> +struct z87_i2c {
> +	unsigned long base_addr;

[Severity: Low]
This isn't a bug, but should base_addr be a void __iomem * rather than an
unsigned long? It holds an ioremap cookie. men_z87_main.c stores
(unsigned long)devm_ioremap(...) and passes it down to z87_i2c_alloc().

Because of the integer type, every register access needs a cast. For
example, z87_mmio_read32() in men_z87_hw.h does:

	return readl((void __iomem *)(base + reg));

Storing the cookie as an integer also hides it from sparse's __iomem
address space checking.

bd_base in struct z87_private has the same problem. It holds the coherent
descriptor area from dma_alloc_coherent() but is declared as unsigned
long. In men_z87_main.c it gets cast to (struct z87_desc *), (void *) and
(char *) wherever it is used.

Would struct z87_desc * (or void *) be a better type for it?

> +	struct i2c_adapter adapter;
> +	struct i2c_algo_bit_data algo_bit;
> +	unsigned int i2c_bug;
> +};

[ ... ]

> +/*
> + * z087_private: main data struct for the driver
> + */
> +struct z87_private {

[Severity: Low]
This isn't a bug, but the comment says z087_private while the structure
is struct z87_private.

[ ... ]

> @@ -0,0 +1,108 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/* men_z87_main.h: MEN Z087 ethernet driver.
> + *
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_MAIN_
> +#define _MEN_Z87_MAIN_
> +
> +#include <linux/netdevice.h>
> +#include <linux/etherdevice.h>
> +#include <linux/ethtool.h>
> +#include <linux/skbuff.h>
> +#include <linux/mii.h>
> +#include <linux/phy.h>
> +#include <linux/phylink.h>
> +#include <linux/i2c.h>
> +#include <linux/bits.h>
> +#include <linux/bitops.h>
> +#include <linux/i2c-algo-bit.h>
> +
> +/* BDDEF Buffer Descriptor defines
> + * Buffer Descriptor defines. ETH MAC can maintain up to 128 BDs in total.
> + * (0x80) BD location = base + 0x400 - base + 0x7ff ( =0x400 )
> + */
> +#define Z087_TBD_NUM		0x40		/* default number of TBDs */
> +#define Z087_RBD_NUM		0x40		/* Z087_TBD_NUM make both equal	*/
> +
> +enum z87_state {
> +	__Z87_DOWN,	/* block TX and NAPI IRQ rearming while down */
> +	__Z87_HW_DEAD,	/* core failed to idle, DMA buffers retained */
> +};
> +
> +/*
> + * TX/RX Buffer Descriptors
> + * located between z87_base+0x400 and z87_base+0x800
> + */
> +struct z87_bd {
> +	void *addr;		/* pointer to buffer (cpu addr) */
> +	dma_addr_t dma;		/* dma handle from dma_map_single or dma_alloc_coherent */
> +	struct sk_buff *skb;	/* pointer to skb for this BD */
> +};
> +
> +/*
> + * z87_i2c: structure for i2c core
> + */
> +struct z87_i2c {
> +	unsigned long base_addr;
> +	struct i2c_adapter adapter;
> +	struct i2c_algo_bit_data algo_bit;
> +	unsigned int i2c_bug;
> +};
> +
> +/*
> + * z87_desc: structure for a single buffer descriptor used by the hardware.
> + * They are located between z87_base+0x400 and z87_base+0x800.
> + * This structure represents a single buffer descriptor used by the Z87 hardware.
> + * It contains the flags and the address of the buffer associated with this descriptor.
> + * It is used by the driver to manage the transmission and reception of network packets.
> + */
> +struct z87_desc {
> +	__le32 flags;	/* flags for the buffer descriptor */
> +	__le32 addr;	/* address of the buffer */
> +};
> +
> +#define Z087_BD_AREA_SIZE	((Z087_TBD_NUM + Z087_RBD_NUM) * sizeof(struct z87_desc))
> +
> +struct z87_phy {
> +	struct mii_bus *mdiobus;
> +	struct phy_device *phydev;
> +	struct phylink *phylink;
> +	struct phylink_config phylink_config;
> +	bool hf_supported;		/* half/full duplex capability */
> +};
> +
> +/*
> + * z087_private: main data struct for the driver
> + */
> +struct z87_private {
> +	u32 cur_rx;				/* current position of the Rx Bd */
> +	u32 cur_tx;				/* next Tx BD to be filled */
> +	u32 dty_tx;				/* oldest dirty Tx BD */
> +	unsigned long bd_base;			/* start address of BDs in RAM */
> +	dma_addr_t bd_hw;			/* DMA address of BDs in RAM */
> +	u32 features;				/* feature flags for the driver */
> +	struct work_struct reset_task;		/* process context resetting (ndo_tx_timeout) */
> +	struct z87_bd tx_bd[Z087_TBD_NUM];	/* Tx Buffer Descriptor address */
> +	struct z87_bd rx_bd[Z087_RBD_NUM];	/* Rx Buffer Descriptor address */
> +	struct z87_desc *tx_desc;		/* pointer to Tx descriptors */
> +	struct z87_desc *rx_desc;		/* pointer to Rx descriptors */
> +	raw_spinlock_t lock;			/* main lock, taken in hardirq */
> +	spinlock_t tx_lock;			/* lock for TX */
> +	struct device *dma_dev;			/* the device we belong to */
> +	struct device *parent;			/* parent device */
> +	struct z87_phy phy;			/* PHY device information */
> +	u32 msg_enable;				/* debug message level */
> +	struct napi_struct napi;		/* NAPI struct */
> +	struct net_device *dev;			/* net device */
> +	struct z87_i2c *i2c;			/* i2c private data */
> +	struct resource *mem;			/* memory resource */
> +	unsigned long state;
> +};
> +
> +extern const struct ethtool_ops men_z87_ethtool_ops;
> +
> +#endif /* _MEN_Z87_MAIN_ */

[Severity: Low]
Does np->lock need to be a raw_spinlock_t? The comment says it is
taken in hardirq. But later in the series, z87_open() registers
z87_irq() with request_irq() using IRQF_SHARED and without
IRQF_NO_THREAD.

On non-RT kernels a plain spinlock_t already spins and is fine in
hardirq context. On PREEMPT_RT the handler is force-threaded, so
z87_irq() does not run in hardirq context there either.

The raw lock has a cost on PREEMPT_RT. z87_set_rx_mode() holds
raw_spin_lock_irqsave(&np->lock, flags) across z87_hash_table_setup().
That function walks dev->mc.list with netdev_for_each_mc_addr() and
computes ether_crc() for every entry. Hard interrupts stay disabled
for a time that grows with the multicast list.
Documentation/locking/locktypes.rst says raw spinlocks should not be
used for that kind of section.

There is also a problem once the handler is threaded. z87_irq() takes
raw_spin_lock(&np->lock) with hard interrupts enabled, so it can be
interrupted while holding the lock. The other users, such as
z87_poll(), z87_hw_start(), z87_hw_stop(), z87_core_reset(),
z87_chipset_init() and z87_mac_link_up(), take the lock with
raw_spin_lock_irqsave(). They then spin with interrupts off for as
long as that unrelated interrupt runs.

None of the np->lock sections in the series nest a sleeping lock, so
this does not break anything today. Could np->lock be a regular
spinlock_t instead? It may also be worth computing the hash values in
z87_hash_table_setup() before taking the lock, so only the register
writes happen under it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
