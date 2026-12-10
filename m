Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922625;
	b=2ZCuJqXsMQ77quc6XzrGc7sA43zHSAeV1e2cAVPtL9/0LpJCbjVQUA5NnhJJy2gzKFvy
	 CuhlEF4+RmhhMbwKrUo3uQD1Rak4wA/8/UUP128a0eNRnQaQWVtDRzXLuL2SLHN8YJn5l
	 m3h4krvcqzzewmrcibD0FnMD7V5O0ei9yjodS07QKcK4WQmmnylOOhsvlveqkXYxmMRxD
	 GMYgB/ssfxsUkNUZkW874zIPoPz7QP/UFw3jX3orIUZ6LdcN6mCM1zTFjg0EBjPYHTaed
	 BvePhaTPsQNX7qSnoKndccXUNsP6V5c51624VGkI0Viqqw5mjvC/m0PrDxW3Ot9RTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922625;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=1ulicCvPBr6OKFAmm5LhC2Zkah14qdyuJA7kPJhpRj8=;
	b=rSHhg/7vmGDpZSJJBzHQf0AtaxPu/AbbCa4Rc0W33YV/qjHRuMHhi74a72zARSXaWRL4
	 gpckFzWwAkKlQvPMUR8Y5nD8tw96mtF6zMl27z/4rtDEfmar82/7bixx8FWiaNSbob08s
	 hfB/GYEOVyp18sGluLawLOVcYCEViwI5m4oZdp03yo2yP50/GUq3CZqClSJYBpxAQsNYe
	 aEnj8UEpfNBXZJG/98uomNrd4UQgNkQcqxUGHv+QbhHUGPH6M6XtjAujLHgTc0AfopX2K
	 ZNx47DclnZJ7MUc2eK3emTdAGcZlY0H7KShOf+GlCCmsuUoPFaEqCAaKR0ixvcc+0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mq7YjZ1O;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mq7YjZ1O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796922624;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1ulicCvPBr6OKFAmm5LhC2Zkah14qdyuJA7kPJhpRj8=;
	b=Mq7YjZ1OrTAHvREcdbQ8CP1P4b1ib50rKygtMHyi2g4Hhg9fZFEFoDq7DpVjQ+FPFCiztG
	S5WjDWW95iuLD9FTeNCf+CCDlvjv1/OeAmUpC84Qcg+DJ6N+Rsuo7pW73z8hO0Z8jVjH8C
	zGnr+/mtrj53IQe5ZdbT6w1zE9ZV0Uo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-7-nuxo-_GFM1aP02_ZFQ-nGg-1; Thu,
 10 Dec 2026 17:10:17 +0000
X-MC-Unique: nuxo-_GFM1aP02_ZFQ-nGg-1
X-Mimecast-MFC-AGG-ID: nuxo-_GFM1aP02_ZFQ-nGg_1796922616
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6957F1807B42;
	Thu, 10 Dec 2026 17:10:16 +0000 (UTC)
Received: from pabeni-thinkpadp1gen8.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C69891956056;
	Thu, 10 Dec 2026 17:10:14 +0000 (UTC)
From: Paolo Abeni <pabeni@redhat.com>
To: torvalds@linux-foundation.org
Cc: kuba@kernel.org,
	davem@davemloft.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Networking for v7.4-rc7
Date: Thu, 10 Dec 2026 18:10:04 +0100
Message-ID: <20261210171004.398898-1-pabeni@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Hi Linus!

Notably this includes the fix for one of the very few core functional
regressions reported since the LLM era - the rtnetlink one.
A couple of regressions were reported this week:
- 5GHz not working on rtw89; the fix is traveling towards us.
- broken HSP/SCO support for a couple of Intel Bluetooth controllers,
  still under discussion.
AFAICS the most relevant is the WiFi one, and should not be a blocker.

The following changes since commit 007722b8211f7b34fdf21b1e6a9c32497633ea29:

  Merge tag 'net-7.4-rc6' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-12-03 09:04:50 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.4-rc7

for you to fetch changes up to 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40:

  Merge tag 'wireless-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless (2026-12-10 12:26:49 +0100)

----------------------------------------------------------------
Including fixes from wireless and netfilter.

