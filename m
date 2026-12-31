Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.240.164.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719419;
	b=g02/pVEUnv0cXgxn91zCG36lQT3Hkqdrvsi3BN0fulsla3O07L1WS5aavkhO4zBl2fTA
	 v8AzOSHZ7EhtqRcF7fsAxFZgiOMwsWkf+mQY6kSZ/64BZNrcszTn/kS53YkMuWsypda7s
	 WZqwRIe0PIp6C8M2JQXQxmcvFVFPk0+Ivb4xLlvczTalDkCgGNac63WBPqidyXsuZYej3
	 l2xrSSMfDDfuYKfD0bE6lS7139D16UJ+0kK2YErhRmQIR9u9+a/FBYtXW0CLuWmVrbSGB
	 ksQLXtgoAM7bD364Glm0dzYgJhXLAc60k7oxp601Js2FgRyPYjymbdoNWSplQuCbSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719419;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 X-Virus-Scanned:Received:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Mailer:Thread-Topic:
	 Thread-Index:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=QUsQN/kGhf3MZwYCEXuDkKDCXKsjrJYoLDKHH0cKgWA=;
	b=C5fOSlmI7LiR4tPpdQ9Gyw9RTL0Rp/UrLXBS9191hnvFJ/FMXV/7HJ1qijdjU/mSVCl8
	 gsTSjlsRxCNiZfefJcsCkpZ365cz5vQRgL3q77s2P3SrD9Xk0SVBqVhyB5WCSnzQBPYhb
	 A1rpoBd1B3wuRO1sJBcLU21kYp5SbZzV9ylvZJBoIhjbahXkun0hPuidrfNFt7t/ZtVGj
	 CHBCWuYWVm2ATv4moDcmimsDqedjH+QeLvy3RKm/sJM2ta+3yQNa2LRCkxe5wJ5lzKHEI
	 vgXGyNNvAkwioGK11zT9GBo0bw53iDCfQsuq+2eYOdxg7rmRybXyuwV63xnBX5DzGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=couthit.com;
	spf=pass smtp.mailfrom=couthit.com;
	dkim=pass header.d=couthit.com header.i=@couthit.com header.a=rsa-sha256 header.s=default header.b=fRY7rGEh;
	arc=none smtp.remote-ip=162.240.164.96
