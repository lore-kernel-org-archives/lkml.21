Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339267;
	b=xIy8BjGZrxLFtn8T2WlufmSX7492qTcUn+V6dzkQBvM8xXBAatIWVyHjwhHuXL3IinYV
	 9B+L/4SuWOZKfzVKrJ6dsuYEpO8cBdtRi96Pz9GAag89dWhnKydLTEn4ETOFUvKF77cNn
	 /fr5OAYi+8fJiYNcLKI7o4EJ2vWShOh28qjqYKZv9f9Mr6ZxGO/uXgPDd6NOem+qUb2Ut
	 Q8kudqe71VbUy/iFrrmeNpS3ervgejeOfniAfQOrlhs4lJOtK9L0NVgFLR9cHD43cMWN7
	 7eJrL2uwyHA45Zgk4yL6KWDbeEukJGzZYmH2ZaOGxDGrAJKv4JSW8AN75OLMlHGA+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=+PxeaKJzb3fEFS2DOs1TL1yyYBxhpQRX+Pd1Dlmvx7U=;
	b=JDt7r12valQcJ/uISWK5AJQ7V85wvDqtkZ6uVBAmy01ItA2QZqps2DqiC5K3/ufQQpc0
	 Coa/tRAE6byPE3LiX0m4/IT4Gi30uKSf+kNZGu84q1itQIkJO5/7UAuneZ1B7LES/6mXg
	 oY/jRSFpYOIU2tLmzOU2P4XsOMQA7uIROKhhQqn+t6UO2WI1GizoX9n29HdPNnz7krLCc
	 KpLxHSrk+b0HtGgZl/SuKp7Vmt+JWZAMxg4La75rRWFfAGqNmkPFVI9MGQSo7vpLFMDKN
	 v62k55buaFGmbV7uklS01yfjPWhuR+jWJQtRRvRuWETePndNvPtOB30EwY6oNLHIECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="Yy2eX/0k";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE2B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE2B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Yy2eX/0k
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e3b22e971so472960f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797339265; x=1797944065; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+PxeaKJzb3fEFS2DOs1TL1yyYBxhpQRX+Pd1Dlmvx7U=;
        b=Yy2eX/0kVSwbZRQ4RKUtfX9AYGRcWVVtng6XlnbkB6VjozizIKw5s739x/XWANp/CZ
         j8HNo5RG/T7f2ByV3MofBrb/dsBPOfwTPhAjS9PCTJBJ4Yupi6IWVTXI+WEtysfBeMgV
         Ct0JOE7e/71QO4+qbjXrizFbx0OMRjt2Inm/NHMkudnnP3a0apBWA8fVxkIjsVCtCaO2
         PXoZIR69OCbsE1ndAYUUwt/oecBUv0KX2D+OliIybw9Xg8/nBqw03pv0FxmHIKavKdfN
         ha89/bHeT190pSTzjJF/C468dYGuLdLFByNhfRcHdKbwKM73jZYEgOvK+df8RYXXRDa2
         1/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339265; x=1797944065;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+PxeaKJzb3fEFS2DOs1TL1yyYBxhpQRX+Pd1Dlmvx7U=;
        b=rYBrmbT8XSkZ56Z+2rmVdV8++iU07uFhJpDm7ETTQi9MB/7GzZVShbCfrVr4giii4c
         CuqLsv+giy0oVLBTGO7ZJMDtrpWEFIVyVRXt7ynXIa8OCDkWc+T1fCaHrKG01HLXEBtb
         uEj+AJ2glg56pPymowezjez5JVRc+6gOhrIPHLTWGmqWjFrz21IcwW+jcyvxqkUyGq7w
         4NPAb72u11KWvfBMe8Bc61mG3kB/0Civ+uZ33UweSCq5zuDMzRnbhINtBM/dsXaoFXhD
         zS0Ofc3f0/42LwgU7K9Ll893mjQnZI+gf/riZYzhtes37+aJO+2XwyDzCw4J+Cj4ocg3
         RwcA==
