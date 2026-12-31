Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798747061;
	b=blCCk6ztmydhomzsX3PecjbAg3BdI5OJJE641tS2NYipzUC3VKVju+e7g7lKu0wQ353A
	 cFBl5w/KIldWTH3vJbIKJh5PZl3lHuEVvigeTC2jz2xp3QF9wJwcc0+DC8R+yp+2TyZ+t
	 bW24SD10yMJurHoMWHD3LdJ6/tY85LmgjtBkpUxnlkhyDvE4VFO5dB/X6Gw4CTgcJBusk
	 vVH8hDgxS0vS5x/gvqu2jP5HzMuBufeIBgX5jwL3Xu+Mz4WGpb8N3l4S2jrzXVqYbQFMK
	 ful6Vq517b/x+l3bvGNJS5vNMkJ5kiwdY2sO+L1dEA/j0e5s6JGlUP+ZiIUWnAxcKag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WoP2o5HKj2AgtHsAVsAJ1br4c3KeB7vjg2StQLL3DLc=;
	b=dyJ4VTCGLlEkjFnzj3fMwKYtT20ALHnQT59Zr/YtPnNva55ceuwo4HM6qDNIuiPgMeKN
	 dNos0ZWlpbIXryFSmvuPVMbCRtLl3tcDbOR0GwaYA2/0CUGVk9essJdaRnEb98LDid2sx
	 3VhYVou2PCkAP1B85L9RS4h9bLCWRo8hrCTfthU4XC130B2iClYoJuDtCRYhKSX7WYM9N
	 4WTlsT5WSEiWah3P8ikBE/hQ3GOqv/lajg1b7veW6IOHiEyyxDFnd2y9axlk6HGDzPPv/
	 CBbzVnmKcOAUNfiCA0uWiWaRuPhIckj9EjKsJwd9AgKaEYEtf1Ciqw8qQ4lW8j43m8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc+2Ww1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC60606A31F;
	Thu, 31 Dec 2026 19:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc+2Ww1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5831F000C4;
	Thu, 31 Dec 2026 19:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747061;
	bh=WoP2o5HKj2AgtHsAVsAJ1br4c3KeB7vjg2StQLL3DLc=;
	h=From:To:Cc:Subject:Date;
	b=Lc+2Ww1EG/PFVBW1UYOG85AeH3JqrK1MTEc+vkau0MsA/z7Fqj4RBBzYbrcZgkrwo
	 ObwRk/GAsk8HscXMqAgz5J23CdsoFxDU+P3C6XtuuQa1Vk+TzyuzR93fPxh5IsZJxC
	 P63oLPnnPvQclhs8UscOWS41d4RibZp9w9hm+bY2PWGYg33VXLDv2/cnHmb9XTPD7n
	 QmlGs81HLhFgBIlcS+ahkTF8tQ+AV+8PEB3ftD9X8AqPUZA8oMcw3hxFtgwj/3sX15
	 T+fcsYLiA4vFv51mkoP8oajYVkkGsjbesx6ihvCBRPsAxAojbeUZZ6X8hKv0YxAdfq
	 v9LuDTJtuK+rw==
From: Jakub Kicinski <kuba@kernel.org>
To: torvalds@linux-foundation.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Networking for v7.5-rc1
Date: Thu, 31 Dec 2026 11:57:40 -0800
Message-ID: <20261231195740.302096-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus!

The following changes since commit 52ea7895c537e60cb3b6e15831ab729d3f9fac2e:

  Merge tag 'bpf-next-7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next (2026-12-22 08:36:02 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.5-rc1

for you to fetch changes up to 8666f51d72f4bd0908994ab12eb4d3e011b8f480:

  virtio-net: ignore announce requests without GUEST_ANNOUNCE (2026-12-31 11:41:54 -0800)

----------------------------------------------------------------
Accumulated fixes from last two weeks, including fixes from WiFi.

Previous releases - regressions:

 - usb: Revert "r8152: Use BMSR to detect the link state",
   fix link detection

 - eth: ixgbe: do not enable MDD without VFs

 - eth: atlantic: fix MAC addr filtering regression on Apple silicon

 - eth: mvpp2: fix false -EMSGSIZE in ethtool rule dump

Previous releases - always broken:

 - assorted WiFi hardening fixes against malicious APs

 - few fixes for socket family type confusion (IPv4 vs IPv6 on
   dual-stack paths and routing)

 - few more fixes for TCP socket transitions from connected (client)
   to listening (server) socket

 - pfkey: fix kernel stack leak in pfkey_migrate()

 - tcp: challenge ACK for SYN in SYN-RECEIVED

 - tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value

 - net: reject oversized heads in alloc_skb_with_frags(), avoid WARN

 - ipv6: cap RTA_DST and RTA_SRC copy size in rtm_to_fib6_config()

 - ovpn: avoid nesting TCP transport socket locks

Signed-off-by: Jakub Kicinski <kuba@kernel.org>

----------------------------------------------------------------
Adrian Ambrozewicz (2):
      net/ncsi: validate table sizes in Get Parameters responses
      net/ncsi: bound filter indices by the bitmap width

Ahmad Byagowi (2):
      ptp: serialize sysfs enable requests with ioctl paths
      ptp: shut down enabled unassigned EXTTS channels on unregister

Alessandro Ferrara (1):
      wifi: cfg80211: allow IGTK key indexes on mesh points

Alessandro Petrozzelli (1):
      wifi: rt2x00: rt2800lib: fallback to default RF config when EEPROM_NIC_CONF0 is 0x0000

Alex Guo (4):
      i40e: use 5000baseT in the 5G entry of i40e_speed_lut
      bng_en: add the 800G CR8, SR8 and DR8 PHY types
      ice: handle 200G PHY types in media type and PHY type dump
      ice: fix 200G ethtool speed to AQ link speed mapping

Alexey Golyshin (1):
      net: dsa: qca8k: fix NULL PHY dereference on fixed-link user ports

Altan Hacigumus (1):
      udp: avoid creating duplicate reuseport groups

Andre Brait (1):
      e1000e: work around TSO erratum that corrupts data and hangs Tx

Andrea Parri (1):
      tcp_metrics: replace reclaimed entries under RCU

Andrey Misiurov (1):
      bnx2x: fix SGE page leak on 4K page systems

Anh Nguyen Hoang (2):
      net: dsa: qca8k: do not keep a stale PVID as port default VID
      wifi: mwifiex: Fix skb leak for intra-BSS A-MSDU subframes in AP mode

Antoine Pichot (2):
      wifi: mwifiex: pcie: stop the card work before tearing down the adapter
      wifi: mwifiex: pcie: skip the card work once the adapter is gone

Antonio Quartulli (1):
      ovpn: avoid nesting TCP transport socket locks

Arun Iyengar (1):
      net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