Current release - new code bugs:

  - wifi: mac80211: parse TPE elements without an extension offset

Previous releases - regressions:

  - core: update RX queue kobjects during device unregistration

  - rtnetlink: queue the rtnl_getlink() reply before releasing RTNL

  - ipv4: keep scanning the leaf when a nexthop object is unusable

  - ipv6: Do not insert a route whose nexthop device left the netns

  - tcp:
    - avoid table_perturb overflow on single node hosts
    - don't queue skb to listener's backlog.

  - mptcp:
    - reclaim forward memory after coalescing skbs
    - keep an orphan while it can send its data

  - netfilter: nfnetlink_queue: drain cleanup work on netns exit

  - wifi:
    - cfg80211: initialize BSS nodes after failed rehash
    - cfg80211: unlink hidden SSID members of the merged BSS on CSA

  - eth:
    - tun: clear the socket file pointer on release to fix a struct file UAF
    - mlx5e: fix channel stall after NAPI moves to another CPU
    - bnxt: stop DMA before releasing rings the firmware did not free
    - ice: fix page fault on XDP_PASS skb allocation failure

Previous releases - always broken:

  - core: don't fragment decrypted skbs

  - udp: unlink GSO segments before per-segment receive

  - rds: free zerocopy cookies when the socket is destroyed

  - eth:
    - bnxt: acknowledge the NQ before completing NAPI
    - mlx5e: drain pending hardware event work before freeing IPsec SA

Signed-off-by: Paolo Abeni <pabeni@redhat.com>

----------------------------------------------------------------
Aaradhana Sahu (2):
      wifi: mac80211: Handle AP_VLAN in station link changes
      wifi: mac80211: fix MLO sband lookup in sta_set_rate_info_tx()

Aaron Conole (1):
      MAINTAINERS: Update Eelco Chaudron's and Aaron Conole's email addresses.

Amaan Cheval (2):
      gve: do not verify the XDP configuration on program or pool removal
      xsk: initialize the struct netdev_bpf passed to ndo_bpf

Amir Hosseini (1):
      tcp: avoid table_perturb overflow on single node hosts

Andrea Mayer (2):
      ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
      ipv6: rpl: unclone the skb before modifying the packet

Anh Nguyen Hoang (1):
      devlink: fix bus name copy size in notify filter set

Björn Töpel (2):
      MAINTAINERS: Add Björn Töpel as an AF_XDP reviewer
      bnxt_en: Acknowledge the NQ before completing NAPI

Bobby Eshleman (2):
      MAINTAINERS: add Bobby Eshleman as vsock co-maintainer
      vsock: only undo SS_CONNECTING when connect() fails

Chris Bannister (2):
      rtnetlink: look the device up under RTNL in full rtnl_getlink() requests
      rtnetlink: queue the rtnl_getlink() reply before releasing RTNL

Chris Mason (3):
      mptcp: reclaim forward memory after coalescing skbs
      mptcp: don't charge a shared page twice at accept()
      mptcp: don't charge the backlog twice at accept()

Curtis McBurney (1):
      net: keep txq->trans_start on repeated netif_tx_stop_queue()

Daniel Machon (1):
      net: sparx5/lan969x: don't report host FDB entries to the bridge

David Westen (1):
      net: wwan: iosm: return the callback result of synchronous tasks

Dickson Wu (1):
      tls: avoid recursion in tls_rx_rec_wait()

Dragos Tatulea (1):
      net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Eduard Zateev (1):
      wifi: mac80211: use owner vif for AP VLAN station TXQs

Elkin Cruz (1):
      wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX

Felix Fietkau (4):
      wifi: mac80211: keep the monitor chanreq empty without a channel
      wifi: mac80211: release monitor channels on suspend
      wifi: mac80211: remove real monitors from the driver on suspend
      wifi: mac80211: reject a monitor channel without a running interface

Frederick Lawler (1):
      ice: Fix page fault on XDP_PASS skb allocation failure

Grzegorz Nitka (1):
      ice: remove redundant cross-timestamp PTP command

Haishuang Yan (2):
      net: update RX queue kobjects during device unregistration
      fou: unclone skb before changing the outer header on receive

Ian Rogers (2):
      wifi: mac80211: Return 0 from ieee80211_reconfig_nan_offload_de()
      wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver

Ido Schimmel (1):
      ipv6: Do not insert a route whose nexthop device left the netns

Jacob Keller (1):
      ice: fix computation of ETF timestamps for E830

Jaeyeong Lee (1):
      wifi: cfg80211: initialize BSS nodes after failed rehash

Jamal Hadi Salim (1):
      net/sched: act_gate: bound the cycle time and start time arithmetic

James Clark (3):
      net: phy: broadcom: fix two-step P2P timestamping
      net: phy: broadcom: fix one-step P2P timestamping
      net: stmmac: xgmac: fix disabling flexible PPS output

James Sawyer (1):
      ipv4: do not trust ICMP-locked PMTU while forwarding

Jason Xing (2):
      net: reset the mac header in __dev_direct_xmit()
      xsk: fill in header offsets for TX checksum offload

Jerome Mohm (1):
      vsock/bpf: do not count psock->ingress_skb as data to read

Jianbo Liu (10):
      net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
      net/mlx5e: Stop counting packets dropped by IPsec RX SA rules
      net/mlx5e: Fix IPsec SA modify/stats update race
      net/mlx5e: Drain pending hardware event work before freeing IPsec SA
      net/mlx5e: Drop IPsec tunnel traffic if the neigh cannot be created
      net/mlx5e: Fix IPv6 neighbour fallback for IPsec tunnels
      net/mlx5e: Copy back only replay_esn after an IPsec ESN update
      net/mlx5e: Validate neighbour events before updating IPsec SAs
      net/mlx5e: Serialize IPsec netevent MAC snapshots
      net/mlx5e: Create IPsec flow counters once per SA

Jingxuan Xie (1):
      af_packet: prepare the virtio header before reserving an RX frame

Joe Damato (4):
      bnxt_en: return the RING_FREE status to callers
      bnxt_en: check HWRM response if completion never arrives
      bnxt_en: stop DMA before releasing rings the firmware did not free
      bnxt_en: refuse to open a device with stopped DMA

Johannes Berg (2):
      Merge tag 'nxpwifi-fixes-2026-11-19' of https://github.com/nxp-upstream/nxpwifi-next
      Merge tag 'nxpwifi-fixes-2026-12-02' of https://github.com/nxp-upstream/nxpwifi-next

Juan Agustin Niccolini (3):
      seg6: check segments_left in the pulled SRH to fix an out-of-bounds read
      tun: clear the socket file pointer on release to fix a struct file UAF
      tap: clear the socket file pointer on release to fix a struct file UAF

Junyoung Jang (1):
      netfilter: nfnetlink_queue: drain cleanup work on netns exit

Keisuke Tsukuda (1):
      net: fec: fix TSO DMA mapping failure handling

Kory Maincent (AddSecure) (1):
      net: pse-pd: tps23881: Fix FOLDBACK register access width

Kuniyuki Iwashima (10):
      tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().
      tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().
      tcp: Fix reqsk abort condition on ICMP errors.
      tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
      tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
      tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
      tcp: Skip active TFO blackhole detection for passive sockets.
      tcp: Correct wscale mismatch in tcp_acceptable_seq().
      tcp: Don't queue skb to listener's backlog.

Kyuwon Cho (8):
      wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
      wifi: mac80211: clear the MBSSID options when starting an AP fails
      ip_gre: clear the optional GRE fields in ipgre_header()
      ip6_gre: clear the optional GRE fields in ip6gre_header()
      ip6_gre: return the full header length from ip6gre_header()
      gtp: don't account echo responses to the ingress device
      tipc: check the monitor record length before reading it
      sctp: use GFP_ATOMIC for ASCONF primitives

Li RongQing (1):
      ice: Fix uninitialized ndlist in ice_lag_rebuild()

Luo Yifan (1):
      wifi: nxpwifi: validate TID in ADDBA and DELBA command responses

Maciek Machnikowski (1):
      ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Mahdi Yari (1):
      usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Matthieu Baerts (NGI0) (6):
      mptcp: pm: kernel: c-flag: keep local_addr_used in sync
      mptcp: keep an orphan while it can send its data
      mptcp: limit an orphan probing a zero window
      mptcp: count orphans as TCP does
      mptcp: return EOF after a DATA_FIN, as TCP does
      mptcp: wake up blocked senders when no sf left