X-Forwarded-Encrypted: i=1; AL+hErHxnJa1ORHb/c/hcwH7M0LoLPST/H8nxvw2DZPBxlmL6jXKSPtGDRBUC+tjYFBkFD9E5+YFRs0Z0a6urKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG17sXkVyQr/cvy9786ux300Y7cT06r7M4Z1LdeiOXRG/ouGlNY
	klhs+xOea/DSzPM+WYWMeEuHsH4J7sUd7T/rlWdaT/h9naa6ZoOOLJSfkbixxYc/VA==
X-Gm-Gg: AZFdTZf6nJdVkgszqx/XYne4m7MlEKnkxiKmX8Dy+09VnaQ4s+HC+odrsFT6ZERhSDB
	mgefWCOYYggeUMoiUwSKeCm8NmqBQgkUyXOmKGQLh0n0jgOqrwYggltOWLiYCRmsn1Ma4gLMU9O
	T8nEIeAqRMsJXcYT7vYSOwa8d8pNxWlMW4PzzX1luqHlQwdPfQuJlTe7DAlkDjOTT/bhIDJNutg
	5iBV6ZugSWh/9CfU+rdB7gYjv3edFaRJkkHkj0PfcgS23VL1ZOSOGUnnFJIhiJ06NE4JJm0ATLK
	ImkI/5S0dkiIUQcWY5C9+uQcpLe6kiu7W23uXetT6o8/pOHEzjpFJOil+5d4gzOsHF97CVkkJ6W
	toSoAm7UJQiGhgsTAsYrJXSjUGJ7oLRyI4stX2nXsgjhDt3up1Oep0FRUEHwIqMM0K9Q4y96rNW
	bSE2hfBNQNBfkNfCzlS3Q7WctGWCrHqEXbARf+wMT0RLMe1YDoBFukCFseMyV7DusYP7cI1sMf8
	Jg42FHTBRF7Vj71RLEc93DEakDygqjYh9JtgjQHbUAffI33W+ocJKKvlkiWF8B+qqs/jz7pzR8w
	ErdRQwZvGVkS5nc7cebtnWeVkjtyhPMvuommoBKc8U2bKz0C8mbhN1s=
X-Received: by 2002:a05:6000:2b93:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4e921f241c3mr2551934f8f.3.1797339264939;
        Tue, 15 Dec 2026 04:54:24 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29526esm3401805f8f.47.2026.12.15.04.54.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:54:24 -0800 (PST)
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
Date: Tue, 15 Dec 2026 13:54:23 +0100
Message-Id: <DNLBLETBAIXM.1N94E7CW2GBJ9@9elements.com>
Subject: Re: [PATCH net-next v2 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-4-a046cb62323c@9elements.com>
 <179729472168.3136.9437862310168959853@kernel.org>
In-Reply-To: <179729472168.3136.9437862310168959853@kernel.org>

On Tue Dec 15, 2026 at 1:32 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 3 =C2=B7 Low: 6
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k=20
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).=20
>
> - [High] VLAN-tagged NC-SI frames reach the NC-SI stack non-linear, so th=
e stack reads past the skb's data.
> - [Medium] net: hpe: missing TX doorbell write on drop paths in
>   umac_start_xmit()
> - [Medium] net: hpe: missing memory barriers on lockless TX ring indices
> - [Medium] net: hpe: raw netif_stop_queue() on full TX ring in
>   umac_start_xmit()
> - [Low] `config GXP_UMAC` has an unconditional `depends on NET_NCSI`.
> - [Low] The cfg_lock comment in struct umac_priv says it protects
>   UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc, mc_hash=
=E2=80=A6
> - [Low] umac_stop() cancels tx_timeout_task with cancel_work(), which
>   does not wait.
> - [Low] On every link-up, umac_pcs_link_up() writes speed/duplex (and
>   clears ANENABLE) into the internal SGMII PCS's BMCR in the same write=
=E2=80=A6
> - [Low] Not confirmed, kept only for the validation policy.
> - [Low] Not confirmed, kept only for the validation policy.
>
> --
>
> net: ethernet: add HPE GXP UMAC driver
>
> This commit adds an Ethernet MAC driver for the two UMAC instances in the
> HPE GXP BMC SoC. It supports SGMII through an internal PHY modelled as a
> phylink PCS, NC-SI sideband management, NAPI with a page_pool based RX
> ring, multicast hash filtering and standard ethtool operations.
>
>> diff --git a/drivers/net/ethernet/hpe/Kconfig b/drivers/net/ethernet/hpe=
/Kconfig
>> new file mode 100644
>> index 0000000000000..6375f03736441
>> --- /dev/null
>> +++ b/drivers/net/ethernet/hpe/Kconfig
>> @@ -0,0 +1,37 @@
>
> [Severity: Low]
> At this commit, no MAINTAINERS entry covers drivers/net/ethernet/hpe/ or
> hpe,gxp-umac.yaml.
>
> The last patch in the series, "MAINTAINERS: Add HPE GXP UMAC entry", adds
> an "HPE GXP UMAC DRIVER" section that covers both. So this is fixed later
> in the series.
>
> [ ... ]
>
>> +config GXP_UMAC
>> +	tristate "HPE GXP UMAC support"
>> +	depends on ARCH_HPE || COMPILE_TEST
>> +	depends on NET_NCSI
>
> [Severity: Low]
> Is the hard dependency on NET_NCSI needed? The binding makes use-ncsi
> optional and describes a full SGMII/phylink mode. The driver only calls
> the NC-SI API when umac->use_ncsi is set.
>
> include/net/ncsi.h already has stubs for !CONFIG_NET_NCSI:
> ncsi_register_dev() returns NULL and ncsi_start_dev() returns -ENOTTY.
> So the driver would build without NET_NCSI.
>
> As written, a board that only uses the external PHY UMAC still has to
> build in the NC-SI stack. NET_NCSI is bool and depends on INET.
>
> Could this dependency be dropped and use-ncsi rejected at probe when
> !IS_ENABLED(CONFIG_NET_NCSI)? Turning it into an imply would also work.
>