Asterios Panoras (1):
      sock_diag: add missing netlink_net_capable() check for SOCK_DESTROY

Austin Schuh (1):
      sctp: take the RCU read lock in sctp_bind_addr_state()

Baiting Jiang (4):
      net/sched: sch_fq: avoid signed overflow in band credit refill
      net/sched: sch_htb: avoid signed deficit underflow in htb_dequeue_tree()
      net/sched: sch_htb: reject quantum above INT_MAX
      net/sched: act_gate: check octet limit before updating counter

Baoli Zhang (1):
      bonding: fix use-after-free in slave_kobj_release()

Biju Das (1):
      dt-bindings: net: renesas,rzv2h-gbeth: Document RZ/T2N SoC

Björn Töpel (1):
      net/mlx5e: xsk: Don't call virt_to_page() on UMEM

Bohdan Tsap (1):
      docs: tls: fix name of the TlsRxDeviceResync statistic

Bryam Vargas (1):
      net/smc: keep the read of the urgent byte inside the RMB

Carolina Jubran (1):
      devlink: rate: Destroy nodes children first in devl_rate_nodes_destroy()

Carson White (1):
      docs: networking: ethtool: Fix the C33 PSE substate list

Chen-Yu Tsai (4):
      net: stmmac: Explicitly limit normal descriptor buffer sizes
      net: stmmac: Align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field
      net: stmmac: Disable TX checksum offload in forced threshold DMA mode
      net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons

Chunjie Zhu (1):
      MAINTAINERS: xen-netback: update maintainers

Cygnus Qiu (1):
      net: lwtunnel: bound the headroom on input

Darong Lu (1):
      ipv6: icmp: set selectors before preferred source lookup

David Yang (1):
      net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max

Dawid Czaja (2):
      net: phy: air_en8811h: gate CKO in .prepare and .unprepare
      net: phy: air_en8811h: keep CKO state per PHY across MCU restart

Devin Wittmayer (1):
      wifi: cfg80211: keep the user's setting when another hint times out

Dharmender Garg (1):
      bnge: detach RoCE auxiliary state before releasing it

Dickson Wu (1):
      ipv6: bound routing header recursion

Dima Ruinskiy (3):
      e1000e: Add additional systems to disable K1 list
      e1000e: introduce new board type for Nova Lake PCH
      e1000e: remove K1 workaround from Nova Lake

Dragos Tatulea (2):
      net/mlx5e: Initialize LRO timeout for uplink representors
      net/mlx5e: Fix features that should survive a profile change

Elliot Edmunds (1):
      net/mlx5e: Fix shared buffer size underflow

Eren Chou (1):
      net: usbnet: don't reattach a netdev that is not open on suspend

Eric Dumazet (3):
      net/sched: pie: do not let prob exceed MAX_PROB
      tcp: reject connect() of a former listener before TCP_SYN_SENT
      tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value

Etienne AUJAMES (3):
      net/mlx5e: IPoIB, add the PKEY child underlay QPN rule after opening channels
      net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
      net/mlx5e: IPoIB, open PKEY child with max_nch channels

Eugene Lee (2):
      gve: Only assign IRQ affinity to online CPUs
      gve: Move XPS configurations to preserve user settings

Eva Kurchatova (1):
      selftests: openvswitch: flush the upcall listener's first line

Fan Gong (2):
      hinic3: Fix resource leak on close
      hinic3: Protect vport up/down with port_state_mutex

Florian Maurer (1):
      wifi: mac80211: mesh: tear down BA sessions when the peer link goes down

Forest Huang (2):
      gtp: unclone received skbs before building echo responses
      ila: copy skbs before input locator translation

Georgi Valkov (3):
      wifi: mwifiex: sdio: fix NULL dereference and deadlock in mwifiex_sdio_work()
      wifi: mwifiex: stop cmd timer before cleaning up the interface
      wifi: mwifiex: sdio: add extra delay for firmware ready on SD8887

Gleb Pesin (3):
      net: dsa: mt7530: refresh port isolation when joining a bridge
      net: dsa: mt7530: keep the filter ID when removing a VLAN member
      net: ethernet: mtk_eth_soc: look up offloaded flows under RCU

Graeme Smecher (1):
      ice: set the Rx buffer length of AF_XDP rings

Guanxin Li (1):
      octeontx2-af: Fix leaks on partial NIX health reporter setup

Guo Zihao (1):
      net: greth: keep the TX rollback inside the descriptor ring

Guoping Luo (1):
      net: use a bounce buffer for copying SO_RXQ_OVFL dropcount

Haishuang Yan (2):
      tun: drop packets when vnet header is too small for tunnel offload
      vhost_net: make the XDP batch path drop bad TX packets like sendmsg()

Hao Jiang (1):
      net: davinci_emac: unregister the netdev before DMA teardown

Haocheng Yu (1):
      sctp: include the last complete chunk header in OOTB scan

Harshal Chaudhari (1):
      net: mvpp2: fix false -EMSGSIZE in ethtool rule dump

Harshit Mogalapalli (1):
      selftests: virtio_net: check the second MAC feature prerequisite

Ho Jie Feng (1):
      wifi: rt2x00: upload beacon before starting the beacon queue

Hyunjun Kim (1):
      net: mctp: propagate local route creation errors

Hyunwoo Kim (1):
      net: dst: keep old metrics alive after copy-on-write

Ian Rogers (2):
      sctp: Fix uninitialized new_value in custom sysctl handlers
      hinic: Fix out-of-bounds read in hinic_get_link_ksettings()

Ido Schimmel (3):
      selftests: rtnetlink: Fix address proto test with new iproute2
      ipv6: Do not mark temporary addresses as permanent
      bridge: Pass STP and LLDP frames through the LOCAL_IN hook

Inanna Malick (1):
      net/sched: act_nat: release goto_ch chain reference on kzalloc failure

Ioana Ciornei (3):
      dpaa2-switch: initialize the status variable with zero
      dpaa2-eth: determine the needed headroom after skb_unclone_full()
      dpaa2-eth: increase the timeouts for QBMan software portal commands

Ivan Fedyunin (1):
      e1000e: add Dell Latitude 5450 to disable K1 list

Jack Wang (1):
      net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions

Jaeyeong Lee (1):
      wifi: mwifiex: wait for rgpower host command responses