Mohammad Shahid (1):
      tcp: fix division by zero in tcp_cong_avoid_ai()

Nguyen Ngoc Thang (1):
      rds: free zerocopy cookies when the socket is destroyed

Pablo Neira Ayuso (2):
      netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
      netfilter: nf_conntrack_reasm: do not set transport header to fragment header

Paolo Abeni (11):
      Merge branch 'net-mlx5e-fix-ipsec-sa-races-and-neighbour-handling'
      Merge branch 'net-phy-broadcom-fix-p2p-timestamping'
      Merge branch '100GbE' of git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue
      Merge branch 'tun-tap-fix-use-after-free-of-the-socket-s-file'
      Merge branch 'xsk-handle-two-header-issues'
      Merge branch 'mptcp-misc-fixes-for-v7-4-rc7'
      Merge branch 'bnxt_en-make-ring-free-more-robust'
      Merge tag 'nf-26-12-08' of git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf
      Merge branch 'rtnetlink-build-full-rtnl_getlink-replies-in-one-rtnl-section-again'
      Merge tag 'batadv-net-pullrequest-20261208' of https://git.open-mesh.org/batadv
      Merge tag 'wireless-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless

Paul Moses (1):
      tcp: Skip congestion control updates for the same instance

Paulneja (1):
      wifi: nxpwifi: bound the pairwise-cipher OUI walk to the IE length

Petr Oros (2):
      ice: fix DPLL registration on boards without the SMA clock mux
      ice: skip the SW pin description on boards with generic DPLL pins

Pierpaolo Iannelli (1):
      net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Przemek Kitszel (1):
      ice: lock VF config while changing its MSI-X vector count

Rongguang Wei (2):
      tun: keep the socket filter on the device
      selftests: net: add TAP socket filter attach tests

Ruide Cao (3):
      l2tp: revalidate IPv6 flowlabel after ancillary data
      ipv6: udp: revalidate flowlabel after ancillary data
      ipv6: raw: revalidate flowlabel after ancillary data

Sandeep Haemoon (1):
      net: ethernet: mtk_eth_soc: reset dma_addr for every RX

Shirong Zhao (1):
      wifi: brcmfmac: drop glom superframe on header parse failure

Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

Tariq Toukan (2):
      net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
      net/mlx5e: Fix channel stall after NAPI moves to another CPU

Todd Freed (9):
      net/mlx5e: ring the tx doorbell when an accel offload drops a packet
      psp: don't encapsulate ipv6 packets with extension headers
      net: don't fragment decrypted skbs
      ipv4: icmp: don't quote decrypted payload in icmp errors
      ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors
      ipv6: don't send redirects for decrypted skbs
      selftests: drv-net: psp: test ipv6 tcp socket with extension headers
      selftests: drv-net: psp: test that ipv4 psp packets aren't fragmented
      net/mlx5e: psp: tso: replace only the length in checksum seed

Tristan Madani (3):
      wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
      wifi: nxpwifi: validate ext_scan buf_size against event buffer length
      wifi: nxpwifi: validate command response size against buffer length

Tung Nguyen (3):
      tipc: fix memory leak on error path in tipc_mcast_xmit()
      tipc: reject implicit connection using service-range sent from connection-oriented socket
      tipc: reject SYN sent from a connection-oriented socket to a datagram server

Uri Dar (1):
      net/mlx5: Enter error state on surprise removal

Viktor Korsnes (2):
      wifi: nxpwifi: fix hex parsing in nxpwifi_parse_cal_cfg()
      wifi: nxpwifi: add missing header to HOST_CMD_CFG_DATA

Vishal Gupta (1):
      wifi: nxpwifi: fix race on scan_processing in nxpwifi_scan_networks()

Vitor Soares (1):
      wifi: brcmfmac: skip bus_reset cancel when the work was never initialized

Weidong Wang (1):
      net/rds: tcp: bound the memory held for an incoming message

Wentao Liang (1):
      net/x25: release the route on a nonblocking connect

