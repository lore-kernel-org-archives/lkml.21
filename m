Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.240.164.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718976;
	b=nEMhHc/2N2VjdjWfxVJ+0OBDPCE8A0HQKr+jXjzU19Wa/XLxgXtB5O+bvwsmSLqKhj2K
	 WYs4aEhXRqkcJFpmvGszjIdYuOTTzNo5abjrG226hvI+ov9XttXtLEDJ+vghnVUa71+xE
	 NFLIheoMA5u+eO32woH6awMHSZnxoNc9zcPrNivurHlOQQ0UaIu2DpLe1kH6hXwNW3vPw
	 EtI8wJr3G0Km48yu9fh2IC0+YdiY1lEzllOBrFScEsQjeMl8APOjdsmD8GUoS6qsxye7i
	 4kWcS9yalXk9JxyBE7hjfeMogg4pREPsWFj3vOdMp95oNmi1SPokDzdHAi66YbHzp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 X-Virus-Scanned:Received:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:Thread-Topic:
	 Thread-Index:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=L03H2iRHaSFhtzUPmvjbfnu7xXZPx/0XYcwdB/S9oWc=;
	b=Lwdz8Q8RGY9kmWUGW8ZK5G9G0MS1qZpLtK2fNREYktiClCLFxy5EPvfa4WoNnEPRYEtK
	 QpMnD8VCo2hTEkjxFEUGzJu6+sZzvnQmhFJ6AHKFUj/w7vQXcKHjEPg/IcUK0gtNBM/bJ
	 3yIW0wrNO6pk2hV4kNII+z/FeHapCcBL0bs8xDhNBOGnPEZCvWlM7ocyti4SaFVdnAIvL
	 3MhIYxIC0nD6ZLOvj6/2KZ9WrT+ZLeDHaayhHA48gEUQreicGc/z3Q625vtQhMdpSEC3/
	 iefk/N1B5U9FNNJ8RpCZFhrPAqh5lwZTOjRQVRg7MBLHdpFSKyMBPIhxttBl2OMJvjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=couthit.com;
	spf=pass smtp.mailfrom=couthit.com;
	dkim=pass header.d=couthit.com header.i=@couthit.com header.a=rsa-sha256 header.s=default header.b=xq2Kr0IZ;
	arc=none smtp.remote-ip=162.240.164.96