Already mentioned iin v1 review, and answered.

>> +	depends on HAS_IOMEM
>
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/hpe/gxp_umac.c b/drivers/net/ethernet/=
hpe/gxp_umac.c
>> new file mode 100644
>> index 0000000000000..d5354f80aab4d
>> --- /dev/null
>> +++ b/drivers/net/ethernet/hpe/gxp_umac.c
>> @@ -0,0 +1,1403 @@
>
> [ ... ]
>
>> +	/*
>> +	 * For UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc,
>> +	 * mc_hash, UMAC_MC_ADDR_FILT_{LO,HI}, and the TX recovery sequence.
>> +	 */
>> +	struct mutex cfg_lock;
>
> [Severity: Low]
> This isn't a bug, but the comment says cfg_lock covers
> UMAC_CONFIG_STATUS, UMAC_RING_PTR, link/speed/duplex/promisc, mc_hash and
> the MC filter registers.
>
> umac_open() reads umac->link and calls umac_init_hw() and
> umac_set_link() without taking it:
>
>     err =3D umac_init_hw(ndev);
>     if (!err && umac->link)
>         err =3D umac_set_link(umac);
>
> umac_stop() also calls umac_channel_disable() without it.
>
> These paths are already serialized by rtnl. That covers ndo_open,
> ndo_stop and the async rx mode work. The phylink mac_link_up and
> mac_link_down callbacks only run between phylink_start() and
> phylink_stop().
>
> Could the comment describe what actually serializes these paths, so it
> doesn't mislead later changes?
>
> [ ... ]
>
>> +static int umac_drop_tx(struct umac_priv *umac)
>> +{
>> +	int ret;
>> +
>> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
>> +
>
> [ ... ]
>
>> +	mutex_lock(&umac->reset_lock);
>> +	ret =3D reset_control_assert(umac->rst);
>> +	if (!ret) {
>> +		usleep_range(10000, 20000);
>> +		ret =3D reset_control_deassert(umac->rst);
>> +	}
>> +	mutex_unlock(&umac->reset_lock);
>> +
>> +	if (ret)
>> +		netdev_err(umac->ndev, "MAC reset failed: %d\n", ret);
>> +
>> +	umac_free_tx_skbs(umac);
>
> [Severity: Low]
> If the reset fails here, umac_free_tx_skbs() still unmaps and frees the
> TX skbs, and umac_stop() then calls umac_destroy_page_pool(). The
> descriptors may still be HW_OWN at that point, and the umac_wait_idle()
> result above is ignored. Could the DMA engine still be using those
> buffers in that case?

Yes it could. Other drivers do the same though (ftgmac100, bcmgenet).=20

>
> In practice this branch doesn't look reachable. The series uses the
> reset-simple provider ("hpe,gxp-reset"), and its reset_simple_update()
> always returns 0. The other failure paths in the reset core don't apply
> to an exclusive control from
> devm_reset_control_get_exclusive_deasserted(). A successful reset stops
> the DMA engine before anything is freed.

Pretty much the answer for the concern :D

>
> [ ... ]
>
>> +		skb =3D napi_alloc_skb(&umac->napi, ETH_HLEN);
>> +		if (unlikely(!skb))
>> +			goto drop;
>> +
>
> [ ... ]
>
>> +		page_pool_dma_sync_for_cpu(umac->page_pool, page, offset, len);
>> +		skb_add_rx_frag(skb, 0, page, offset, len, UMAC_RX_BUF_SIZE);
>> +		skb_mark_for_recycle(skb);
>> +		__pskb_pull_tail(skb, ETH_HLEN);
>> +
>> +		skb->protocol =3D eth_type_trans(skb, ndev);
>> +		if (unlikely(skb->protocol =3D=3D htons(ETH_P_NCSI) &&
>> +			     skb_linearize(skb))) {
>> +			dev_kfree_skb_any(skb);
>> +			DEV_STATS_INC(ndev, rx_dropped);
>> +			goto next;
>> +		}
>
> [Severity: High]
> Can VLAN-tagged NC-SI frames reach the NC-SI stack non-linear here?
>
> The skb head holds only ETH_HLEN bytes, and the rest of the frame stays
> in the page_pool fragment. skb_linearize() is only called when the outer
> ethertype is ETH_P_NCSI.
>
> Take a frame with an outer 802.1Q/802.1ad tag (including a priority tag
> with VID 0) and inner ethertype 0x88F8. Its skb->protocol is ETH_P_8021Q
> or ETH_P_8021AD, so it isn't linearized. It then takes this path:
>
> umac_rx()
>   napi_gro_receive()
>     __netif_receive_skb_core()
>       skb_vlan_untag()
>         pskb_may_pull(skb, VLAN_HLEN)
>         skb_pull_rcsum(skb, VLAN_HLEN)
>         vlan_set_encap_proto(skb, vhdr)   /* protocol =3D ETH_P_NCSI */
>       ncsi_rcv_rsp()                      /* via ptype_specific */
>
> Once the VLAN header is pulled, the linear area is empty.
> ncsi_rcv_rsp() in net/ncsi/ncsi-rsp.c reads the header straight from it:
>
>     hdr =3D (struct ncsi_pkt_hdr *)skb_network_header(skb);
>     if (hdr->type =3D=3D NCSI_PKT_AEN)
>         return ncsi_aen_handler(ndp, skb);
>
> Wouldn't hdr->type and hdr->id then come from stale tailroom in the
> small head buffer rather than from the frame?
>
> ncsi_aen_handler() and ncsi_validate_rsp_pkt() then read the checksum at
> ALIGN(payload, 4) past the header. For GP/OEM/PLDM/GMCMA responses,
> payload is ntohs(hdr->length), which can be up to 64 KiB. Could that
> read far past the head allocation in softirq context?
>
> NETIF_F_VLAN_CHALLENGED only affects TX and VLAN device creation. It
> doesn't stop RX untagging.
>
> The missing pskb_may_pull() in the NC-SI core predates this patch. It's
> this driver's fragment-based RX that hands it non-linear skbs. Whether
> the host NIC passes tagged frames to the BMC depends on its VLAN filter
> mode.
>
> Would it make sense to linearize (or copybreak into a linear skb) every
> frame when use_ncsi is set? Checking the inner ethertype as well would
> also cover this case.

That wouldn't help with the over-read. ncsi_rcv_rsp() never checks=20
skb->len against the payload length, so an untagged (and so linear)=20
frame with weird hdr->length does the same with any NC-SI driver=20
(well, there's only one other in-tree :D). I would say that it *may*=20
be something to worth fixing in the core, (skb->len against payload=20
lenght in ncsi_rcv_rsp(). THough I will just drop the tagged frames
for NC-SI, so in umac_rx with a check for eth_type_vlan(skb->protocol)).

>
> [ ... ]
>
>> +	if (mdiodev_modify(mdio, MII_BMCR,
>> +			   BMCR_ANENABLE | BMCR_SPEED1000 | BMCR_SPEED100 |
>> +				   BMCR_FULLDPLX,
>> +			   bmcr | BMCR_RESET) < 0)
>> +		return;
>
> [Severity: Low]
> This sets the speed/duplex bits and clears BMCR_ANENABLE in the same
> BMCR write that sets BMCR_RESET.
>
> Under Clause 22 semantics, a reset returns the control registers to
> their defaults. That would discard the speed/duplex just written. It
> would also undo the MII_ADVERTISE/ANENABLE setup that
> phylink_mii_c22_pcs_config() does in umac_pcs_config().
>
> Does the GXP internal SGMII PHY latch the bits written together with
> BMCR_RESET? If not, could 10/100 links end up with a MAC/PCS rate
> mismatch that only 1G testing would not catch?
>
> The reset on every link-up also retrains the SGMII link just as
> mac_link_up enables the MAC. If the reset poll times out, the error is
> only logged.
Also already mentioned in sashiko review for v1, and answered.
>
> [ ... ]
>
>> +static int umac_stop(struct net_device *ndev)
>> +{
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +
>> +	netif_tx_disable(ndev);
>> +
>> +	if (umac->use_ncsi) {
>> +		ncsi_stop_dev(umac->ncsidev);
>> +		netif_carrier_off(ndev);
>> +	} else {
>> +		phylink_stop(umac->phylink);
>> +		phylink_disconnect_phy(umac->phylink);
>> +	}
>> +
>> +	cancel_work(&umac->tx_timeout_task);
>
> [Severity: Low]
> cancel_work() doesn't wait for a worker that is already running.
>
> Suppose umac_tx_timeout_task() is blocked in rtnl_lock() at this point.
> Can umac_stop() finish and drop rtnl, and then a following ndo_open take
> rtnl before the worker does?
>
> When the worker finally gets rtnl, its only check is:
>
>     if (!netif_running(ndev) || !netif_device_present(ndev))
>         goto unlock;
>
> That check passes for the newly opened device. The worker would then run
> the full recovery on a healthy interface:
>
>   - napi_disable() and netif_tx_disable()
>   - the reset in umac_drop_tx(), which frees queued TX skbs
>   - umac_init_ring_descriptors(), umac_init_hw() and umac_set_link()
>
> Is there a way for the worker to tell that its timeout belongs to an
> earlier session?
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
>
> [Severity: Medium]
> This ring full check uses plain netif_stop_queue(), while the rest of
> the driver relies on netif_txq_maybe_stop() and
> netif_txq_completed_wake().
>
> The comment above those helpers in include/net/netdev_queues.h says
> they don't prevent false wakeups with the ring full, and that drivers
> should check for ring full at the start of xmit. The stop here has no
> barrier and no recheck of the available space, though.
>
> Suppose umac_start_xmit() reads a stale tx_done that makes the ring
> look full. Before it gets to netif_stop_queue(), umac_tx_done() on
> another CPU reaps all outstanding descriptors, and
> netif_txq_completed_wake() finds the queue awake and does nothing. The
> xmit side then stops the queue and returns NETDEV_TX_BUSY.
>
> The queue is now stopped with an empty ring and no TX completions left
> to wake it. Wouldn't TX stay stalled until dev_watchdog() fires and
> umac_tx_timeout_task() resets the MAC?
>
> Would netif_txq_try_stop() with umac_tx_avail() work here, returning
> NETDEV_TX_BUSY only if the queue actually stays stopped and otherwise
> carrying on with the transmit?

Same as the tx_cur/tx_done remark from v1: GXP is single core, and
umac_start_xmit() runs with BH disabled, so umac_tx_done() can't run
between the tx_done read and netif_stop_queue().

>
> [Severity: Medium]
> tx_cur and tx_done are shared locklessly between umac_start_xmit() and
> umac_tx_done(), but is anything ordering the index updates against the
> ring contents as seen from another CPU?
>
> In umac_start_xmit(), dma_wmb() comes before the HW_OWN store to the
> descriptor status, but nothing separates that store from the
> WRITE_ONCE() of umac->tx_cur. In umac_tx_done(), tx_cur is read with
> READ_ONCE() and then the descriptor status is loaded. The loop
> condition is only a control dependency, which doesn't order one load
> against another, and dma_rmb() only runs after the status check.
>
> Could umac_tx_done() on another CPU see the new tx_cur together with a
> stale status word? The slot was zeroed by umac_init_ring_descriptors()
> or had HW_OWN cleared by the MAC on its previous use, so it would look
> already completed. The skb would then be unmapped and passed to
> napi_consume_skb() while the MAC may still be about to DMA from it.
> tx_skb[idx] and tx_dma[idx] could also be read stale.
>
> The other direction looks similar. umac_tx_done() reads tx_dma[idx]
> and stores NULL to tx_skb[idx] with plain accesses, then publishes
> tx_done with WRITE_ONCE(). The smp_mb() in netif_txq_completed_wake()
> only runs after tx_done is already visible. If umac_start_xmit() sees
> the new tx_done and refills the slot, can the late NULL store clobber
> the new tx_skb[idx]? That would leak the skb and leave the next
> completion dereferencing skb->len on a NULL pointer.
>
> The only in-tree GXP dtsi has a single Cortex-A9, but nothing in
> Kconfig keeps this driver off SMP builds. Would smp_store_release()
> and smp_load_acquire() on tx_cur and tx_done, or an smp_wmb()/smp_rmb()
> pair, be appropriate here?

No. I believe that there was a similar issue raised by the sashiko
rev in v1 (not sure if it takes the answers into the context when=20
respin, but I doubt given this). The GXP is single core SoC in *all*
variants, so even with SMP on there is no other CPU to execute=20
umac_tx_done() concurrenlty.

>> +	netif_txq_maybe_stop(txq, umac_tx_avail(umac), 1,
>> +			     UMAC_MAX_TX_DESC_ENTRIES / 4);
>> +
>> +	if (!netdev_xmit_more() || netif_xmit_stopped(txq))
>> +		writel(0, umac->base + UMAC_RING_PROMPT);
>> +
>> +	return NETDEV_TX_OK;
>> +}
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
> [Severity: Medium]
> When an earlier skb in a dev_hard_start_xmit() batch went out with
> netdev_xmit_more() set, its descriptor was marked HW_OWN and charged to
> BQL, but UMAC_RING_PROMPT was not written. The doorbell is left to the
> last skb of the batch.
>
> What happens if that last skb takes one of the early returns here? The
> skb_put_padto() failure, the skb->len > UMAC_MAX_FRAME_SIZE check and
> the dma_mapping_error() path all return NETDEV_TX_OK without reaching
> the UMAC_RING_PROMPT write at the end of umac_start_xmit().
>
> The frames posted earlier in the batch then sit in the TX ring until a
> later xmit, or an RX pass through umac_rx(), happens to ring the
> doorbell. The queue isn't stopped, so dev_watchdog() won't step in
> either. On a mostly idle BMC management link that delay can be
> unbounded.
>
> Could the drop paths share an exit that still writes UMAC_RING_PROMPT
> when !netdev_xmit_more() || netif_xmit_stopped(txq)?

Also mentioned in already in v1. Left it as is cause the frames go out
on the next TX anyways, but the idle point (kind of) makes sense. Will
add the common exit.

pw-bot: cr