Willem de Bruijn (10):
      Merge branch 'tcp: Misc fixes for tcp_v[46]_err() and tcp_v[46]_rcv().'
      Merge branch 'ipv6-validate-flowlabel-ownership-after-cmsg-override'
      Merge branch 'gre-fix-the-headers-that-ipgre_header-and-ip6gre_header-build'
      Merge branch 'psp-tls-don-t-send-offloaded-contents-in-cleartext'
      Merge branch 'net-mlx5e-fix-channel-stall-on-affinity-change'
      Merge branch 'tun-fix-re-attaching-the-socket-filter'
      Merge branch 'ipv6-rpl-fix-skb-csum-and-unclone-the-skb'
      Merge branch 'tipc-reject-invalid-use-cases-in-connection-oriented-client-server-communication'
      Merge branch 'ice-dpll-init-fixes-for-e810-timing-boards'
      Merge branch 'gve-xsk-fix-xdp-removal-after-a-config-change-and-an-uninitialized-extack'

Xiang Mei (3):
      wifi: nl80211: reject ADD_LINK for an already valid link ID
      wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU subframe
      udp: unlink GSO segments before per-segment receive

Yifei Sun (1):
      ipv4: keep scanning the leaf when a nexthop object is unusable

YuanZhe Liu (1):
      wifi: mac80211: handle failure to re-add interface on address change

Zhao Li (5):
      wifi: nxpwifi: cancel channel switch work on teardown
      wifi: nxpwifi: stop AP TX after preparing channel switch
      wifi: nxpwifi: own beacon data used by channel switch work
      wifi: nxpwifi: stop AP when delayed channel switch fails
      wifi: mac80211: parse wrapper TPE elements without an extension offset

Zxyan Zhu (1):
      net: stmmac: remove STMMAC_DOWN

