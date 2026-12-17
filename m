Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499750;
	b=XhipZUwA0r60pyagedIq1w1CVRHJIQITRgdYU8zflk6qXLRSuvVWhSpazJTwc+sKh8An
	 H8+h6ddq/ZNH/6nwGl7sUUYp3DkA5hET647bUvBgQfrtYYr13dA5ZpjD8w+a1pxooXSNe
	 BeI+8cg7n2JV4j/j4Ngf2bDhRslvtGcw/gFvqEUfNULiUxQVl2iRdVrH+4V/XlJOABpFE
	 iQ1H7JxoQNBFHXbeRz+YTN9kG3yJeOOkH8ma3Wp4VNnA+lM+QNtC62LK3OYWxEcwZ7SqG
	 x9IMuy30FEOIdtyflHcLC/h/6rRNu0PBKBRHJZ6JCStA8jSAIyeFrJLeYkO/m9m1u9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499750;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=O3tfh1Ghv51/6gVHR+QGcDRILmCsED2i/1ecxgPwJiE=;
	b=asheUdOD/zX9yOXuWBWZ4QYRiCBp7eET/aY7E1UrKZ9pRmKuLM1SOJXeXEA8g/4f8xmz
	 relPhG/iHnsbRuT/jYqFkwobcrCY6V5glPp4XfZHGGRbuOvyfoJBqQFaAHl4HeKHO166x
	 Mur+AeLQYCpPb25THT1QimwjBFUs06tHU2bV06RiqblMGgKC7HmX17exNW5Oyj/3c0RZS
	 e6usmwU1U/B9nSBCem/81cmun9BqXOcMCEyd9ngcSNPDEpGBN6VOXX8rxkDQqY1vawhAM
	 Yc51E9BSFUx9XwWa6ISBICrBAcUGMatnwnmcWROh4FddSnwIIciuWShR2Cxbs2lL7Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAqRfL0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2AF606A686;
	Thu, 17 Dec 2026 09:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAqRfL0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 454FA1F01567;
	Thu, 17 Dec 2026 09:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499749;
	bh=O3tfh1Ghv51/6gVHR+QGcDRILmCsED2i/1ecxgPwJiE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SAqRfL0Sx+h6WzA6InBxIQxG2oI3g0dVQeMx5Ud/3f9zGCLu1DW2CPS4M3DTa4LNH
	 vrPhk7ztatTgxBdsHXk52/jdez9J0J3wWq25Nm23/D34mg+KnJa2q7JFvsUdgmL+oj
	 07JrCJAqQ9EslcQ8C2It1S2LqPanIyfDRr4SW+wW+4nDjt1P93fYUUAblp5nhYrBzR
	 CGRR+mpTS0FK+MPUMfbFE3gtQsKr/ofYT1mBKJGyEybMzehlua5FPN3fvbzYi8ESVj
	 Y8U2WkLvEdO6/D0ztmm3Pk5BCtPH05hxdRc1+YHwRWNZWf4BbV264aQXeWTT02lWj3
	 58w74MKy623/w==
Subject: Re: [net-next v3 2/7] net: z87: add register and buffer descriptor
 definitions
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:08 +0000
Message-ID: <179749974882.3147.8078436140464072288@kernel.org>
In-Reply-To: <20261214152855.68066-3-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-3-dev-josejavier.rodriguez@duagon.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] OETH_MODER_BRO (MODER bit 3) in
  drivers/net/ethernet/men/z87/men_z87_regs.h is commented "Broadcast…
- [Low] The register map in men_z87_regs.h repeats the OpenCores 10/100
  ethmac layout that drivers/net/ethernet/ethoc.c already drives.
- [Low] This patch adds Z087_REG_BDSTART (0x5c, "Startaddr of TxRx BDs").

--

net: z87: add register and buffer descriptor definitions

This commit adds men_z87_regs.h. The header defines the Z87 register
offsets, the MODER, interrupt and MII register bits, and the TX/RX buffer
descriptor status bits that the rest of the series uses.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_regs.h b/drivers/net/ethernet/men/z87/men_z87_regs.h
> new file mode 100644
> index 0000000000000..8f5b50c2ef0a1
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_regs.h
> @@ -0,0 +1,94 @@

[ ... ]

