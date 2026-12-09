Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850435;
	b=eRUg8DerBf3CwBkPkPk7Vj+PDLsgTkGxdMHHKVrHH+uwgAIayvFLGBgouA+/eVOWlEl7
	 5chQ4hRSjwQMYmnG+EQMesA4oog0xQhkHcuhtKfq1nRZF4yEaUTAO4qVp9dtY5UAdralw
	 16q0D/3yz4uRqsaD5eNStkC7XUFyF1x6tLtM9CwR7dLIecNyGc+nYkgJzweBZkEZJLU3J
	 bqiplhLa5ifl6VgIt0a8uyChBFqI0bUBZlNIz78CDp+qgKXIoRLkuDBiSyO3S40JAJg2R
	 7kqdrotSzeFZ2bJ8eIUO1e5cbH1yNoWMKcLogUzpa9Ck1zP+G2lFSJDMQ5+S9uczX/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=NWAd6FBg711Z6g4NQI10MvpoL3lJdLOgPA/RE28/1b4=;
	b=hJiCbazydU71lRUQVzhkqfPwytd8ixdxzEBpYN29jWzR8fRcJnpcI7k5U3pfi+IfWB38
	 YPedi/yx/kd+Tk1skdCG/eazvrzr/1yWVQ7jKPUjhJD060m4GS95/oL8XTugDGozA+ZaE
	 IFsxf8j9jMOi4czWpiGnSe/k8KETpBFgveoWZVvqXbj8iKSFU7qW2FDnh9DItOH5CA5h0
	 xkX4On94r47Mpza5xVzvx/nqTLrMMm42pBBKxP5XsshugDIASB5AuC5xBaO2LiPlveHB+
	 m/HMVvE9Sf8LWsbbfDHr2RBfN7MtqR0W3UujLUSOzmOvZ9KTieU0BK4NEkFgSimxgPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=bkw3GjD6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC2D606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC2D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=bkw3GjD6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8676605e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796850432; x=1797455232; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NWAd6FBg711Z6g4NQI10MvpoL3lJdLOgPA/RE28/1b4=;
        b=bkw3GjD69+4rLrWe8Ms3TgjT5rfrnTF95WZrKgdxQsj5mbLg2mvK5OV6z784HbrX+o
         qnPh0keUYLOrJXghT1xdJ4xkvX3kT5MW7c5NobOAz05qSl9BJTZbmHk9X8HOgB1kIlfp
         Y9PYEn7tSzEI0xGzD1C2Sb/8cxAfbcvESJiDh9T0lXPn8fYTabj4az8zTsyeaWdaIg1O
         plsSZU8fqeScjHJTn6vdo/U8VJi1SW7tLosEIx3UxUQTui2uDniPAwtNBK9Tp5N9RFTO
         D4pTcnVcKFxXw1FBMOLLwkrQrZYyvo0XE/zFzIRa6uvZ+PFMacZEuC4ngEi3UmI0y/W0
         FBzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850432; x=1797455232;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWAd6FBg711Z6g4NQI10MvpoL3lJdLOgPA/RE28/1b4=;
        b=KC7Y8tjCocXGSmCECE5WGOHD8pkS6yRmPMG7i+k2nZQdYbo/u0S+g0KwozrcfXc0/M
         ttIlqHeTRqaUWbwg6JFXmaV8I9v4BlQ8wkydmn/lPcjATcxc5SEawcnDIpMwapVjGd5F
         UNMqL/zUYn1HMvM/106OLz5k7VVjqg2OWQJu5pWq4bpGGNK1UsD6OxLv7p5mndgrxHt/
         QdMBNNYhYEW+co7CfuV17LccrtuUEdbSWZuO8zfqG0Ul4fbnX5UxK/f8Ab0Gp10bCyU1
         HSGT/cGeWLPGfWtmiihqaAf2hJqhylQJOkqDTIRyQqGUCHMuRmErzI679h+4GXai8695
         w2DQ==