guohongyu (1):
      wifi: nxpwifi: validate tid in the RX reorder-table lookup

 .mailmap                                           |   2 +
 .../ethernet/mellanox/mlx5/counters.rst            |   7 +-
 MAINTAINERS                                        |   9 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          | 146 ++++++---
 drivers/net/ethernet/broadcom/bnxt/bnxt.h          |   2 +
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c     |  47 ++-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c   |   3 +
 drivers/net/ethernet/freescale/fec_main.c          |  21 +-
 drivers/net/ethernet/google/gve/gve_main.c         |  22 +-
 drivers/net/ethernet/intel/ice/ice_dpll.c          |  37 ++-
 drivers/net/ethernet/intel/ice/ice_lag.c           |   5 +-
 drivers/net/ethernet/intel/ice/ice_ptp.c           |   6 -
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c        |  42 +--
 drivers/net/ethernet/intel/ice/ice_sriov.c         |   7 +
 drivers/net/ethernet/intel/ice/ice_txrx.c          |  12 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |   8 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   | 130 ++++++--
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.h   |  29 +-
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         | 171 +++++-----
 .../mellanox/mlx5/core/en_accel/ipsec_offload.c    |  27 +-
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c         |  21 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |   7 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c  |  39 ++-
 .../net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/health.c   |  12 +
 drivers/net/ethernet/mellanox/mlx5/core/main.c     |   1 +
 .../net/ethernet/mellanox/mlx5/core/mlx5_core.h    |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c     |   3 +
 .../ethernet/microchip/sparx5/sparx5_mactable.c    |   6 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   1 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  32 +-
 drivers/net/gtp.c                                  |   2 +
 drivers/net/phy/bcm-phy-ptp.c                      |  19 +-
 drivers/net/pse-pd/tps23881.c                      |   4 +-
 drivers/net/tap.c                                  |   2 +
 drivers/net/tun.c                                  |  94 +++---
 drivers/net/usb/usbnet.c                           |   8 +-
 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c  |   3 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |   2 +-
 .../wireless/broadcom/brcm80211/brcmfmac/sdio.c    |  11 +
 drivers/net/wireless/nxp/nxpwifi/11h.c             |  23 +-
 drivers/net/wireless/nxp/nxpwifi/11n.c             |  16 +
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c   |  11 +
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c        |  72 +++-
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c          |  14 +
 drivers/net/wireless/nxp/nxpwifi/fw.h              |  10 +
 drivers/net/wireless/nxp/nxpwifi/main.h            |   2 +-
 drivers/net/wireless/nxp/nxpwifi/scan.c            |  44 ++-
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c         |  37 ++-
 drivers/net/wireless/nxp/nxpwifi/uap_txrx.c        |  13 +-
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c        |   2 -
 include/linux/netdevice.h                          |  14 +
 include/net/ip.h                                   |  12 +-
 net/batman-adv/send.c                              |   1 +
 net/core/dev.c                                     |   5 +-
 net/core/net-sysfs.c                               |   8 +
 net/core/rtnetlink.c                               |  73 +++--
 net/devlink/netlink.c                              |   5 +-
 net/ipv4/fib_trie.c                                |   3 +-
 net/ipv4/fou_core.c                                |   9 +
 net/ipv4/icmp.c                                    |  12 +
 net/ipv4/inet_hashtables.c                         |  10 +-
 net/ipv4/ip_gre.c                                  |   1 +
 net/ipv4/ip_output.c                               |   8 +
 net/ipv4/tcp_cong.c                                |   6 +
 net/ipv4/tcp_fastopen.c                            |   2 +-
 net/ipv4/tcp_ipv4.c                                |  44 ++-
 net/ipv4/tcp_output.c                              |   2 +-
 net/ipv4/udp.c                                     |   1 +
 net/ipv6/exthdrs.c                                 |  47 +--
 net/ipv6/icmp.c                                    |  23 ++
 net/ipv6/ip6_fib.c                                 |   7 +
 net/ipv6/ip6_gre.c                                 |   6 +-
 net/ipv6/ip6_output.c                              |  14 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c            |  28 +-
 net/ipv6/raw.c                                     |   5 +
 net/ipv6/seg6_local.c                              |   7 +
 net/ipv6/tcp_ipv6.c                                |  37 ++-
 net/ipv6/udp.c                                     |   6 +
 net/l2tp/l2tp_ip6.c                                |   5 +
 net/mac80211/cfg.c                                 |  29 +-
 net/mac80211/driver-ops.c                          |   1 +
 net/mac80211/driver-ops.h                          |   2 +-
 net/mac80211/iface.c                               |  42 ++-
 net/mac80211/mesh_hwmp.c                           |   3 +-
 net/mac80211/parse.c                               |   4 +-
 net/mac80211/pm.c                                  |   6 +-
 net/mac80211/sta_info.c                            |  10 +-
 net/mac80211/sta_info.h                            |   6 +-
 net/mac80211/tx.c                                  |   7 +
 net/mac80211/util.c                                |  28 +-
 net/mptcp/pm_kernel.c                              |   8 +-
 net/mptcp/protocol.c                               | 176 +++++++---
 net/mptcp/protocol.h                               |   2 +-
 net/mptcp/subflow.c                                |   7 +-
 net/netfilter/nfnetlink_queue.c                    |   8 +
 net/packet/af_packet.c                             |  19 +-
 net/psp/psp_main.c                                 |  21 +-
 net/rds/af_rds.c                                   |   4 +-
 net/rds/tcp.h                                      |   1 +
 net/rds/tcp_recv.c                                 |  66 +++-
 net/sched/act_gate.c                               |  34 +-
 net/sctp/primitive.c                               |   3 +-
 net/tipc/bcast.c                                   |   3 +-
 net/tipc/monitor.c                                 |  19 +-
 net/tipc/socket.c                                  |   5 +
 net/tls/tls_sw.c                                   |  13 +-
 net/vmw_vsock/af_vsock.c                           |  24 +-
 net/vmw_vsock/vsock_bpf.c                          |   1 -
 net/wireless/nl80211.c                             |   3 +
 net/wireless/scan.c                                |  14 +-
 net/wireless/util.c                                |   4 +-
 net/x25/af_x25.c                                   |   2 +-
 net/xdp/xsk.c                                      |  79 ++++-
 net/xdp/xsk_buff_pool.c                            |   4 +-
 tools/testing/selftests/drivers/net/config         |   1 +
 tools/testing/selftests/drivers/net/psp.py         | 245 +++++++++++++-
 tools/testing/selftests/net/tun.c                  | 362 +++++++++++++++++++++
 120 files changed, 2276 insertions(+), 653 deletions(-)