Jakub Kicinski (34):
      Merge branch 'dpaa2-assorted-fixes'
      Merge tag 'ovpn-net-20261214' of https://github.com/OpenVPN/ovpn-net-next
      pfkey: fix kernel stack leak in pfkey_migrate()
      Merge branch 'net-mlx5e-ipoib-fix-pkey-child-channel_stats-handling-on-rx'
      Merge branch 'net-stmmac-xgmac-fix-flexible-pps-outputs-1-3-before-core-3-20'
      Merge branch 'ipv6-fix-entries-missing-from-ioam6-and-seg6-dumps'
      Merge branch 'ipv6-rpl-fix-the-in-place-srh-rebase'
      Merge branch 'ptp-serialize-requests-and-stop-active-extts'
      Merge branch 'ice-fix-devlink-rate-tree-teardown-from-dcb-mqprio'
      Merge branch 'net-stmmac-fix-normal-descriptor-and-8-kib-dma-buffer-sizes'
      netdev: qstats: check netif_device_present()
      net-sysfs: check netif_device_present() in tx_maxrate_store()
      dcbnl: check netif_device_present()
      rtnetlink: check netif_device_present() for bridge SELF ops
      Merge branch 'net-add-missing-netif_device_present-checks'
      Merge branch 'net-sched-sch_htb-fix-deficit-underflow-and-negative-quantum'
      Merge branch 'net-ncsi-bound-the-filter-counts-from-the-controller'
      Merge branch 'vsock-fix-loopback-ns-local-mode-seqpacket-permission'
      Merge branch 'net-atlantic-aqc113-fix-regression-on-apple-silicon-systems'
      Merge branch 'ppp-fix-the-stats-ioctls-racing-with-state-changes'
      Merge branch 'net-xilinx-axienet-fix-teardown-after-failed-mdio-setup-and-open'
      Merge branch 'net-ftgmac100-fix-tx-sg-nc-si-pause-and-aspeed-probe-reset-bugs'
      Merge branch 'net-mlx5e-fix-some-feature-inconsistencies'
      Merge branch '1GbE' of git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue
      Merge tag 'wireless-2026-12-30' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless
      Merge branch 'ipv6-drop-encapsulated-packets-when-no-source-address-is-available'
      Merge branch 'gve-fix-irq-affinity-and-preserve-user-xps-settings'
      Merge branch 'net-stmmac-fix-dma-threshold-mode-and-tx-underflow-handling'
      Merge branch 'fix-missing-iov-rewind-on-error'
      Merge branch 'net-mlx5e-fix-the-error-flow-of-opening-the-xsk-queues'
      Revert "net/sched: act_mirred: orphan a prefetched socket before redirect"
      Merge branch 'mptcp-misc-fixes-for-v7-5-rc1'
      Merge branch 'net-hinic3-fix-resource-leak-on-close-and-port-state-locking'
      Merge branch 'bnge-fixes'

Jamal Hadi Salim (3):
      net/sched: sch_frag: keep the fragment state off the per-CPU lock
      selftests: tc-testing: cover failed changes that must not commit
      net: re-notify tx_queue_len when a qdisc resize is rolled back

James Clark (2):
      net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
      net: stmmac: xgmac: fix disabling flexible PPS outputs 1-3 before core 3.20

Janne Grunau (3):
      net: atlantic: AQC113: Clamp L2 filter count to [1, 38]
      net: atlantic: AQC113: Limit multicast filters to available slots
      net: atlantic: AQC113: Fix hw_atl2_hw_packet_filter_set for L2 filter base index > 0

Javen Xu (1):
      r8169: fix LTR latency values for RTL8127a

Jens Axboe (2):
      af_unix: rewind msg_iter when a datagram send fails
      netlink: rewind msg_iter when a send fails

Jianqiang Zou (1):
      ptp: ocp: initialize system timestamp clock ID

Jiayi Zhang (3):
      tipc: fix use-after-free of the neighbor monitor
      ppp: serialize SIOCGPPPCSTATS with compressor changes
      ppp: free the old VJ state after an RCU grace period

Jiayuan Chen (2):
      ipv6: fix IPv6 route being linked to an IPv4 nexthop
      nexthop: fix NULL deref during IPv6 nexthop replace

Jichao Zhu (1):
      net: stmmac: xgmac: add missing dma_rmb() after RX descriptor OWN check

Jingyi Li (1):
      net: dsa: mv88e6xxx: remove MDIO bus from list when unregistering

Johannes Berg (2):
      wifi: cfg80211: don't add to the list of an unlinked transmitting BSS
      wifi: cfg80211: don't treat nontransmitted BSSID profiles as mesh

JongHyuk Kim(MalHyuk) (2):
      udp: restore the network header before the encap error handlers
      udpv6: restore the network header before the encap error handlers

Josef Schlehofer (1):
      net: dpaa: Do not release a channel that was never allocated

Joseph Telaak (2):
      dt-bindings: net: Move nvmem-cells into the bindings that use them
      e1000: always cancel the reset task in e1000_remove()

Joshua Warren (1):
      net: atlantic: drop redundant PCI state restore in atl_resume_common

Juan Agustin Niccolini (5):
      inet: fix IPv4/IPv6 type confusion in established lookups
      tcp: fix IPv4/IPv6 type confusion on ICMPv6 errors
      tcp: fix UAF when listen() fails on a previously connected socket
      udp: fix IPv4/IPv6 route type confusion in udp_sendmsg()
      tcp: challenge ACK for SYN in SYN-RECEIVED

Julius Bairaktaris (4):
      dt-bindings: net: qcom,qca807x: fix the tx-drive-strength type
      xfrm: make the head private before the output path writes to it
      net: keep the TCP fixed-ID flags on the header they describe
      selftests: net: check TCP IP IDs across tunnels after GRO and GSO

Junlin Li (2):
      net/mlx5e: save NIC TC table error before unlock
      net: phy: micrel: protect rx_ts_list cleanup with rx_ts_lock

Justin Iurman (2):
      ioam6: drop the packet if no outer source address is available
      seg6: drop the packet if no outer source address is available

Kaixuan Li (1):
      ethtool: rss: don't pass an indirection table when its size is 0

Keqin Zhang (3):
      ptp: idt82p33: avoid deadlock cancelling extts_work under lock
      forcedeth: call nv_disable_irq() outside np->lock in nv_set_loopback()
      mlxsw: core_linecards: avoid deadlock cancelling status timeout work

Kerem KIRMACI (1):
      ptp: Annotate lockless max_vclocks reads and updates with READ_ONCE()/WRITE_ONCE()

Krzysztof Sokołowski (1):
      r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed

Kyuwon Cho (1):
      wifi: mac80211: wait for beacon users before releasing the AP channel

Lee Jones (1):
      tipc: Defer purging cong_links to tipc_sock_destruct()

Lee Keon-Hyeong (3):
      mac802154: free the skb when MLME TX is rejected
      ipv6: ping: validate flowlabel ownership
      selftests: net: test ping flowlabel ownership

Lingfei Cheng (1):
      net: be2net: unregister hwmon before freeing the netdev

Linmao Li (1):
      Revert "r8152: Use BMSR to detect the link state"

Liu Weibin (1):
      net: bnx2x: split SFP eeprom reads at 16-byte block boundaries

