Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439164;
	b=gSRAwMCqWCDfWcHyqrpQLlSCmwhY0mDa62dOYcTLoVA9Fbc2KwzfBaXrPNzco8E5oJSO
	 HkhRescSNbOVtl1fOgIBqeb8fdGxyLuXUptVTIDOxc3Y5YTWnTi87awWDQOzTyspQWQCU
	 vj7NwPMS8WnCw771sP/YiQ7zgI5sDrnthcxJmhXFhctfYCYAheNexvWYvBN8SOQXCg9ae
	 g1Az6WZWT4WCOUwLtomnrMh5Ply8lU5ExuJ2EADnsmOqh7OHLEuKlvlAk3oweFW8leZMc
	 YOagSkM9B5jM/zvnbd2IcR86WmFZVWklG71Id6472QWi3GvAG8Px2taM8GYMqAtdQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=jNn+xo0d7hvu+gshRoBwG+53M7LL1251WvSvupgo8Tg=;
	b=yYofdOiNjDStCSr0tA1FWCUzQ/IvhUTBWnmBFt60KquTdVp0OMwphVa4TjVLUTw/OCRe
	 CAkMUv78CYxaVnMt2Z+ZkO8X8dBDCvEHCOO3GydGgwJbkhhHRP7non9m17xZBOOxwhJ48
	 m1wxljfguwhuTAtU9/a0nvmQMf5kr160MMPsH2WW6xfM5ZakhaafAyYKE3DA907THAJa2
	 gesG955n50pLtfVryIgXOjM/HZAGuKKKP2k0ycJbGZakiPLav9pJYOvvc6tmKQmpqc4yR
	 OJxopeLX0UUAqMzD11VL8DhkgDUPK8q8tQlVDD3LUZR0aAX8jGa9rMfxlBvAnpMufXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AFPatZP3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C95E606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C95E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AFPatZP3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1544647f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797439162; x=1798043962; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jNn+xo0d7hvu+gshRoBwG+53M7LL1251WvSvupgo8Tg=;
        b=AFPatZP3QnbQSNDZEGMtBeIUDx9LNg7Xgd5jnHynR4NHT6JZLpZ/d2j8diVdqGlzMT
         u7me1G+l4/7GmynJ3ssGw7zuGv34rUVG/Th6YAmRq0Ff8uJYZyDNRkwfAohgIH9HXcRm
         SW4cCFUyGfffDZhxcmQRN6q/UIPDxfhW2Zy5yfR1luSY3MaJ7zg6hgztM3BtWKDUNTp5
         ZUQRol02UhdOwIa8VSsqRMDiJ5I6qFbWHKL9UqBkvjjiP+ZYEJyOvXdqldB2shxlOcLi
         3KaWaoyUwsO0lBnukFYDGQDxrUYfcw51zM130ApWQ/UDVIFxPpvHq7pfHPwIeNfSLNxG
         t4mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439162; x=1798043962;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNn+xo0d7hvu+gshRoBwG+53M7LL1251WvSvupgo8Tg=;
        b=xTdjztExYh/nxg8Q7QGMaG2Do1lDIN/oz6Zl3MRes/uKOv4H4gw5kaeV9prupMdJgR
         3Sa6fplD0nxyfIIPROudTfFkszD7XegAsai19q7VxEm/kZGVF307MJPceitpAmNWsy+E
         ItfcXuGljyBIuMzfbGRu00CRmz5OGq0ZpoGKYqnkX6ukYP49BkhCzi8shZ6zRR8Tb9bX
         5lR3E4ljvOyPNQnLWHdv4kI5AE4yZq0b7/0rmH+GMNiwXfP6MllWGFJj3qZfKuaLtorS
         zTsnjIfs7o3sA2nzOioU8Bg1gTPJY7aRvp4vKowljo2AYTs2Du6QauEBkKGq8CDOwoCT
         H8/Q==
