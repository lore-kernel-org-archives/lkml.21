Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541485;
	b=Y6TbnuawR6k/JZfVk8LXwa92aak17m1LdxME2wJFS9nIsRsG0aWaw2fFzsQN+tWnBRvC
	 RtCGnpIJ6keRPG4q8enDeKAoE9GmQ673FriyTeZfiOeliapp+0Px1zo721wH0GvwWVkHj
	 T3Abu6w2IpxwCnRxI4+l0pF73pqROugTD03Sz7JJT8xRMAbPJYhxGdXcYL3oHnPfOFqoC
	 SL9S2vVOKcFvmGKGTyY0RdnVMMYhgGva5tbmw6vFqi6n+w9lq07abcIl3OeltRY0ZXRoR
	 1IOEuypzMVoJpklI2C4uaDrWmTSUBNMRWGFE0X0IBZJsYhL99NhIjQVBAhr0sLyurXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k3+yWm8U8Dj2BbvqTx8/ni4aVog1ucXHtt4QtbdOTWc=;
	b=P2WTqHeM61vZpFLxB+rDy476kxvpsXhm4oq0tDiwzIVKLAQZuBdVmSdpMifL4abT0f69
	 abLCaEe4M9cb1ijsZ2tMouGvUhnaRzY8b1cYvZNLjruD+e1yNCtrdnn9dD6CA3sdtD4XH
	 phVAfgO97MZq96NqUtjm+WMBznljUSLXDe+hbXpMT4EsfaF9m7CQlb0NZ7wzSzcGVdvRX
	 3VeZb/JOAZAmgMaiRb0hVq9WhVCd1YRJ1flEOcZ/QxMol2A4jKZXEVE7gN58KOnf3h0cA
	 HlwSnNwjGf0wxiAQuFhi13QReBNAtuL3rskqpQVNw7Tway8uAl6EEotwxGkfSMgkN/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kE/i037a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E5D606A31D;
	Thu, 17 Dec 2026 21:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE/i037a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CAE11F000D9;
	Thu, 17 Dec 2026 21:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541484;
	bh=k3+yWm8U8Dj2BbvqTx8/ni4aVog1ucXHtt4QtbdOTWc=;
	h=From:To:Cc:Subject:Date;
	b=kE/i037ahcVGp0FIojIEH/0GtfxolGRZmhY5Th4XVex545ZSvBv//gUPROKlxDYbl
	 QKYamODwYZ8deaS2xZQZsc2xbxph44R6ORKn/ZjdhFaRGg4BOLlZ+I0kErhtsQcBX5
	 g99+ARhKK71ycJa6Bdiq4KVseja1m55WCw1KahjmE+hJMCN4SNm/aoOugDcaMgC8Yz
	 xgTq6W6YHfyvUW0oirpZXDT5EUwnzmQxNiXnlKGW4PmVjIFzap0StUMJAU7r9ozHMT
	 ICdqn9GUbWRhKPlAbUcZyjsyfaN7NoeUejIIwHTEeKMkj+RND3ETx6DHVtixvbETY0
	 fwTkiZM6sSCJw==
From: Jakub Kicinski <kuba@kernel.org>
To: torvalds@linux-foundation.org
Cc: kuba@kernel.org,
	davem@davemloft.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com
Subject: [GIT PULL] Networking for v7.4-rc8 / final
Date: Thu, 17 Dec 2026 13:04:43 -0800
Message-ID: <20261217210443.2497224-1-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Much life-related distractions among netdev maintainers so
this is not our most confident PR (in terms of completness).
As you will be able to tell from the SoBs, two people worked on it.

Paolo mentioned that we didn't manage to get:
  8ea8d85924c3 ("Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers")
from Bluetooth tree in here to fix a regression introduced by
a prior fix. We don't think it's urgent enough to block the release
but if you disagree you can cherry-pick that commit (the bluetooth
tree gets rebased for better or worse).

The following changes since commit 7da4f133091d83bfe59d83ba2f82a313e3713bfd:

  Merge tag 'net-7.4-rc7' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-12-10 09:12:54 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.4-rc8

for you to fetch changes up to f1dc90163e7e78033f1b37a8a331f4c98a42c829:

  tipc: fix memory leak in tipc_node_xmit() (2026-12-17 12:41:35 -0800)

----------------------------------------------------------------
Including fixes from CAN.

Current release - new code bugs:

   - tcp: roccet: reject bic_scale values that overflow cube_rtt_scale

   - phy: xpowers: prevent TX trim wraparound on AC200 and AC300

