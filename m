Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899927;
	b=A+DmYXyav32VsgDjH3vMM81sxV5virNBQ7nlZ4FMo9PGhVtwnrBIA45oa1Lq5V55I+e4
	 Ok1JvzpRauFaeTHOYjlth23p2N/j6z/qubXfAaM4rLhyaDIOzxGYKT9bx0ztkqJt+g/eq
	 Y9myrsfka0PIdTNrN9LfburhH1clf805m0gTGkjTnCm3XU0eibz1ypVv3PMW4esRu92+T
	 rWklLRXTF+Ulie3uXCHU8HAEjyfloM0WNSR52x+lcd4DLTmO0in8QenPFk/NXMG0qRvox
	 ILQzq/GTArI4QGw4r6sMJqVoEVTbSt8XD4yKoarkM++Py+jSfayp9oEgvJL9W2UyOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
	b=MrXw6ET7P7EOf+38/5O3E6qAODun1ktlS/V6pSggF1czJwJUO/Cnngf/C8Bl+BCUYINw
	 S1GatTvjlTGfVyUWq+YKMNmVaGkERU3dFjXo13D6kTreBUZsDX/SU1jMmIMTmfd1qRnyu
	 m72RV+bZGPuCZZcv8YZ/6lekS7lV8ePvrslCuAEt7ea54VsVlkpE8OfNR68eCliKiftnc
	 LmLJp4oZ5eG5RhC3WH7oMnJiYJl2s3rHgkFkUmWDRr3haBAsuL9luQ9AAZEkMQaheLBLz
	 2pIJbBhLBwgTDnFdCKkOslV0jbistiJuSVXd/93yUfCkftfG+e0Uvoc0KnJcOd8k9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="DBm/cl+z";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F195606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F195606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=DBm/cl+z
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso182187a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797899920; x=1798504720; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
        b=DBm/cl+zC2epO2Mh0tfafc92pckCvUOux1pMh/DHn1ksy8pJa65uDjilTmHKZzoXfC
         VrokC0F2gnxri0wPo4V+UR9heu/DimYXGEf7aDmeGgYVDtNO+fWHE1y7U4whHTASITQ2
         Ds/SAuVkBXwKmgxAXMPo2HsyUhDPkcYuniWw4zydkdc85DRnQzZL7BlztsBWw+k+ztJb
         W1TZK/i44HZjIEvy8cufg+/DAEy+YNwjvmZ7OIWkT8GgZHaQ19LDWqN5tpyocIv/XrOt
         fz3eZSYQGHPY9WCE9UUxKZYkGBoBchSlOr7d24ubQoj2bKE5ywxzrPl6Q0c96btcgFVd
         GCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899920; x=1798504720;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
        b=GvWc0+gY1dPX9YGFNjsQO1BQsDuWUhuMRWRtkX+dqUxxI2nA5IJbeUkRG1v/RVeBTH
         zIGVbNKZpn4DZwmI2KXqoXVYh937wFIa0d7N1iYHNt4uNTdfCVbdHrZLM7wrr+oALxLB
         bHxUFdyO8pz6Jyfs2f7RajYNHdGfaD3SpyCeyNKuUoT8KWNe/IsXBCwuX2v95mdD4cX4
         HZ9Qq0AGxmi6nQwJwCWcDJDiheHsHlTw1VR3L25uoPgKZwKbVxgm7+PDbofzP/ov/wgX
         fbmsLjm1QJMYR1u6x0sEDq+oM9rxXoQe8gqj6JhchnHWflsJSla6w7w+PoQP48ZuuUz7
         Y9+w==
X-Forwarded-Encrypted: i=1; AL+hErGPWXVQS61d01DsCjNyk3oQyJkqCDEJV+gV+uKMvyzV6qbz0Ga33Z/Ggwal1k/QBsldgMJ0AymddpV6EtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRkDNCHgySAgTAbBzHfq67lXLD8XfjeKLWxK+d/xlVEDlEvo1i
	JbM+hfTiuqtiZj7gxbwJR1zXaPxrglexIs/4Bia69rL1E2WB+KwAHK7zn0zEZmEXrA==
X-Gm-Gg: AZFdTZcK9rFNEHKMgCNJ0W3fXv8VaGBrPZ2OMP3ZAQH2O1bUXReEzFmhARzZQssPutQ
	bTUbCcSsLcfAAjRopTNb3pw6M1DP0thu1jTfX1dYJAGN2oP0aaak+8dk71dqbDsW7GS9y6HdMWL
	X0f2BUuwTz2aIUVBCFrS/yVhENGse/oIXOd7RR6KKINKA+UujPKmu03VJiw+hb6TJxl27vqzWDC
	Hp9lfvu4pvoqe+hG6Wolr2nmYMjvFkXEyttzIR2ybS4ucCrM30k3EgzaisFlmrHeg3FdXymx7F4
	pzzhJ0qgBKmYO1OH1NMqSlAf+B6akr29hZdEC5a1R9UKrINHVWwG15IM6WIM5+AO2nLln6p841n
	9CJ0MPDJlAIkkWnzo8sDQISTvEF95Ap7FQJPH4TVNmCmzd5c37qEw+YH9D7LNHxIewVxx6QDf9J
	41UO5AdGZudBXakBg6HMXLZ/u2pOOa8IA6FVqjGBd9A5vYLljaOHuOFGrQ0Sm7b/uWvJgxZ+CA2
	jTfdPgxITVorGwA5UxgYrXozbDu3ta35LPiLkekAw/6+yrJpjlOj8itRKgI7RYABVagWMyGThpx
	tVkZxKXnv5cuVLyMD3qBjrW3y5JIY7B8MOO/pIbKNj9S55J3ElB5ZH4n1/qXDwfdiVgVbQ==