X-Forwarded-Encrypted: i=1; AL+hErHU9t5+LMZ5lt2K0eAOQkazLKxZcUOlwb6dx7dM3/q/zkqq4gLN6ADj+b1OZb/A0HoRURLNiItLJsqY+YY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnFAc1VPiOo29QnCDVJ41yOBHIFCmnlW8+BQgWk3DUpb5/IH3K
	RS9K+p5xx9PX+Nm/imNqjhBlxXeuDlMydtVLNV8hNaB3x/HKoCq8A6c6rZAD53Krow==
X-Gm-Gg: AZFdTZd+jLovDOU6Ah9M5tjn64E9OEr9FgGlOGl3pFqsgfNHN/VdRL6whIcLp/bcoLg
	JsGOKwvo/NPqF0KVC/bTmCx77nKhLW1rclibtaHw3FNItj1kGxL/3mZuv8SMGhWAmbMW3TLmQAY
	qnojBBVOq42cIKK+K0B1pe4o25V0WkygBtHU7fhRoJ631wq5yQwI5nVtrmQo7iChHb3gjdcyaFv
	FP6kRF8nosWYDvY7TRb49u8r9D7YiInHRxY7P5whz5pTK9aYW1qCxP7kxFPiRvBffQoqYTJWYlX
	y2UfX2sa90BZ4erwlERl7+t1cVDAA9izbAvXhpEiJdZ7RSRRF4oVBPNQYQDLEHsBcTtnn8tR48M
	4SZMvQUPC4lCb88KKO8DrK+iDWzJ45EmGNFCDyQY9VmJw4QanZNLfFPY028zgvfKKluyyCZ4ojh
	gJP6nmilzMkQftGLJZZNEUp4smkhtcwfMoYhG9CV8H519TH1JR8g75hNF2S4XKIN/Q4JUf71KNO
	qtb2TGgMSd5CP2lFNuP/XWOeBio1C74/YtMuOLaxCrQFxhfcP682q8iyDfdup6ErGAIZocnmAT7
	uod6tpvu7uWfrFjh14Gc83VY5wTSivjAJDBouXeDB4V/ZRK/25j5QnA=
X-Received: by 2002:a5d:5e0d:0:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4ea7a7921f5mr4825510f8f.4.1797439161537;
        Wed, 16 Dec 2026 08:39:21 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm6586081f8f.24.2026.12.16.08.39.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:39:21 -0800 (PST)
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
Date: Wed, 16 Dec 2026 17:39:18 +0100
Message-Id: <DNMB067MVUWR.XQHRJX8CDZ69@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-4-8197af91cffb@9elements.com>
 <179743125858.3136.2116510029976271090@kernel.org>
In-Reply-To: <179743125858.3136.2116510029976271090@kernel.org>