> +/* Z087_REGISTERS */
> +#define Z087_REG_MODER		0x00	        /* Mode control */
> +#define Z087_REG_INT_SRC	0x04	        /* IRQ source */
> +#define Z087_REG_INT_MASK	0x08	        /* IRQ Masking */

[Severity: Low]
This isn't a bug, but the registers from Z087_REG_MODER through
Z087_REG_TXCTRL appear to repeat the OpenCores 10/100 ethmac layout. That
layout is already handled by drivers/net/ethernet/ethoc.c:

drivers/net/ethernet/ethoc.c:
#define	MODER		0x00
#define	INT_SOURCE	0x04
#define	INT_MASK	0x08
...

The two maps match exactly over 0x00-0x50, from PACKETLEN at 0x18 to
TXCTRL at 0x50. The MODER, INT_SOURCE, MIICOMMAND, MIISTATUS and TX/RX BD
status bit positions are identical too. The OETH_ prefix comes from the
OpenCores open_eth.h.

Neither this commit message nor the rest of the series mentions ethoc.

Could the series explain why a separate driver is needed instead of
extending ethoc with the MEN-specific parts? Those parts are BDSTART for
descriptors in host DMA memory, the RX/TXEMPTY bitmaps, RXBDSTAT, SMBCTRL,
COREREV, the error counters, and MODER bits 17-19.

Keeping a separate copy of these definitions may also be how the
OETH_MODER_BRO polarity question below came about.

[ ... ]

> +#define Z087_REG_TXCTRL		0x50	        /* TX control */
> +#define Z087_REG_BDSTART	0x5c	        /* Startaddr of TxRx BDs */

[Severity: Low]
Later in the series, the driver loads this register with the DMA handle
of a descriptor table that dma_alloc_coherent() allocates in host RAM:

drivers/net/ethernet/men/z87/men_z87_main.c:
	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);

The comments that "net: z87: add the driver header" adds to
men_z87_main.h describe a fixed MMIO window instead:

drivers/net/ethernet/men/z87/men_z87_main.h:
 * (0x80) BD location = base + 0x400 - base + 0x7ff ( =0x400 )

Both struct z87_bd and struct z87_desc are also described as "located
between z87_base+0x400 and z87_base+0x800". That is the ethoc on-chip BD
window.

Are the men_z87_main.h comments stale? They are still there at the end
of the series. They contradict BDSTART and the DMA-allocated BD table,
and a reader could take them to mean the BDs are MMIO.

[ ... ]

> +/* MODER Register bits description */
> +#define OETH_MODER_RXEN		BIT(0)		/* Receive Enable */
> +#define OETH_MODER_TXEN		BIT(1)		/* Transmit Enable */
> +#define OETH_MODER_BRO		BIT(3)		/* Broadcast Enable*/

[Severity: Medium]
Is the polarity in this comment correct? The rest of this header matches
the OpenCores ethmac. On that core, setting MODER bit 3 with PRO clear
makes the MAC reject broadcast frames.

The in-tree driver for the same IP treats the bit that way:

drivers/net/ethernet/ethoc.c:ethoc_set_multicast_list() {
    ...
	/* receive broadcast frames if requested */
	if (dev->flags & IFF_BROADCAST)
		mode &= ~MODER_BRO;
	else
		mode |=  MODER_BRO;
    ...
}

Later in the series, the Z87 probe path follows this header's comment and
always sets the bit:

drivers/net/ethernet/men/z87/men_z87_main.c:
	np->features = OETH_MODER_IFG | OETH_MODER_EXDFREN | OETH_MODER_CRCEN |
		       OETH_MODER_BRO | OETH_MODER_PAD | OETH_MODER_RECSMALL;

The open path writes this value to MODER via
z87_set_mode_flags(dev, np->features). The rx-mode handler never clears
the bit and never checks IFF_BROADCAST.

If Z87 keeps the OpenCores meaning of this bit, won't the interface drop
every incoming broadcast frame unless it is in promiscuous mode? That
would include ARP requests from peers and broadcast DHCP offers and acks.

Outgoing traffic would still seem to work, because peers learn the MAC
from the host's own ARP request and reply unicast.

If MEN inverted this bit in Z87, could the comment say so? As written, it
contradicts the IP core this header is based on.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
