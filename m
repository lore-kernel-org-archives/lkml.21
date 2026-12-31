Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.240.164.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718238;
	b=oOTtWgASXoWykvMnQ8s79yVeqk7sxoA2QMuBpDeLEXNZA6vVcT2QesZTWYUrJRBkGDT7
	 wLP/iMhee6IVu2MM74ZuIGKraZtqPK+2dVFQrxTzGE6NpGAsbJn+DnJ8pkjBbH23k3QmR
	 iVrlyMtabrVvgojTCm0zUw3Xeqx9HI9wqCnOCySycHss4zmeQWli+K0CrzlSGDsaPqHTt
	 1hyuDHjTsLrXuaEcPPMnjOVHCIBvi+TuXWwPOSG3LU+mN31obyGEv1uaJLhb9TEuEHYhe
	 hQFIYEpvSg5ebxDgIpDCUIPLIT1TNKREQtZhHTbzvLVSBUPJFqYeoNrroG5o2rGG6tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718238;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 X-Virus-Scanned:Received:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:Thread-Topic:
	 Thread-Index:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=bREA/Vi3DL3Pf+IXruz3AqRS5KVMY/FpLEYZQWFC1bw=;
	b=SnqCA5oTjgFwqGUComDQfi8MDwwf4bKVM2Gln7BRuBD7/jAgd1MDPL6tGOYXY6UHnUHC
	 YUyOfOuF6LP6C658JXRQxHi49XxgDAIH8Mq9NPPjBoZX8s0lGr41jddpbbJtLuS2lu7KL
	 rTyd158Cl4/48lA8ZJP1ebrNLI11qsJQGIHcGYP4WeWbxcJLTXWlAdtiR07MAnyE3QWxP
	 ZT3RXhg2sQ073cVBwpss4ki1S8n7MUL7BIPoMFT1rZs4gsiynjW1e/fIAGIcony+uW4V0
	 8/lXlBSbEJ+ZRfiKA6LQJwzYNRFpSm19I6fAHjFwn+C1aSM3ECRgLuPjWH60tIhLv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=couthit.com;
	spf=pass smtp.mailfrom=couthit.com;
	dkim=pass header.d=couthit.com header.i=@couthit.com header.a=rsa-sha256 header.s=default header.b=RagegYMH;
	arc=none smtp.remote-ip=162.240.164.96