Current release - regressions:

   - wifi: rtw89: fix firmware offload masked write values

Previous releases - regressions:

   - tcp:
     - fix divide by zero in tcp_rcvbuf_grow()
     - fix MTU probe with zerocopy or devmem skb
     - use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and
       __inet_inherit_port()

   - mptcp: arm the rtx timer if a push leaves data behind

   - ipmr: fix use-after-free when resolving queued packets

   - eth:
     - tun_vnet: validate hdr_len after skipping header padding
     - veth: wait for in-flight XDP before unregistering rxq with GRO on
     - bnxt: do not reset BQL of TX queue 0 when stopping an XDP ring
     - idpf: keep the mailbox up while tearing down vports on shutdown

Previous releases - always broken:

   - couple of fixes for IPv6/IPv4 type confusion for dual-stack sockets

   - gro: set the inner transport header of encapsulated fraglist packets

   - sched: fix rate estimator use-after-free when clearing NOLOCK

   - can: j1939: fix "struct j1939_ecu" refcount leak

   - eth:
     - tap: clamp zero-copy copylen to remaining payload length
     - macvlan: drop the conntrack entry of source-mode clones to fix a
     - idpf: fix use-after-free in the PTP auxiliary worker

Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

----------------------------------------------------------------
Anh Nguyen Hoang (1):
      vlan: Inherit rx_uses_md_dst in the MACsec offload ops

Björn Töpel (8):
      xsk: Annotate the lockless accesses of cached_need_wakeup
      libeth: xsk: Count each XDP_TX buffer on its own
      xdp: Size zero-copy skbs from the data, not the frame size
      intel: Copy the exact length of XSk packets to skbs
      xsk: Keep the shared info of zero-copy buffers in kernel memory
      bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
      bnxt_en: Restart queues without unused AGG rings
      bnxt_en: Return XDP_TX fragments when freeing a TX ring

Chris Mason (7):
      mptcp: arm the rtx timer if a push leaves data behind
      mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
      mptcp: close a subflow reset for a bad mapping
      mptcp: do not fallback while old data is in flight
      mptcp: stop resending data to a peer that fell back
      tls: fix length underflow in tls_enc_record()
      tcp: fall back to a copy at the folio refcount limit

Dickson Wu (1):
      net/sched: protect indev name lookup with RCU

Dimitri Daskalakis (1):
      net/mlx5e: Hold netdev instance lock for XDP features on profile change

Emil Tantilov (2):
      idpf: fix use-after-free in the PTP auxiliary worker
      idpf: release PTP before freeing vports on the init task error path

Eric Dumazet (1):
      tcp: fix divide by zero in tcp_rcvbuf_grow()

Eric Hagberg (2):
      ipv4: igmp: do not send empty MODE_IS_INCLUDE records
      ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Harry Bit (1):
      net: macb: subtract TX ring DMA base when computing TBQP index

Hungyu Lin (1):
      can: gw: reject frame format changes in UID updates

Ido Schimmel (1):
      ipmr: Fix use-after-free when resolving queued packets

Jaeyeong Lee (1):
      net: x25: serialize route updates with device teardown

Jakub Kicinski (1):
      Merge branch 'tun-tap-bound-vnet-header-and-skb-copy-lengths'

James Burton (1):
      tun: disallow CAIF and InfiniBand link types in TUNSETLINK

James Hilliard (1):
      net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300

Janis Edvarts Lacis (1):
      tun: reject iterators that are not user backed in NAPI frags mode

Jesper Dangaard Brouer (1):
      veth: order rx_notify_masked store in the veth_poll() re-arm path

Juan Agustin Niccolini (5):
      macvlan: drop the conntrack entry of source-mode clones to fix a double free
      macsec: drop the conntrack entry of delivered clones to fix a double free
      tcp_metrics: use SipHash to fix remote infoleak of client addresses
      tcp: fix IPv4/IPv6 type confusion on receive
      ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4

Julius Bairaktaris (4):
      tools: ynl-gen: share the policy of ops that take the same attributes
      net: gro: set the inner transport header of encapsulated fraglist packets
      net: gso: count the inner UDP header of encapsulated UDP GSO packets
      net: gso: count the SCTP header of encapsulated SCTP GSO packets

Junyoung Jang (4):
      net: tun_vnet: validate hdr_len after skipping header padding
      tap: clamp zero-copy copylen to remaining payload length
      tun: clamp zero-copy copylen to remaining payload length
      selftests: net: check padded vnet hdr_len in tun and tap

Krystian Kaniewski (1):
      net/sched: taprio: fix race between taprio_change() and advance_sched()

Kuniyuki Iwashima (3):
      tcp: Don't allow changing l3mdev between bind() and listen().
      tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and __inet_inherit_port().
      tcp: Fix MTU probe with zerocopy or devmem skb.

Kyuwon Cho (2):
      macvlan: reset conntrack on broadcast delivery
      net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()

Linkui Xiao (1):
      tcp: roccet: reject bic_scale values that overflow cube_rtt_scale

Marek Kroemeke (1):
      veth: order rx_notify_masked store before __napi_schedule()

Matthieu Baerts (NGI0) (4):
      mptcp: reset the subflow on abort after fallback
      mptcp: start close timeout on initial sf shutdown
      mptcp: send the infinite map in a single segment
      mptcp: don't resend data acked without MPTCP opts

Nicolas Dichtel (1):
      pppox: drop queued packets on channel handoff

Paolo Abeni (4):
      Merge branch 'macvlan-macsec-fix-double-free-of-conntrack-extensions-by-clones'
      Merge branch 'net-gso-segment-length-of-encapsulated-gso-packets'
      Merge branch '200GbE' of git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue
      Merge tag 'linux-can-fixes-for-7.4-20261211' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can

Paul Moses (2):
      tcp: reset congestion-control state when the route selects a new CA
      tcp: clear inherited congestion-control state for a cloned child

Ratheesh Kannoth (1):
      octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic

Rosen Penev (1):
      net: bgmac: fix RX frame length check

Sasha Levin (1):
      ipv6: ioam6: skip inline insertion when the payload would not fit

Stefan Schmidt (1):
      MAINTAINERS: Stepping down from ieee802154 core and drivers

Sviatoslav Savynskyi (1):
      wifi: rtw89: fix firmware offload masked write values

Tetsuo Handa (1):
      can: j1939: fix "struct j1939_ecu" refcount leak

Tian Xun Ng (3):
      idpf: ignore Tx timestamp replies once removal has started
      idpf: ignore link events once removal has started
      idpf: keep the mailbox up while tearing down vports on shutdown

Tianyi Gao (1):
      veth: wait for in-flight XDP before unregistering rxq with GRO on

Tony Nguyen (6):
      MAINTAINERS: add Jacob Keller as maintainer
      MAINTAINERS: add additional reviewers for Intel ethernet drivers
      MAINTAINERS: update Patchwork link
      MAINTAINERS: add entries for supported drivers
      MAINTAINERS: add entry for ethernet client drivers
      MAINTAINERS: add legacy drivers entry

Tung Nguyen (2):
      tipc: fix incorrect initialization of replicast node counter
      tipc: fix memory leak in tipc_node_xmit()

Weiming Shi (1):
      net/sched: fix rate estimator use-after-free when clearing NOLOCK

Willem de Bruijn (8):
      Merge branch 'xsk-keep-the-shared-info-of-zero-copy-buffers-in-kernel-memory'
      Merge branch 'mptcp-misc-fixes-for-v7-4-rc8'
      Merge branch 'tcp-fix-vrf-bugs-for-bhash'
      Merge branch 'tcp-fix-ca-state-on-open'
      Merge branch 'maintainers-updates-for-intel-ethernet-drivers'
      Merge branch 'veth-fix-lost-napi-wakeup-with-threaded-napi'
      Merge branch 'igmp-mld-do-not-send-empty-mode_is_include-records'
      Merge branch 'bnxt_en-fixes-for-queue-restarts'

Yuho Choi (1):
      idpf: Fix vport IRQ name leak on request failure

 MAINTAINERS                                        |  63 ++++-
 drivers/gpu/drm/drm_ras_nl.c                       |  16 +-
 drivers/net/ethernet/broadcom/bgmac.c              |   7 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  47 +++-
 drivers/net/ethernet/cadence/macb_main.c           |   3 +-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c         |   3 +-
 drivers/net/ethernet/intel/idpf/idpf.h             |  10 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c         |  12 +-
 drivers/net/ethernet/intel/idpf/idpf_main.c        |  11 +
 drivers/net/ethernet/intel/idpf/idpf_ptp.c         |  16 +-
 drivers/net/ethernet/intel/idpf/idpf_txrx.c        |  69 +++--
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c    |  49 +++-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.h    |   1 +
 .../net/ethernet/intel/idpf/idpf_virtchnl_ptp.c    |   3 +-
 drivers/net/ethernet/intel/igb/igb_xsk.c           |   3 +-
 drivers/net/ethernet/intel/igc/igc_main.c          |   3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c       |   3 +-
 .../net/ethernet/marvell/octeontx2/af/cn20k/npc.c  |   3 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  13 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c   |  13 +-
 drivers/net/macsec.c                               |   3 +
 drivers/net/macvlan.c                              |   2 +
 drivers/net/phy/xpowers/ac200.c                    |  24 +-
 drivers/net/phy/xpowers/ac300.c                    |  13 +-
 drivers/net/phy/xpowers/acx00.c                    |  30 +-
 drivers/net/phy/xpowers/acx00.h                    |   6 +-
 drivers/net/ppp/pppoe.c                            |   2 +
 drivers/net/ppp/pppox.c                            |  48 +++-
 drivers/net/tap.c                                  |   2 +
 drivers/net/tun.c                                  |  16 +-
 drivers/net/tun_vnet.h                             |   3 +-
 drivers/net/veth.c                                 |  30 +-
 drivers/net/wireless/realtek/rtw89/core.h          |  20 +-
 drivers/net/wireless/realtek/rtw89/fw.c            |  16 +-
 include/linux/if_pppox.h                           |   4 +
 include/net/libeth/tx.h                            |   8 +-
 include/net/libeth/xdp.h                           |   9 +-
 include/net/libeth/xsk.h                           |   6 +-
 include/net/pkt_cls.h                              |  10 +-
 include/net/xdp.h                                  |  13 +
 include/net/xdp_sock_drv.h                         |   8 +-
 include/net/xsk_buff_pool.h                        |   5 +-
 net/8021q/vlan_dev.c                               |  36 +++
 net/can/gw.c                                       |   4 +-
 net/can/j1939/bus.c                                |   4 +
 net/core/dev.c                                     |   1 +
 net/core/gso.c                                     |   4 +
 net/core/netdev-genl-gen.c                         |   9 +-
 net/core/xdp.c                                     |  40 ++-
 net/devlink/netlink_gen.c                          | 311 +++------------------
 net/ipv4/igmp.c                                    |   3 +-
 net/ipv4/inet_connection_sock.c                    |   3 +
 net/ipv4/inet_hashtables.c                         |  12 +-
 net/ipv4/ip_input.c                                |   7 +-
 net/ipv4/ipmr.c                                    |   5 +
 net/ipv4/route.c                                   |   3 +-
 net/ipv4/tcp.c                                     |   8 +
 net/ipv4/tcp_input.c                               |   5 +-
 net/ipv4/tcp_ipv4.c                                |  28 ++
 net/ipv4/tcp_metrics.c                             |  49 ++--
 net/ipv4/tcp_minisocks.c                           |   4 +
 net/ipv4/tcp_offload.c                             |   3 +
 net/ipv4/tcp_output.c                              |  17 +-
 net/ipv4/tcp_roccet.c                              |   5 +-
 net/ipv4/udp.c                                     |  15 +-
 net/ipv4/udp_offload.c                             |   3 +
 net/ipv6/ioam6_iptunnel.c                          |   8 +-
 net/ipv6/ip6_input.c                               |   5 +-
 net/ipv6/mcast.c                                   |   3 +-
 net/ipv6/tcp_ipv6.c                                |   6 +
 net/ipv6/tcpv6_offload.c                           |   3 +
 net/ipv6/udp_offload.c                             |   3 +
 net/mptcp/mib.h                                    |   2 +-
 net/mptcp/options.c                                |  19 ++
 net/mptcp/protocol.c                               |  85 ++++--
 net/mptcp/protocol.h                               |  13 +-
 net/mptcp/subflow.c                                |  14 +-
 net/packet/af_packet.c                             |   3 +
 net/psp/psp-nl-gen.c                               |  16 +-
 net/sched/cls_flower.c                             |  12 +-
 net/sched/sch_api.c                                |   8 +-
 net/sched/sch_taprio.c                             |   8 +
 net/shaper/shaper_nl_gen.c                         |   8 +-
 net/tipc/name_distr.c                              |   1 -
 net/tipc/node.c                                    |   7 +-
 net/tls/tls_device_fallback.c                      |   2 +
 net/x25/af_x25.c                                   |   1 +
 net/x25/x25_route.c                                |   6 +-
 net/xdp/xsk.c                                      |  27 +-
 net/xdp/xsk_buff_pool.c                            |  15 +-
 tools/net/ynl/pyynl/ynl_gen_c.py                   |  56 +++-
 tools/testing/selftests/net/tap.c                  |  29 ++
 tools/testing/selftests/net/tun.c                  |  31 ++
 93 files changed, 1012 insertions(+), 584 deletions(-)