X-Forwarded-Encrypted: i=1; AL+hErEw0EVkb9jFVP2ipLmKhOvA/yx/tsqRw/WQmuMrsmvOfwO5Lfp8VzTmsOnOLzK6v3IeMrYfHyJFu/wZgmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z97uoAWFyrPT8oMz0JVi8R0Q/GyUucpERaN5Rrl+8E+T50Hmn22
	S1kB/AiZ3B81wn4kJAMzLCSS5DoRLN2LMCog9ScM5V/jXRtCIjrqzuf5XNUWV7gM6w==
X-Gm-Gg: AZFdTZfChpW+VhNHIgEsNNVcl6FhAIuv4rQ6KwpquWZ/VKyqbDdDImcgBLfPVRdqzpy
	G6WkwIKvmoxfQBKULZtAhNq0GbaGMXAUft1FERMtJklwvvIU3bRZN6iX0t1ixLawf+r7OemwlrM
	PmDFmKf1EXZlKWyogwKym7HlTaDFfb+5VWx7m3daroBOUqmnBMzBF5u10VU7Z7/djK8hOugV+vf
	SUzE57wNj2xHqTpLncNuZ0S12+JWhSyDuhb+F3FzYRJW6Ta7JYpBWtlVlglmq6vi6yGLXYv0zfX
	HhVDjd/gJ8bmWMWuT+viPSA12dEM3mf2CT4TrUTlK4WgEcLIUBwONRVCLqyGRYj0wi/eEk3ygZE
	jfhVABk5aWwqPpvGdjq/xzIrWgZgmgBFyprsyFTzqkgLeRentvstbiMB6cVL/9P8gRmQzPDZt4m
	cJdBTVFKTFZjQhbxEAfqhUGcXtNp28Bx+QWSedN61YzgwrWnhMpdfQGKzBaE0IZOyS7atF2kPdv
	R5vWEhV3bxvFXykevW3dHWDODKrwulGr0oVlBvJ7Hky1MFR92PQ7iGWhxuEftPLLf5vSZmZb123
	nO6/1vN342J4NwR9cxc3/K9u3I1J+Q7KnfM=
X-Received: by 2002:a05:600c:3489:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bc0ecc4a9bmr66109365e9.3.1796850432382;
        Wed, 09 Dec 2026 13:07:12 -0800 (PST)