X-Received: by 2002:a05:6402:13d5:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6d2ff5e4c19mr167058a12.14.1797899920306;
        Mon, 21 Dec 2026 16:38:40 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm2117899a12.11.2026.12.21.16.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 16:38:39 -0800 (PST)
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
Date: Tue, 22 Dec 2026 01:38:38 +0100
Message-Id: <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
In-Reply-To: <179787964766.3147.16663954144813611385@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
...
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
> Can this reset break the SGMII PCS that the other UMAC instance uses?
>
> The hpe,gxp-umac binding says the reset line "also includes UMAC's MDIO
> controller". It also says "The internal SGMII PCS used by the
> PHY-connected UMAC sits on the NC-SI UMAC's MDIO bus, which shares that
> UMAC's reset."
>
> umac_drop_tx() runs from umac_stop(), from the umac_open() error paths
> and from umac_tx_timeout_task(). So a normal "ip link set <ncsi-if>
> down", or a TX timeout on the NC-SI interface, pulses the reset that
> covers the bus hosting the peer's PCS.
>
> Nothing tells the PHY-connected instance that the reset happened. That
> instance writes its PCS (BMCR, advertisement, forced speed/duplex) only
> from umac_pcs_enable(), umac_pcs_config() and umac_pcs_link_up().
> umac_pcs_inband_caps() returns LINK_INBAND_DISABLE and pcs.poll isn't
> set, so phylink runs those again only when the external PHY link changes.
>
> umac_setup_phy() adds a device link, but it only covers bind/unbind
> ordering:
>
> 	if (umac->pcs_phy->bus !=3D umac->mii_bus &&
> 	    !device_link_add(&umac->pdev->dev,
> 			     umac->pcs_phy->bus->parent,
> 			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
>
> If the reset also clears the PCS registers, would the management port
> keep reporting carrier at the old speed? Its PCS would stay at reset
> defaults until the external PHY link flaps.

It does not clear PCS regs. In the previous revision there was the same rem=
ark,
and I have checked that case on the board.

>
> reset_lock does serialize MDIO cycles against the reset, so MDIO access
> itself looks safe. The question is only about the PCS register state,
> and I couldn't confirm that from the binding or the code.
>
> The commit message describes the two instances as independent and
> doesn't mention this coupling. Only the binding patch mentions the
> shared reset.

It is documented in the commit msg for the bindings, and in the bindings
description. I think it is fairly enough.

>
> The GXP_UMAC Kconfig help also doesn't say that the PHY-connected port
> needs the NC-SI instance to probe first. Without it, umac_setup_phy()
> keeps returning -EPROBE_DEFER when of_mdio_find_device() fails. Should
> both of these be documented?

Again, all boards "in the wild" are having two UMAC's (phy and ncsi).

>
> [ ... ]
>
>> +	skb_tx_timestamp(skb);
>> +	netdev_tx_sent_queue(txq, skb->len);
>> +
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
>> +	struct umac_tx_desc_entry *ptxdesc;
>> +	unsigned int done =3D umac->tx_done;
>> +	unsigned int pkts =3D 0, bytes =3D 0;
>> +	struct sk_buff *skb;
>> +	unsigned int idx;
>> +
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
>> +		pkts++;
>> +		bytes +=3D skb->len;
>> +		napi_consume_skb(skb, budget);
>
> [Severity: Medium]
> Does anything order the tx_cur load against the descriptor status load?
>
> In umac_start_xmit(), the dma_wmb() comes before both the HW_OWN status
> store and the tx_cur store, so nothing orders those two stores against
> each other.
>
> Here, the READ_ONCE() of tx_cur and the READ_ONCE() of ptxdesc->status
> are separated only by the loop condition. That is a control dependency,
> and it doesn't order a later load.
>
> On a weakly ordered SMP system, umac_tx_done() could run in NAPI on
> another CPU, see the new tx_cur, and still read the old status of that
> slot. HW_OWN would be clear from the previous lap or from the memset in
> umac_init_ring_descriptors().
>
> Would it then unmap and free the skb that was just queued, while the MAC
> is about to DMA from it?
>
> Would smp_store_release() in umac_start_xmit() paired with
> smp_load_acquire() here, or smp_wmb()/smp_rmb(), close this?
>
> The in-tree hpe-gxp.dtsi describes a single Cortex-A9, so this can only
> happen on an SMP configuration of this IP.

SMP related, also already answered.