Lorenzo Bianconi (2):
      net: stmmac: bound XDP TX buffers to the descriptor length limits
      net: stmmac: restore xmac RX checksum depth limit for DWXLGMAC

Luciano Nery (2):
      ipv6: ioam6: fix entries missing from namespace and schema dumps
      ipv6: sr: fix entries missing from HMAC dumps

Luyao Bai (3):
      octeontx2-pf: Fix unlock of unheld mbox lock in VF VLAN setting
      selftests: ovpn: fix socket leak in nl_ctx_alloc_flags()
      net/mlx5e: Fix unbalanced fmsg binary nest on dump create error

Maciej Fijalkowski (1):
      xsk: use pinned UMEM pages for zero-copy Rx frags

Maciek Machnikowski (1):
      ice: fix slow signal rise on SDPs

Magnus Karlsson (1):
      xsk: retry a busy packet instead of moving the Tx consumer back

Mahanta Jambigi (1):
      net/smc: validate smc_diag_req length before reading diag_ext

Maoyi Xie (1):
      wifi: mac80211: don't pass monitor-only frames to the RX handlers

Martin Schiller (1):
      net/x25: keep the call when a signal interrupts a blocking connect()

Matt Place (1):
      net: dsa: qca: ar9331: write MDIO_CTRL lower half first

Matt Vollrath (1):
      e1000e: fix NETIF_F_RXALL buffer overrun

Matthew McKeever (1):
      mptcp: diag: do not dump a released subflow context

Matthieu Baerts (NGI0) (8):
      mptcp: reset MP_JOIN subflows on simult connect
      mptcp: fix MSG_PEEK after a partly peeked skb
      mptcp: forbid fallback when queuing an MP_JOIN
      mptcp: keep mapping when flushing the join list
      mptcp: close subflows closed while in the join list
      mptcp: detach refused MP_JOIN subflows from the socket
      mptcp: don't pass unmapped data before a reset
      mptcp: pm: userspace: don't set accept_subflow

Maxime Chevallier (1):
      net: stmmac: dwmac4: don't try to dump extended descriptors

Michal Luczaj (5):
      vsock: allow SEQPACKET for local-mode same-ns loopback
      selftests/vsock: make terminate_pids() synchronous
      selftests/vsock: parametrize __test_loopback_two_netns()
      selftests/vsock: simplify loopback tests
      selftests/vsock: extend loopback tests with SEQPACKET

Michal Schmidt (1):
      i40e: free the armed xdp_buff when cleaning the Rx ring

Minghui Zhang (1):
      tcp: roccet: do not grow cwnd when entering RTT probe

Mingshu Liu (1):
      virtio-net: ignore announce requests without GUEST_ANNOUNCE

Minwoo Choi (1):
      net: octeontx2: Unmap PF-AF mailbox when first init fails

Naman Gulati (1):
      veth: check NETIF_F_GRO in dev->features instead of wanted_features

Nikolai Dokutovich (1):
      net: mctp: unshare shared skbs in packet type handler

Nima Shirzady (1):
      net/sched: act_mirred: orphan a prefetched socket before redirect

Pawel Dembicki (1):
      net: fman: defer probe when the MAC address is not ready

Peter Chiu (1):
      wifi: mac80211: use sta.mlo when selecting ADDBA buffer size

Piyus Kedia (1):
      net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers

Prabhakar Reddy K (1):
      net: phy: microchip_rds_ptp: fix skb leak and unbalanced skb_push() on RX

Prateekshit Jaiswal (1):
      selftest: af_unix: Fix race in so_peek_off two_chunks_overlap_blocking.

Przemek Kitszel (2):
      ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()
      ice: don't block on locks in ice_tear_down_devlink_rate_tree()

Qing Ming (2):
      ipv6: rpl: preserve the header chain across the in-place SRH rebase
      ipv6: rpl: fix the MAC header overlap during the SRH rebase

Qipeng Ding (1):
      selftests: net: udpgro_bench: use IPv6 arguments for TCP

Ralf Lici (3):
      ovpn: validate sockets before attaching peer transports
      ovpn: reject UDP remotes incompatible with socket family
      ovpn: recheck UDP socket family before transmit

Rosen Penev (3):
      net: ibm: emac: fix TX skb double free in emac_full_tx_reset()
      net: ibm: emac: mal: fix poll list races with NAPI
      wifi: b43: encrypt robust management frames in software

Ruofan Zhu (1):
      net/smc: update link references in smc_cdc_msg_validate()

Ryosuke Iwahashi (1):
      sctp: preserve linked associations on send errors

Sanghyun Park (2):
      sctp: ignore a late T1-cookie timer in COOKIE_WAIT
      ipv4: frags: set the transport header of the reassembled skb

Sankararaman Jayaraman (1):
      vmxnet3: wake TX queues on link-up to reschedule the qdisc

Sasha Levin (4):
      mlxsw: core_env: Fix recursive locking when a line card becomes active
      rocker: fix lock recursion in ofdpa_fib4_abort()
      wifi: cw1200: fix conf_mutex self-deadlock on a failed join
      octeontx2-af: npc: Fix lock order in the MCAM read and write handlers

Shawn Shao (1):
      net: bound IPv6 checksum extension-header walks

Shay Drory (2):
      net/mlx5: LAG, flush the LAG workqueue before freeing a member's devcom
      net/mlx5: SD, probe the primary's eth adev only once

Shuo Qin (2):
      net: fddi: skfp: unmap RX buffers only once on queue teardown
      net: marvell: prestera: Fix double destruction of FIB hash tables

Sicong Huang (1):
      net/mlx5e: kTLS, Disable TX pool resize works before list cleanup

Slava Birin (1):
      ppp: prevent reconnecting channel during unregister

Suraj Gupta (3):
      net: xilinx: axienet: Fix NULL deref on remove after MDIO setup failure
      net: xilinx: axienet: Check device reset result in ndo_open
      net: xilinx: axienet: Unwind reset state on ndo_open failure

Taiqi Ding (2):
      wifi: cfg80211: handle NULL netdev in NETDEV_ASSIGN tracepoint
      atm: copy device type name in __alloc_atm_dev()

Tao Cui (3):
      mptcp: close the subflows from the join list
      mptcp: pm: bound extra_subflows admission on userspace PM
      mptcp: pm: tolerate extra_subflows reset on disconnect

Tariq Toukan (8):
      net/mlx5e: Fix check of Socket Direct queue counters in ethtool stats
      net/mlx5: Fix uninitialized MNVDA buffers in total_vfs set and validate
      net/mlx5e: kTLS, Count decrypted packets merged by HW GRO
      net/mlx5e: Fix promisc state when the promisc table creation fails
      net/mlx5e: Fix L2 flow table index of ethtool rules with two DMACs
      net/mlx5e: XSK, Set the pool RXQ info when the RQ is activated
      net/mlx5e: Unregister the XDP RXQ info when the RQ allocation fails
      net/mlx5e: XSK, Zero the queue structs when the open fails