Received: from server.couthit.com (server.couthit.com [162.240.164.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9818D606A31F;
	Thu, 31 Dec 2026 12:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9818D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=couthit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=couthit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=couthit.com header.i=@couthit.com header.a=rsa-sha256 header.s=default header.b=xq2Kr0IZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=couthit.com
	; s=default; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:
	References:In-Reply-To:Message-ID:Cc:To:From:Date:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=L03H2iRHaSFhtzUPmvjbfnu7xXZPx/0XYcwdB/S9oWc=; b=xq2Kr0IZYaH74ZJN5Fv7ldkbgR
	YsXqmmXvtHd0/+eumXrpbEihc8dib3edjkH+ZSqiFG+yIoddQImKSlCpr6JrNO5gCKfBVN+Afpsr2
	znAgjCywl2wpFqmId+0yd5kdAcXaImy/7tXFz5BmTyipf0SqScZzFTSAeZgrjxh+Q0seHqmpgfK64
	4OJN0ZaTqXlHrp5ap1xZMQvcQJWjWGHygR0d0th/mnnnH9EjFichnJCdTsyDBH7ntcLRqKzHFGpph
	EagRNO2W+wPjKs2zuGpCYb5WONxMwldv1Ks36Yz7NF8S1CLF6JO+iIX/oexpPYEpXLESKjh1KrE7J
	ECwDHMMQ==;
Received: from [115.246.246.98] (port=52099 helo=zimbra.couthit.internal)
	by server.couthit.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <saivarun@couthit.com>)
	id 1xjEyK-00000004N09-1xm2;
	Thu, 31 Dec 2026 07:09:32 -0500
Received: from localhost (localhost [127.0.0.1])
	by zimbra.couthit.internal (Postfix) with ESMTP id F1D7A1A65F70;
	Thu, 31 Dec 2026 17:39:28 +0530 (IST)
Received: from zimbra.couthit.internal ([127.0.0.1])
 by localhost (zimbra.couthit.internal [127.0.0.1]) (amavis, port 10032)
 with ESMTP id o6e0y4_c8qPe; Thu, 31 Dec 2026 17:39:28 +0530 (IST)
Received: from localhost (localhost [127.0.0.1])
	by zimbra.couthit.internal (Postfix) with ESMTP id 52D691A65F45;
	Thu, 31 Dec 2026 17:39:28 +0530 (IST)
X-Virus-Scanned: amavis at couthit.internal
Received: from zimbra.couthit.internal ([127.0.0.1])
 by localhost (zimbra.couthit.internal [127.0.0.1]) (amavis, port 10026)
 with ESMTP id vf7HRvyDW3xO; Thu, 31 Dec 2026 17:39:28 +0530 (IST)
Received: from zimbra.couthit.internal (zimbra.couthit.internal [10.10.10.103])
	by zimbra.couthit.internal (Postfix) with ESMTP id 2C73A1A65F70;
	Thu, 31 Dec 2026 17:39:28 +0530 (IST)
Date: Thu, 31 Dec 2026 17:39:28 +0530 (IST)
From: Saivarun Mudepally <saivarun@couthit.com>
To: netdev-bot+sashiko <netdev-bot+sashiko@kernel.org>
Cc: danishanwar <danishanwar@ti.com>, parvathi <parvathi@couthit.com>, 
	rogerq <rogerq@kernel.org>, pmohan <pmohan@couthit.com>, 
	vadim fedorenko <vadim.fedorenko@linux.dev>, 
	andrew+netdev <andrew+netdev@lunn.ch>, davem <davem@davemloft.net>, 
	edumazet <edumazet@kernel.org>, kuba <kuba@kernel.org>, 
	pabeni <pabeni@redhat.com>, afd <afd@ti.com>, 
	basharath <basharath@couthit.com>, arnd <arnd@arndb.de>, 
	haokexin <haokexin@gmail.com>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, 
	netdev <netdev@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	pratheesh <pratheesh@ti.com>, vigneshr <vigneshr@ti.com>, 
	praneeth <praneeth@ti.com>, srk <srk@ti.com>, 
	j-rameshbabu <j-rameshbabu@ti.com>, m-malladi <m-malladi@ti.com>, 
	rogerq <rogerq@ti.com>, krishna <krishna@couthit.com>, 
	mohan <mohan@couthit.com>
Message-ID: <307031818.160996.1798718968086.JavaMail.zimbra@couthit.internal>
In-Reply-To: <179707817697.3148.11089839998313834196@kernel.org>
References: <20261208114839.115963-3-saivarun@couthit.com> <179707817697.3148.11089839998313834196@kernel.org>
Subject: Re: [PATCH net-next v7 2/3] net: ti: icssm-prueth: Add priority
 based RX IRQ handlers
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
Thread-Topic: icssm-prueth: Add priority based RX IRQ handlers
Thread-Index: baVXbmPrOZYV9fdXx1fj70FfrQwYEw==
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

> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 4 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] fw_offsets_v1_0 sets iep_wrap =3D NSEC_PER_SEC, and its commen=
t
>  says the 32-bit IEP counter on AM335x/AM437x resets every second.
> - [Medium] The shared HPQ/LPQ NAPI reads
>  'READ_ONCE(prueth->emac_configured) & BIT(emac_p->port_id)' without=E2=
=80=A6
> - [Medium] net: ti: icssm-prueth: shared NAPIs on MII0 outlive MII0 stop
>  and unregister
> - [Medium] net: ti: icssm-prueth: SKB alloc failure strands RX frames in
>  common NAPI
> - [Low] This patch also fixes a TX-quiesce race that already existed, but
>  the commit message presents the change as something the new feature=E2=
=80=A6
>=20
> Pre-existing issues:
> - [High] If icssm_prueth_change_mode() fails part way through, the later
>  teardown is unbalanced, and this patch extends that to the new shared=E2=
=80=A6
>=20
> --
>=20
> net: ti: icssm-prueth: Add priority based RX IRQ handlers
>=20
> In switch, HSR and PRP modes, this commit replaces the per-port RX
> interrupts with shared high and low priority NAPI instances and IRQs. The
> shared path compares the per-frame IEP arrival timestamps from both PRU
> ports so frames reach the stack in wire-arrival order. It also converts
> the emac stats to atomic64_t, adds a firmware revision field for the IEP
> wrap value, and reorders ndo_stop() so TX is quiesced before teardown.
>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> index 04a59d8fa45b3..e2a57bbd1fdd5 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> @@ -44,6 +44,21 @@
>>  #define NETIF_PRUETH_LRE_OFFLOAD_FEATURES       (NETIF_F_HW_HSR_FWD | \
>>  =09=09=09=09=09=09 NETIF_F_HW_HSR_TAG_RM)
>> =20
>> +/* ICSSM (v2.1) - supports 64-bit IEP counter.
>> + * Firmware stores packet timestamps using lower 32 bits
>> + * which wraps at 0xffffffff.
>> + */
>> +static const struct prueth_fw_offsets fw_offsets_v2_1 =3D {
>> +=09.iep_wrap =3D 0xffffffff,
>> +};
>> +
>> +/* ICSSM (v1.0) - supports 32-bit IEP counter, which resets the
>> + * counter every one second (nanosecond resolution).
>> + */
>> +static const struct prueth_fw_offsets fw_offsets_v1_0 =3D {
>> +=09.iep_wrap =3D NSEC_PER_SEC,
>> +};
>=20
> [Severity: Medium]
> Does anything in the driver actually make the v1.0 IEP counter reset ever=
y
> second?
>=20
> ICSSM calls icss_iep_init(prueth->iep, NULL, NULL, 0). For
> am335x_icss_iep_plat_data (flags =3D 0, used for both am3356 and am4376),
> cycle_time_ns =3D=3D 0 means icss_iep_init() ends up here:
>=20
> drivers/net/ethernet/ti/icssg/icss_iep.c:icss_iep_init() {
>    ...
>=09if (cycle_time_ns)
>=09=09icss_iep_enable_shadow_mode(iep);
>=09else
>=09=09icss_iep_enable(iep);
>=09icss_iep_settime(iep, ktime_get_real_ns());
>    ...
> }
>=20
> icss_iep_enable() only sets CNT_ENABLE. Only
> icss_iep_enable_shadow_mode() sets IEP_CMP_CFG_CMP0_RST_CNT_EN and loads
> CMP0. icss_iep_settime() also seeds the counter with the low 32 bits of
> wall time, which can be well above 1e9.
>=20
> Unless the v1.0 PRU firmware programs CMP0 itself, the counter would
> free-run and wrap at 2^32 ns, about 4.29 s. Wouldn't the comparison in
> icssm_prueth_common_emac_rx_packets() then use the wrong threshold?
>=20
>=09if (pkt_ts > pkt_ts_o)
>=09=09port =3D (pkt_ts - pkt_ts_o) > (iep_wrap / 2) ?
>=09=09=090 : 1;
>=20
> With iep_wrap / 2 =3D 0.5 s, two pending frames whose real arrival gap is
> between 0.5 s and about 3.8 s would be treated as wrapped, and the later
> frame would be delivered first.
>=20
> If the firmware does set up the 1 s reset, could the comment say so?
>=20
> [ ... ]