Received: from server.couthit.com (server.couthit.com [162.240.164.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C52A606A31F;
	Thu, 31 Dec 2026 11:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C52A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=couthit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=couthit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=couthit.com header.i=@couthit.com header.a=rsa-sha256 header.s=default header.b=RagegYMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=couthit.com
	; s=default; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:
	References:In-Reply-To:Message-ID:Cc:To:From:Date:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=bREA/Vi3DL3Pf+IXruz3AqRS5KVMY/FpLEYZQWFC1bw=; b=RagegYMHK4xAK3pVx+BzxDfTgx
	SIL5scKgme4z701TF786kRyaV7o/ELuMeWqUC52litqMYiKRetF+1UUxPevXt++OvQhGFr3Dv1yPk
	ZoCiDp9Lu0ExCRxSCuGZpY38eBUSUS2rwe7MrLPYMfyxVcssrqsezJ4x3JkfKkmS8sBZA+/D4qyLA
	mvxfrso0C/wJrbEHuUxkujqHXhYM0kgVpPMrciP4mtBtg+8OTIbWX7FmsF30Ro6WFNGA1GZyOqAd+
	XdzPwqavvOnMcxdSih1C3tTKKTirObziwnJ7CWeYafsxEU5THvVdXbcLEeP8nDULfiaOtdYh+7Kad
	d//bNVoA==;
Received: from [115.246.246.98] (port=44742 helo=zimbra.couthit.internal)
	by server.couthit.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <saivarun@couthit.com>)
	id 1xjEmK-00000004MfS-0Bl9;
	Thu, 31 Dec 2026 06:57:08 -0500
Received: from localhost (localhost [127.0.0.1])
	by zimbra.couthit.internal (Postfix) with ESMTP id D5F191A65D57;
	Thu, 31 Dec 2026 17:27:03 +0530 (IST)
Received: from zimbra.couthit.internal ([127.0.0.1])
 by localhost (zimbra.couthit.internal [127.0.0.1]) (amavis, port 10032)
 with ESMTP id 1GraLt7AP2vz; Thu, 31 Dec 2026 17:27:02 +0530 (IST)
Received: from localhost (localhost [127.0.0.1])
	by zimbra.couthit.internal (Postfix) with ESMTP id 6FC3C1A65D4F;
	Thu, 31 Dec 2026 17:27:02 +0530 (IST)
X-Virus-Scanned: amavis at couthit.internal
Received: from zimbra.couthit.internal ([127.0.0.1])
 by localhost (zimbra.couthit.internal [127.0.0.1]) (amavis, port 10026)
 with ESMTP id EvsANTSKbDT9; Thu, 31 Dec 2026 17:27:02 +0530 (IST)
Received: from zimbra.couthit.internal (zimbra.couthit.internal [10.10.10.103])
	by zimbra.couthit.internal (Postfix) with ESMTP id 4E0971A65D57;
	Thu, 31 Dec 2026 17:27:02 +0530 (IST)
Date: Thu, 31 Dec 2026 17:27:02 +0530 (IST)
From: Saivarun Mudepally <saivarun@couthit.com>
To: netdev-bot+sashiko@kernel.org
Cc: danishanwar <danishanwar@ti.com>, parvathi <parvathi@couthit.com>, 
	rogerq <rogerq@kernel.org>, pmohan <pmohan@couthit.com>, 
	vadim fedorenko <vadim.fedorenko@linux.dev>, 
	andrew+netdev <andrew+netdev@lunn.ch>, davem <davem@davemloft.net>, 
	edumazet <edumazet@kernel.org>, kuba <kuba@kernel.org>, 
	pabeni <pabeni@redhat.com>, afd <afd@ti.com>, 
	basharath <basharath@couthit.com>, arnd@arndb.de, haokexin@gmail.com, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, 
	netdev <netdev@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	pratheesh <pratheesh@ti.com>, vigneshr <vigneshr@ti.com>, 
	praneeth <praneeth@ti.com>, srk <srk@ti.com>, 
	j-rameshbabu <j-rameshbabu@ti.com>, m-malladi <m-malladi@ti.com>, 
	rogerq <rogerq@ti.com>, krishna <krishna@couthit.com>, 
	mohan <mohan@couthit.com>
Message-ID: <2136920380.160772.1798718222233.JavaMail.zimbra@couthit.internal>
In-Reply-To: <179707817474.3148.8724541348057677743@kernel.org>
References: <20261208114839.115963-2-saivarun@couthit.com> <179707817474.3148.8724541348057677743@kernel.org>
Subject: Re: [PATCH net-next v7 1/3] net: ti: icssm-prueth: Add HSR and PRP
 HW offload mode support for AM57xx, AM437x and AM335x
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailer: Zimbra 9.0.0_ZEXTRAS_20240927 (ZimbraWebClient - GC156 (Linux)/9.0.0_ZEXTRAS_20240927)
Thread-Topic: icssm-prueth: Add HSR and PRP HW offload mode support for AM57xx, AM437x and AM335x
Thread-Index: mqIEu/khKen6+HUrmsZ5ZHpsA/qqfw==
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - server.couthit.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - couthit.com
X-Get-Message-Sender-Via: server.couthit.com: authenticated_id: smtp@couthit.com
X-Authenticated-Sender: server.couthit.com: smtp@couthit.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 


Hi,

> Thank you for your contribution! Sashiko AI review found 15 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 7 =C2=B7 Low: 7
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] A failed HSR/PRP mode switch leaves the ports half torn down,
>  and a later stop hangs the kernel with RTNL held.
> - [Medium] In HSR/PRP mode, icssm_emac_mc_filter_ctrl(),
>  icssm_emac_mc_filter_reset(), icssm_emac_mc_filter_hashmask() and=E2=80=
=A6
> - [Medium] In HSR/PRP mode, icssm_emac_ndo_set_rx_mode() ignores
>  IFF_PROMISC.
> - [Medium] icssm_prueth_hsr_port_link() only checks that the peer PRU
>  port has the LRE offload features set.
> - [Medium] icssm_emac_ndo_set_rx_mode() now holds prueth->addr_lock, but
>  the mode state it depends on is written without that lock.
> - [Medium] icssm_emac_ndo_set_rx_mode() now checks and walks
>  prueth->hw_bridge_dev under prueth->addr_lock ('if=E2=80=A6
> - [Medium] Possible problem (depends on firmware behaviour): when both
>  slaves advertise NETIF_F_HW_HSR_FWD, the hsr core sets fwd_offloaded=E2=
=80=A6
> - [Medium] The commit message presents the patch as HSR/PRP-only, but it
>  changes behaviour in every mode without saying so.
> - [Low] The commit message says 'The multicast filter table and the
>  promiscuous-mode word are shared between both ports in every mode'.
> - [Low] The usage instructions in the commit message do not match how the
>  driver behaves.
> - [Low] The new icssm_lre_firmware.h defines many symbols that nothing
>  uses, even at the end of the series.
> - [Low] icssm_emac_ndo_fix_features() writes ndev->wanted_features, ORing
>  in or clearing NETIF_PRUETH_LRE_OFFLOAD_FEATURES.
> - [Low] icssm_lre_firmware.h says ICSS_LRE_QUEUE_2_PCP_MAP_OFFSET (SRAM
>  0x124) holds '8 bytes of VLAN PCP to RX QUEUE MAPPING'.
> - [Low] The patch documents prueth->addr_lock as serializing 'access to
>  VLAN/MC filter table for all protocols'.
> - [Low] icssm_prueth_lre_timer() is an hrtimer callback
>  (HRTIMER_MODE_REL, hardirq context) that runs every 10 ms.
>=20
> --
>=20
> net: ti: icssm-prueth: Add HSR and PRP HW offload mode support for AM57xx=
,
> AM437x and AM335x
>=20
> This adds HSR and PRP offload modes to the ICSSM PRUETH driver. The
> driver loads dedicated PRU firmware when both ports join an hsr device
> with the offload features enabled. It also adds LRE firmware setup and a
> duplicate table check hrtimer, and switches icssm_emac_ndo_set_rx_mode()
> to a device-wide lock.
>=20
>> The multicast filter table and the promiscuous-mode word are shared
>> between both ports in every mode. icssm_emac_ndo_set_rx_mode() therefore
>> always takes the device-wide prueth->addr_lock, instead of choosing
>> between emac->addr_lock and prueth->addr_lock based on eth_type. Because
>> the lock no longer depends on the operating mode, a mode change cannot
>> make two callers take different locks.
>=20
> [Severity: Low]
> Is this accurate for EMAC and switch modes? In those modes the
> icssm_emac_mc_filter_*() helpers still use prueth->mem[emac->dram], which
> is DRAM0 or DRAM1 depending on the port. The new comment in
> icssm_emac_ndo_set_rx_mode() itself says "DRAM1 is used by MII1 in EMAC
> mode". In EMAC mode only the promiscuous word in shared RAM is shared.
>=20

We will address this in the next version.

> This change also fixes a race that already exists in EMAC mode. The
> readl() of EMAC_PROMISCUOUS_MODE_OFFSET used to happen outside the lock,
> and the two ports took different per-port locks. Two concurrent
> read-modify-writes could therefore lose one port's promisc bit.
>=20
> Could that fix be split out with a Fixes: tag so stable picks it up?
>=20

Yes this is pre-existing issue, this will be posted as a fix patch.

>> $ ip link add name hsr0 type hsr slave1 eth2 slave2 eth3 supervision 45
>>   version 1
>=20
> [ ... ]
>=20
>> $ ethtool -K eth2 hsr-tag-rm-offload on
>> $ ethtool -K eth3 hsr-tag-rm-offload on
>> $ ip link add name prp0 type hsr slave1 eth2 slave2 eth3 supervision 45
>>   proto 1
>=20
> [Severity: Low]
> Do these instructions match the driver? icssm_emac_ndo_fix_features()
> always turns NETIF_F_HW_HSR_FWD and NETIF_F_HW_HSR_TAG_RM on or off
> together. Enabling only hsr-tag-rm-offload for PRP therefore also
> enables hsr-fwd-offload.
>=20

One of the purpose of this flag "hsr-fwd-offload" is to load dedicated HSR/=
PRP
firmware into PRU cores.

Hence enabling "hsr-fwd-offload" together is required in this context.

> The HSR steps require "version 1" but don't say what happens otherwise.
> With offload enabled and the iproute2 default HSR version 0,
> icssm_prueth_hsr_port_link() does this:
>=20
>=09if (ver =3D=3D HSR_V1)
>=09=09mode =3D PRUSS_ETHTYPE_HSR;
>=09else if (ver =3D=3D PRP_V1)
>=09=09mode =3D PRUSS_ETHTYPE_PRP;
>=09else
>=09=09return -EOPNOTSUPP;
>=20
> The error is returned from NETDEV_CHANGEUPPER, and
> __netdev_upper_dev_link() rolls back. Creating the hsr device then fails
> outright instead of falling back to software HSR.
>=20

We are returning from here with error code to notify user about unsupported
operation rather than silently going into software offload mode. This will
help user to reconfigure the HSR with the mode of user choice.

>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_lre_firmware.h
>> b/drivers/net/ethernet/ti/icssm/icssm_lre_firmware.h
>> new file mode 100644
>> index 0000000000000..b5ab0ec87c5f7
>> --- /dev/null
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_lre_firmware.h
>=20
> [ ... ]
>=20
>> +/* SHARED RAM */
>> +
>> +/* 8 bytes of VLAN PCP to RX QUEUE MAPPING */
>> +#define ICSS_LRE_QUEUE_2_PCP_MAP_OFFSET=09=090x124
>=20
> [Severity: Low]
> Which size is correct here? This comment says the map is 8 bytes. The
> only writer, icssm_prueth_lre_pcp_queue_map_config(), copies
> PCP_GROUP_TO_QUEUE_MAP_SIZE (4) bytes, and its own comment says 4 "is
> the size of firmware array in shared memory".
>=20
> If the header is right, bytes 0x128-0x12B stay 0 after the shared RAM
> clear. 0 is PRUETH_QUEUE1, the highest priority queue.
>=20
> [ ... ]

We will address this in the next version.

>=20
>> +/* PRU1 DMEM */
>> +/* Node table offsets are different for AM3/4 vs AM57/K2G, set by firmw=
are */
>> +#define ICSS_LRE_V1_0_HASH_MASK                 0x3F
>> +#define ICSS_LRE_V1_0_INDEX_ARRAY_NT            0x60
>=20
> [Severity: Low]
> This isn't a bug, but many definitions in this header are not used
> anywhere, even at the end of the series:
>=20
> - the ICSS_LRE_V1_0_* and ICSS_LRE_V2_1_* node table layouts
> - ICSS_LRE_NODE_FREE and ICSS_LRE_NODE_TAKEN
> - all of ICSS_LRE_NT_REM_NODE_*
> - ICSS_LRE_CNT_TX_A and ICSS_LRE_CNT_NODES
> - ICSS_LRE_NODE_FORGET_TIME_60000_MS and ICSS_LRE_MAX_FORGET_TIME
> - ICSS_LRE_HOST_TIMER_NODE_TABLE_CHECK_BIT and _CLEAR_BIT
>=20
> Could these be dropped until something uses them? Right now they suggest
> node table and LRE stats support that the driver doesn't have.
>=20
> [ ... ]

We will address this in the next version.

>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> index 7e4e70d90d609..04a59d8fa45b3 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>=20
> [ ... ]
>=20
>> @@ -804,13 +855,12 @@ static int icssm_emac_rx_packets(struct prueth_ema=
c *emac,
>> int budget)
>>  =09=09=09rd_buf_desc =3D readl(shared_ram + bd_rd_ptr);
>>  =09=09=09icssm_parse_packet_info(prueth, rd_buf_desc, &pkt_info);
>> =20
>> -=09=09=09if (pkt_info.length <=3D 0) {
>> -=09=09=09=09/* a packet length of zero will cause us to
>> -=09=09=09=09 * never move the read pointer ahead, locking
>> -=09=09=09=09 * the driver, so we manually have to move it
>> -=09=09=09=09 * to the write pointer, discarding all
>> -=09=09=09=09 * remaining packets in this queue. This should
>> -=09=09=09=09 * never happen.
>> +=09=09=09if (pkt_info.length < EMAC_MIN_PKTLEN) {
>=20
> [Severity: Medium]
> This affects dual-EMAC and switch modes as well as LRE. Before, the
> whole host queue was flushed (update_rd_ptr =3D bd_wr_ptr) only for a zer=
o
> length. Now it is flushed for any length below ETH_ZLEN, which drops
> every pending packet in that queue. Why did the threshold change? The
> commit message doesn't mention it.
>=20
> This patch also adds .ndo_set_mac_address =3D eth_mac_addr and
> .ndo_validate_addr to emac_netdev_ops. The new NETDEV_CHANGEADDR handler
> rewrites PORT_MAC_ADDR on running ports in every mode. Before, changing
> the MAC returned -EOPNOTSUPP.
>=20
> Could both behaviour changes be described in the commit message, or
> split into their own patches?
>=20
>>  =09=09=09=09update_rd_ptr =3D bd_wr_ptr;
>>  =09=09=09=09emac->stats.rx_length_errors++;
>=20
> [ ... ]

We will address this in the next version.

>=20
>> @@ -1266,11 +1329,16 @@ static void icssm_emac_mc_filter_ctrl(struct pru=
eth_emac
>> *emac, bool enable)
>>  {
>>  =09struct prueth *prueth =3D emac->prueth;
>>  =09void __iomem *mc_filter_ctrl;
>> +=09u32 mc_ctrl_offset;
>>  =09void __iomem *ram;
>>  =09u32 reg;
>> =20
>>  =09ram =3D prueth->mem[emac->dram].va;
>> -=09mc_filter_ctrl =3D ram + ICSS_EMAC_FW_MULTICAST_FILTER_CTRL_OFFSET;
>> +=09if (prueth_is_lre(prueth))
>> +=09=09ram =3D prueth->mem[PRUETH_MEM_DRAM1].va;
>=20
> [Severity: Medium]
> In HSR/PRP mode, icssm_emac_mc_filter_ctrl(), _reset(), _hashmask() and
> _bin_update() all point both slaves at the same DRAM1 table. Can one
> slave's set_rx_mode wipe out the other slave's multicast bins?
>=20
> icssm_emac_ndo_set_rx_mode() still works per netdev. On every call it:
>=20
> - disables the shared filter
> - clears the whole shared table with memset_io()
> - then either leaves the filter disabled (the calling ndev has
>  IFF_ALLMULTI), or enables it and adds only the calling ndev's own
>  list:
>=20
>=09netdev_for_each_mc_addr(ha, ndev) {
>=20
> Nothing merges in the peer slave's list, unlike the hw_bridge_dev merge
> used in switch mode. Whichever slave runs set_rx_mode last decides
> filtering for both ports.
>=20
> That also means one slave's IFF_ALLMULTI can be cancelled or forced by
> the other. Any per-slave difference triggers it, for example a manual
> ip maddr add, allmulticast on one slave, or a VLAN upper on one slave.
>=20
> [ ... ]

In HSR/PRP, we either drop a multicast packet on both slaves or accept it o=
n both
slaves, depending on whether its entry is present in the multicast (MC) tab=
le.
Accepting a packet on one slave while dropping it on the other is not valid=
 behavior.

We maintain a shared multicast filter table for both the slaves, by above r=
easoning.

>=20
>> @@ -1369,11 +1450,16 @@ static void icssm_emac_ndo_set_rx_mode(struct ne=
t_device
>> *ndev)
>> =20
>>  =09prueth =3D emac->prueth;
>>  =09sram =3D prueth->mem[PRUETH_MEM_SHARED_RAM].va;
>> +
>> +=09/* The MC filter table and the promiscuous-mode word are shared
>> +=09 * between both the ports (DRAM1 is used by MII1 in EMAC mode and by
>> +=09 * both the slaves in HSR/PRP mode; the promisc word holds both port
>> +=09 * bits). Use the device-wide lock regardless of eth_type so the
>> +=09 * lock choice cannot race with a mode change.
>> +=09 */
>> +=09spin_lock_irqsave(&prueth->addr_lock, flags);
>=20
> [Severity: Medium]
> The lock choice no longer depends on the mode, but is the mode state
> itself protected? Neither field the helpers depend on is written under
> prueth->addr_lock:
>=20
> - prueth->eth_type is written in icssm_prueth_change_mode() with only
>  RTNL held
> - prueth->fw_offsets is rewritten by icssm_prueth_set_fw_offsets() from
>  ndo_open
>=20
> Each filter helper checks prueth_is_lre() and reads fw_offsets again on
> its own.
>=20
> icssm_prueth_change_mode() calls ndo_stop and ndo_open directly, so
> IFF_UP stays set the whole time. ndo_set_rx_mode can still run from
> callers that don't hold RTNL, such as dev_mc_add() from MLD or an
> upper's dev_mc_sync().
>=20
> Can a single set_rx_mode pass then mix emac->dram and EMAC offsets with
> DRAM1 and LRE offsets?
>=20

We will address this in the next version.

> There is also a second question. The direct ndo_open() never calls
> set_rx_mode, and hostinit clears DRAM. Is the filter ever reprogrammed
> in the new layout after a mode change?
>=20

Since the mode has been changed, driver/firmware expects the user to reprog=
ram
the filters as needed by the new mode.

> [Severity: Medium]
> Further down, this function walks prueth->hw_bridge_dev while holding
> only prueth->addr_lock:
>=20
>=09if (prueth->hw_bridge_dev) {
>=09=09netdev_for_each_mc_addr(ha, prueth->hw_bridge_dev) {
>=20
> But icssm_prueth_ndev_port_link() and icssm_prueth_ndev_port_unlink()
> still write that pointer under the per-port emac->addr_lock:
>=20
>=09spin_lock_irqsave(&emac->addr_lock, flags);
>=20
>=09if (!prueth->br_members)
>=09=09prueth->hw_bridge_dev =3D NULL;
>=20
> Before this patch, set_rx_mode and unlink on the same port were at
> least serialized by that port's emac->addr_lock. Now no pair of these
> paths shares a lock.
>=20
> If the pointer is cleared during the walk, the loop compares against
> &NULL->mc.list. Can it then spin forever with IRQs disabled?
>=20
> The walk also runs without the bridge's addr_list_lock and without
> holding a reference on the bridge. The same race between different
> ports already existed before this patch.
>=20

We will address this in the next version.

>> +
>>  =09reg =3D readl(sram + EMAC_PROMISCUOUS_MODE_OFFSET);
>> -
>> -=09/* It is a shared table. So lock the access */
>> -=09spin_lock_irqsave(&emac->addr_lock, flags);
>> -
>>  =09/* Disable and reset multicast filter, allows allmulti */
>>  =09icssm_emac_mc_filter_ctrl(emac, false);
>>  =09icssm_emac_mc_filter_reset(emac);
>=20
> [Severity: Medium]
> How is IFF_PROMISC handled in HSR/PRP mode? The only write to the
> promisc word is inside the EMAC-only block:
>=20
>=09if (PRUETH_IS_EMAC(prueth)) {
>=09=09...
>=09=09writel(reg, sram + EMAC_PROMISCUOUS_MODE_OFFSET);
>=20
>=09=09if (promisc)
>=09=09=09goto unlock;
>=09}
>=20
>=09if (ndev->flags & IFF_ALLMULTI && !PRUETH_IS_SWITCH(prueth))
>=09=09goto unlock;
>=20
>=09icssm_emac_mc_filter_ctrl(emac, true);=09/* all multicast blocked */
>=20
> In LRE mode, a promiscuous slave without IFF_ALLMULTI falls through.
> It enables the shared multicast filter and allows only the listed
> addresses.
>=20
> A promisc request reaches the slaves through hsr_change_rx_flags(), for
> example from ip link set hsr0 promisc on, from tcpdump, or from adding
> hsr0 to a bridge. When fwd_offloaded is set, the hsr core doesn't set
> promisc on the slaves itself, so this request is silently dropped and
> filtering gets stricter instead.
>=20
> [ ... ]

We will address this in the next version.

>=20
>> +static netdev_features_t icssm_emac_ndo_fix_features(struct net_device =
*ndev,
>> +=09=09=09=09=09=09     netdev_features_t features)
>> +{
>> +=09/* hsr tag removal offload and hsr fwd offload are tightly coupled i=
n
>> +=09 * firmware implementation. Both these features need to be enabled /
>> +=09 * disabled together.
>> +=09 */
>> +=09if (!(ndev->features & NETIF_PRUETH_LRE_OFFLOAD_FEATURES)) {
>> +=09=09if ((features & NETIF_F_HW_HSR_FWD) ||
>> +=09=09    (features & NETIF_F_HW_HSR_TAG_RM)) {
>> +=09=09=09features |=3D NETIF_PRUETH_LRE_OFFLOAD_FEATURES;
>> +=09=09=09ndev->wanted_features |=3D
>> +=09=09=09=09NETIF_PRUETH_LRE_OFFLOAD_FEATURES;
>=20
> [Severity: Low]
> Is it ok to modify ndev->wanted_features here? The ndo_fix_features
> documentation in include/linux/netdevice.h says it "Must not modify the
> device state".
>=20
> The core calls fix_features on every __netdev_update_features() pass,
> not only from ethtool -K. icssm_emac_ndo_set_features() then has to undo
> the change by hand. Could the coupling be done only through the returned
> mask?
>=20
> [ ... ]
>=20
>> +static int icssm_prueth_hsr_port_link(struct net_device *ndev,
>> +=09=09=09=09      struct net_device *hsr_ndev)
>> +{
>=20
> [ ... ]
>=20
>> +=09/* Reject HSR/PRP offload if the peer port does not have the offload
>> +=09 * features enabled.
>> +=09 */
>> +=09if (other_emac &&
>> +=09    !(other_emac->ndev->features & NETIF_PRUETH_LRE_OFFLOAD_FEATURES=
))
>> +=09=09return -EOPNOTSUPP;
>=20
> [Severity: Medium]
> This only checks the peer port's features. It doesn't check that the
> peer is the other slave of the same hsr device.
>=20
> Suppose eth2 and eth3 both have offload enabled, and hsr0 is created
> from eth2 and a non-PRUETH netdev. Linking eth2 succeeds with
> hsr_members =3D BIT(eth2), which is not all_slaves. change_mode() is neve=
r
> called, so the firmware stays in dual-EMAC mode.
>=20
> eth2 still advertises NETIF_F_HW_HSR_FWD and NETIF_F_HW_HSR_TAG_RM, and
> the hsr core checks these per port. In net/hsr/hsr_forward.c:
>=20
> hsr_drop_frame()
>=09if (port->dev->features & NETIF_F_HW_HSR_FWD)
>=09=09return prp_is_lan_dup(frame->port_rcv->type, port);
>=20
> So frames received on the other slave are no longer forwarded to eth2
> in software, and the EMAC firmware doesn't forward them either.
>=20
> Wouldn't the HSR ring lose forwarding toward eth2 with no error
> reported? Should this case return -EOPNOTSUPP?
>=20

We will address this in the next version.

>> +
>> +=09spin_lock_irqsave(&prueth->addr_lock, flags);
>> +
>> +=09if (!prueth->hsr_members) {
>> +=09=09prueth->hsr_dev =3D hsr_ndev;
>=20
> [Severity: Medium]
> Does the HSR firmware need each slave's MAC to match hsr_ndev's MAC?
>=20
> When both slaves advertise NETIF_F_HW_HSR_FWD, the hsr core sets
> fwd_offloaded and skips dev_set_promiscuity() on the slaves:
>=20
> hsr_portdev_setup()
>=09if (!port->hsr->fwd_offloaded || port->type =3D=3D HSR_PT_INTERLINK) {
>=09=09res =3D dev_set_promiscuity(dev, 1);
>=20
> For HSR (unlike PRP), the core does not copy the master MAC, which
> comes from slave[0], to slave B. This function doesn't check that
> ndev->dev_addr matches hsr_ndev->dev_addr. Each PRU keeps its own
> emac->mac_addr at PORT_MAC_ADDR.
>=20
> If the firmware uses PORT_MAC_ADDR to decide which unicast frames go to
> the host, is unicast to hsr0 that arrives on port B dropped? The commit
> message asks users to set both MACs by hand, but nothing enforces that.
> I couldn't verify how the firmware filters, so this depends on it.
>=20
> [ ... ]

We will address this in the next version.

>=20
>> +=09if (!prueth_is_lre(prueth) && prueth->hsr_members =3D=3D all_slaves)=
 {
>> +=09=09ret =3D icssm_prueth_change_mode(prueth, mode);
>> +=09=09if (ret < 0) {
>> +=09=09=09dev_err(prueth->dev, "Failed to enable %s mode\n",
>> +=09=09=09=09(mode =3D=3D PRUSS_ETHTYPE_HSR) ?
>> +=09=09=09=09"HSR" : "PRP");
>> +=09=09=09goto free_hsr;
>> +=09=09} else {
>=20
> [ ... ]
>=20
>> +free_hsr:
>> +=09spin_lock_irqsave(&prueth->addr_lock, flags);
>> +
>> +=09prueth->hsr_members &=3D ~BIT(emac->port_id);
>> +
>> +=09spin_unlock_irqrestore(&prueth->addr_lock, flags);
>> +=09return ret;
>> +}
>=20
> [Severity: High]
> What state are the ports in when this error path runs? By then,
> icssm_prueth_change_mode() has already called ndo_stop() on both running
> ports and set eth_type to HSR/PRP. If an ndo_open() fails, it returns
> without rolling anything back:
>=20
>=09=09ret =3D ndev->netdev_ops->ndo_open(ndev);
>=09=09if (ret < 0) {
>=09=09=09netdev_err(ndev, "failed to start: %d", ret);
>=09=09=09return ret;
>=09=09}
>=20
> A missing ti-pruss/*-pruhsr-fw.elf or *-pruprp-fw.elf is enough to make
> ndo_open() fail.
>=20
> The ports are now stopped, but netif_running() is still true, because
> dev_close() and dev_open() were never used. free_hsr only clears the
> hsr_members bit. eth_type stays HSR/PRP.
>=20
> hsr_dev_finalize() then fails and runs hsr_del_ports(). For slave A that
> leads to:
>=20
> hsr_del_ports()
>  hsr_del_port()
>    netdev_upper_dev_unlink()
>      icssm_prueth_hsr_port_unlink()
>        icssm_prueth_change_mode(prueth, PRUSS_ETHTYPE_EMAC)
>          ndo_stop()   <- second time
>=20
> In icssm_emac_ndo_stop(), the second call runs on an already stopped
> port:
>=20
>=09phy_stop(emac->phydev);
>=20
>=09napi_disable(&emac->napi);
>=20
> phy_stop() warns on the halted PHY. napi_disable() on an already
> disabled NAPI never returns, and it is called with RTNL held. A later
> free_irq() would also be called on an IRQ that is not requested.
>=20
> Does a plain ip link set ethX down after the failed mode switch hang the
> same way?
>=20
> [ ... ]

This is pre-existing and independent of HSR/PRP offload.

We will post the fix as a separate patch.

>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.h
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth.h
>> index d5b49b462c242..7bbd3b12ac87e 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.h
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.h
>=20
> [ ... ]
>=20
>> +=09bool support_lre;
>> +=09unsigned int tbl_check_mask;
>> +=09struct hrtimer tbl_check_timer;
>> +=09/* serialize access to VLAN/MC filter table for all protocols */
>> +=09spinlock_t addr_lock;
>=20
> [Severity: Low]
> Is this comment accurate? It says the lock covers the filter table for
> all protocols. But icssm_prueth_switchdev_obj_add() and
> icssm_prueth_switchdev_obj_del() write the same bins without any lock:
>=20
>=09hash =3D icssm_emac_get_mc_hash(mdb->addr, emac->mc_filter_mask);
>=09icssm_emac_mc_filter_bin_allow(emac, hash);
>=20
> emac->addr_lock is still described as serializing "access to VLAN/MC
> filter table", but it now only guards br_members and hw_bridge_dev.
>=20
> The race between the MDB writers and set_rx_mode already existed before
> this patch. The new part is that the lock comments no longer match the
> code.
>=20
> [ ... ]
>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_lre.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth_lre.c
>> new file mode 100644
>> index 0000000000000..e4f5ef82b35d6
>> --- /dev/null
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_lre.c
>=20
> [ ... ]
>=20
>> +=09hrtimer_forward_now(timer, ms_to_ktime(timeout));
>> +=09/* HSR/PRP requires both ports to be up, regardless of link state. *=
/
>> +=09if (prueth->emac_configured !=3D
>> +=09    (BIT(PRUETH_PORT_MII0) | BIT(PRUETH_PORT_MII1)))
>> +=09=09return HRTIMER_RESTART;
>> +
>> +=09/* Set the flags for duplicate tables so the firmware checks and
>> +=09 * updates them every 10 milliseconds.
>> +=09 */
>> +=09writel(prueth->tbl_check_mask, dram + ICSS_LRE_HOST_TIMER_CHECK_FLAG=
S);
>=20
> [Severity: Low]
> This hrtimer callback runs in hardirq context. It reads
> prueth->emac_configured and prueth->tbl_check_mask with plain loads,
> while process context writes them:
>=20
> - emac_configured from ndo_open and ndo_stop
> - tbl_check_mask from icssm_prueth_lre_config_check_flags()
>=20
> Should these use READ_ONCE()/WRITE_ONCE(), with some ordering between
> the mask store and the emac_configured bits that gate it? As written,
> KCSAN will report a data race here.
>=20
> --
> Sashiko AI review =C2=B7
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208114839.115963=
-1-saivarun%40couthit.com

Thanks and Regards,
Sai Varun M.