Received: from server.couthit.com (server.couthit.com [162.240.164.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F28606A31F;
	Thu, 31 Dec 2026 12:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=couthit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=couthit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=couthit.com header.i=@couthit.com header.a=rsa-sha256 header.s=default header.b=fRY7rGEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=couthit.com
	; s=default; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:
	References:In-Reply-To:Message-ID:Cc:To:From:Date:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=QUsQN/kGhf3MZwYCEXuDkKDCXKsjrJYoLDKHH0cKgWA=; b=fRY7rGEhRwSINadHVYHmpfCX5C
	Ahveu6kC7TJo+A0uy8V6WVHN0Sd2ixNfWIEe1MQiDbgAqM7lOjHpXPQsSe/+yDgNCk9FBivOab2JN
	1pGOaaCoCU8MxMVX5ZSCcxISkWLOqnrH5gpmIr/Flpaj63kDH5d4IU1rKTl/TygkeIVzaWvlq5m8K
	G7MJc/iZ4iwoHUsZrOwTxVmPOzFP6/P427X/86WZ0vtG9Htcs7A2TzMrkXLhHr1863od+VPHG5Osk
	bpQkH3Ore1cCBgx9Oc14pTKzeyWL9ZpNds/yfcgPxzkspWllaxy5gbX73bPXqRKlOJBPjUx3JMNUY
	6ebT+MmA==;
Received: from [115.246.246.98] (port=31297 helo=zimbra.couthit.internal)
	by server.couthit.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <saivarun@couthit.com>)
	id 1xjF5T-00000004N8U-3Jut;
	Thu, 31 Dec 2026 07:16:56 -0500
Received: from localhost (localhost [127.0.0.1])
	by zimbra.couthit.internal (Postfix) with ESMTP id 225221A65FB1;
	Thu, 31 Dec 2026 17:46:52 +0530 (IST)
Received: from zimbra.couthit.internal ([127.0.0.1])
 by localhost (zimbra.couthit.internal [127.0.0.1]) (amavis, port 10032)
 with ESMTP id LAyUGMZoL6Xv; Thu, 31 Dec 2026 17:46:50 +0530 (IST)
Received: from localhost (localhost [127.0.0.1])
	by zimbra.couthit.internal (Postfix) with ESMTP id C0CDC1A65F97;
	Thu, 31 Dec 2026 17:46:50 +0530 (IST)
X-Virus-Scanned: amavis at couthit.internal
Received: from zimbra.couthit.internal ([127.0.0.1])
 by localhost (zimbra.couthit.internal [127.0.0.1]) (amavis, port 10026)
 with ESMTP id wg-jfF3iqMX9; Thu, 31 Dec 2026 17:46:50 +0530 (IST)
Received: from zimbra.couthit.internal (zimbra.couthit.internal [10.10.10.103])
	by zimbra.couthit.internal (Postfix) with ESMTP id 9FAA11A65FB1;
	Thu, 31 Dec 2026 17:46:50 +0530 (IST)
Date: Thu, 31 Dec 2026 17:46:50 +0530 (IST)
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
Message-ID: <30475680.161147.1798719410593.JavaMail.zimbra@couthit.internal>
In-Reply-To: <179707817921.3148.3351081960913053407@kernel.org>
References: <20261208114839.115963-4-saivarun@couthit.com> <179707817921.3148.3351081960913053407@kernel.org>
Subject: Re: [PATCH net-next v7 3/3] net: ti: icssm-prueth: Support
 duplicate HW offload feature for HSR and PRP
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
Thread-Topic: icssm-prueth: Support duplicate HW offload feature for HSR and PRP
Thread-Index: bmEgh1y87JBPyNOhsG+y5kM5/jumUw==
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

> Thank you for your contribution! Sashiko AI review found 8 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 4 =C2=B7 Low: 4 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] The patch changes the host/firmware ABI for HSR/PRP but keeps
>  the firmware file names and adds no version check, so the driver=E2=80=
=A6
> - [Medium] NETIF_F_HW_HSR_DUP is now part of
>  NETIF_PRUETH_LRE_OFFLOAD_FEATURES and is advertised whenever the=E2=80=
=A6
> - [Medium] The TX free-space test in icssm_prueth_tx_enqueue(), `if
>  (pkt_block_size > free_blocks) return -ENOBUFS;`, lets a frame use=E2=80=
=A6
> - [Medium] In HSR/PRP mode, icssm_emac_ndo_start_xmit() takes
>  prueth->lre_host_queue_lock[qid - 2] with plain spin_lock().
> - [Low] The commit message leaves out several behaviour changes that go
>  beyond the shared-queue/DUP feature.
> - [Low] The new LRE queue tables disagree on the size of the same BD
>  rings.
> - [Low] The NRT buffer descriptor comment in icssm_switch.h still
>  documents bits 8..12 as Block_length.
> - [Low] In icssm_prueth_common_emac_rx_packets() the comment above the BD
>  write-back now reads "Leave the BD intact after reading.
>=20
> Pre-existing issues:
> - [Low] This was not introduced by this patch.
>=20
> --
>=20
> net: ti: icssm-prueth: Support duplicate HW offload feature for HSR and P=
RP
>=20
> This patch adds HSR/PRP TX duplicate offload. A TX queue is shared
> between the two PRU ports, so a frame is written once into OCMC RAM and
> the firmware sends it on both ports. NETIF_F_HW_HSR_DUP is advertised and
> tied to the FWD and TAG_RM features. The RX path now uses a new HostRecv
> BD bit and strips the HSR tag from the middle of the frame. The patch
> needs updated HSR/PRP firmware, and the firmware file names are unchanged=
.
>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> index e2a57bbd1fdd5..328d670237f33 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth.c
>> @@ -36,12 +36,14 @@
>=20
> [ ... ]
>=20
>>  #define NETIF_PRUETH_LRE_OFFLOAD_FEATURES       (NETIF_F_HW_HSR_FWD | \
>> +=09=09=09=09=09=09 NETIF_F_HW_HSR_DUP | \
>>  =09=09=09=09=09=09 NETIF_F_HW_HSR_TAG_RM)
>=20
> [Severity: Medium]
> Can advertising NETIF_F_HW_HSR_DUP here stop all transmission on an
> icssm slave when the other slave is a different NIC?
>=20
> The HSR core trusts the flag without conditions:
>=20
> net/hsr/hsr_forward.c:hsr_forward_do() {
>    ...
>=09=09if ((port->dev->features & NETIF_F_HW_HSR_DUP) && sent)
>=09=09=09continue;
>    ...
> }
>=20
> icssm_prueth_hsr_port_link() accepts the link as long as the peer icssm
> port also has the offload features. It only switches the firmware to
> HSR/PRP when both icssm ports are members:
>=20
>=09if (!prueth_is_lre(prueth) && prueth->hsr_members =3D=3D all_slaves) {
>=09=09ret =3D icssm_prueth_change_mode(prueth, mode);
>=20
> Otherwise it returns 0 and the firmware stays in dual-EMAC mode.
>=20
> For example, take hsr0 with slave A on another NIC and slave B on eth2.
> The offload features are enabled on eth2 and eth3, but eth3 is not in
> hsr0. Each frame goes out on slave A first, which sets sent. eth2 is then
> skipped because it advertises DUP, and nothing in hardware duplicates the
> frame. So eth2 never sends any HSR/PRP frames.
>=20
> Before this patch only FWD and TAG_RM were advertised. FWD offload in
> hsr_device.c requires both slaves to have NETIF_F_HW_HSR_FWD, so this
> mixed setup still sent frames on both ports.
>=20
> Should DUP, or the link itself, be refused unless both icssm ports are
> slaves of the same HSR device?
>=20
> [ ... ]

We will address this in the next version.

>=20
>> @@ -610,6 +646,34 @@ static int icssm_prueth_tx_enqueue(struct prueth_em=
ac
>> *emac,
>>  =09=09free_blocks =3D buffer_desc_count;
>>  =09}
>> =20
>> +=09/* Fetch queue state for the second LRE port */
>> +=09if (prueth_is_lre(prueth)) {
>=20
> [ ... ]
>=20
>> +=09=09if (write_block > read_block_other_port) {
>> +=09=09=09free_blocks_other_port =3D buffer_desc_count -
>> +=09=09=09=09=09=09 write_block;
>> +=09=09=09free_blocks_other_port +=3D read_block_other_port;
>> +=09=09} else if (write_block < read_block_other_port) {
>> +=09=09=09free_blocks_other_port =3D read_block_other_port -
>> +=09=09=09=09=09=09 write_block;
>> +=09=09} else {
>> +=09=09=09free_blocks_other_port =3D buffer_desc_count;
>> +=09=09}
>> +
>> +=09=09if (free_blocks_other_port < free_blocks)
>> +=09=09=09free_blocks =3D free_blocks_other_port;
>> +=09}
>>  =09pkt_block_size =3D DIV_ROUND_UP(pktlen, ICSS_BLOCK_SIZE);
>>  =09if (pkt_block_size > free_blocks) /* out of queue space */
>>  =09=09return -ENOBUFS;
>=20
> [Severity: Medium]
> Can this check let a frame fill the ring exactly, so the new wr_ptr ends
> up equal to a PRU's rd_ptr?
>=20
> When write_block > read_block, free_blocks is N - w + r. If
> pkt_block_size equals free_blocks, update_block =3D (w + pkt_block_size) =
%
> N =3D r. That gives wr_ptr =3D=3D rd_ptr, which is the empty state both h=
ere
> (free_blocks =3D buffer_desc_count) and on the RX side.
>=20
> With the new shared LRE queue, the same value is then written to both
> PRUs:
>=20
>=09if (prueth_is_lre(prueth))
>=09=09writew(update_wr_ptr, &queue_desc_other_port->wr_ptr);
>=20
> Say a frame exactly fills the space up to the slower PRU's rd_ptr. If the
> firmware treats rd_ptr =3D=3D wr_ptr as empty, as the driver does, would =
that
> PRU skip its whole backlog? The faster PRU has already sent those frames.
> The duplicates would then be missing on one LAN, and later frames would
> overwrite that part of the ring.
>=20
> Would keeping one block free avoid this? That means returning -ENOBUFS
> when pkt_block_size >=3D free_blocks, in both the own-port and peer-port
> checks. The own-port check predates this patch. The peer-port accounting,
> and its effect with two consumers, are new here.
>=20
> [ ... ]

This is a common API for all protocols. We will consider this as a pre-exis=
ting
issue and post the fix as a separate patch.

>=20
>> @@ -744,11 +860,38 @@ int icssm_emac_rx_packet(struct prueth_emac *emac,=
 u16
>> *bd_rd_ptr,
>=20
> [ ... ]
>=20
>>  =09/* calculate new pointer in ram */
>>  =09*bd_rd_ptr =3D rxqueue->buffer_desc_offset + (update_block * BD_SIZE=
);
>> =20
>> -=09/* Exclude the HSR tag bytes already stripped by firmware, if any. *=
/
>> -=09actual_pkt_len =3D pkt_info->length - start_offset;
>> +=09if (PRUETH_IS_HSR(emac->prueth)) {
>> +=09=09if (!pkt_info->host_recv_flag)
>> +=09=09=09return 0;
>=20
> [Severity: Medium]
> What happens here with the existing HSR/PRP firmware images?
>=20
> This patch changes the host/firmware interface for HSR and PRP. The
> firmware file names stay ti-pruss/*-pruhsr-fw.elf and
> ti-pruss/*-pruprp-fw.elf. The fw_rev field added by "Add priority based
> RX IRQ handlers" is not used to reject an incompatible image.
>=20
> With an older image:
>=20
> - icssm_switch.h still documents bits 8..12 as Block_length. Bit 10
>  (PRUETH_BD_HOST_RECV_MASK) is then just part of the block length, and
>  any HSR frame with it clear is silently dropped by the return 0 above.
>=20
> - Delivered frames no longer have the old start offset skipped. That
>  handling ("Exclude the HSR tag bytes already stripped by firmware") is
>  removed, so their contents are corrupted.
>=20
> - In icssm_prueth_tx_enqueue(), the new TX BD bits are written into
>  fields that the old firmware reads as Block_length and Port:
>=20
>=09=09=09wr_buf_desc |=3D PRUETH_BD_LAN_INFO_MASK;
>=09=09=09wr_buf_desc |=3D PRUETH_BD_RED_PKT_MASK;
>=20
> This also breaks bisection for HSR/PRP. The earlier "Add HSR and PRP HW
> offload mode support" commit works only with the old interface. This
> commit works only with the new one, and both use the same file names.
>=20
> Documentation/driver-api/firmware/firmware-usage-guidelines.rst asks for
> the file name to carry the ABI major version, or for the driver to detect
> the version. Could the new firmware get new file names? Or could the
> driver check fw_rev and refuse the LRE modes when it does not match?
>=20
> [ ... ]

We will review and revert back on this feedback.

>=20
>> @@ -1327,17 +1479,30 @@ static enum netdev_tx icssm_emac_ndo_start_xmit(=
struct
>> sk_buff *skb,
>=20
> [ ... ]
>=20
>>  =09qid =3D icssm_prueth_get_tx_queue_id(emac->prueth, skb);
>> +=09/* Select the TX queue spin lock for this queue ID */
>> +=09if (prueth_is_lre(emac->prueth))
>> +=09=09lock_queue =3D &emac->prueth->lre_host_queue_lock[qid - 2];
>> +=09else
>> +=09=09lock_queue =3D &emac->host_queue_lock[qid - 2];
>> +
>> +=09if (eth_skb_pad(skb)) {
>> +=09=09if (netif_msg_tx_err(emac) && net_ratelimit())
>> +=09=09=09netdev_err(ndev, "packet pad failed\n");
>> +=09=09atomic64_inc(&emac->stats.tx_dropped);
>> +=09=09return NETDEV_TX_OK;
>> +=09}
>> +
>=20
> [Severity: Low]
> This isn't a bug, but the commit message doesn't mention several changes
> that also affect dual-EMAC and switch modes:
>=20
> - icssm_emac_ndo_start_xmit() takes new TX spinlocks in every mode.
>  Non-LRE modes take the per-emac host_queue_lock[], although a
>  single-queue netdev is already serialized by the txq lock.
>=20
> - eth_skb_pad() moves out of icssm_prueth_tx_enqueue(), and a pad failure
>  now returns NETDEV_TX_OK. The generic "packet queue failed" error path
>  and its log message are removed.
>=20
> - The PORT_MAC_ADDR write moves from icssm_prueth_sw_port_config() to
>  icssm_prueth_sw_emac_config(). It now runs on every open, before the
>  emac_configured early return.
>=20
> - In HSR mode, icssm_prueth_common_emac_rx_packets() no longer zeroes the
>  RX BD after use. This turns off the stale-BD protection added by "Add
>  priority based RX IRQ handlers". The removed comment said "a misaligned
>  rd_ptr would otherwise mistake stale data for a valid incoming frame".
>=20
> Could the commit message describe these changes, or could they go into
> separate patches?
>=20

We will address this in the next version.

>> +=09spin_lock(lock_queue);
>>  =09ret =3D icssm_prueth_tx_enqueue(emac, skb, qid);
>> +=09spin_unlock(lock_queue);
>=20
> [Severity: Medium]
> Can this deadlock when netpoll sends on the other slave port?
>=20
> lre_host_queue_lock[] lives in struct prueth and is shared by both slave
> netdevs, but it is taken with plain spin_lock(). Before calling
> ndo_start_xmit with IRQs disabled, netpoll only does a trylock on the
> target netdev's own txq:
>=20
> net/core/netpoll.c:__netpoll_send_skb() {
>    ...
>=09=09if (HARD_TX_TRYLOCK(dev, txq)) {
>=09=09=09if (!netif_xmit_stopped(txq))
>=09=09=09=09status =3D netpoll_start_xmit(skb, dev, txq);
>    ...
> }
>=20
> Suppose eth2's normal xmit holds the LRE lock (BH disabled, IRQs
> enabled) and netpoll then sends on eth3. The eth3 txq trylock succeeds,
> and then:
>=20
> - If netpoll runs in a context that interrupted the lock holder on the
>  same CPU, that CPU spins forever on a lock it already holds.
>=20
> - During a panic, if a stopped CPU held the lock, the panicking CPU spins
>  forever.
>=20
> In this tree netconsole is CON_NBCON | CON_NBCON_ATOMIC_UNSAFE, so an
> ordinary hardirq printk does not reach netpoll. The realistic triggers
> are:
>=20
> - The unsafe atomic flush at panic time. A hang there blocks panic
>  output and the panic_timeout reboot.
>=20
> - PREEMPT_RT, where netconsole's write_thread path reaches this lock
>  with IRQs disabled.
>=20
> Before this patch TX serialization was per netdev, so netpoll's trylock
> covered this case. Would spin_lock_irqsave(), or spin_trylock() returning
> NETDEV_TX_BUSY, avoid the same-CPU case?
>=20
>> -=09if (ret) {
>> -=09=09if (ret !=3D -ENOBUFS && netif_msg_tx_err(emac) &&
>> -=09=09    net_ratelimit())
>> -=09=09=09netdev_err(ndev, "packet queue failed: %d\n", ret);
>> +=09if (ret)
>>  =09=09goto fail_tx;
>> -=09}
>=20
> [ ... ]

We will address this in the next version.

>=20
>> @@ -1352,10 +1517,6 @@ static enum netdev_tx icssm_emac_ndo_start_xmit(s=
truct
>> sk_buff *skb,
>>  =09=09=09      us_to_ktime(HR_TIMER_TX_DELAY_US),
>>  =09=09=09      HRTIMER_MODE_REL_PINNED);
>>  =09=09ret =3D NETDEV_TX_BUSY;
>> -=09} else {
>> -=09=09/* error */
>> -=09=09atomic64_inc(&emac->stats.tx_dropped);
>> -=09=09ret =3D NET_XMIT_DROP;
>>  =09}
>> =20
>>  =09return ret;
>=20
> [Severity: Low]
> This is a pre-existing issue, not one introduced by this patch. The
> kernel-doc for icssm_prueth_tx_enqueue() says "Return: 0 (Success)", but
> the function returns -ENOBUFS when the queue is full, and this caller
> relies on that value.
>=20
> With the generic error branch removed, fail_tx only handles -ENOBUFS.
> Any other value would be returned unchanged as a netdev_tx_t.
> icssm_prueth_tx_enqueue() only returns 0 or -ENOBUFS today. Could the
> kernel-doc list the -ENOBUFS return so this contract is written down?
>=20
> [ ... ]
>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> index aa870a23892f8..0fb43bf6887b0 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_common.c
>> @@ -168,16 +168,17 @@ static int icssm_prueth_common_emac_rx_packets(str=
uct
>> prueth_emac *emac,
>>  =09=09=09used++;
>>  =09=09}
>> =20
>> -=09=09/* Zero the BD after consuming it, a misaligned rd_ptr
>> -=09=09 * would otherwise mistake stale data for a valid incoming
>> -=09=09 * frame.
>> +=09=09/* Leave the BD intact after reading. Firmware reuses it to
>> +=09=09 * forward the frame to the second HSR port.
>>  =09=09 */
>>  =09=09if (port =3D=3D 0) {
>> -=09=09=09writel(0, shared_ram + bd_rd_ptr);
>> +=09=09=09if (!PRUETH_IS_HSR(prueth))
>> +=09=09=09=09writel(0, shared_ram + bd_rd_ptr);
>>  =09=09=09writew(update_rd_ptr, &queue_desc->rd_ptr);
>>  =09=09=09bd_rd_ptr =3D update_rd_ptr;
>=20
> [Severity: Low]
> This isn't a bug, but the new comment says the BD is left intact, while
> the code below it still zeroes the BD in every non-HSR mode (switch,
> PRP):
>=20
>=09=09=09if (!PRUETH_IS_HSR(prueth))
>=09=09=09=09writel(0, shared_ram + bd_rd_ptr);
>=20
> The old reason for zeroing (a misaligned rd_ptr could treat stale data as
> a valid frame) was removed. Could the comment say three things?
>=20
> - The BD is left intact only in HSR mode.
> - Why the other modes still zero it.
> - What protects HSR mode from stale BDs instead.
>=20
> [ ... ]

We will address this in the next version.

>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
>> b/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
>> index 9d67fc7c23acc..7bc65b2901cbb 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_prueth_switch.c
>> @@ -199,6 +199,189 @@ static const struct prueth_queue_info
>> rx_queue_infos[][NUM_QUEUES] =3D {
>=20
> [ ... ]
>=20
>> +=09[PRUETH_PORT_QUEUE_MII0] =3D {
>> +=09=09[PRUETH_QUEUE1] =3D {
>> +=09=09=09P0_Q3_BUFFER_OFFSET,
>> +=09=09=09P0_Q3_BUFFER_OFFSET +
>> +=09=09=09=09((HOST_QUEUE_3_SIZE - 1) * ICSS_BLOCK_SIZE),
>> +=09=09=09P0_Q3_BD_OFFSET,
>> +=09=09=09P0_Q3_BD_OFFSET + ((HOST_QUEUE_1_SIZE - 1) * BD_SIZE),
>> +=09=09},
>> +=09=09[PRUETH_QUEUE2] =3D {
>> +=09=09=09P0_Q4_BUFFER_OFFSET,
>> +=09=09=09P0_Q4_BUFFER_OFFSET +
>> +=09=09=09=09((HOST_QUEUE_4_SIZE - 1) * ICSS_BLOCK_SIZE),
>> +=09=09=09P0_Q4_BD_OFFSET,
>> +=09=09=09P0_Q4_BD_OFFSET + ((HOST_QUEUE_2_SIZE - 1) * BD_SIZE),
>> +=09=09},
>=20
> [Severity: Low]
> Are the buffer_desc_end values in these two MII0 entries using the right
> queue size? They point at the P0_Q3 and P0_Q4 BD rings but use
> HOST_QUEUE_1_SIZE and HOST_QUEUE_2_SIZE. The buffer end in the same
> entries uses HOST_QUEUE_3_SIZE and HOST_QUEUE_4_SIZE.
>=20
> lre_rx_queue_infos[PRUETH_PORT_QUEUE_MII0] describes the same rings with
> the Q3/Q4 sizes, which matches the layout in icssm_switch.h:
>=20
>=09=09=09P0_Q4_BD_OFFSET,
>=09=09=09P0_Q4_BD_OFFSET + ((HOST_QUEUE_4_SIZE - 1) * BD_SIZE),
>=20
> The queue-size table written by icssm_prueth_lre_port_config() also uses
> the Q1/Q2 sizes for slots 0 and 1 on every port, including MII0:
>=20
>=09writew(HOST_QUEUE_1_SIZE, dram);
>=09writew(HOST_QUEUE_2_SIZE, dram + 2);
>=20
> All four HOST_QUEUE_n_SIZE values are 194 today, so nothing goes wrong
> yet. If one of them is changed, the driver's ring math from
> icssm_get_buff_desc_count() and the firmware's view of the ring would no
> longer match.
>=20
> [ ... ]

We will address this in the next version.

>=20
>> diff --git a/drivers/net/ethernet/ti/icssm/icssm_switch.h
>> b/drivers/net/ethernet/ti/icssm/icssm_switch.h
>> index b4d6b86605395..ec5925c812c36 100644
>> --- a/drivers/net/ethernet/ti/icssm/icssm_switch.h
>> +++ b/drivers/net/ethernet/ti/icssm/icssm_switch.h
>=20
> [ ... ]
>=20
>> @@ -51,18 +54,19 @@
>>   *=09=09=09=09address found in FDB). For switch only.
>>   * 8..12=09Block_length=09number of valid bytes in this specific block.
>>   *=09=09=09=09Will be <=3D32 bytes on last block of packet
>> + * 8=09=09RED_INFO=09Set if the frame carries an HSR or PRP
>> + *=09=09=09=09redundancy tag
>> + * 10=09=09HostRecv=09Set if the frame is destined for the host port.
>> + *=09=09=09=09For HSR only.
>>   * 13=09=09More=09=09"More" bit indicating that there are more blocks
>=20
> [ ... ]
>=20
>> - * 16..17=09Port=09=09different meaning for ingress and egress,
>> - *=09=09=09=09Ingress: Port =3D 0 indicates phy port 1 and
>> - *=09=09=09=09Port =3D 1 indicates phy port 2.
>> - *=09=09=09=09Egress: 0 sends on phy port 1 and 1 sends on
>> - *=09=09=09=09phy port 2. Port =3D 2 goes over MAC table
>> - *=09=09=09=09look-up
>> + * 16..17=09LAN=09=09Destination LAN for transmission:
>> + *=09=09=09=09bit 16 =3D LAN A, bit 17 =3D LAN B, set both to
>> + *=09=09=09=09duplicate to both LANs. For HSR and PRP only.
>=20
> [ ... ]
>=20
>> @@ -86,14 +90,21 @@
>>  #define PRUETH_BD_SW_FLOOD_MASK=09=09BIT(7)
>>  #define PRUETH_BD_SW_FLOOD_SHIFT=097
>> =20
>> +#define PRUETH_BD_RED_PKT_MASK=09=09BIT(8)
>> +#define PRUETH_BD_RED_PKT=09=098
>> +
>> +#define PRUETH_BD_HOST_RECV_MASK=09BIT(10)
>> +#define PRUETH_BD_HOST_RECV_SHIFT=0910
>=20
> [Severity: Low]
> This isn't a bug, but the descriptor comment still lists bits 8..12 as
> Block_length. The new RED_INFO (bit 8) and HostRecv (bit 10) rows fall
> inside that range, and the comment doesn't say in which mode or direction
> each meaning applies.
>=20
> The Port description for bits 16..17 is replaced by a LAN description
> that applies only to HSR/PRP. What those bits mean in EMAC and switch
> mode is no longer documented.
>=20
> The comment calls bit 8 RED_INFO, but the macro is
> PRUETH_BD_RED_PKT_MASK. The position macro PRUETH_BD_RED_PKT also lacks
> the _SHIFT suffix that every other field uses.
>=20
> --
> Sashiko AI review =C2=B7
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208114839.115963=
-1-saivarun%40couthit.com

Thanks and Regards,
Sai Varun M.