We will address this in the next version.

>=20
>> @@ -1120,17 +1158,41 @@ static int icssm_emac_ndo_stop(struct net_device=
 *ndev)
>>  {
>>  =09struct prueth_emac *emac =3D netdev_priv(ndev);
>>  =09struct prueth *prueth =3D emac->prueth;
>> +=09unsigned long flags;
>> =20
>> -=09prueth->emac_configured &=3D ~BIT(emac->port_id);
>> +=09/* Mark the port as down. Queue wakeups check this bit under
>> +=09 * emac->lock, so no wakeup can happen after this point.
>> +=09 */
>> +=09spin_lock_irqsave(&emac->lock, flags);
>> +=09WRITE_ONCE(prueth->emac_configured,
>> +=09=09   prueth->emac_configured & ~BIT(emac->port_id));
>> +=09spin_unlock_irqrestore(&emac->lock, flags);
>> =20
>>  =09/* disable the mac port */
>>  =09icssm_prueth_port_enable(emac, false);
>> =20
>> +=09/* Stop TX first. netif_tx_disable() also waits for an xmit that is
>> +=09 * already running. Then cancel any tx_hrtimer that xmit may have
>> +=09 * armed.
>> +=09 */
>> +=09netif_tx_disable(ndev);
>> +=09hrtimer_cancel(&emac->tx_hrtimer);
>=20
> [Severity: Low]
> This isn't a bug, but this reordering seems to also fix a race that was
> already there before this patch.
>=20
> Before, icssm_emac_ndo_stop() ran phy_stop() -> napi_disable() ->
> hrtimer_cancel(). icssm_emac_tx_timer_callback() woke the queue whenever
> it was stopped, without checking any state.
>=20
> icssm_prueth_change_mode() calls ndo_stop() and ndo_open() directly while
> netif_running() stays true. A tx_hrtimer armed earlier by the -ENOBUFS
> xmit path could fire before hrtimer_cancel() and wake the queue:
>=20
> icssm_prueth_change_mode()
>  icssm_emac_ndo_stop()
>    phy_stop()
>                          icssm_emac_tx_timer_callback()
>                            netif_wake_queue()
>                          icssm_emac_ndo_start_xmit()
>    hrtimer_cancel()
>=20
> TX could then write into OCMC and the shared RAM queue descriptors while
> the PRUs are halted and icssm_prueth_hostinit() re-initialises them. The
> existing EMAC <-> switch transition is already exposed to this.
>=20
> Could this part be split out as a separate fix with a Fixes: tag, so it
> can go to net and stable? As it stands, it is bundled into a feature patc=
h.
>=20

Yes this is a pre-existing issue, this will be posted as a fix patch.

>> =20
>>  =09/* stop PHY */
>>  =09phy_stop(emac->phydev);
>> =20
>> -=09napi_disable(&emac->napi);
>> -=09hrtimer_cancel(&emac->tx_hrtimer);
>> +=09if (PRUETH_IS_EMAC(prueth)) {
>> +=09=09napi_disable(&emac->napi);
>> +=09=09free_irq(emac->rx_irq, ndev);
>> +=09} else {
>> +=09=09if (!prueth->emac_configured &&
>> +=09=09    (PRUETH_IS_SWITCH(prueth) || prueth_is_lre(prueth))) {
>> +=09=09=09napi_disable(&prueth->napi_lpq);
>> +=09=09=09napi_disable(&prueth->napi_hpq);
>> +=09=09}
>> +=09=09/* Free IRQs on last port before halting PRU */
>> +=09=09icssm_prueth_common_free_irqs(emac);
>> +=09}
>=20
> [Severity: Medium]
> Are the shared NAPI instances attached to the right net_device here?
>=20
> napi_hpq and napi_lpq service the host queues of both PRU ports.
> netif_napi_add() puts them on the MII0 ndev only, though. If MII0 is
> stopped while MII1 stays up, icssm_emac_ndo_stop() sees
> emac_configured still non-zero. It then leaves both NAPIs enabled on a
> netdev that the core now considers closed. __dev_close_many() expects
> the driver to have disabled its NAPIs by that point.
>=20
> This shows up even in normal use. netdev_nl_napi_fill_one() and
> netdev_nl_napi_dump_one() skip NAPIs whose dev is not up. As a result,
> NETDEV_CMD_NAPI_GET hides the two instances that actually carry MII1
> traffic. The threaded, gro_flush_timeout and napi_defer_hard_irqs knobs
> on MII1 only touch the idle emac->napi. The same knobs on the down MII0
> control the live path.
>=20
> The removal path is worse. icssm_prueth_remove() unregisters MII0
> before MII1. Only MII1's ndo_stop() reaches napi_disable() and
> napi_hash_del().
>=20
> The ndev does not set netns_immutable. Unlinking MII0 alone from the
> bridge or HSR master keeps Switch/HSR/PRP mode, because br_members or
> hsr_members is still non-zero. So MII0 can be moved into another netns
> while the shared NAPIs stay live.
>=20
> If that netns is being torn down during remove, netdev_run_todo() for
> MII0 calls net_unreg_done(). cleanup_net() can then go on to free
> net->mib.net_statistics in ipv4_mib_exit_net(). At that point napi_hpq
> and napi_lpq are still hashed with napi->dev =3D=3D MII0.
>=20
> A busy poller can find them through napi_by_id(), for example via an
> io_uring registered NAPI ID. It can then run __napi_busy_loop() and do
>=20
>=09__NET_ADD_STATS(dev_net(napi->dev),
>=09=09=09LINUX_MIB_BUSYPOLLRXPACKETS, work);
>=20
> into the freed per-CPU memory. Setting this up needs root, but it is
> still a use-after-free write.
>=20
> Would it be cleaner to host the shared NAPIs on a dummy netdev from
> alloc_netdev_dummy()? Some drivers with NAPIs shared between ports do
> that. Or is there a reason these have to sit on MII0?
>=20

We will address this in the next version.

> [Severity: High]
> This is a pre-existing issue, but this patch extends it to the new shared
> NAPI and IRQ resources.
>=20
> Can this teardown run when the shared NAPIs were never enabled, or were
> already disabled?
>=20
> icssm_prueth_change_mode() returns on the first ndo_open() failure. It
> does not roll back or reopen the remaining ports, so the core still sees
> every port as netif_running:
>=20
>=09ret =3D ndev->netdev_ops->ndo_open(ndev);
>=09if (ret < 0) {
>=09=09netdev_err(ndev, "failed to start: %d", ret);
>=09=09return ret;
>=09}
>=20
> For example, bridge linking switches to SWITCH mode and
> icssm_prueth_sw_boot_prus() fails, e.g. because the switch firmware is
> missing. ndo_open() then fails before napi_enable() of napi_hpq and
> napi_lpq, and emac_configured stays 0.
>=20
> The other case is icssm_prueth_common_request_irqs() failing. Its error
> path has already disabled both NAPIs:
>=20
> free_napi_hpq_lpq:
>=09napi_disable(&prueth->napi_lpq);
>=09napi_disable(&prueth->napi_hpq);
>=20
> A later 'ip link set ethX down' goes dev_close() -> icssm_emac_ndo_stop()=
.
> With emac_configured =3D=3D 0 and eth_type =3D=3D SWITCH, it calls napi_d=
isable()
> on a NAPI that is already disabled. napi_disable_locked() would then spin
> forever with RTNL held:
>=20
>=09while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
>=09=09usleep_range(20, 200);
>=09=09val =3D READ_ONCE(n->state);
>=09}
>=20
> Even without the hang, icssm_prueth_common_free_irqs() would call
> free_irq() on rx_lpq_irq and rx_hpq_irq, which were never requested.
>=20
> The old code had the same unbalanced pattern for emac->napi and
> emac->rx_irq. Should ndo_stop() track whether the shared NAPIs and IRQs
> were actually set up before it tears them down?
>=20
> [ ... ]
>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> new file mode 100644
>> index 0000000000000..aa870a23892f8
>> --- /dev/null
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> @@ -0,0 +1,316 @@
>=20
> [ ... ]
>=20
>> +=09=09} else if (!(READ_ONCE(prueth->emac_configured) &
>> +=09=09=09     BIT(emac_p->port_id))) {
>> +=09=09=09/* The port is down or being stopped, but the shared
>> +=09=09=09 * NAPI is still running for the other port. Frames that
>> +=09=09=09 * firmware queued before it saw the port go down may
>> +=09=09=09 * still be pending. Drop them, so they are not
>> +=09=09=09 * delivered to a down netdev or left stale until the
>> +=09=09=09 * port is opened again.
>> +=09=09=09 */
>> +=09=09=09update_rd_ptr =3D *bd_wr_ptr_p;
>> +=09=09} else {
>> +=09=09=09update_rd_ptr =3D *bd_rd_ptr_p;
>> +=09=09=09ret =3D icssm_emac_rx_packet(emac_p, &update_rd_ptr,
>> +=09=09=09=09=09=09   pkt_info_p, rxqueue_p);
>=20
> [Severity: Medium]
> What happens to the pending frames when netdev_alloc_skb_ip_align()
> fails here?
>=20
> icssm_emac_rx_packet() returns -ENOMEM. Then
> icssm_prueth_common_emac_rx_packets() returns used without writing
> queue_desc->rd_ptr or queue_desc_o->rd_ptr. Because used is below
> quota, icssm_prueth_common_napi_poll_hpq() and
> icssm_prueth_common_napi_poll_lpq() call napi_complete_done() and
> enable_irq(). They behave as if both queues had been drained.
>=20
> The PRUSS INTC uses handle_level_irq(). pruss_intc_irq_ack() has
> already cleared the system event through PRU_INTC_SICR before
> icssm_prueth_common_emac_rx_hardirq() ran. Re-enabling the IRQ does
> not raise it again for frames that are already in the queue.
>=20
> The failed frame then waits, along with everything queued behind it on
> both ports for that priority. It waits until another frame arrives and
> the firmware raises a new event. On a quiet link that could take a long
> time. If the ring fills in the meantime, frames are lost to overflow.
>=20
> icssm_emac_rx_packets() has the same pattern. This patch adds a new
> instance of it that now handles all switch, HSR and PRP traffic.
>=20
> Should an allocation failure return budget, so that NAPI polls again?
> Or should it drop the frame, advance the read pointer and count the
> drop? Which one fits the firmware better?
>=20

In case of RSTP/HSR/PRP we will address this in next version. This needs to
be addressed in icssm_prueth.c i.e.,for EMAC protocol as well and we will p=
ost
this as a separate fix for EMAC protocol.

> [Severity: Medium]
> Is this check enough to keep frames away from a port that is being
> stopped?
>=20
> The bit is read here without a lock. icssm_emac_ndo_stop() clears it
> under emac->lock, which the RX path never takes.
>=20
> When the peer port is still configured, ndo_stop() skips napi_disable()
> on napi_hpq and napi_lpq. It also does not call napi_synchronize() or
> synchronize_net().
>=20
> A poll that saw the bit set just before it was cleared could then do
> this:
>=20
> CPU0 (shared NAPI poll)              CPU1
> reads emac_configured, bit set
>                                     icssm_emac_ndo_stop(port B)
>                                       clears bit under emac->lock
>                                       ...
>                                       returns
> icssm_emac_rx_packet(port B)
>  netdev_alloc_skb_ip_align()
>  netif_receive_skb()
>  icssm_prueth_sw_learn_fdb()
>=20
> Threaded NAPI or PREEMPT_RT widens the window, because the poll can be
> preempted between the check and the delivery.
>=20
> icssm_prueth_remove() has the same window. It unregisters MII0 first,
> while the shared NAPIs bound to MII0 are still active for MII1.
>=20
> Before this patch, ndo_stop() called napi_disable() on each port's own
> emac->napi, which waited for any in-flight poll.
>=20
> Should ndo_stop() synchronize with the shared NAPIs after clearing the
> bit? Without that, the commit message's claim that this "keeps frames
> from being delivered to a netdev that is down" does not fully hold.
>=20

We will address this in the next version.

> --
> Sashiko AI review =C2=B7
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208114839.115963=
-1-saivarun%40couthit.com

Thanks and Regards,
Sai Varun M.