On Wed Dec 16, 2026 at 3:27 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 4 =C2=B7 Low: 3
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The two UMAC instances share hardware through a reset line,
>   and the driver does not handle what happens after one instance resets=
=E2=80=A6
> - [Medium] umac_pcs_link_up() (gxp_umac.c:778-812) writes the forced
>   speed/duplex bits, clears BMCR_ANENABLE and sets BMCR_RESET in a=E2=80=
=A6
> - [Medium] net: hpe: missing memory barriers on lockless TX ring indices
> - [Medium] net: hpe: raw netif_stop_queue() on full TX ring in
>   umac_start_xmit()
> - [Low] The comment on umac_priv::cfg_lock (gxp_umac.c:69-73) says the
>   lock is "For UMAC_CONFIG_STATUS, UMAC_RING_PTR,=E2=80=A6
> - [Low] net: hpe: missing direct linux/iopoll.h include in gxp_umac.c
> - [Low] net: hpe: NC-SI net_device registered with carrier initially on
>
> --
>
> net: ethernet: add HPE GXP UMAC driver
>
> This adds an Ethernet MAC driver for the two UMAC instances in the HPE GX=
P
> BMC SoC. One instance serves the dedicated management port through an
> SGMII PCS and an external PHY, and the other serves NC-SI. The driver use=
s
> phylink with a PCS, NAPI with a page_pool backed RX ring, and supports
> multicast hash filtering and promiscuous mode.
>
>> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/=
hpe/gxp_umac.c
>> new file mode 100644
>> index 0000000000000..c9bcdfb9c7a9f
>> --- /dev/null
>> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
>> @@ -0,0 +1,1407 @@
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
>> +	/*
>> +	 * For UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc,
>> +	 * mc_hash, UMAC_MC_ADDR_FILT_{LO,HI}, and the TX recovery sequence.
>> +	 */
>> +	struct mutex cfg_lock;
>
> [Severity: Low]
> This doesn't cause a functional problem today, but is this comment
> accurate? Several paths access these registers and fields without taking
> cfg_lock:
>
> umac_open()
>   umac_init_hw()
>     umac_channel_disable()        /* UMAC_CONFIG_STATUS */
>     writel(0, umac->base + UMAC_RING_PTR);
>     writel(umac->mc_hash[0], umac->base + UMAC_MC_ADDR_FILT_LO);
>     writel(umac->mc_hash[1], umac->base + UMAC_MC_ADDR_FILT_HI);
>   if (!err && umac->link)
>     umac_set_link()               /* RMW of CONFIG_STATUS and RING_PTR */
>
> umac_stop() and the cleanup path in umac_open() also write
> UMAC_CONFIG_STATUS through umac_channel_disable() without the mutex.
>
> Right now this is safe for two reasons. ndo_open, ndo_stop and
> ndo_set_rx_mode_async are all serialized by rtnl. Also,
> umac_mac_link_up() and umac_mac_link_down() cannot run before
> phylink_start() or after phylink_stop().
>
> Could the comment state those conditions? A later change that relies on
> cfg_lock alone, such as calling phylink_start() earlier in umac_open(),
> would let umac_mac_link_up() race with umac_init_hw() and umac_set_link()
> on UMAC_CONFIG_STATUS.
>
> [ ... ]
>
>> +static int umac_drop_tx(struct umac_priv *umac)
>> +{
>> +	int ret;
>> +
>> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
>> +
>> +	/*
>> +	 * With MAC stopped under load, and rings are re-initialised
>> +	 * afterwards, the first frame after re-enabling may be lost.
>> +	 * Thus reset on every path that drops the rings.
>> +	 */
>> +	mutex_lock(&umac->reset_lock);
>> +	ret =3D reset_control_assert(umac->rst);
>> +	if (!ret) {
>> +		usleep_range(10000, 20000);
>> +		ret =3D reset_control_deassert(umac->rst);
>> +	}
>> +	mutex_unlock(&umac->reset_lock);
>
> [Severity: Medium]
> Can this reset disturb the PCS used by the other UMAC instance?

I have checked on the board, w. iperf traffic (on phy link, with forced=20
100 and 10mbs), repeateadly restarting NC-SI port does not disturb=20
the traffic. So, no.

>
> The binding says the reset line "also includes UMAC's MDIO controller".
> The binding commit says "The PCS sits on the NC-SI UMAC's MDIO bus, which
> shares that UMAC's reset".
>
> In the binding example, the dedicated port's int_pcs0 sits under the NC-S=
I
> UMAC's mdio node. umac_setup_phy() binds the dedicated port to it and add=
s
> a device link to umac->pcs_phy->bus->parent.
>
> umac_drop_tx() runs on every ndo_stop, every failed ndo_open and every TX
> timeout recovery. On the NC-SI netdev, for example after an "ip link set
> down" or an NC-SI TX timeout, this path:
>
> umac_stop() / umac_tx_timeout_task() / umac_open() error path
>   umac_drop_tx()
>     reset_control_assert(umac->rst)
>
> resets the MDIO block that hosts the dedicated port's PCS. reset_lock onl=
y
> keeps MDIO transactions out of the reset window. Nothing reprograms the
> PCS afterwards.
>
> The dedicated port reports LINK_INBAND_DISABLE and pcs.poll is not set. S=
o
> phylink only calls umac_pcs_link_up() again when the external PHY link
> changes.
>
> Suppose the reset also clears the PCS registers. Wouldn't the PCS then go
> back to its default BMCR, with ANENABLE set and the default speed? Phylin=
k
> and the MAC would keep the old resolved speed and duplex, and the
> dedicated port would stay broken until its PHY link flaps.
>
> I couldn't confirm from the tree whether the PCS register state itself is
> in this reset domain. The commit message also doesn't mention this
> coupling between the two instances.
>
> [ ... ]
>
>> +static void umac_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_=
mode,
>> +			     phy_interface_t interface, int speed, int duplex)
>> +{
>> +	struct mdio_device *mdio =3D pcs_to_umac(pcs)->pcs_phy;
>> +	u16 bmcr;
>> +	int val;
>
> [ ... ]
>
>> +	if (duplex =3D=3D DUPLEX_FULL)
>> +		bmcr |=3D BMCR_FULLDPLX;
>> +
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
> [Severity: Low]
> umac_mdio_op() and umac_wait_idle() call readl_poll_timeout(), and
> umac_pcs_enable() and umac_pcs_link_up() call read_poll_timeout(). Both
> macros come from linux/iopoll.h, but the driver never includes it.
>
> The driver builds today only because linux/phy.h happens to pull in
> linux/iopoll.h. Could the driver include linux/iopoll.h directly? That
> way a later cleanup of the includes in phy.h won't break it.
>
> [Severity: Medium]
> Do the forced speed and duplex bits survive this write? The new speed and
> duplex, the cleared BMCR_ANENABLE and BMCR_RESET all go out in one MII_BM=
CR
> access. IEEE 802.3 clause 22.2.4.1.1 says that setting bit 0.15 returns
> the control and status registers to their default values.

Yes it survives, already mentioned and answered.

>
> On a PCS that follows that strictly, the reset could drop the forced spee=
d
> and duplex, plus the MII_ADVERTISE value that umac_pcs_config() wrote
> earlier. The PCS would then run at its default speed or with autoneg
> enabled. Meanwhile umac_set_link() sets GIGABIT_MODE or TX_CLK_EN and
> FULL_DUPLEX on the MAC for the resolved speed. With LINK_INBAND_DISABLE,
> these forced bits are the only thing that sets the PCS speed.
>
> Many PHYs latch the bits written together with the reset, and
> umac_pcs_enable() relies on the same pattern. Is that confirmed for the
> GXP PCS? If it isn't, would it be safer to do the reset first and write
> speed and duplex after it completes?
>
> Separately, the poll condition stops on val < 0, and nothing checks val
> afterwards. umac_pcs_enable() does check this after its own poll:
>
> 	if (value < 0)
> 		return value;
>
> Here a failed MDIO read counts as reset complete and nothing is logged.
> Should that case be reported too?
Sure, will add the check.
>
> [ ... ]
>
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
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		goto kick;
>> +	}
>> +
>> +	if (unlikely(skb->len > UMAC_MAX_FRAME_SIZE)) {
>> +		dev_err_ratelimited(dev, "send data %u bytes > %u\n", skb->len,
>> +				    UMAC_MAX_FRAME_SIZE);
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		dev_kfree_skb_any(skb);
>> +		goto kick;
>> +	}
>> +
>> +	dma =3D dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
>> +	if (unlikely(dma_mapping_error(dev, dma))) {
>> +		DEV_STATS_INC(ndev, tx_dropped);
>> +		dev_kfree_skb_any(skb);
>> +		goto kick;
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
>
> [Severity: Medium]
> When umac_start_xmit() finds the ring full it calls netif_stop_queue()
> and returns NETDEV_TX_BUSY. It skips the barrier and recheck that
> netif_txq_try_stop() does. Can that lose the wakeup?
>
> The comment in include/net/netdev_queues.h says the lockless helpers
> do not prevent false wakeups on a full ring, and this branch handles
> exactly that case. Suppose umac_tx_done() runs on another CPU between
> the tx_done check and netif_stop_queue(). It reaps every outstanding
> descriptor and advances tx_done. In netif_txq_completed_wake() it sees
> the queue still awake, so it doesn't wake it. umac_start_xmit() then
> stops the queue with nothing in flight.
>
> No completion interrupt will arrive to restart the queue. TX stalls
> until the watchdog calls ndo_tx_timeout after the default 5 seconds,
> and umac_tx_timeout_task() then resets the whole MAC.
>
> Could this branch use netif_txq_try_stop(txq, umac_tx_avail(umac),
> UMAC_MAX_TX_DESC_ENTRIES / 4) instead? It would then return
> NETDEV_TX_BUSY only if the queue really stays stopped. Hitting this
> needs an SMP system, and the in-tree GXP dtsi describes a single CPU.
> But the rest of the TX path already uses the lockless
> netif_txq_*() helpers, and this branch is the one place that bypasses
> them.

Already mentioned and answered.
>
> [Severity: Medium]
> Are tx_cur and tx_done ordered strongly enough for the lockless
> handoff between umac_start_xmit() and umac_tx_done()?
>
> In umac_start_xmit(), the dma_wmb() sits before the HW_OWN status
> store. It orders the descriptor fields against the status for the
> device, but nothing orders the status store against the WRITE_ONCE()
> of umac->tx_cur that follows it. In umac_tx_done(), the READ_ONCE() of
> tx_cur and the READ_ONCE() of the status are not ordered either.
>
> So umac_tx_done() on another CPU could see the new tx_cur together with
> the stale status of the reused slot. That slot still has HW_OWN clear
> from its previous completion. umac_tx_done() would then call
> dma_unmap_single() and napi_consume_skb() on an skb that the MAC is
> about to DMA from.
>
> The other direction looks similar. umac_tx_done() reads tx_dma[idx]
> and stores NULL into tx_skb[idx], then publishes tx_done with a plain
> WRITE_ONCE(). The smp_mb() reached through netif_txq_completed_wake()
> only runs after that store. umac_start_xmit() reads tx_done with
> READ_ONCE() and then overwrites tx_skb[idx], tx_dma[idx] and the
> descriptor. If the NULL store lands after the new skb pointer, the
> skb is leaked. The next completion of that slot then dereferences
> skb->len through a NULL pointer.
>
> The only GXP dtsi in the tree describes a single Cortex-A9, so this
> may not be reachable on current hardware. Still, the driver is written
> as a lockless SMP ring and builds with CONFIG_SMP=3Dy. Would
> smp_store_release() and smp_load_acquire() on both tx_cur and tx_done
> cover this? They compile down to barrier() on !SMP builds.

Already mentioned and answered.

>
...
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
> On the NC-SI instance, is the carrier ever turned off before the
> netdev is registered?
>
> alloc_etherdev leaves __LINK_STATE_NOCARRIER clear, so a new netdev
> starts with carrier on. The dedicated port gets the carrier cleared
> because phylink_create() calls netif_carrier_off(). With use_ncsi set,
> umac_setup_phy() returns before phylink_create(), and
> ncsi_register_dev() doesn't touch the carrier either.
>
> So after probe, the NC-SI netdev reports carrier up through
> ethtool_op_get_link() while it is still administratively down. On the
> first open, the netif_carrier_on() in umac_open() is then a no-op, and
> no carrier transition is signalled. After one down/up cycle the state
> is consistent again, because umac_stop() calls netif_carrier_off().
>
> Would it make sense to call netif_carrier_off(ndev) on the NC-SI path
> before devm_register_netdev()? ftgmac100 reaches that state through
> the fixed PHY it attaches before register_netdev().