Thomas Fourier (3):
      ice: unmap the fragments of redirected XDP frames
      dpaa_eth: unmap the last mapped buffer on skb_to_sg_fd() error
      rtase: add missing read barrier in tx_handler()

Thomas Lamprecht (1):
      ixgbe: do not enable MDD without VFs

Vikas Gupta (1):
      bnge: Set the RoCE netdev before adding the auxiliary device

Wanhui Fu (1):
      net/mlx5: Destroy the completion EQ if xa_store() fails

Wei Fang (1):
      net: fec: clear staged TX descriptors on SG DMA mapping failure

Weibin Lin (1):
      ppp: validate MRU value in PPPIOCSMRU

Weidong Wang (3):
      net: hns3: fix double free of skb when padding a tunnel frame fails
      net: dsa: sja1105: clear bridge PVID when the VLAN loses the PVID flag
      net: davinci_emac: do not return NETDEV_TX_BUSY after a failed pad

Weiming Shi (6):
      net: initialize ICMP error queue opt_stats
      netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy
      gre: derive GSO outer header length from GRE entry mac_header
      udp: derive tunnel GSO outer header length from entry mac_header
      net/smc: skip CDC receive action after connection teardown
      soreuseport: avoid reallocating skb->head in run_bpf_filter()

Willem de Bruijn (4):
      Merge branch 'inet-tcp-fix-two-ipv4-ipv6-type-confusions'
      Merge branch 'udp-restore-the-network-header-before-the-encap-error-handlers'
      Merge branch 'net-keep-the-tcp-fixed-id-flags-on-the-header-they-describe'
      Merge branch 'net-phy-air_en8811h-fix-cko-gating'

William A. Kennington III (11):
      net: usb: cdc_ncm: ensure low-mem NTB size forces a short packet
      net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
      net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
      net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
      net: ftgmac100: Reload nr_frags after TX checksum preparation
      net: ftgmac100: Validate IP header before reading protocol in TX csum
      net: ftgmac100: Count TX stats once per multi-fragment packet
      net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
      net: ftgmac100: Remove obsolete ndo_poll_controller
      net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
      net: ftgmac100: Use phy_get_pause() to resolve negotiated pause

Xiang Mei (3):
      vxlan: cap the headroom inherited from the lower device
      net/packet: clamp macoff to the frame size for TPACKET_V1/V2
      net: usb: lan78xx: reject RX frames shorter than an ethernet header

Xiaolei Wang (1):
      net: net_test: fix skb_shared_info alignment in gso_test_func()

Xin Yi Hsu (2):
      sctp: clear stale outbound stream state on shrink
      net/sched: cls_api: erase block->ports using insert-time ifindex

XinCheng Wang (1):
      net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration

Xincheng Wang (1):
      net: natsemi: remove broken dspcfg_workaround sysfs attribute

YJ Lee (1):
      net: wwan: t7xx: fix FSM command leak in t7xx_fsm_append_cmd()

Yang Wang (4):
      mptcp: use refcount_inc_not_zero_acquire() in token lookups
      RDS: IB: fix missed wakeup in rds_ib_flush_mr_pool()
      net/tls: use test_bit_acquire() in tls_offload_tx_resync_pending()
      net: jme: pair full memory barriers on TX queue stop and wake

Yangxi Xiang (2):
      wifi: cw1200: avoid sleeping cancel_work_sync() under bss_loss_lock
      hv_sock: release sock lock before sock_put() in hvs_open_connection()

Yifan Feng (1):
      ipvlan: use the local IPv4 address, not the peer address

Yige Jiang (2):
      net: xgene: release the SFP/RXLOS GPIO on remove and probe failure
      net: wwan: t7xx: reject a link id that is already in use

Yuansheng Yang (1):
      net: ethoc: unregister netdev before tearing down NAPI and PHY

Zhangfei Gao (1):
      net: pcs: xpcs: wait for USXGMII rate adapter reset

Zhao Gongyi (1):
      net: reject oversized heads in alloc_skb_with_frags()

Zhenwen Liang (2):
      sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
      sctp: wake all asoc waiters when the association is freed

Ziheng Wei (2):
      net: slip: require CAP_NET_ADMIN for SIOCSKEEPALIVE and SIOCSOUTFILL
      net: amd-xgbe: drain context descriptor and clear skb on RX errors

Zijie Zhao (2):
      net: thunderx: Free the RBDR page cache array on teardown
      net: mvpp2: don't arm stats_work from ethtool get_stats on a down port

Zixuan Wang (1):
      ipv6: cap RTA_DST and RTA_SRC copy size in rtm_to_fib6_config()

Zizhen Liu (4):
      hsr: unshare skb linear head before modifying path_id in hsr_create_tagged_frame()
      ipv6: ip6mr: remove redundant SOCK_RCU_FREE in ip6mr_sk_init()
      wifi: mac80211: unshare cloned skb before writing mesh header in fast xmit
      sctp: pass af->sockaddr_len to sctp_add_bind_addr() for stack addresses

Zong Cao (2):
      wifi: mac80211: set link BSS for dormant links on association
      wifi: mac80211: free add_links_data when ML reconf rejects all links

