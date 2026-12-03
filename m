Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312957;
	b=Ow5tgXm3B+wo+KyZ1R97uzIWbUcDMvgdcQOTyLD8zq9p+o6Q20jSb84aLub9pJHUVVuc
	 NSmP9XgMEpZwSvPemsjBUv1Ded3Iv+mtSwmzq+gHY0UakUGWlmeg0YVhlmLspVq0XTzsU
	 /qwRRiOIPYlyqLe9eBzwEzQiBO2f9T9tdZRixITQNVhnL+q0a9uWOZfLolX6uEP5hCG4i
	 36Ve4D6rLIUI0tdSnvkasV8GfaHIukNQj5So9siqRfQa24qa8rhUAXdO1tKY08FJemkpE
	 6lX/0DmIOCk/14bUC9jb5RZKDM7QR6xktZAI6sNMYwEfpANjThvZdqGdoC/SwBnR9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312957;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=Yuos8JiETBI7bUe7FkSA1HTrcsUw7BXkShx3Tz5ayyc=;
	b=mgokQ3qfrpgkEH9G7L76LduAi4NlIDRl9bYHp29Dt2JCPNP15xwc4XAGp7y5qT7BeNJT
	 UK/0lUbOcCOCkccN1DapmqjoakDAgmW2ijJdU+u2vxR6rsSovfN0hNz8uSaAShydzW0h6
	 QwNS76zkxaHHrzZcEw+bKuvrk3CLxAacV4ljYe3nqUcttHLfmFbT9WVqCXCXPQdEh6Xua
	 qf9BvcC5msvghQs1gVVVdEX8NE67MZcVZNBtKE9TS0JXHyv03G9skPPiV9tZOqbNNMbmZ
	 JqFfmHv5GhOCjPX6CU7qq/jyfXvIG50sZFdjMz/gs6bnET65CBAVk2sE2nmh1q7odXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PcQH5wsW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964E2606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PcQH5wsW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796312956;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Yuos8JiETBI7bUe7FkSA1HTrcsUw7BXkShx3Tz5ayyc=;
	b=PcQH5wsWE7eSpZxqZ6btbjknCBIUkQszSpp1I9vKXEcYzDGqux2WghxAwkX1//7uJfSPbu
	AIvLmhL467PpK7IPujf3VKV2Cj+WtG4FbJQLVX1PO8CUCt99DfujxaSTaw0PqgU9AjgLCC
	kWmGRHfyo/yQSF7SRcOocmGWxGU3BBU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-347-hwldBhnOPzGPkk46JypxMw-1; Thu,
 3 Dec 2026 15:49:12 +0000
X-MC-Unique: hwldBhnOPzGPkk46JypxMw-1
X-Mimecast-MFC-AGG-ID: hwldBhnOPzGPkk46JypxMw_1796312948
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1834E187A6F9;
	Thu,  3 Dec 2026 15:49:08 +0000 (UTC)
Received: from pabeni-thinkpadp1gen8.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 773B1180191B;
	Thu,  3 Dec 2026 15:49:06 +0000 (UTC)
From: Paolo Abeni <pabeni@redhat.com>
To: torvalds@linux-foundation.org
Cc: kuba@kernel.org,
	davem@davemloft.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Networking for v7.4-rc6
Date: Thu,  3 Dec 2026 16:48:53 +0100
Message-ID: <20261203154853.335038-1-pabeni@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hi Linus!

This is larger than I was looking for, despite moving a lot of changes
to next, because it includes several PRs from subsystems that are still
getting hammered by significant LLM-driven findings.

There is a very significant pending patch backlog, but I'm not aware
of any urgent fires.

The following changes since commit 9437ee8b6cf607e883b36e44bd755968daaebd48:

  Merge tag 'net-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-11-26 09:32:41 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git net-7.4-rc6

for you to fetch changes up to 90ae4042bd9f35a9098d14b1a12a43df9b326e2b:

  rxrpc: Fix kvec overflow when padding a path-MTU probe ACK (2026-12-03 13:25:53 +0100)

----------------------------------------------------------------
Including fixes from netfilter, Bluetooth, CAN and LoWPAN

Previous releases - regressions:

  - core:
    - limit pagecache folio refcount
    - don't leave napi->timer queued when deleting a napi

  - ipv6:
    - check the scope of the best source address candidate in a VRF
    - fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
    - do not wait for a running gc in ip6_dst_gc()

  - tcp: do not BUG on an unreadable urgent byte

  - mptcp: fix use-after-free of the subflow context on the delegated list

  - xfrm: Serialize device state teardown

  - sctp: pick the AUTH key by the data chunk type that is sent

  - bluetooth: close the socket before transferring its DLC

  - eth:
    - ice, iavf: don't unintentionally switch to symmetric RSS hash
    - mlx5: fix offloaded nf flowtable rules never being hit
    - mlx5e: fix NULL pointer dereference in arfs_create_groups()
    - xen-netfront: unregister the XDP rxq before destroying its page_pool
    - tap: do not take consumer_lock in tap_sock_destruct()

Previous releases - always broken:

  - sched: sch_teql: unshare the header before writing and fix retry strip

  - netfilter:
    - nft_synproxy: only handle pure SYN and ACK packets
    - conntrack: prevent helper extension relocation,

  - tcp:
    - fix CA module refcount underflow in tcp_v4_syn_recv_sock()
    - drain the queues of a listen() that fails

  - xfrm:
    - esp: reset outer TCP GSO metadata on espintcp input
    - keep old state references until migration deletion completes

  - openvswitch: make transport checksums writable

  - bluetooth: hold the listener across child unlink

  - can: j1939: avoid address-claim timer deadlock

  - eth:
    - pfcp: drop packets until the device is initialised
    - mlx5: HWS, fix action STE double free on rule update

Signed-off-by: Paolo Abeni <pabeni@redhat.com>

----------------------------------------------------------------
Adi Prasan (1):
      net: mac802154: fix race between slave_close() and in-flight async tx

Adriano Cordova (1):
      ieee802154: register a device type for the wpan dev

Aibing Chen (1):
      net/mlx5: fix a stack over-read in the QP debugfs

Alexandre Cassen (1):
      net/mlx5: HWS, fix action STE double free on rule update

Amir Tzin (1):
      net/mlx5: Fix left shift overflow calculating sf_bar_length

Andrew Stellman (1):
      tipc: free the tunnel packets when failover tunnelling stops early

Andrey Misiurov (2):
      ieee802154: keep the original error after a netns rollback
      pfcp: drop packets until the device is initialised

Andrii Tereshchenko (2):
      xfrm: iptfs: make room before copying a continuation in reassembly
      xfrm/compat: pass on the translated length of a socket policy

Anil Kaushik (2):
      genetlink: Reject joining multicast groups no family owns
      selftests: net: test joining genetlink groups no family owns

Artemii Mashanov (1):
      net: mlx4_en: report the actual RX classification rule count

Aryan Arora (1):
      mac802154: Cancel scan work synchronously during hardware teardown

Baek Kyu, Kim (1):
      xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE

Cen Zhang (5):
      xfrm: keep the mode module pinned until destroy_state returns
      xfrm: keep old state references until migration deletion completes
      xfrm: hold migrated states through rollback
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC

Chengfeng Ye (1):
      netfilter: conntrack: wait for RCU readers before freeing the hash

Chris Mason (7):
      tcp: drain the queues of a listen() that fails
      mptcp: drain the queues of a listen() that fails
      mptcp: clear inet_opt in the child of an IPv6 listener
      mptcp: leave an orphan's DATA_FIN to the worker
      mptcp: initialize drop_req in subflow_init_req()
      tcp: do not pass a BPF reqsk to an MPTCP listener
      ipv6: do not wait for a running gc in ip6_dst_gc()

Cosmin Ratiu (1):
      xfrm: replay: Fix late packet handling with ESN crypto offload

Daniel Machon (2):
      net: lan966x: return an error for XDP frames that are not queued
      net: sparx5/lan969x: only check the DSM calendar on sparx5

David Hildenbrand (Arm) (4):
      net: skbuff: limit folio refcount when copying skb frag references
      net: skbuff: limit folio refcount when rearranging skb frags
      net: skbuff: limit folio refcount when splicing pages into skbs
      net: skbuff: limit folio refcount when splicing from sockets

Dominik Maier (1):
      inet: release newly acquired port on inet_csk_listen_start() hash error

Elkin Cruz (1):
      phonet: fix use-after-free in can_respond()

Eric Dumazet (1):
      net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()

FUJITA Tomonori (1):
      net: tn40xx: terminate the PHY software node property array

Felix Hoffmann (1):
      can: j1939: avoid address-claim timer deadlock

Fernando Fernandez Mancera (1):
      netfilter: synproxy: prevent unbounded recursion in transmit path

Florian Westphal (3):
      MAINTAINERS: don't CC netdev on netfilter patches
      netfilter: conntrack: limit master chain depth
      netfilter: synproxy: fix double tsoff application in server ACK TSecr

Guoshuai Yang (1):
      xfrm: esp: reset outer TCP GSO metadata on espintcp input

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Henry Martin (2):
      net: zero the tail of ha->addr when allocating address list entries
      net: fix xfrm_state refcount underflow and leak in skb_ext COW

Hui Peng (1):
      can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Hyunwoo Kim (1):
      mptcp: fix use-after-free of the subflow context on the delegated list

Ian Rogers (1):
      net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()

Ido Schimmel (2):
      bridge: mcast: Fix source list rollback on failure
      selftests: bridge_mdb: Test failed source list replace

Ivan Vecera (2):
      dpll: send the device delete notification on the last unregistration
      dpll: zl3073x: do not block DPLL callbacks while PTP ops wait

Jaeyeong Lee (1):
      netfilter: conntrack: prevent helper extension relocation

Jakub Kicinski (2):
      ice: don't unintentionally switch to symmetric RSS hash
      iavf: don't unintentionally switch to symmetric RSS hash

Jamal Hadi Salim (2):
      net: xfrm: interface: restore dst_orig on every xfrm interface
      net/sched: sch_teql: unshare the header before writing and fix retry strip

James Clark (1):
      net: stmmac: dwmac-socfpga: disable split header on Agilex 5

Jianbo Liu (5):
      xfrm: Give GC list nodes their own storage
      xfrm: Serialize device state teardown
      xfrm: Wait for an RCU grace period before freeing device state
      Revert "xfrm: serialize state GC with device state flush"
      xfrm: Serialize offload stats updates with x->lock

Jiayi Zhang (1):
      tap: do not take consumer_lock in tap_sock_destruct()

Jiayuan Chen (3):
      tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
      tcp: fix spurious RST when SYN_RECV race is lost
      tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry

Jin Qi (1):
      net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Jinjie Ruan (1):
      net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Jisheng Zhang (1):
      net: stmmac: fix uninitialized axi_blen array

Josef Bacik (1):
      mptcp: pm: don't let listeners pin their netns

Juan Agustin Niccolini (1):
      tls: set the copy cursor before cloning plaintext

Jun Yang (2):
      net/sched: act_csum: reject over-long packets before adding the offset
      rxrpc: Fix kvec overflow when padding a path-MTU probe ACK

Junyoung Jang (1):
      tcp: do not BUG on an unreadable urgent byte

Jure Rebernik (1):
      r8169: clear RxOverflow before unmasking interrupts

Jérémy Jean (2):
      xfrm: fix IPv6 first-fragment protocol decode
      xfrm: fix selector matching for IPv6 atomic fragments

Kory Maincent (1):
      net: pse-pd: tps23881: Fix reported power class

Kyle Zeng (2):
      xfrm: serialize SA activation with state deletion
      net: openvswitch: make transport checksums writable

Kyuwon Cho (11):
      sctp: pick the AUTH key by the data chunk type that is sent
      ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
      net/sched: sch_cake: use rcu_dereference_bh() in the cake_mq sync loop
      ipv6: anycast: delete the anycast route under idev->lock
      tipc: compute the rekeying delay without wrapping
      tipc: require a NUL-terminated media name
      sctp: keep the port of a bound socket when adding an address fails
      tipc: initialize the whole connect retry delay
      xsk: keep the charged page count when pinning a umem fails
      ipv6: skip walkers of other tables when a route leaves the tree
      vlan: drop the promisc/allmulti references on the real device on delete

Lad Prabhakar (1):
      net: stmmac: Advertise TX checksum offload only when supported

Lee Keon-Hyeong (2):
      mac802154: free a replaced child
      mac802154: look up children by extended address

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Lin Jiapeng (1):
      sctp: preserve the peer transport during INIT error cleanup

Luxiao Xu (1):
      netfilter: bridge: detach conntrack template on invalid IP frames

Ma Xinmeng (1):
      netfilter: nf_tables: only disable tables on a dormant transition

Magnus Karlsson (1):
      xsk: parse Tx batches in packet units for all shared-UMEM pools

Mani Tofigh (1):
      net: don't leave napi->timer queued when deleting a napi

Maoyi Xie (1):
      ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Marc Kleine-Budde (1):
      Merge patch series "can: j1939: fixes for net"

Mark Syms (1):
      xen-netfront: unregister the XDP rxq before destroying its page_pool

Matthieu Baerts (NGI0) (2):
      mptcp: don't leak an orphan when the PM closes its last subflow
      net: add __sk_net_refcnt_upgrade() with a GFP mask

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Mingming Cao (1):
      MAINTAINERS: update ibmveth maintainers

Nguyen Cong Thanh (1):
      can: mcp251x: deliver the TX echo before RX frames of the same pass

Nguyen Ngoc Thang (2):
      xfrm: iptfs: force a dst reference before queueing an skb
      netfilter: nft_synproxy: only handle pure SYN and ACK packets

Nikolay Aleksandrov (1):
      net: keep skbs that carry a socket out of gro_cells gro

Paolo Abeni (8):
      Merge branch 'ipv6-fix-ipv6-scope-check-of-the-source-address-in-a-vrf'
      Merge branch 'mptcp-misc-fixes-for-v7-4-rc5'
      Merge tag 'nf-26-11-30' of git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf
      Merge tag 'for-net-2026-11-30' of git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth
      Merge tag 'ieee802154-for-net-2026-11-26' of git://git.kernel.org/pub/scm/linux/kernel/git/wpan/wpan
      Merge tag 'linux-can-fixes-for-7.4-20261201' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can
      Merge tag 'ipsec-2026-12-01' of git://git.kernel.org/pub/scm/linux/kernel/git/klassert/ipsec
      Merge tag 'linux-can-fixes-for-7.4-20261202' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can

Petr Vaganov (1):
      mac802154: fix uninit-value in ieee802154_header_create()

Piyus Kedia (1):
      can: j1939: do not pass a NULL skb to the socket layer

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Qiliang Yuan (1):
      ipv6: reject released nexthop object routes in ip6_dst_check()

Ralf Lici (1):
      ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Roman Gushchin (1):
      6lowpan: fix netdev_priv() type confusion in lowpan_event()

Ryan Prinz (1):
      ieee802154: 6lowpan: validate fragment offset against datagram size

Sewook Seo (1):
      xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Shashank Mohan Jain (1):
      ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Shay Drory (1):
      net/mlx5e: TC, use the owner eswitch for encap neigh updates

Sihyeon Park (1):
      net/ncsi: bound channel walks by a valid Channel Count

Simon Mikuda (10):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
      Bluetooth: hci_event: Don't report a cancelled PA sync as failed
      Bluetooth: hci_event: Terminate PA sync transferred while not pending
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
      Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Don't keep the handle of a failed PA sync
      Bluetooth: hci_event: Terminate a PA sync nobody accepts
      Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Suyuan Wang (2):
      net/x25: inherit the listening socket's security label on accept
      net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF

Tariq Toukan (2):
      net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
      net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure

Tianyi Gao (1):
      ice: do not report CHECKSUM_COMPLETE when an XDP program is attached

Usama Arif (1):
      eth: bnxt: fix the agg page pool recycle ring size

Vincent Jardin (2):
      ipv6: check the scope of the best source address candidate in a VRF
      selftests: fib_tests: test IPv6 source address of a VRF

Wenbo Sun (1):
      ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Wentao Guan (1):
      inet: reject unhashed sockets during timewait purge

Willem de Bruijn (3):
      Merge branch 'net-mlx5e-fix-null-pointer-dereference-in-arfs_create_groups'
      Merge branch 'net-skbuff-limit-pagecache-folio-refcount'
      Merge branch 'genetlink-reject-joining-multicast-groups-no-family-owns'

Xuanqiang Luo (1):
      mac802154: avoid extra skb references in RX queues

Yasuaki Torimaru (1):
      xfrm: account XFRMA_MARK in xfrm_sa_len()

Yifan Zhang (1):
      mac802154: validate pinned interface before beacon transmission

Yiran Qiu (1):
      netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

YuanZhe Liu (1):
      net: ethtool: do not call get_regs() for zero-length dumps

Zhao Li (1):
      Bluetooth: hci_serdev: stop write_work before closing the port

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

Zhiling Zou (2):
      xfrm: ipcomp: account full fragment pages in truesize
      netfilter: xt_IDLETIMER: restrict to init_net

Zhiqi Zhang (1):
      net/sched: dualpi2: refresh head timestamps after trimming

Zihan Xi (1):
      xfrm: espintcp: select receive path by skb protocol

 MAINTAINERS                                        |  13 +-
 drivers/bluetooth/hci_serdev.c                     |  26 +-
 drivers/dpll/dpll_core.c                           |   4 +-
 drivers/dpll/zl3073x/chan.c                        |  60 ++--
 drivers/dpll/zl3073x/chan.h                        |   2 +
 drivers/dpll/zl3073x/dpll.c                        | 165 +++++++++--
 drivers/dpll/zl3073x/dpll.h                        |   6 +-
 drivers/net/can/spi/mcp251x.c                      |  36 ++-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |   3 +-
 drivers/net/ethernet/huawei/hinic/hinic_main.c     |   5 +-
 drivers/net/ethernet/huawei/hinic/hinic_port.c     |  28 +-
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c     |   3 +-
 drivers/net/ethernet/intel/ice/ice_base.c          |   7 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c       |   9 +-
 drivers/net/ethernet/intel/ice/ice_lib.c           |   3 -
 drivers/net/ethernet/intel/ice/ice_main.c          |   2 +
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c    |  16 +-
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c  |   7 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/neigh.c |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   7 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h   |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |   7 +-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.c   |   2 +-
 .../mellanox/mlx5/core/steering/hws/rule.c         |   2 +
 .../net/ethernet/microchip/lan966x/lan966x_fdma.c  |   4 +-
 .../ethernet/microchip/sparx5/sparx5_calendar.c    |  11 +-
 drivers/net/ethernet/realtek/r8169_main.c          |  13 +-
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c    |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |   5 +-
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  |   2 +-
 drivers/net/ethernet/tehuti/tn40.h                 |   1 -
 drivers/net/ethernet/tehuti/tn40_mdio.c            |  14 +-
 drivers/net/ipvlan/ipvlan_main.c                   |  12 +-
 drivers/net/pfcp.c                                 |   2 +-
 drivers/net/pse-pd/tps23881.c                      |  22 +-
 drivers/net/tap.c                                  |   6 +-
 drivers/net/xen-netfront.c                         |   3 +
 include/linux/if_vlan.h                            |   2 +
 include/linux/netlink.h                            |   3 +
 include/linux/skbuff_ref.h                         |  53 ++++
 include/net/bluetooth/hci.h                        |   2 +
 include/net/bluetooth/hci_sync.h                   |   1 +
 include/net/bluetooth/rfcomm.h                     |   2 +
 include/net/esp.h                                  |  51 ++++
 include/net/ip6_fib.h                              |   1 +
 include/net/ipv6.h                                 |   1 +
 include/net/netfilter/nf_conntrack_helper.h        |  15 +
 include/net/sock.h                                 |   1 +
 include/net/xfrm.h                                 |  26 +-
 include/uapi/linux/net_dropmon.h                   |   2 +
 net/6lowpan/6lowpan_i.h                            |  13 +-
 net/6lowpan/core.c                                 |   2 +-
 net/8021q/vlan_dev.c                               |  10 +
 net/bluetooth/hci_conn.c                           |  38 ++-
 net/bluetooth/hci_event.c                          |  27 +-
 net/bluetooth/hci_h4.c                             |   5 +
 net/bluetooth/hci_sync.c                           |  59 +++-
 net/bluetooth/mgmt_config.c                        |   8 +
 net/bluetooth/rfcomm/core.c                        |  23 ++
 net/bluetooth/rfcomm/sock.c                        |  41 +--
 net/bluetooth/rfcomm/tty.c                         |  55 ++--
 net/bluetooth/smp.c                                |   2 +-
 net/bridge/br_mdb.c                                |  29 +-
 net/bridge/br_private.h                            |   1 +
 net/bridge/netfilter/nf_conntrack_bridge.c         |  16 +-
 net/can/j1939/bus.c                                |  34 ++-
 net/can/j1939/j1939-priv.h                         |   1 +
 net/can/j1939/socket.c                             |   2 +-
 net/can/j1939/transport.c                          |  14 +-
 net/core/dev.c                                     |  27 +-
 net/core/dev_addr_lists.c                          |   3 +-
 net/core/filter.c                                  |   8 -
 net/core/gro_cells.c                               |   3 +-
 net/core/skbuff.c                                  | 303 ++++++++++++++-------
 net/core/sock.c                                    |   9 +-
 net/core/sock_reuseport.c                          |   3 +
 net/ethtool/ioctl.c                                |   4 +
 net/ieee802154/6lowpan/reassembly.c                |   3 +
 net/ieee802154/core.c                              |  10 +-
 net/ieee802154/nl802154.c                          |   2 +-
 net/ipv4/esp4.c                                    |   9 +
 net/ipv4/inet_connection_sock.c                    |  19 +-
 net/ipv4/inet_timewait_sock.c                      |   3 +-
 net/ipv4/syncookies.c                              |   3 +-
 net/ipv4/tcp_cong.c                                |   3 +
 net/ipv4/tcp_input.c                               |   6 +-
 net/ipv4/tcp_ipv4.c                                |   5 +-
 net/ipv4/tcp_metrics.c                             |   8 +-
 net/ipv4/tcp_minisocks.c                           |  14 +-
 net/ipv4/tcp_output.c                              |   8 +-
 net/ipv6/addrconf.c                                |   6 +-
 net/ipv6/anycast.c                                 |   3 +-
 net/ipv6/esp6.c                                    |   9 +
 net/ipv6/exthdrs_core.c                            |  25 +-
 net/ipv6/ip6_fib.c                                 |  47 +++-
 net/ipv6/ip6_output.c                              |   2 -
 net/ipv6/route.c                                   |  13 +-
 net/ipv6/sysctl_net_ipv6.c                         |  49 +++-
 net/mac802154/iface.c                              |  11 +-
 net/mac802154/main.c                               |   2 +
 net/mac802154/rx.c                                 |   4 +-
 net/mac802154/scan.c                               |  47 ++--
 net/mptcp/protocol.c                               |  42 ++-
 net/mptcp/protocol.h                               |  18 +-
 net/mptcp/subflow.c                                |  32 ++-
 net/ncsi/ncsi-manage.c                             |   4 +-
 net/ncsi/ncsi-rsp.c                                |  12 +-
 net/netfilter/nf_conntrack_core.c                  |   1 +
 net/netfilter/nf_conntrack_expect.c                |  15 +-
 net/netfilter/nf_conntrack_extend.c                |  31 ++-
 net/netfilter/nf_conntrack_netlink.c               |  36 ++-
 net/netfilter/nf_conntrack_standalone.c            |   3 +
 net/netfilter/nf_synproxy_core.c                   |  39 ++-
 net/netfilter/nf_tables_api.c                      |   2 +-
 net/netfilter/nft_synproxy.c                       |   8 +-
 net/netfilter/xt_IDLETIMER.c                       |   7 +
 net/netlink/af_netlink.c                           |   6 +
 net/netlink/genetlink.c                            |   5 +-
 net/openvswitch/actions.c                          |  80 ++++--
 net/phonet/af_phonet.c                             |   4 +-
 net/rxrpc/output.c                                 |   4 +
 net/rxrpc/peer_object.c                            |   6 +-
 net/sched/act_csum.c                               |  10 +-
 net/sched/sch_cake.c                               |   4 +-
 net/sched/sch_dualpi2.c                            |   2 +
 net/sched/sch_fq_pie.c                             |   2 +
 net/sched/sch_teql.c                               |  30 +-
 net/sctp/chunk.c                                   |   3 +-
 net/sctp/sm_make_chunk.c                           |   8 +-
 net/sctp/socket.c                                  |   5 +-
 net/tipc/crypto.c                                  |   5 +-
 net/tipc/link.c                                    |  13 +-
 net/tipc/netlink.c                                 |   3 +-
 net/tipc/socket.c                                  |   2 +-
 net/tls/tls_sw.c                                   |  11 +
 net/x25/af_x25.c                                   |   1 +
 net/xdp/xdp_umem.c                                 |  22 +-
 net/xdp/xsk.c                                      |  17 --
 net/xfrm/espintcp.c                                |   5 +-
 net/xfrm/xfrm_compat.c                             |  18 +-
 net/xfrm/xfrm_device.c                             |   4 +-
 net/xfrm/xfrm_interface_bpf.c                      |  19 +-
 net/xfrm/xfrm_interface_core.c                     |  22 +-
 net/xfrm/xfrm_ipcomp.c                             |   2 +-
 net/xfrm/xfrm_iptfs.c                              |  17 +-
 net/xfrm/xfrm_output.c                             |   5 +-
 net/xfrm/xfrm_policy.c                             |  61 +++--
 net/xfrm/xfrm_replay.c                             |  14 +-
 net/xfrm/xfrm_state.c                              | 164 ++++++++---
 net/xfrm/xfrm_user.c                               |  50 +++-
 tools/testing/selftests/net/Makefile               |   1 +
 tools/testing/selftests/net/fib_tests.sh           |  47 +++-
 .../testing/selftests/net/forwarding/bridge_mdb.sh |  23 +-
 tools/testing/selftests/net/nl_genl_mcast.py       | 138 ++++++++++
 158 files changed, 2180 insertions(+), 652 deletions(-)
 create mode 100755 tools/testing/selftests/net/nl_genl_mcast.py