Received: from localhost ([151.241.171.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm9109920f8f.38.2026.12.09.13.07.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:07:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 22:07:05 +0100
Message-Id: <DNGIBDOGGC8Z.16UKVFUTCN5L6@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
 <179684248556.3148.15396036750255741868@kernel.org>
In-Reply-To: <179684248556.3148.15396036750255741868@kernel.org>

On Wed Dec 9, 2026 at 7:54 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 5 =C2=B7 Low: 5
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] umac_tx_timeout_task() checks only netif_running().
> - [Medium] The lockless TX producer/consumer protocol is missing CPU
>   memory barriers.
> - [Medium] umac_pcs_link_up() writes the forced speed/duplex bits and
>   BMCR_RESET in the same MII_BMCR write: mdiodev_modify(mdio, MII_BMCR,=
=E2=80=A6
> - [Medium] The MAC enable/disable sequencing is inconsistent with the
>   driver's own documented erratum and with its intended order.
> - [Medium] net: gxp_umac: missing TX doorbell write on drop paths in
>   umac_start_xmit()
> - [Low] The Signed-off-by chain of commit "net: ethernet: add HPE GXP
>   UMAC driver" is ambiguous.
> - [Low] GXP_UMAC in drivers/net/ethernet/hpe/Kconfig has a hard 'depends
>   on NET_NCSI', but NC-SI is optional for each instance.
> - [Low] The struct umac_priv comments on the mutexes understate what they
>   protect.
> - [Low] net: gxp_umac: redundant umac_free_rings() devm action causes
>   extra MAC resets
> - [Low] net: gxp_umac: NC-SI netdev registered with carrier initially on
>
> --
>
> net: ethernet: add HPE GXP UMAC driver
>
> This adds a driver for the UMAC Ethernet controller in the HPE GXP BMC
> SoC. It supports SGMII through an internal PCS modelled with phylink,
> NC-SI sideband management, and a NAPI/page_pool based RX path.
>
>> Co-developed-by: Jean-Marie Verdun <verdun@hpe.com>
>> Signed-off-by: Jean-Marie Verdun <verdun@hpe.com>
>> Co-developed-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> Signed-off-by: Georg Hackel <georg.hackel@9elements.com>
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>
> [Severity: Low]
> This isn't a bug, but the Signed-off-by chain is unclear. Georg Hackel's
> Signed-off-by has no matching Co-developed-by. It also comes before the
> sign-off of the From: author.
>
> Documentation/process/submitting-patches.rst treats a Signed-off-by
> without a Co-developed-by as a handler of the patch, not an author.
>
> Is a Co-developed-by missing for Georg Hackel, or is this meant to record
> a handler step?

A "handler" step.
>
>> diff --git a/drivers/net/ethernet/hpe/Kconfig b/drivers/net/ethernet/hpe=
/Kconfig
>> new file mode 100644
>> index 0000000000000..6375f03736441
>> --- /dev/null
>> +++ b/drivers/net/ethernet/hpe/Kconfig
>
> [ ... ]
>
>> +config GXP_UMAC
>> +	tristate "HPE GXP UMAC support"
>> +	depends on ARCH_HPE || COMPILE_TEST
>> +	depends on NET_NCSI
>
> [Severity: Low]
> Is the hard dependency on NET_NCSI needed? Each instance chooses NC-SI
> through the use-ncsi property. Every NC-SI call in gxp_umac.c is gated on
> umac->use_ncsi: ncsi_register_dev(), ncsi_start_dev(), ncsi_stop_dev() an=
d
> ncsi_unregister_dev().

Yes it is needed. The GXP SoCs come with two ethernet controllers,
one of which is NC-SI. I choose to make the MDIO buses a child nodes
of UMAC controller (for more clear ownership on the reset), and (as
mentioned in the cover) PHY UMAC needs to connect to the MDIO
bus that is owned by NC-SI controller (HW design).

>
> include/net/ncsi.h has stubs for when CONFIG_NET_NCSI is disabled. With
> this dependency, a board that only uses the dedicated PHY UMAC still has
> to enable NET_NCSI.

There are no boards that only use PHY UMAC. So this won't happen in=20
practice.

>
> ftgmac100 checks IS_ENABLED(CONFIG_NET_NCSI) at runtime instead of
> depending on it in Kconfig. Would that approach work here?
>
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/=
hpe/gxp_umac.c
>> new file mode 100644
>> index 0000000000000..4e417cb75720a
>> --- /dev/null
>> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
>
> [ ... ]
>
>> +struct umac_priv {
>
> [ ... ]
>
>> +	/* For UMAC_INTERRUPT */
>> +	spinlock_t lock;
>> +
>> +	/* For phylink ops */
>> +	struct mutex cfg_lock;
>> +
>> +	/* For MAC reset */
>> +	struct mutex reset_lock;
>
> [Severity: Low]
> This isn't a bug, but these comments don't cover everything the mutexes
> protect.
>
> cfg_lock is also taken in umac_set_rx_mode(). There it serialises mc_hash=
,
> promisc and the UMAC_CONFIG_STATUS read-modify-write. umac_tx_timeout_tas=
k()
> also holds it across the whole reinitialisation.
>
> reset_lock serialises MDIO transactions in umac_mdio_read() and
> umac_mdio_write() against the block reset in umac_drop_tx().
>
> Could the comments say this?
>

Already mentioned by Andrew, will adjust the comment.

> [ ... ]
>
>> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_devi=
ce *ndev)
>> +{
>
> [ ... ]
>
>> +	dma_wmb();
>> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
>> +
>> +	WRITE_ONCE(umac->tx_cur, cur + 1);
>
> [ ... ]
>
>> +static void umac_tx_done(struct net_device *ndev, int budget)
>> +{
>> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	unsigned int cur =3D READ_ONCE(umac->tx_cur);
>
> [ ... ]
>
>> +	while (done !=3D cur) {
>> +		idx =3D done % UMAC_MAX_TX_DESC_ENTRIES;
>> +		ptxdesc =3D &umac->tx_descs->entrylist[idx];
>> +
>> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
>> +		    UMAC_RING_ENTRY_HW_OWN)
>> +			break;
>> +
>> +		dma_rmb();
>> +		skb =3D umac->tx_skb[idx];
>> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
>> +				 DMA_TO_DEVICE);
>
> [Severity: Medium]
> Are CPU memory barriers missing between umac_start_xmit() and
> umac_tx_done()?
>
> In umac_start_xmit(), dma_wmb() orders the descriptor fields before the
> OWN bit store. Nothing orders the OWN bit store before
> WRITE_ONCE(umac->tx_cur, cur + 1).
>
> In umac_tx_done(), the tx_cur load and the ptxdesc->status load can also
> be reordered, because dma_rmb() comes after the status read.
>
> On a weakly ordered SMP system, NAPI on another CPU could see the new
> tx_cur together with a stale status. That status would be HW_OWN clear
> from the previous lap, or 0 after the memset() in
> umac_init_ring_descriptors():
>
> CPU A: umac_start_xmit()
>     WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
>     WRITE_ONCE(umac->tx_cur, cur + 1);
>
> CPU B: umac_poll()->umac_tx_done()
>     cur =3D READ_ONCE(umac->tx_cur);      /* new value */
>     READ_ONCE(ptxdesc->status)          /* stale status */
>     dma_unmap_single(...);
>     napi_consume_skb(skb, budget);
>
> Would this unmap and free an skb that the device has not sent yet, or
> dereference a NULL tx_skb[idx]? The BQL accounting would also be wrong.
>
> The only in-tree GXP DT describes a single Cortex-A9, so current hardware
> may not hit this. ftgmac100 has an smp_wmb() between the OWN bit write
> and the tx_pointer update for this case. Is a similar smp_wmb() needed
> here, paired with an smp_rmb() after reading tx_cur in umac_tx_done()?
>

Already mentioned by the "generic" sashiko run [1].

> [ ... ]
>
>> +static int umac_set_link(struct umac_priv *umac)
>> +{
>> +	u32 value;
>> +
>> +	umac_channel_disable(umac);
>> +	if (umac_wait_idle(umac, UMAC_STS2_IDLE_MASK)) {
>> +		netdev_err(umac->ndev, "MAC failed to stop\n");
>> +		return -EBUSY;
>> +	}
>> +
>> +	umac_resync_ring_ptr(umac);
>> +
>> +	value =3D readl(umac->base + UMAC_CONFIG_STATUS);
>> +	value &=3D ~(UMAC_CFG_GTX_CLK_EN | UMAC_CFG_TX_CLK_EN);
>> +	writel(value, umac->base + UMAC_CONFIG_STATUS);
>> +	udelay(2);
>
> [Severity: Medium]
> umac_channel_disable() writes 0 to the whole register:
>
>     writel(0, umac->base + UMAC_CONFIG_STATUS);
>     readl(umac->base + UMAC_CONFIG_STATUS);
>
> That clears GTX_CLK_EN, TX_CLK_EN, speed, duplex and promisc along with
> TXEN/RXEN, before umac_wait_idle() runs. Doesn't that make this clock
> gating step a no-op? It also means the idle wait runs with the TX clock
> already gated.

Hm indeed the the second write clearing the clock bits is redundant=20
after umac_channel_disable(). The sequence comes from the "old" code.=20
The point here though, is that both clocks are off for 2us before the=20
right one is enabled.

>
> This also doesn't match the erratum described in umac_drop_tx():
>
>     /*
>      * Disabling MAC when a transfer is in progress can leave it in a
>      * state where the first frame after re-enabling is lost. Thus reset
>      * here.
>      */
>
> umac_mac_link_down() clears TXEN/RXEN while TX and NAPI may still be
> active and descriptors may be in flight:
>
>     value &=3D ~(UMAC_CFG_TXEN | UMAC_CFG_RXEN);
>     writel(value, umac->base + UMAC_CONFIG_STATUS);
>
> The next umac_mac_link_up()->umac_set_link() then re-enables the channel
> without a reset. Going by that comment, is the first frame lost after
> each link flap that happens with TX in flight?

No. On link down we clear TXEN/RXEN and wait for idle, the rings are
kept, and umac_resync_ring_ptr() fixes up the ring pointers on link up.
The lost frame that I mention in the comment, happened when the MAC=20
was stopped under load and the rings were re-initialised afterwards.
So reset is only for the paths where rings are dropped anyways.
Will adjust the comment (to make it more explicit).

>
> If TX needs its clock to drain before it reports idle, could
> umac_wait_idle() time out in umac_set_link()? Every such link change woul=
d
> then return -EBUSY and trigger a full tx_timeout_task reset.

The MAC reports idle with the clocks gated, so umac_wait_idle() does
not time out there.

>
> The driver also disables the MAC in two ways: writel(0) in
> umac_channel_disable(), and a TXEN/RXEN read-modify-write in
> umac_mac_link_down(). Is that intended?

Both ways of disabling are intended. writel(0) is only used when the
MAC is idle or gets reset right after.

>
> [ ... ]
>
>> +static void umac_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_=
mode,
>> +			     phy_interface_t interface, int speed, int duplex)
>> +{
>
> [ ... ]
>
>> +	if (mdiodev_modify(mdio, MII_BMCR,
>> +			   BMCR_ANENABLE | BMCR_SPEED1000 | BMCR_SPEED100 |
>> +				   BMCR_FULLDPLX,
>> +			   bmcr | BMCR_RESET) < 0)
>> +		return;
>> +
>> +	if (read_poll_timeout(mdiodev_read, val, val < 0 || !(val & BMCR_RESET=
),
>> +			      UMAC_SLEEP_US, UMAC_TIMEOUT_US, true, mdio,
>> +			      MII_BMCR))
>> +		dev_err(&mdio->dev, "PCS reset timed out\n");
>> +}
>
> [Severity: Medium]
> Do the forced speed and duplex bits survive when BMCR_RESET is set in the
> same MII_BMCR write?
>
> IEEE 802.3 Clause 22 (22.2.4.1.1) says a soft reset returns the control
> and status registers to their default values. If the internal SGMII PCS
> follows that, the forced 10/100 speed would be lost. AN, which
> umac_pcs_config() cleared, could also come back on.
>
> umac_pcs_enable() uses the same pattern, but pcs_config runs afterwards
> and rewrites BMCR. Nothing rewrites it after umac_pcs_link_up().
>
> Resetting the PCS on every link-up could also break SGMII sync with the
> external PHY. The poll budget, UMAC_TIMEOUT_US (10 ms), is well below the
> 500 ms that Clause 22 allows, and a timeout is only logged.

Yes they do survive. Its common for Marvell PHYs. From drivers/net/phy/marv=
ell.c:
if (phydev->autoneg !=3D AUTONEG_ENABLE || changed) {
        /* A write to speed/duplex bits (that is performed by
         * genphy_config_aneg() call above) must be followed by
         * a software reset. Otherwise, the write has no effect.
         */
        err =3D genphy_soft_reset(phydev);
        if (err < 0)
                return err;
}

Resetting first and writing the bits afterwards would not work.

>
> [ ... ]
>
>> +	if (netif_device_present(ndev)) {
>> +		napi_disable(&umac->napi);
>> +		umac_irq_disable(umac);
>> +		err =3D umac_set_link(umac);
>> +		napi_enable(&umac->napi);
>> +		umac_irq_enable(umac);
>> +		napi_schedule(&umac->napi);
>> +
>> +		if (err)
>> +			schedule_work(&umac->tx_timeout_task);
>> +	}
>
> [ ... ]
>
>> +static void umac_tx_timeout_task(struct work_struct *work)
>> +{
>> +	struct net_device *ndev;
>> +	struct umac_priv *umac;
>> +
>> +	umac =3D container_of(work, struct umac_priv, tx_timeout_task);
>> +	ndev =3D umac->ndev;
>> +
>> +	rtnl_lock();
>> +
>> +	if (!netif_running(ndev))
>> +		goto unlock;
>
> [ ... ]
>
>> +	napi_enable(&umac->napi);
>> +	umac_irq_enable(umac);
>> +	napi_schedule(&umac->napi);
>> +
>> +	netif_trans_update(ndev);
>> +	netif_wake_queue(ndev);
>> +
>> +	mutex_unlock(&umac->cfg_lock);
>> +	rtnl_unlock();
>> +	return;
>> +
>> +fail:
>> +	netif_device_detach(ndev);
>> +	napi_enable(&umac->napi);
>> +	mutex_unlock(&umac->cfg_lock);
>> +unlock:
>> +	rtnl_unlock();
>> +}
>
> [Severity: Medium]
> Can the interface end up running while detached?
>
> umac_tx_timeout_task() only checks netif_running(), and its success path
> never calls netif_device_attach(). Two callers queue the work, and neithe=
r
> holds rtnl: umac_tx_timeout(), and umac_mac_link_up() when umac_set_link(=
)
> fails.
>
> While run #1 waits in rtnl_lock(), the work counts as running. A second
> schedule_work() therefore queues it again:
>
> run #1: umac_init_hw() or umac_set_link() fails (umac_wait_idle() timeout=
)
>         -> fail: netif_device_detach(), napi_enable()
> run #2: netif_running() is still true
>         -> success path enables NAPI/IRQs, calls netif_wake_queue()
>         -> __LINK_STATE_PRESENT stays cleared
>
> After that, umac_mac_link_up() skips umac_set_link() because the device
> is not present. The core also skips rx-mode updates, and dev_watchdog
> ignores non-present devices.
>
> On a later link flap, umac_mac_link_down() clears TXEN/RXEN, and the next
> link-up never re-enables the channel. The interface then stays dead until
> an administrative down/up, where umac_stop() calls netif_device_attach().
>
> Should umac_tx_timeout_task() also check netif_device_present(), or
> re-attach the device on success?

Already mentioned by generic sashiko run [1].

...


>> +static netdev_tx_t umac_start_xmit(struct sk_buff *skb, struct net_devi=
ce *ndev)
>> +{
>> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	struct device *dev =3D &umac->pdev->dev;
>> +	struct umac_tx_desc_entry *ptxdesc;
>> +	unsigned int cur =3D umac->tx_cur;
>> +	unsigned int idx;
>> +	dma_addr_t dma;
>> +
>> +	if (unlikely(cur - READ_ONCE(umac->tx_done) >=3D
>> +		     UMAC_MAX_TX_DESC_ENTRIES)) {
>> +		netif_stop_queue(ndev);
>> +		netdev_warn_once(ndev, "Tx Ring full when queue awake!\n");
>> +		return NETDEV_TX_BUSY;
>> +	}
>> +
>> +	if (skb_put_padto(skb, ETH_ZLEN)) {
>
> [Severity: Medium]
> Can the drop paths in umac_start_xmit() leave earlier packets of a
> batch in the ring without a doorbell?
>
> The UMAC_RING_PROMPT write at the end of umac_start_xmit() is skipped
> while netdev_xmit_more() is true and the queue is not stopped. It
> relies on the last skb of the batch to ring the doorbell.
>
> The function returns NETDEV_TX_OK without reaching that writel() if
> the last skb hits any of these paths:
>
> - skb_put_padto() fails
> - the frame is longer than UMAC_MAX_FRAME_SIZE
> - dma_mapping_error() fails
>
> The descriptors queued earlier in the batch then have
> UMAC_RING_ENTRY_HW_OWN set, but the hardware is never prompted. Those
> packets stay in the ring until something else writes
> UMAC_RING_PROMPT. On an otherwise idle link that could take an
> arbitrary amount of time.
>
> An oversized frame from an AF_PACKET socket or a DMA mapping failure
> is enough to hit this. Should the drop paths share an exit label? That
> label would do the same !netdev_xmit_more() ||
> netif_xmit_stopped(txq) check and ring the doorbell before returning.

Also already mentioned by generic sashiko run [1].

>
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	if (unlikely(skb->len > UMAC_MAX_FRAME_SIZE)) {
>> +		dev_err_ratelimited(dev, "send data %u bytes > %u\n", skb->len,
>> +				    UMAC_MAX_FRAME_SIZE);
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		dev_kfree_skb_any(skb);
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	dma =3D dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
>> +	if (unlikely(dma_mapping_error(dev, dma))) {
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		dev_kfree_skb_any(skb);
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	idx =3D cur % UMAC_MAX_TX_DESC_ENTRIES;
>> +	umac->tx_skb[idx] =3D skb;
>> +	umac->tx_dma[idx] =3D dma;
>> +
>> +	ptxdesc =3D &umac->tx_descs->entrylist[idx];
>> +	ptxdesc->dmaaddress =3D cpu_to_le32(dma);
>> +	ptxdesc->count =3D cpu_to_le16(skb->len);
>> +	ptxdesc->cksumoffset =3D cpu_to_le32(0);
>> +
>> +	skb_tx_timestamp(skb);
>> +	netdev_tx_sent_queue(txq, skb->len);
>> +
>> +	dma_wmb();
>> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
>> +
>> +	WRITE_ONCE(umac->tx_cur, cur + 1);
>> +	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
>> +			     UMAC_MAX_TX_DESC_ENTRIES / 4);
>> +
>> +	if (!netdev_xmit_more() || netif_xmit_stopped(txq))
>> +		writel(0, umac->base + UMAC_RING_PROMPT);
>> +
>> +	return NETDEV_TX_OK;
>> +}
>> +

...

>> +
>> +static const struct of_device_id umac_of_matches[] =3D {
>> +	{ .compatible =3D "hpe,gxp-umac" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, umac_of_matches);
>> +
>> +static struct platform_driver umac_driver =3D {
>> +	.driver	=3D {
>> +		.name    =3D DRV_NAME,
>> +		.of_match_table =3D umac_of_matches,
>> +	},
>> +	.probe   =3D umac_probe,
>> +};
>> +
>> +module_platform_driver(umac_driver);
>> +
>> +MODULE_AUTHOR("Michal Gorlas <michal.gorlas@9elements.com>");
>> +MODULE_DESCRIPTION("HPE GXP UMAC driver");
>> +MODULE_LICENSE("GPL");
>
> [Severity: Low]
> Is the carrier meant to be on for an NC-SI instance before its first
> open?
>
> A freshly allocated net_device has __LINK_STATE_NOCARRIER clear. For
> the PHY instances, phylink_create() calls netif_carrier_off(). For
> NC-SI, umac_setup_phy() returns before reaching that point, and
> nothing else clears the carrier before devm_register_netdev().
>
> The NC-SI netdev is therefore registered with netif_carrier_ok() true.
> On the first open, the netif_carrier_on() in umac_open() is a no-op
> and emits no carrier event. After any umac_stop(), the carrier is off,
> so a later open goes through a real off-to-on transition.
>
> A freshly probed NC-SI instance therefore behaves differently from the
> PHY instances, and from the same NC-SI instance after a down/up.
>
> Would calling netif_carrier_off(ndev) before devm_register_netdev()
> for the NC-SI case give a consistent initial state?

Also already mentioned by the generic sashiko run [1].

>
> [Severity: Low]
> Does umac_free_rings() have anything to free when it runs as a devm
> action?
>
> umac_alloc_rings() only allocates tx_descs and rx_descs, and it uses
> dmam_alloc_coherent(), so devres already releases them. The page_pool,
> rx_page[] and tx_skb[] only exist between umac_open() and umac_stop().
> Both umac_stop() and the umac_open() error paths already call
> umac_drop_tx() and umac_destroy_page_pool().
>
> umac_free_rings() still calls umac_drop_tx() on every probe failure
> after this point. That waits up to UMAC_TIMEOUT_US for the MAC to go
> idle. It then asserts and deasserts the MAC reset with a 10-20 ms
> usleep_range(), and finally walks the empty TX and RX arrays.
>
> One trigger is each -EPROBE_DEFER from umac_setup_phy() while the PCS
> MDIO bus is not available yet, for example when the PCS sits on the
> other UMAC instance's bus. On unbind, the MAC is reset a second time
> after umac_stop() has already done it.
>
> Nothing breaks, because page_pool_destroy() accepts NULL. Could this
> action be dropped? If the intent is to leave the MAC quiesced on
> remove, would an action that only calls umac_channel_disable() be
> clearer?

Also already mentioned by the generic sashiko run [1], will drop
umac_free_rings().=20

[1] - https://lore.kernel.org/all/DNFH769M8WP6.1EM1J2EOVNSP5@9elements.com/

pw-bot: cr