Ömer Mete Kaya (2):
      net/sched: pie: serialize the reset with the timer
      net/sched: fq_pie: serialize the reset with the timer

 CREDITS                                            |   8 +
 .../bindings/net/allwinner,sun8i-a83t-emac.yaml    |   6 +
 .../bindings/net/amlogic,meson-dwmac.yaml          |   6 +
 .../devicetree/bindings/net/brcm,amac.yaml         |   6 +
 .../devicetree/bindings/net/brcm,bcm4908-enet.yaml |   6 +
 .../devicetree/bindings/net/cdns,macb.yaml         |   6 +
 .../devicetree/bindings/net/davicom,dm9000.yaml    |   6 +
 .../devicetree/bindings/net/engleder,tsnep.yaml    |   6 +-
 .../bindings/net/ethernet-controller.yaml          |   8 -
 .../bindings/net/ethernet-switch-port.yaml         |   6 +
 .../devicetree/bindings/net/faraday,ftgmac100.yaml |   6 +
 .../devicetree/bindings/net/fsl,enetc.yaml         |   6 +
 Documentation/devicetree/bindings/net/fsl,fec.yaml |   6 +-
 .../bindings/net/marvell,armada-370-neta.yaml      |   6 +
 .../devicetree/bindings/net/mediatek,net.yaml      |   6 +
 .../devicetree/bindings/net/microchip,lan8650.yaml |   6 +
 .../devicetree/bindings/net/microchip,lan95xx.yaml |   6 +-
 .../devicetree/bindings/net/nxp,dwmac-imx.yaml     |   6 +-
 .../devicetree/bindings/net/qcom,ethqos.yaml       |   6 +
 .../devicetree/bindings/net/qcom,qca807x.yaml      |   1 -
 .../bindings/net/renesas,rzv2h-gbeth.yaml          |   5 +-
 .../devicetree/bindings/net/rockchip-dwmac.yaml    |   6 +
 .../devicetree/bindings/net/spacemit,k1-emac.yaml  |   6 +
 .../devicetree/bindings/net/spacemit,k3-dwmac.yaml |   6 +
 .../devicetree/bindings/net/stm32-dwmac.yaml       |   6 +
 Documentation/networking/ethtool-netlink.rst       |   5 +-
 Documentation/networking/segmentation-offloads.rst |   8 +-
 Documentation/networking/tls.rst                   |   2 +-
 MAINTAINERS                                        |   4 +-
 drivers/net/bonding/bond_main.c                    |   4 +-
 drivers/net/dsa/mt7530.c                           |   9 +-
 drivers/net/dsa/mv88e6xxx/chip.c                   |   1 +
 drivers/net/dsa/qca/ar9331.c                       |  24 +
 drivers/net/dsa/qca/qca8k-common.c                 |  94 +++-
 drivers/net/dsa/qca/qca8k.h                        |   1 +
 drivers/net/dsa/sja1105/sja1105_main.c             |   7 +-
 drivers/net/ethernet/aeroflex/greth.c              |   4 +-
 drivers/net/ethernet/amd/xgbe/xgbe-drv.c           |   8 +-
 drivers/net/ethernet/apm/xgene/xgene_enet_main.c   |   8 +
 drivers/net/ethernet/aquantia/atlantic/aq_hw.h     |   1 +
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c    |   7 +-
 .../net/ethernet/aquantia/atlantic/aq_pci_func.c   |   8 +-
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c  |   1 +
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  |  18 +-
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |   4 +-
 .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   |  24 +-
 .../aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c   |   4 +-
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.c     |  23 +-
 drivers/net/ethernet/broadcom/bnge/bnge_link.c     |  12 +
 drivers/net/ethernet/broadcom/bnx2x/bnx2x_cmn.h    |   5 +-
 drivers/net/ethernet/broadcom/bnx2x/bnx2x_link.c   |   6 +-
 drivers/net/ethernet/cavium/thunder/nicvf_queues.c |   1 +
 drivers/net/ethernet/emulex/benet/be_main.c        |  20 +-
 drivers/net/ethernet/ethoc.c                       |   2 +-
 drivers/net/ethernet/faraday/ftgmac100.c           | 109 ++--
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c     |   5 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   |   4 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h   |   2 +-
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    |   2 +-
 drivers/net/ethernet/freescale/fec_main.c          |  32 +-
 drivers/net/ethernet/freescale/fman/mac.c          |   2 +
 drivers/net/ethernet/google/gve/gve.h              |   1 +
 drivers/net/ethernet/google/gve/gve_main.c         | 103 +++-
 drivers/net/ethernet/google/gve/gve_utils.c        |   4 -
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c      |  25 +-
 drivers/net/ethernet/hisilicon/hns3/hns3_enet.c    |   3 +-
 drivers/net/ethernet/huawei/hinic/hinic_ethtool.c  | 114 ++--
 drivers/net/ethernet/huawei/hinic3/hinic3_hwif.c   |  14 +-
 .../net/ethernet/huawei/hinic3/hinic3_netdev_ops.c |  22 +-
 drivers/net/ethernet/huawei/hinic3/hinic3_nic_io.c |   7 +
 drivers/net/ethernet/ibm/emac/core.c               |   7 +
 drivers/net/ethernet/ibm/emac/mal.c                |  27 +-
 drivers/net/ethernet/intel/e1000/e1000_main.c      |   4 +-
 drivers/net/ethernet/intel/e1000e/e1000.h          |   5 +-
 drivers/net/ethernet/intel/e1000e/hw.h             |   4 +-
 drivers/net/ethernet/intel/e1000e/ich8lan.c        |  22 +-
 drivers/net/ethernet/intel/e1000e/netdev.c         |  93 ++--
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c     |   3 +-
 drivers/net/ethernet/intel/i40e/i40e_txrx.c        |   5 +
 drivers/net/ethernet/intel/ice/devlink/devlink.c   |  41 +-
 drivers/net/ethernet/intel/ice/devlink/devlink.h   |   2 +-
 drivers/net/ethernet/intel/ice/ice.h               |   2 +
 drivers/net/ethernet/intel/ice/ice_base.c          |   4 +
 drivers/net/ethernet/intel/ice/ice_common.c        |  17 +
 drivers/net/ethernet/intel/ice/ice_dcb_lib.c       |  32 +-
 drivers/net/ethernet/intel/ice/ice_dcb_lib.h       |   1 +
 drivers/net/ethernet/intel/ice/ice_dcb_nl.c        |  18 +-
 drivers/net/ethernet/intel/ice/ice_eswitch.c       |   3 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c       |  11 +
 drivers/net/ethernet/intel/ice/ice_hw_autogen.h    |   1 +
 drivers/net/ethernet/intel/ice/ice_ptp.c           |   3 +-
 drivers/net/ethernet/intel/ice/ice_repr.c          |   6 +-
 drivers/net/ethernet/intel/ice/ice_txrx_lib.c      |   4 +
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c      |   2 +-
 drivers/net/ethernet/intel/libeth/xsk.c            |   4 +-
 drivers/net/ethernet/jme.c                         |   6 +-
 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c    |  22 +-
 .../net/ethernet/marvell/octeontx2/af/cn20k/npc.c  |  17 +-
 drivers/net/ethernet/marvell/octeontx2/af/rvu.c    |  25 +-
 drivers/net/ethernet/marvell/octeontx2/af/rvu.h    |   8 +-
 .../ethernet/marvell/octeontx2/af/rvu_devlink.c    |  16 +-
 .../net/ethernet/marvell/octeontx2/af/rvu_nix.c    |  16 +-
 .../net/ethernet/marvell/octeontx2/af/rvu_npc.c    |  67 ++-
 .../net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c |  10 +-
 .../net/ethernet/marvell/octeontx2/nic/otx2_pf.c   |   7 +-
 .../ethernet/marvell/prestera/prestera_router.c    |   1 -
 .../ethernet/marvell/prestera/prestera_router_hw.c |   1 -
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c    |  10 +-
 .../net/ethernet/mellanox/mlx5/core/en/health.c    |   4 +-
 .../ethernet/mellanox/mlx5/core/en/port_buffer.c   |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c   |   3 +-
 .../net/ethernet/mellanox/mlx5/core/en/xsk/setup.c |   4 +
 .../ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c |   4 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_fs.c    |   2 +-
 .../ethernet/mellanox/mlx5/core/en_fs_ethtool.c    |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  41 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c   |   3 +
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |  14 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_stats.c |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/eq.c       |   8 +-
 .../ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c |  27 +-
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c  |   7 +-
 .../net/ethernet/mellanox/mlx5/core/lib/nv_param.c |   4 +-
 drivers/net/ethernet/mellanox/mlxsw/core_env.c     |  57 +-
 .../net/ethernet/mellanox/mlxsw/core_linecards.c   |   5 +-
 drivers/net/ethernet/natsemi/natsemi.c             |  59 +--
 drivers/net/ethernet/nvidia/forcedeth.c            |   7 +-
 drivers/net/ethernet/realtek/r8169_main.c          |  10 +-
 drivers/net/ethernet/realtek/rtase/rtase_main.c    |   3 +
 drivers/net/ethernet/rocker/rocker_ofdpa.c         |  20 +-
 drivers/net/ethernet/sfc/ef100_tx.c                |  12 +-
 drivers/net/ethernet/stmicro/stmmac/common.h       |   3 +-
 drivers/net/ethernet/stmicro/stmmac/descs.h        |   4 +
 drivers/net/ethernet/stmicro/stmmac/descs_com.h    |  12 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  |  21 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_descs.c |  13 -
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h       |   4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  64 ++-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_descs.c   |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |   9 +-
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c    |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  76 ++-
 drivers/net/ethernet/ti/davinci_emac.c             |   7 +-
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c  |  18 +-
 drivers/net/fddi/skfp/hwmtm.c                      |  18 +-
 drivers/net/geneve.c                               |   9 +
 drivers/net/gtp.c                                  |  20 +-
 drivers/net/ipvlan/ipvlan_main.c                   |  22 +-
 drivers/net/netkit.c                               |   7 +-
 drivers/net/ovpn/io.c                              |   2 +-
 drivers/net/ovpn/netlink.c                         |  32 +-
 drivers/net/ovpn/peer.c                            |  19 +
 drivers/net/ovpn/peer.h                            |   7 +-
 drivers/net/ovpn/socket.c                          |  16 +-
 drivers/net/ovpn/tcp.c                             | 142 +++--
 drivers/net/ovpn/tcp.h                             |   2 +-
 drivers/net/ovpn/udp.c                             |  28 +-
 drivers/net/pcs/pcs-xpcs.c                         |  12 +-
 drivers/net/phy/air_en8811h.c                      | 190 ++++---
 drivers/net/phy/micrel.c                           |   3 +
 drivers/net/phy/microchip_rds_ptp.c                |  15 +-
 drivers/net/ppp/ppp_deflate.c                      |   3 +
 drivers/net/ppp/ppp_generic.c                      |  70 ++-
 drivers/net/slip/slip.c                            |   8 +
 drivers/net/tun_vnet.h                             |   2 +-
 drivers/net/usb/cdc_ncm.c                          |  15 +-
 drivers/net/usb/lan78xx.c                          |   2 +-
 drivers/net/usb/r8152.c                            |  20 +-
 drivers/net/usb/usbnet.c                           |  17 +-
 drivers/net/veth.c                                 |  20 +-
 drivers/net/virtio_net.c                           |   3 +-
 drivers/net/vmxnet3/vmxnet3_drv.c                  |  12 +-
 drivers/net/vxlan/vxlan_core.c                     |   4 +-
 drivers/net/wireless/broadcom/b43/main.c           |   6 +
 drivers/net/wireless/marvell/mwifiex/main.c        |   9 +-
 drivers/net/wireless/marvell/mwifiex/pcie.c        |  36 +-
 drivers/net/wireless/marvell/mwifiex/sdio.c        |  52 +-
 drivers/net/wireless/marvell/mwifiex/sta_cmd.c     |   2 +-
 drivers/net/wireless/marvell/mwifiex/uap_txrx.c    |   4 +-
 drivers/net/wireless/ralink/rt2x00/rt2800lib.c     |   2 +-
 drivers/net/wireless/ralink/rt2x00/rt2x00mac.c     |  10 +-
 drivers/net/wireless/st/cw1200/sta.c               |  28 +-
 drivers/net/wwan/t7xx/t7xx_netdev.c                |   5 +-
 drivers/net/wwan/t7xx/t7xx_state_monitor.c         |  21 +-
 drivers/net/wwan/t7xx/t7xx_state_monitor.h         |   3 +-
 drivers/ptp/ptp_chardev.c                          |  53 +-
 drivers/ptp/ptp_clock.c                            |  11 +
 drivers/ptp/ptp_idt82p33.c                         |   8 +-
 drivers/ptp/ptp_ocp.c                              |   7 +-
 drivers/ptp/ptp_private.h                          |   7 +-
 drivers/ptp/ptp_sysfs.c                            |  17 +-
 drivers/soc/fsl/dpio/qbman-portal.h                |   2 +-
 drivers/vhost/net.c                                |   6 +-
 include/linux/netdevice.h                          |   2 +-
 include/linux/skbuff.h                             |  17 +-
 include/linux/sock_diag.h                          |   2 +-
 include/net/dst.h                                  |   1 +
 include/net/inet_hashtables.h                      |   8 +
 include/net/ip.h                                   |   5 +-
 include/net/ip_tunnels.h                           |   1 +
 include/net/mctp.h                                 |   4 +-
 include/net/pkt_cls.h                              |   1 +
 include/net/tls.h                                  |   6 +-
 include/net/xdp_sock.h                             |   4 +-
 include/net/xdp_sock_drv.h                         |  29 +-
 include/uapi/linux/bpf.h                           |  10 +
 net/atm/atm_sysfs.c                                |   1 +
 net/atm/resources.c                                |   8 +-
 net/bridge/br_input.c                              |  12 +-
 net/core/dev.c                                     |  10 +-
 net/core/dst.c                                     |   4 +-
 net/core/filter.c                                  |  27 +-
 net/core/lwt_bpf.c                                 |   2 +
 net/core/lwtunnel.c                                |   5 +
 net/core/net-sysfs.c                               |   4 +-
 net/core/net_test.c                                |   6 +-
 net/core/netdev-genl.c                             |  30 +-
 net/core/rtnetlink.c                               |   6 +-
 net/core/skbuff.c                                  |  21 +-
 net/core/sock_diag.c                               |   4 +-
 net/core/sock_reuseport.c                          |  25 +-
 net/dcb/dcbnl.c                                    |   3 +
 net/devlink/rate.c                                 |  37 +-
 net/ethtool/rss.c                                  |   3 +-
 net/hsr/hsr_forward.c                              |  13 +-
 net/ipv4/af_inet.c                                 |   9 +-
 net/ipv4/devinet.c                                 |   2 +-
 net/ipv4/gre_offload.c                             |   5 +-
 net/ipv4/inet_connection_sock.c                    |   4 +
 net/ipv4/inet_hashtables.c                         |   1 +
 net/ipv4/ip_fragment.c                             |   1 +
 net/ipv4/ip_sockglue.c                             |   3 +-
 net/ipv4/ip_tunnel_core.c                          |   2 +
 net/ipv4/nexthop.c                                 |   8 +
 net/ipv4/raw_diag.c                                |   2 +-
 net/ipv4/tcp.c                                     |  17 +-
 net/ipv4/tcp_diag.c                                |   2 +-
 net/ipv4/tcp_ipv4.c                                |  10 +
 net/ipv4/tcp_metrics.c                             |  61 +--
 net/ipv4/tcp_minisocks.c                           |  17 +-
 net/ipv4/tcp_offload.c                             |   7 +-
 net/ipv4/tcp_roccet.c                              |   2 +
 net/ipv4/udp.c                                     |  33 +-
 net/ipv4/udp_diag.c                                |   2 +-
 net/ipv4/udp_offload.c                             |   5 +-
 net/ipv6/addrconf.c                                |   3 +
 net/ipv6/datagram.c                                |   3 +-
 net/ipv6/exthdrs.c                                 |  39 +-
 net/ipv6/icmp.c                                    |  17 +-
 net/ipv6/ila/ila.h                                 |   4 +-
 net/ipv6/ila/ila_common.c                          |  77 ++-
 net/ipv6/ila/ila_lwt.c                             |  25 +-
 net/ipv6/ila/ila_xlat.c                            |  14 +-
 net/ipv6/ioam6.c                                   |  14 +-
 net/ipv6/ioam6_iptunnel.c                          |  11 +-
 net/ipv6/ip6mr.c                                   |   1 -
 net/ipv6/ping.c                                    |  18 +-
 net/ipv6/route.c                                   |  16 +-
 net/ipv6/seg6.c                                    |   7 +-
 net/ipv6/seg6_iptunnel.c                           |  35 +-
 net/ipv6/tcp_ipv6.c                                |  15 +
 net/ipv6/tcpv6_offload.c                           |   5 +-
 net/ipv6/udp.c                                     |   9 +-
 net/key/af_key.c                                   |   4 +-
 net/mac80211/agg-tx.c                              |   2 +-
 net/mac80211/cfg.c                                 |   6 +-
 net/mac80211/mesh.c                                |   5 +
 net/mac80211/mesh_plink.c                          |   8 +
 net/mac80211/mlme.c                                |   9 +-
 net/mac80211/rx.c                                  |   5 +
 net/mac802154/tx.c                                 |   8 +-
 net/mctp/device.c                                  |  11 +-
 net/mctp/route.c                                   |  67 ++-
 net/mptcp/diag.c                                   |   8 +-
 net/mptcp/options.c                                |   9 +
 net/mptcp/pm.c                                     |  14 +-
 net/mptcp/pm_userspace.c                           |   3 +-
 net/mptcp/protocol.c                               |  79 ++-
 net/mptcp/protocol.h                               |  14 +-
 net/mptcp/subflow.c                                |   9 +
 net/mptcp/token.c                                  |   4 +-
 net/ncsi/ncsi-rsp.c                                |  64 ++-
 net/netlink/af_netlink.c                           |   5 +-
 net/packet/af_packet.c                             |   1 +
 net/rds/ib_rdma.c                                  |  10 +-
 net/sched/act_gate.c                               |   7 +-
 net/sched/act_nat.c                                |   5 +-
 net/sched/cls_api.c                                |   5 +-
 net/sched/sch_cbs.c                                |   6 +-
 net/sched/sch_fq.c                                 |   3 +-
 net/sched/sch_fq_pie.c                             |   8 +
 net/sched/sch_frag.c                               | 116 +++--
 net/sched/sch_htb.c                                |  14 +-
 net/sched/sch_pie.c                                |  12 +-
 net/sctp/associola.c                               |  20 +-
 net/sctp/bind_addr.c                               |  15 +-
 net/sctp/sm_make_chunk.c                           |   3 +-
 net/sctp/sm_statefuns.c                            |   2 +-
 net/sctp/sm_statetable.c                           |   2 +-
 net/sctp/socket.c                                  |  11 +-
 net/sctp/stream.c                                  |   8 +-
 net/sctp/sysctl.c                                  | 148 ++----
 net/smc/smc_cdc.c                                  |  54 +-
 net/smc/smc_cdc.h                                  |  17 +-
 net/smc/smc_core.c                                 |   4 +
 net/smc/smc_diag.c                                 |  14 +-
 net/socket.c                                       |  11 +-
 net/tipc/core.h                                    |   2 +-
 net/tipc/monitor.c                                 | 122 +++--
 net/tipc/socket.c                                  |   3 +-
 net/unix/af_unix.c                                 |   8 +-
 net/vmw_vsock/hyperv_transport.c                   |   4 +-
 net/vmw_vsock/vsock_loopback.c                     |   2 +-
 net/wireless/reg.c                                 |   6 +-
 net/wireless/scan.c                                |   9 +
 net/wireless/trace.h                               |  13 +-
 net/wireless/util.c                                |   7 +-
 net/x25/af_x25.c                                   |   3 +
 net/xdp/xsk.c                                      |  72 +--
 net/xdp/xsk_buff_pool.c                            |  28 +-
 net/xdp/xsk_queue.h                                |   5 -
 net/xfrm/xfrm_output.c                             |  40 +-
 tools/include/uapi/linux/bpf.h                     |  10 +
 .../drivers/net/virtio_net/basic_features.sh       |   2 +-
 tools/testing/selftests/net/.gitignore             |   1 +
 tools/testing/selftests/net/Makefile               |   2 +
 tools/testing/selftests/net/af_unix/so_peek_off.c  |   8 +-
 tools/testing/selftests/net/ipv6_flowlabel.c       |  52 +-
 .../testing/selftests/net/openvswitch/ovs-dpctl.py |   2 +-
 tools/testing/selftests/net/ovpn/ovpn-cli.c        |   2 +-
 tools/testing/selftests/net/rtnetlink.sh           |  34 +-
 tools/testing/selftests/net/tcp_fixedid.c          | 579 +++++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh         | 536 +++++++++++++++++++
 tools/testing/selftests/net/udpgro_bench.sh        |   2 +-
 .../selftests/tc-testing/tc-tests/filters/fw.json  |  23 +
 .../selftests/tc-testing/tc-tests/qdiscs/fq.json   |  15 +
 .../tc-testing/tc-tests/qdiscs/fq_pie.json         |  15 +
 .../selftests/tc-testing/tc-tests/qdiscs/htb.json  |  18 +
 .../tc-testing/tc-tests/qdiscs/taprio.json         |  24 +
 tools/testing/selftests/vsock/vmtest.sh            |  69 +--
 342 files changed, 4727 insertions(+), 1640 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh
