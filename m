Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805390;
	b=csoQ9dGfoD/gN73WRGG4yyHR8r5K4O/d5N0ogLX7ceyVicgRcHelmVn6C/HA1wJliobg
	 tzc0M2HkiMtGHqvRwc0w4tnRHX2RE3amMRjQw4g1O4lJc1/jkT7EtjIDwcGkvL9SBHQ6L
	 Mmi542cfs2uCQlOB4zKC2CIf/xWbBs7Hwc+7+uQcBTrsEaxSVatqpaAkqYVut2NvNMcaN
	 zAg8Itls8ic/u0/wvF7NU7jezpoD41VxsyjkVMrYR3suIjuqxhZwHP/cHfz1MEpye0tNP
	 OWY9C8iL2OzCF0lUZq6Gae75bSNO0dQnpDCuIWhk7UvmRuY45KVxJyQJObQqGJPk4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wOblNhSsHYrk3f+X85BGHYzPMwiY4XGf8szEvNKnGJk=;
	b=CYC4X/5DunshgSmqtzshoaiY49qi8+fR+tJevJosL3wevX+dkBk7UN19ohLASdmULfb7
	 T0xm2alFw9pqBPoujcbSs3ctUbJIVJDzk9EpUs5uS1odpfnNcdQWOejSErB6fKRCF0vnN
	 n6hHHgMytwB8f/I4PE3ocRiUiwhVtFBX8lHaQeDJYjTiYEebb/OgxPyQkLRDLA5wEnlOa
	 KP4uHqWoc+lboak3tXkMDlMz9M48dhzii2/3o8QimUx84yPbqhUhSKr/p/gKheFshZtGx
	 A9R4A3QCUehXW9Crt5fU2fcHyd2Oi3IRahe4fihEaesiWc55fAY34jdL8KWLLz9BeEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBKL2kYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2242A606A31A;
	Sun, 20 Dec 2026 22:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBKL2kYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C441F000D9;
	Sun, 20 Dec 2026 22:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797805389;
	bh=wOblNhSsHYrk3f+X85BGHYzPMwiY4XGf8szEvNKnGJk=;
	h=From:To:Cc:Subject:Date;
	b=eBKL2kYaA7SlNioVReHmPRvan1hdLndpTu8xcKb90pet5XXGyIF82wzTrcnh0+aRs
	 iRB9oPwyCHhyQ3RIRBPBpbm3vV8wbFw8/JlldKiPrWSJFZmBWwsvwe2898YSnKnSGw
	 MLiv3MhI7R259+rGz2HNGDrbX34JYhw3iWLKhCau5dRKmKQlVjH4Rb16Di34DaUWTa
	 hHnZJTNqXOFZWyYF4DIvl+/V2yoOQ54pQlU+KbDFBvQuPrMO4r8EKzOLCGYEl+ktTJ
	 f0+kxOpmzewiYyGfN/EfwuHDcGaXgZLh47/E1YKiAeA6wljJubXQMnkOE5Pz7oYQrM
	 Vy3lk38CFDkMQ==
From: Jakub Kicinski <kuba@kernel.org>
To: torvalds@linux-foundation.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Networking for v7.5
Date: Sun, 20 Dec 2026 14:23:08 -0800
Message-ID: <20261220222308.3384451-1-kuba@kernel.org>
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

The following changes since commit f6d1bb828be5f391126146200bc99f4b4ad0fee3:

  Merge tag 'net-7.4-rc8' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-12-17 13:22:09 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git tags/net-next-7.5

for you to fetch changes up to 73726e7bf8e67ff0c71e4034a23d16afb6412304:

  Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-12-20 09:34:35 -0800)

----------------------------------------------------------------
Networking low priority fixes and features for Linux v7.5.

Core & protocols
----------------

 - Ongoing rtnl_lock narrowing:
   - tap: do not hold RTNL in open(), release() and queue ioctls

 - Add the first part of the QUIC protocol implementation, primarily for
   in-kernel network storage and filesystems. Only infrastructure and core
   components for now, the sockets are not functional yet.

 - Support BIG TCP (> 64kB skbs) in IP tunnels.

 - Add a SO_PASSCRED_THREAD socket option for AF_UNIX that delivers
   the sending thread's TID instead of the thread-group leader's PID.

 - Improve error handling of skbs with unexpected geometry in core
   skb helpers.

 - Avoid false sharing in HW timestamp handling in TCP, for a 3%
   performance gain with small messages.

 - Rework the TCP Rx queue defrag to avoid wasting time or making
   things worse on sockets with already well-packed Rx queue.

 - Add an accelerated flow steering mode which does not update
   the mapping when application moves within a single LLC domain.

 - Size TCP devmem Tx buffers based on the dmabuf layout (up to 2MB),
   don't force fragmentation to PAGE_SIZE. For 2MB segments this halves
   the sendmsg() CPU use on the sender.

 - Avoid false sharing on the dst refcount with CONFIG_IP_ROUTE_CLASSID,
   for a 30-45% gain in memcached over loopback.

 - Support re-keying of PSP-protected sockets.

 - Add End.X Penultimate Segment Pop handling in IPv6 segment routing,
   skip route refcounting in seg6local lookups (up to 3x faster
   forwarding on multi-socket hosts).

 - Don't let sockets bound to an interface bypass IPv4 unreachable,
   blackhole and prohibit routes (used to escape Android's VPN kill switch).

 - Add separate packet drop reasons for drops due to memory limits
   (socket rcvbuf, memcg, IP reassembly) and a counter for skipped
   TCP Rx queue collapses.

 - Optimize bridge VLAN multicast forwarding (10-37% more pps), make adding
   VLAN ranges 67-80% faster.

 - Populate nlmsg_pid in FDB notifications to let applications tell their
   own FDB changes apart, as they already can for IP neighbours and routes.

 - A number of changes to account more memory under memcg.

 - Continue converting getsockopt callbacks in a number of protocols
   to iov_iter.

 - Remove AF_UNIX MSG_OOB support which was a major CVE magnet.

 - Remove TC's iptables integration (em_ipt), the CLI side did not work
   for 2 years and nobody noticed.

Netfilter
---------

 - Rework ipset hash types to use rhashtable, hopefully squashing
   a myriad of (LLM found) bugs the old implementation had.

 - Make SCTP port matching work in ctnetlink dump and delete filtering.

Drivers
-------

 - virtio/vsock: amortize socket lookup and locking across Rx packets,
   resulting in a >100% perf gain for small and a 40% gain for large
   messages

 - PTP:
   - ocp: add support for the ADVA TimeCard X2
   - add a driver for the system-wide R-Car Gen4 gPTP timer

 - netconsole:
   - register a separate console for each target (netcons_N, instead of
     netcon / netcon_ext) to lay the groundwork for per-target message
     replay
   - support setting message rate limit

Ethernet
--------

 - New drivers:
   - Microchip LAN9645x DSA switch driver

 - Removed drivers:
   - HiSilicon femac driver, no upstream SoC uses it
   - Solarflare sfc/falcon (sfc/siena is now orphaned)

 - High-speed NICs:
   - AMD/Pensando:
     - support hwmon / sensors
     - make command timeout configurable
     - report FEC histogram stats
   - AMD/Solarflare:
     - run all the packets through GRO
   - Broadcom:
     - bnxt: report Tx HW GSO queue stats
     - bnge:
       - support n-tuple filters and aRFS
       - support RSS contexts
       - support register dumps
   - nVidia/Mellanox:
     - support link aggregation of VFs and SFs
     - speed up interface reconfiguration
     - allow police as the last action of a TC rule
     - prefetch Rx packets ahead, +36% UDP pps on CPUs without DDIO
     - skip multi-packet WQEs for unbatched Tx, +15% pps
   - Meta:
     - fbnic: support XDP redirect
     - mpnic:
       - checksum and segmentation offload
       - RSS configuration support

 - Virtual NICs:
   - IBM (ibmveth):
     - add multi-queue Rx

 - Low speed / embedded NICs:
   - Synopsys IP (stmmac):
     - rework Rx in preparation for multi-buffer XDP
     - support for MediaTek MT8189 SoC
     - support for Amlogic T7 SoC
     - support for Rockchip RK3572 SoC
     - support for Synaptics SL2610 SoC
     - dwmac-sun8i: enable flow control
     - xgmac: deliver external timestamp events
   - TI:
     - am65-cpsw: add 10Gbps support (10GBASE-R mode) for J784S4
   - NXP (enetc):
     - support i.MX952 (NETC v4.6)
     - support S32N79 pseudo-MAC ports
   - Mucse (rnpgbe):
     - add basic link info and configuration
     - add interface, link and queue stats
   - ASIX (ax88179, formerly ax88179_178a):
     - support AX88179A-based chips
   - Broadcom:
     - sb1250-mac:
       - link settings support
       - fix rx checksum offload
     - bcmgenet:
       - support larger MTUs
       - support NETIF_F_RXFCS

 - Switches:
   - Microchip:
     - ksz9477/lan937x: let bridge handle link local frames
     - lan9645x:
       - add VLAN and bridge offload
       - add port statistics
     - sparx5/lan969x:
       - add port policer offload
       - support changing the MTU
       - preparation for routing offload
   - NXP (netc):
     - support PTP / packet timestamping
   - Renesas:
     - support the RZ/T2H and RZ/N2H Ethernet switch
   - Realtek:
     - rtl8365mb: add DCB ingress QoS offload

 - PHYs:
   - Aquantia:
     - support 5GBASE-R host interface, fix 2.5G/5G/10G modes of AQR113C
   - DAPU Telecom:
     - LED control for DAP8211R
   - Realtek:
     - support RTL8251B 5Gbps PHY
   - Motorcomm:
     - support YT8831 2.5G PHY
     - more LED config options for YT8521

 - Testing:
   - initial set of performance tests
   - simulated DPLL driver (dpllsim), kTLS offload emulation in netdevsim

Wireless
--------

 - Further UHR/11bn/WiFi8 work, e.g. initial work towards SMD transition
   (seamless roaming).

 - Improve GTK handling.

 - Enable clang context analysis for cfg80211, mac80211, hwsim, virt_wifi
   and iwlwifi.

 - Remove the Quantenna qtnfmac driver.

 - Driver changes:
   - Broadcom (brcmfmac):
     - BCM4388 (Apple Silicon) support
   - NXP (nxpwifi):
     - P2P support
   - MediaTek (mt76):
     - multi-link (MLD) fixes for mt7996 + mt7925
     - mt7996 puncturing support
   - Qualcomm:
     - ath9k:
       - USB improvements
     - ath10k:
       - experimental support for USB QCA9377-7
     - ath12k:
       - support for QCN6432
       - initial work on QCN9575 (Wi-Fi 8) support
   - Realtek:
     - rtw89:
       - dynamic TX power for RTL8922D
       - regulatory improvements
       - injection improvements
       - allow AP mode on 6 GHz
     - rtw88:
       - channel switch in AP mode
     - rtl8xxxu:
       - injection improvements
   - Morse Micro (mm81x):
     - rate selection improvements
     - new FW support
   - Intel (iwlwifi):
     - UHR work

Bluetooth
---------

 - Add initial support for HDT PHY.

 - Add HCI_OP_LE_SET_HDT_DEFAULT_PARAMS support.

 - ISO: add extended QoS with the HDT rates.

 - L2CAP: Add MIC length validation for HDT PHY.

 - Add initial support for EKS and EKS Opportunistic Encryption.

 - Add HCI interface for HW rfkill events.

 - MGMT: Send the Connection Subrate event also on LE connection setup
   and connection updates.

 - Driver changes:
   - Broadcom:
     - add entries for BCM4364B3 UART Bluetooth
     - add default address for BCM4345C0
   - Intel:
     - add YoYo debug support
     - add HW rfkill interrupt/doorbell flow
     - add support for paging over DRAM
     - add UEFI standalone static SAR support
     - add UEFI BPMO support for PeP
     - check FIPS status before firmware download
     - add TOP silent reset support
   - MediaTek:
     - request LE data length for MT7922
   - Qualcomm:
     - add M.2 Bluetooth device support using pwrseq
     - support QCA2066 on M.2 connector via pwrseq

CAN
---

 - A handful of DT schema conversions.

 - Remove obsolete PCMCIA Softing CANcard and EMS CPC-CARD drivers.

 - Driver changes:
   - Add support for Renesas RZ/G3S and RZ/G3L CANFD.
   - Add support for SpacemiT K1 CAN0.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>

----------------------------------------------------------------
Aamir Ahmed (2):
      wifi: mm81x: validate packet length in mm81x_yaps_read_pkt()
      wifi: mm81x: validate response length in mm81x_cmd_resp_process()

Aaradhana Sahu (10):
      dt-bindings: net: wireless: Add QCN6432
      wifi: ath12k: Refactor PCI operations and MSI config structure
      wifi: ath12k: move multi MSI vector flag to ath12k_dev_flags
      wifi: ath12k: Add hybrid_bus_type in ath12k_hw_params
      wifi: ath12k: add support for unified data-region memory allocation
      wifi: ath12k: move MSI config to pci.c
      wifi: ath12k: Add platform MSI support for CE
      wifi: ath12k: use CMEM write for PPT on hybrid bus devices
      wifi: ath12k: Resolve userPD ID per device
      wifi: ath12k: Add QCN6432 AHB support

Abdurrahman Karadag (1):
      wifi: rtw88: pci: wake the TX queues after restart_hw and interface up

Abhishek Tamboli (1):
      wifi: rtw89: 8852au: Add support for Mercusys MA72XH

Aditya Garg (1):
      wifi: brcmfmac: pcie: Make antenna SKU check optional for Apple boards with BCM4364/3

Ahmad AG (1):
      net/packet: account user-triggered allocations to memcg

Ahmad Byagowi (2):
      net: dsa: sja1105: keep pin function on EXTTS disable
      net: dsa: sja1105: keep pin function on PEROUT disable

Ahmet Zeren (7):
      wifi: rtl8xxxu: honour the rate of injected frames on gen1 chips
      wifi: rtl8xxxu: honour the retry count of injected frames on gen1 chips
      wifi: rtl8xxxu: honour the bandwidth of injected frames on gen1 chips
      wifi: rtl8xxxu: don't report frames sent without ACK as acked
      wifi: rtl8xxxu: report real TX status on RTL8188CU/RTL8192CU
      wifi: rtl8xxxu: limit max_rate_tries to what mac80211 can pass
      wifi: rtl8xxxu: limit the retry count in the TX report

Aibing Chen (4):
      net/mlx5: fix a stack over-read in the QP debugfs
      xen-netback: size the queue name for multi-digit ids
      net: prestera: size the firmware version buffer
      net: hso: cap the MTU and drop oversized frames

Aishwarya R (4):
      wifi: ath12k: store station pointer only in dp_peer
      wifi: ath12k: move is_authorized flag to ath12k_sta
      wifi: ath12k: remove duplicate ucast_ra_only assignment in dp_peer_create
      wifi: ath12k: add hash table for peer lookup in struct ath12k_dp_hw

Ajay KV (5):
      Bluetooth: btintel_pcie: Add yoyo configuration for trigger tlv
      Bluetooth: btintel_pcie: Collect dump regions from yoyo region TLVs
      Bluetooth: btintel_pcie: Dispatch yoyo triggers at timepoints
      Bluetooth: btintel_pcie: Rename yoyo enable flag to ENABLE_YOYO
      Bluetooth: btintel_pcie: Retry dbgc buffer allocation at minimum size

Ajaykv (6):
      Bluetooth: btintel_pcie: Add initial YoYo debug support
      Bluetooth: btintel_pcie: Validate the YoYo DEBUG_INFO TLV
      Bluetooth: btintel_pcie: Configure YoYo DBGC buffer allocations
      Bluetooth: btintel_pcie: Add yoyo support for config set TLV
      Bluetooth: btintel_pcie: Add yoyo configuration for debug region
      Bluetooth: btintel_pcie: Add yoyo configuration for Hci cmd Tlvs

Akiva Goldberger (4):
      net/mlx5: Add sd_rdma_qpn_split cap bit
      net/mlx5: Allow other vHCA access with the uid of the object
      net/mlx5: Export mlx5_fc_local_get()
      net/mlx5: SD, allow cross-PF flow table aliases for RX

Alastair D'Silva (4):
      wifi: rtw88: sdio: Handle allocation and read errors in rtw_sdio_rxfifo_recv
      wifi: rtw88: sdio: Track running state and cancel TX worker on stop
      wifi: rtw88: sdio: Fix unhandled RX request interrupt storm
      wifi: rtw88: sdio: Split rtw_sdio_rx_isr into 8051 and 3081 variants

Aleksander Jan Bajkowski (1):
      net: phy: marvell: add support for PHY LEDs polarity modes

Aleksei Sviridkin (1):
      net: phy: air_en8811h: use firmware loaded by the bootloader

Alex Austin (1):
      sfc: create PPS workqueue before registering phc

Alex Guo (6):
      net: dsa: mt7530: skip multicast entries in mt7530_port_fdb_dump()
      net: ethernet: mtk_eth_soc: Free netdevs when mtk_add_mac() fails
      net: dsa: netc: Hide multicast entries from FDB dump
      net: dsa: qca8k: hide multicast addresses from "bridge fdb show"
      net: mscc: ocelot: hide IP multicast entries from FDB dump
      net: dsa: lan9303: do not dump multicast ALR entries as FDB entries

Alexander Duyck (11):
      fbnic: Do not accumulate HW stats from failed register reads
      fbnic: Stamp heartbeat and ownership requests after allocating them
      fbnic: Allocate FW completions with kvzalloc
      fbnic: Limit TLV_MAX_DATA to the firmware's 4K page
      fbnic: Do not report a FW coredump info error as a parse failure
      fbnic: Only create a FW coredump when the user asks for one
      fbnic: Do not accumulate PCS and RS-FEC stats from failed register reads
      fbnic: Do not report FW read errors as parse failures
      fbnic: Report the FW error for a failed coredump chunk read
      fbnic: Reject a short MAC address attribute from firmware
      fbnic: Check the QSFP read data attribute against the requested length

Alexandre Cassen (9):
      net/sched: honor TCA_ACT_FLAGS_NO_PERCPU_STATS in more actions
      net/sched: honor TCA_ACT_FLAGS_NO_PERCPU_STATS in bpf, ife and skbmod
      net/sched: act_api: pass the filter offload flags to action init
      net/sched: act_tunnel_key: skip dst cache for skip_sw actions
      net/sched: act_api: fold tcf_idr_create_from_flags() into tcf_idr_create()
      net/mlx5e: TC, reject tunnel keys without a tunnel device
      cxgb4: flower: refuse a tunnel key wider than the VNI
      nfp: flower: refuse a tunnel key wider than the VNI
      net/mlx5e: TC, refuse a tunnel key wider than the VNI

Alexey Charkov (2):
      wifi: mt76: mt7921u: Don't reset the USB device on probe
      net: stmmac: dwmac-rk: Stop the DMA on shutdown

Alexey Skidanov (1):
      selftests: drv-net: psp: skip unsupported versions in netkit data test

Ali Firas (3):
      vxlan: vnifilter: reject VNIs outside the 24-bit space
      vxlan: vnifilter: account per-VNI memory to memcg
      Bluetooth: SCO: avoid deadlock in sco_conn_free()

Allison Henderson (9):
      net/rds: undo conn_alloc() the same way on every __rds_conn_create() exit
      net/rds: ib: refuse to attach a connection to a device being removed
      net/rds: guard every work-requeueing site with rds_destroy_pending()
      net/rds: make rds_destroy_pending() report a connection's own destroy
      net/rds: unlink transport nodes before a possibly deferred connection free
      net/rds: hold a connection reference from struct rds_incoming
      net/rds: take cp_lock to purge cp_send_queue in the quiesce
      net/rds: give cm_id->context a reference on its connection
      net/rds: drop rds_conn_count in favor of t_conn_count

Aloka Dixit (1):
      wifi: mac80211: allow EMA beacon retrieval without MBSSID elements

Anant Garg (3):
      net/tls: update the TX fallback under tls_device_lock
      net/tls: publish offload state inside device_offload_lock
      net/tls: don't use the TX software fallback for RX-only sockets

Andre Eikmeyer (4):
      wifi: brcmfmac: use a 200 ms power save timeout by default
      wifi: brcmfmac: turn off TX beamforming on Apple BCM4364
      wifi: brcmfmac: leave the AP 4-way handshake to the host on Apple chips
      wifi: brcmfmac: keep ARP and ND offload off on Apple BCM4355 and BCM4364

Andrea Mastellone (1):
      Bluetooth: L2CAP: Accept LE Flow Control Credit with identifier 0

Andrea Mayer (11):
      seg6: handle a Fragment or AH header before the SRH consistently in PSP
      seg6: handle a consumed SRH in SRv6 End with the PSP flavor
      seg6: apply the PSP flavor together with NEXT-C-SID in SRv6 End
      selftests: seg6: add tests for PSP together with NEXT-C-SID
      selftests: seg6: add tests for PSP with a consumed SRH
      seg6: fix skb checksum update helpers
      seg6: update skb checksum when ipv6_srh_rcv() decrements the Hop Limit
      seg6: update skb checksum when SRv6 behaviors advance to the next SID
      seg6: discard CHECKSUM_COMPLETE after the End.BPF program
      seg6: account for the MAC header in skb checksum on L2 encapsulation
      selftests: seg6: add test for skb checksum with CHECKSUM_COMPLETE

Andrew Gaylard (1):
      net: sunplus: also fix the byte order of 1c:50:1e MAC addresses

Andrew Halaney (3):
      selftests/net: pass socket options to the scm_pidfd test flows
      net: add SO_PASSCRED_THREAD to get a thread-specific SCM_CREDENTIALS
      selftests/net: Add tests for SO_PASSCRED_THREAD

Andrew Stellman (5):
      tipc: zero the pad bytes between bundled messages
      sctp: validate the Unrecognized Chunk cause length
      net: mctp: don't hold a zero-refcount socket in mctp_key_alloc()
      net: mctp: test route input with a zero-refcount socket
      net: mctp: Reject duplicate wildcard-peer binds

Andrey Derkach (1):
      net: qrtr: smd: hold packets that arrive before probe has finished

Andrey Misiurov (3):
      wifi: mac80211: reject zero or oversized fq_quantum in aqm debugfs
      phonet: do not autobind a socket to port 0
      ptp: ocp: fix an uninitialized timer in ptp_ocp_detach()

Andy Moreton (2):
      MAINTAINERS: drop support for sfc/falcon and sfc/siena
      sfc: delete sfc/falcon driver

Anggara Putra (1):
      net: tcp: Mark TCP-AO key derivation labels as nonstrings

Anh Nguyen Hoang (1):
      net: pktgen: fix overflow of pps and IMIX bps in show_results()

Anton Danilov (8):
      ip_tunnel: add drop reasons to the generic RX path
      ip6_tunnel: add drop reasons to the receive path
      gre: make gre_parse_header() report a drop reason
      ip_gre: add drop reasons to the RX path
      ip6_gre: add drop reasons to the RX path
      ip_tunnel: make ip_tunnel_encap() return a drop reason
      ip_tunnel: add drop reasons to the transmit path
      ip_gre: add drop reasons to the transmit path

Anton Olsson (2):
      can: kvaser_usb: refactor endpoint lookup
      can: kvaser_usb: fix potential crash in probe

Antonio Martínez Ramírez (1):
      wifi: rtlwifi: rtl8192ce: report no signal for frames without PHY status

Antonio Quartulli (8):
      net: use inet_rcv_saddr_any() in udp_tunnel and ping
      tun: don't disable BHs for the XDP program check of every packet
      tun: read tun->flags once in tun_get_user()
      tun: skip the virtio-net header parsing without IFF_VNET_HDR
      net: qualcomm: rmnet: recheck the aggregate after flushing it
      net: qualcomm: rmnet: always arm the flush timer for a new aggregate
      net: qualcomm: rmnet: fix TX aggregation timeout overflow on 32-bit
      net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path

Arina Kharlamova (6):
      net: cirrus: ep93xx: fix the probe error path
      net: natsemi: xtsonic: fix release of the register memory region
      xirc2ps_cs: free the net device when xirc2ps_config() fails
      net: ftmac100: release the memory region with release_mem_region()
      net: wwan: t7xx: Do not call pcim_enable_device() on every reinit
      net: stmmac: intel: Do not call pcim_enable_device() on resume

Arnaud Bonnet (1):
      Bluetooth: btmtk: remove redundant memory barrier with helper

Arnav Kapoor (1):
      vmxnet3: stop DMA mapping the adapter structure

Arnd Bergmann (3):
      wifi: ath12k: fix QCOM_RPROC_COMMON dependency
      wifi: ath12k: add GENERIC_MSI_IRQ dependency
      wifi: mm81x: stop using linux/gpio.h

Artem Dinaburg (1):
      wifi: rtw89: usb: cancel TX URBs on probe failure

Artem Shimko (3):
      net: phy: dap8211r: fix kernel-doc comments for extended register helpers
      net: phy: dap8211r: add PHY LED control support
      net: phy: convert mdio_bus_phy_pm_ops to DEFINE_SIMPLE_DEV_PM_OPS()

Artemii Mashanov (2):
      wifi: mac80211: initialize result for empty NAN function list
      net: bcmgenet: reject undersized RX classification rule buffers

Arthur Kiyanovski (1):
      MAINTAINERS: Add ENA maintainers mailing list and drop David Arinzon

Arun Iyengar (9):
      net: stmmac: dwmac-rk: only read the delays the MAC applies
      net: stmmac: dwmac-sun8i: Drop received MAC control frames
      net: stmmac: dwmac-sun8i: Put the EPHY clock and reset after the MAC
      net: stmmac: dwmac-sun8i: Get the EPHY clock and reset before the MAC probe
      net: stmmac: Balance runtime PM when the probe fails
      net: stmmac: Assert the resets after unregistering the MDIO bus
      net: stmmac: Add MDIO init and exit platform hooks
      net: stmmac: dwmac-sun8i: Register the MDIO mux in the MDIO setup
      dt-bindings: net: sun8i-emac: Require the mdio-mux node on H3 and V3s

Arun Kumar Prakash (5):
      ionic: add device interface definitions for hardware monitoring
      hwmon: add AMD Pensando ionic sensor driver
      ionic: make the command timeout per device
      RDMA/ionic: Use the ionic command timeout for the admin queue
      ionic: add devlink param for command timeout

Asdlerto Korry (2):
      dt-bindings: net: nfc: samsung,s3fwrn5: Add pvdd-supply
      nfc: s3fwrn5: i2c: Enable the pvdd supply

Augusto Carneiro (1):
      wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx

Avi Weiss (2):
      ptp: Report clock removal to poll waiters
      net: mana: Handle CPU-less NUMA nodes when assigning IRQ affinity

Baiting Jiang (1):
      net_sched: do not defer qdisc_dequeue_drop() when root is not running

Baochen Qiang (11):
      wifi: ath12k: fix potential OOB access due to unverified hardware link id
      wifi: ath12k: skip hw link id match for devices without hw link id support
      wifi: ath12k: rename ath12k_dp_peer::hw_links to link_id_map
      wifi: ath12k: rename ath12k_dp_link_peer::hw_link_id to drv_link_id
      wifi: ath12k: rename ath12k_skb_rxcb::hw_link_id to drv_link_id
      wifi: ath12k: derive device id without drv_link_id for single device group
      wifi: ath12k: add support for HTT_T2H_MSG_TYPE_PEER_EXTENDED event
      wifi: ath12k: allocate logical link id on host when firmware does not report it
      wifi: ath12k: derive REO RX drv_link_id per device via HAL ops
      wifi: ath12k: derive WBM RX drv_link_id per device via HAL ops
      wifi: ath12k: use link_id_map to resolve RX link id for all devices

Benjamin Berg (14):
      wifi: iwlwifi: mld: handle CIP key installation
      wifi: iwlwifi: mld: enable Control Integrity Protocol support
      wifi: iwlwifi: mld: simplify status decoding
      wifi: iwlwifi: mld: remove TSF_OVERLOAD flag usage
      wifi: iwlwifi: pcie: split iwl_pcie_rx_handle_rb
      wifi: iwlwifi: prepare for split RX command buffer handling
      wifi: iwlwifi: pcie: handle split RX buffers
      wifi: iwlwifi: mvm/mld: build fragmented SKBs for split RX packets
      wifi: iwlwifi: tell the firmware to split RX packets across RBs
      wifi: iwlwifi: mvm/mld: use 2K RBs when split RB mode is enabled
      wifi: iwlwifi: mld: keep sniffer configuration over HW restarts
      wifi: iwlwifi: mld: export BSS2 color in usig1 when valid
      wifi: iwlwifi: mld: report UHR user information without data
      wifi: iwlwifi: mld: handle MU-MIMO UHR user info format

Benjamin Herrenschmidt (1):
      wifi: mac80211: keep the SNAP header of AARP and IPX on fast-rx

Bhargava Marreddy (5):
      bnge: factor out per-NQ alloc/free helpers
      bnge: add bnge_err()/bnge_warn()/bnge_dbg() logging helpers
      bnge: add bnge_for_each_open_nq() iterator
      bnge: make irq_tbl layout depend on BNGE_FIRST_OPEN_NQ
      bnge: create NQ0 during probe and keep it active across open/close

Biju Das (4):
      dt-bindings: can: renesas,rcar-canfd: Simplify renesas,no-can-fd description
      can: rcar_canfd: Document that RZ/G3S has no Classical CAN mode
      dt-bindings: can: renesas,rcar-canfd: Document RZ/G3L SoC
      can: rcar_canfd: Add support for Renesas RZ/G3L

Bilal Hashim (1):
      net: team: wait for RCU grace period before rehashing tx ports

Bilal Yazıcıoğlu (4):
      Bluetooth: btusb: free skb and setup packet of deferred TX URBs
      Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX URBs
      nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
      nfc: nfcmrvl: drop tx_in_flight when URB submission fails

Bin Luo (3):
      Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()
      l2tp: hold module reference for session and netlink ops
      mac802154: disable beacon and scan work synchronously during teardown

Bin Luo (University of Electronic Science and Technology of China) (1):
      net: pktgen: hold if_lock across pktgen_find_dev() in __pktgen_NN_threads()

Binbin Deng (2):
      net: sched: fully initialize tcf_chain before publishing it with RCU
      igmp: use copy-on-write RCU updates in ip_mc_source()

Birger Koblitz (14):
      phylink: Add phylink_mac_interrupt
      phylib: Add support for PHYs with broken forced mode
      ax88179_178a: Split driver into library and device specific code
      ax88179_178a: Add HW support for AX179A-based chips
      ax88179_178a: Add EEE configuration support for AX88179A MACs
      ax88179_178a: Add EEE configuration support for AX88179A PHYs
      ax88179_178a: Add VLAN offload support for AX88179A
      ax88179_178a: Add AX179A/AX279 multicast configuration
      ax88179_178a: Add Suspend/resume support for AX88179A/772D/279
      ax88179_178a: Add ethtool get_drvinfo
      ax88179_178a: Update driver name and information
      ax88179_178a: Add support for AX88179A/772D/279 EEPROM access
      ax88796b: Add support for AX88772D, AX88179A and AX88279
      net: usb: aqc111: Fix rx/tx_fixup issues

Birk Skyum (2):
      Bluetooth: hci_qca: Reset the in-band sleep state on power off
      wifi: ath12k: don't count a vdev restart as a started vdev

Bitterblue Smith (5):
      wifi: rtw88: Pass the physical map to the read_efuse chip op
      wifi: rtw88: 8723b: Read the package type from efuse
      wifi: rtw88: 8723b: Read the chip variant from efuse
      wifi: rtw88: usb: Avoid crash with dynamically added device ID
      wifi: rtw88: Iterate stas non-atomically in rtw_wow_fw_media_status()

Björn Töpel (5):
      net/mlx5e: Report a down device as -ENETDOWN to queue restarts
      ethtool: Allow the channel count that a memory provider needs
      eth: fbnic: Support XDP redirect
      net/mlx5e: RX, Count frags freed by XDP on every path for striding RQ
      net/mlx5e: RX, Count frags freed by XDP on every path for legacy RQ

Bobby Eshleman (1):
      vsock: only deliver taps to namespaces that can reach the device

Breno Leitao (19):
      ipv6: treat a negative optlen as 4 in do_ipv6_getsockopt()
      net: cap sockopt_expand_out() at MAX_RW_COUNT
      ipv6: mcast: convert ip6_mc_msfget() to sockopt_t
      ipv4: igmp: convert ip_mc_gsfget() to sockopt_t
      ipv4: convert do_ip_getsockopt() to sockopt_t
      ipv6: convert do_ipv6_getsockopt() to sockopt_t
      selftests: net: getsockopt_iter: cover ip and ipv6
      netconsole: send the oops when oops_only is set
      netconsole: add a per-target message rate limit
      netconsole: allow configuring the rate limit interval through configfs
      netconsole: allow configuring the rate limit burst through configfs
      docs: netconsole: document rate limit feature
      selftests: netconsole: enable the targets created by the torture test
      netconsole: register one console per target
      netconsole: harden the enablement through configfs.
      nfc: llcp: widen getsockopt value locals to u32
      nfc: llcp: convert to getsockopt_iter
      can: j1939: convert to getsockopt_iter
      can: isotp: convert to getsockopt_iter

Brian Norris (2):
      r8169: hold runtime PM reference while link is up
      r8169: convert to runtime PM autosuspend and drop runtime_idle

Brien Oberstein (2):
      net: ethernet: mtk_eth_soc: enable the PPE MIB cache
      net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds

Bryam Vargas (3):
      net/smc: set the lkey of every SGE in smcr_tx_rdma_writes()
      net/smc: check every link before skipping the RMB registration
      dibs: loopback: reset the client id when the owner unregisters a DMB

Carlo Szelinsky (15):
      net: pse-pd: size the notification kfifo after defaulting nr_lines
      net: pse-pd: remove dead pi_get_admin_state() checks
      net: pse-pd: fix module refcount leak in pse_control_get_internal()
      net: pse-pd: do not keep a failed IRQ in pcdev->irq
      net: pse-pd: do not reach a freed PHY from the notification worker
      net: pse-pd: check the PI state under the lock when setting a power limit
      net: pse-pd: do not tie a shared power domain to its creator's devres
      net: pse-pd: stop async event sources before freeing PI data in unregister
      net: pse-pd: unregister from the controller list before freeing PI data
      net: pse-pd: keep the PI data until the PI regulators are gone
      net: pse-pd: free the notification kfifo when registration fails
      net: pse-pd: use each PI's own supply handle for the power budget
      net: pse-pd: pd692x0: release the manager power budget through devres
      net: pse-pd: pd692x0: defer probe while a manager supply is unresolved
      net: pse-pd: tps23881: fix the disconnect event decode

Carolina Jubran (4):
      net/mlx5e: Batch NAPI RCU grace periods on channel close
      net/mlx5e: Batch ICOSQ trigger RCU synchronization
      net/mlx5: Avoid RCU synchronization when detaching IRQ notifiers
      net/mlx5: Use a single EQ notifier for core events

Catherine L (1):
      Bluetooth: btintel: Add UEFI BPMO support for PeP

Cen Zhang (2):
      Bluetooth: RFCOMM: Reject listen after socket shutdown
      Bluetooth: RFCOMM: Close DLC on TTY registration failure

Cen Zhang (Microsoft Security FORGE Labs) (1):
      can: kvaser_usb: validate command format before parsing in hydra receive path

Chad Aldreda (1):
      wifi: brcmfmac: fix join parameter length in IBSS join

Chaitanya Tata (1):
      wifi: ath10k: disconnect stations on every firmware restart

Chandrashekar Devegowda (3):
      Bluetooth: btintel_pcie: Add support for paging over DRAM
      Bluetooth: btintel: Add TOP silent reset hooks
      Bluetooth: btintel_pcie: Add TOP silent reset support

Changyul Lee (2):
      net/mlx5e: Skip hairpin entries not ready in debugfs dump
      net/mlx5e: IPsec, Fix RX mapped ID leak when adding a rule fails

Chaosheng Qu (7):
      dt-bindings: net: can: bosch,cc770: Convert to DT schema
      net: can: cc770: update the binding file reference in the driver comment
      can: cc770: don't discard the IRQ lookup error in probe
      can: sun4i_can: don't discard the IRQ lookup error in probe
      can: at91_can: don't discard the IRQ lookup error in probe
      can: janz-ican3: don't discard the IRQ lookup error in probe
      can: ifi_canfd: don't discard the IRQ lookup error in probe

Charlie-cy Wu (1):
      wifi: mt76: mt7921: truncate the MTCL config to u8 explicitly

Chen-Yu Tsai (1):
      net: stmmac: update dev->mtu before reopening interface on MTU change

Cheng Jiang (1):
      Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850

Chengwei Yu (5):
      wifi: mt76: mt7925: add NAN low power event control on suspend/resume
      wifi: mt76: mt7925: implement NAN key management MCU command
      wifi: mt76: mt7925: add per-peer RX IGTK/BIGTK and RX GTK WTBLs
      wifi: mt76: mt7925: implement mt7925_nan_set_key for NAN security
      wifi: mt76: mt7925: install NAN BIP keys standalone in sta_key_tlv

Chengyu Liu (2):
      hdlc_cisco: shut down the keepalive timer on ->detach
      hdlc_fr: shut down the LMI timer in fr_destroy()

Chih-Kang Chang (2):
      wifi: rtw89: support TX of BIP-CMAC-128 management frames
      wifi: rtw89: recover from RFK overflow on RTL8852B/RTL8852BT

Chin-Yen Lee (3):
      wifi: rtw89: enable low-latency power-save optimization for RTL8852B/RTL8852BT
      wifi: rtw89: avoid premature power save entry for buffered traffic
      wifi: rtw89: protect TXQ scheduling with RCU

Ching-Te Ku (1):
      wifi: rtw89: coex: add a notify entry for dynamic MLO RF-path switch

Chris Down (4):
      netconsole: give the console of each target a unique name
      netconsole: show the console of a target in configfs
      docs: netconsole: document console_name
      selftests: netconsole: check that targets get distinct console names

Chris Lu (1):
      Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips

Chris Mason (3):
      tcp: clamp the u64 delta in tcp_rcv_rtt_measure()
      mptcp: force the charge for the first skb of a subflow
      mptcp: continue the last mapping after a fallback

Chris Mi (3):
      net/mlx5: Add MLX5_PCI_PF_TYPE_QUERY_PF to mlx5_ifc
      net/mlx5: SF, Pass pfnum through the SF hardware-table allocation path
      net/mlx5: Add controller number for SF and ECVF phys_port_name

Christian Marangi (6):
      net: phy: use const char * const for phylink_an_mode_str
      net: phy: fix trivial whitespace/format issue
      net: phylink: prevent PCS polling from restarting during stop
      net: phylink: honor the disable state during link replay
      net: phy: as21xxx: handle stale link status during autoneg
      net: phy: as21xxx: handle odd firmware on loading

Christoph Rudorff (1):
      wifi: mac80211: clarify ieee80211_set_antenna() return value

Christopher Griffin (1):
      wifi: ath11k: read a station's TX rate and durations under base_lock

Chuang Wang (1):
      net: reduce ARFS flow updates by checking LLC affinity

Chukun Pan (2):
      net: phy: motorcomm: add led_brightness_set for YT8521
      net: phy: motorcomm: add missing trigger link for YT8521

Chunkai Deng (1):
      mailmap: add entry for Chunkai Deng

Ciprian Marian Costea (1):
      can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value

Clark Wang (7):
      dt-bindings: net: netc-blk-ctrl: add compatible string for i.MX952 platforms
      net: enetc: netc-blk-ctrl: factor out common link MII protocol helpers
      net: enetc: netc-blk-ctrl: share ENETC port MDIO PHY address config
      net: enetc: add i.MX952 NETC blocks control support
      net: enetc: look up VF ptp-timer from its PF device node
      net: enetc: add i.MX952 ENETC support
      ptp: netc: use 133MHz as the default reference clock rate for i.MX952

Claudiu Beznea (7):
      dt-bindings: can: renesas,rcar-canfd: Document RZ/G3S SoC
      can: rcar_canfd: Fix typos in macro names
      can: rcar_canfd: Allow the CAN FD clock to be sourced from fck
      can: rcar_canfd: Do not set registers selecting the CAN mode
      can: rcar_canfd: Add support for Renesas RZ/G3S
      can: rcar_canfd: Check can_clk request for errors
      can: rcar_canfd: Use DT clock names in the probe message

Claudiu Manoil (6):
      net: enetc: Add pseudo-MAC support for ENETCv4 Ports via a fixed-link node
      net: enetc: Allocate int_vector array dynamically
      net: enetc: Enable probing of version 4.4 devices
      arm64: dts: s32n79: add NETC IEP18 ECAM node for ENETC PPM ports
      arm64: dts: s32n79-rdb: enable NETC IEP18
      PCI: Create OF node for NXP ENETC pseudo-MAC functions

Coia Prant (3):
      net: stmmac: dwmac-rk: split gmac_clk_enable into enable/disable
      net: pcs: xpcs: make supported_interfaces authoritative
      net: txgbe: fix stack size for PHY interface mask

Colin Ian King (1):
      wifi: mac80211_hwsim: remove extra trailing semicolon from a statements

Cosmin Ratiu (8):
      net/mlx5: Add PSP header extension length match field
      net/mlx5e: Generalize TC <-> IPsec mutual exclusion
      net/mlx5e: ipsec: Block TC offload when IPsec is enabled
      net/mlx5e: psp: Block TC offload when PSP is enabled
      net/mlx5e: macsec: Block TC offload when MACsec is enabled
      net/mlx5e: psp: Move RX marker from ft_metadata to flow_tag
      net/mlx5e: ipsec: Move RX marker from ft_metadata to flow_tag
      net/mlx5e: macsec: Move RX marker from ft_metadata to flow_tag

Cristian Ciocaltea (6):
      net: phy: as21xxx: Use the correct mask for the speed status
      net: phy: as21xxx: Correct the 10M speed status value
      net: phy: as21xxx: Fix LED hw control set for unsupported rules
      net: phy: as21xxx: Report the twisted-pair port
      net: phy: as21xxx: Add LED patterns not relying on 10M link
      net: phy: as21xxx: Remove unsupported 10/100 link modes

Cristian Papa (3):
      wifi: mt76: mt76x02: keep A-MSDU subframe buffers at even addresses
      wifi: mt76: mt76x02: sync the group key PN before a restart
      wifi: mt76: mt76x02: keep stations registered during watchdog recovery

Cunhao Lu (2):
      dt-bindings: net: rockchip-dwmac: Add RK3572
      net: stmmac: dwmac-rk: Add RK3572 support

Daan Bouwman (1):
      Bluetooth: btusb: Add QCA Rome support for Surface Laptop 3 AMD (0cf3:e303)

Daniel Berlin (1):
      wifi: brcmfmac: Support versioned scan parameter layouts

Daniel Machon (24):
      net: sparx5: Drop redundant POL_ prefix from POL_UPD_INT_CFG
      net: sparx5: Add registers used by the port policer
      net: sparx5: Track shared tc blocks and per-port policer state
      net: sparx5: Add hardware programming for the port policer
      net: sparx5: Offload tc port policers via matchall
      net: lan969x: add the core PLL registers
      net: sparx5/lan969x: enable the switch core after clock setup
      net: lan969x: configure the core PLL
      net: sparx5/lan969x: scale the nominal TOD increment in adjfine
      net: lan966x: free the RX pages when the TX allocation fails
      net: lan966x: extract IFH fields with word loads
      net: sparx5/lan969x: stop the FDMA channels properly
      net: sparx5/lan969x: free the FDMA buffers on init errors and deinit
      net: sparx5/lan969x: add a helper for setting the MAC max frame length
      net: sparx5/lan969x: pass the FDMA rings to the init and alloc functions
      net: sparx5/lan969x: size the FDMA buffers from the port MTUs
      net: sparx5/lan969x: add support for resizing the FDMA buffers
      net: sparx5/lan969x: scale the queue watermarks with the MTU
      net: sparx5/lan969x: scale the TAS guard band with the MTU
      net: sparx5/lan969x: add support for changing the MTU
      net: lan966x: fix disabling timestamping without PTP traps
      net: microchip: vcap: initialize the top address of every VCAP
      net: sparx5/lan969x: ignore attributes of other bridges
      net: sparx5/lan969x: remove MDB entries on last bridge leave

Daniel Pawlik (1):
      net: sfp: probe RollBall bridge with one MDIO read before the PHY probe

Daniel Zahka (17):
      eth: mpnic: Tx checksum offload
      eth: mpnic: Rx checksum offload
      eth: mpnic: TCP segmentation offload
      eth: mpnic: UDP segmentation offload
      eth: mpnic: IPv4 and IPv6 in IPv6 tunnel segmentation
      eth: mpnic: add GSO_PARTIAL for other tunnels
      eth: mpnic: add filters for dev_addr and broadcast address
      eth: mpnic: add promiscuous and all-multicast filters
      eth: mpnic: sync unicast and multicast address lists
      eth: mpnic: support changing the MAC address
      psp: support rx rekey operation
      psp: support tx rekey operation
      psp: document lock ordering with the netdev instance lock
      psp: defer tx key deletions for SADB drivers
      selftests: drv-net: psp: factor out psp connection setup
      selftests: drv-net: psp: add rekey tests
      eth: mpnic: support configuring the RSS key and indirection table

Dario Binacchi (1):
      wifi: brcmfmac: fix use-after-free of the watchdog task_struct

Dave Ertman (1):
      ice: translate FW to SW for max num TCs encoding

Dave Seddon (4):
      net/sched: cls_matchall: return the new filter from mall_change()
      net/sched: cls_cgroup: return the new filter from cls_cgroup_change()
      selftests: tc-testing: check the echoed matchall and cgroup add
      tcp_diag: reuse scratch arrays across hash buckets

David Ahern (1):
      ipv6: keep a superseded pcpu dst working until its holders notice

David Bauer (3):
      wifi: mt76: mt76x02: only read QoS control for QoS data frames
      wifi: mt76: mt7603: track consecutive failed PSE resets
      wifi: mt76: mt7603: avoid deadlock on failed channel config

David Howells (1):
      rxrpc: Fix the comments saying RFC8958 to be RFC8985

David Westen (1):
      net: wwan: iosm: clear the MUX pointer after freeing the MUX

David Yang (16):
      net: dsa: motorcomm: Stop MIB poll on link down
      net: dsa: motorcomm: Free the MIB block on port teardown
      net: dsa: motorcomm: Fix stats64 error counter mapping
      net: dsa: motorcomm: Fix RMON fragments stat
      net: dsa: motorcomm: Use safe 64-bit counter reader
      net: dsa: motorcomm: Resync SMI slave before register access
      net: dsa: motorcomm: Add devlink info and resources
      net: dsa: motorcomm: Unregister the MDIO buses on teardown
      net: hix5hd2_gmac: Use devm_ managed netdev and MDIO bus
      dt-bindings: net: hisilicon,hisi-gmac-v1: Add mdio bus child node
      net: hix5hd2_gmac: Use mdio child node for MDIO bus if it exists
      dt-bindings: net: hisilicon,hisi-gmac-v1: Allow fixed-link
      net: hix5hd2_gmac: Support fixed-link
      net: hix5hd2_gmac: unmap input TX buffers instead of returned ones
      net: hix5hd2_gmac: release TX SG buffers when using SG
      docs: net: fix claim about ndo_features_check

Devin Wittmayer (2):
      wifi: rtw89: debug: return the error when a read handler fails
      wifi: mt76: fix NULL dereference reading napi_threaded in debugfs

Dickson Wu (2):
      Bluetooth: hci_event: Requeue failed name resolutions
      net/sched: htb: keep dequeue start in the active row

Diego Francio (2):
      Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
      Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)

Dimitri Daskalakis (11):
      selftests: drv-net: hds: always restore tcp-data-split to auto
      selftests: drv-net: hds: perturb settings via ioctl in ioctl_enabled_set_xdp
      selftests: drv-net: hds: restore HDS settings in ioctl_set_xdp
      net/mlx5e: advertise tcp-data-split support
      eth: fbnic: restart queues in place when fbnic_queue_stop() fails
      net: add netif_disable_subqueue()
      eth: fbnic: wait for in-flight xmit in fbnic_queue_stop()
      eth: fbnic: wait for both TWQs of a Tx queue to go idle
      eth: mpnic: hash received frames over the Rx queues
      eth: mpnic: report per-skb Rx hashes
      eth: mpnic: support configuring the RSS hash fields

Ding Hui (3):
      net: stmmac: guard against NULL pointers when freeing TX/RX buffers
      net: stmmac: clean up partially allocated DMA rings on error
      net: stmmac: hold RTNL when reading descriptor rings in descriptors_status

Dominik Engelhardt (1):
      wifi: ath9k: let mac80211 handle filtered non-aggregated frames

Dominik Maier (1):
      net: reject datagram connect while corked frames are pending

Dong Yibo (5):
      net: rnpgbe: Add basic ethtool support
      net: rnpgbe: Report link settings through ethtool
      net: rnpgbe: Support copper link configuration
      net: rnpgbe: Allow changing the primary MAC address
      net: rnpgbe: Add hardware and queue statistics

Dragos Tatulea (1):
      net/mlx5: Detach auxiliary devices on attach failure during load

Eason Lai (2):
      wifi: mt76: flush a partial rx A-MSDU when its station is removed
      wifi: mt76: free a partial rx A-MSDU when the phy is unregistered

Eddie Phillips (1):
      gve: add rx_critical_low_bufs ethtool statistic

Elkin Cruz (3):
      octeontx2-pf: handle cn20k_pfvf_mbox_alloc() failure in otx2_pfvf_mbox_init()
      nfp: fix double-free on timeout in __nfp_ccm_mbox_communicate()
      nfp: fix use-after-free in nfp_ccm_mbox_skb_return()

Emery Hsin (1):
      wifi: mt76: mt792x: drop redundant MCU restart before firmware download

Emmanuel Grumbach (13):
      wifi: iwlwifi: mvm: fix beacon notif size check for old TX API
      wifi: iwlwifi: mvm: fix the HE GI/LTF reported by a v1 firmware
      wifi: iwlwifi: mld: set cip_defer before association
      wifi: iwlwifi: mld: support CIGTK rekey in D3
      wifi: iwlwifi: stop the firmware completely after the reset handshake
      wifi: iwlwifi: fw: poll the right LMAC when dumping PHY prph
      wifi: iwlwifi: mld: fail change_vif_links if the FW is dead
      wifi: iwlwifi: mvm: clamp offloaded TID before storing it
      wifi: iwlwifi: mvm: validate TID in TX response
      wifi: iwlwifi: validate BAID in per-MPDU RX paths
      wifi: iwlwifi: mvm: clear vif_id_to_mac on AP/IBSS interface removal
      wifi: iwlwifi: mvm: clear vif_id_to_mac on add_interface failure
      wifi: iwlwifi: mvm: validate FW TX queue ids before reclaim

Enjan Chou (1):
      Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command

Enver Ikromov (7):
      wifi: rtw89: avoid NULL vif dereference in rtw89_ops_tx()
      wifi: rtw89: handle negative rate index for injected frames
      wifi: rtw89: restore channel when leaving idle on non-chanctx devices
      wifi: rtw89: avoid reading seq_ctrl on control frames
      wifi: rtw89: honor ASSIGN_SEQ, retries, and NO_ACK for injected frames
      wifi: rtw89: fix retry limit and NO_ACK status for injected frames
      wifi: rtw89: pci: fix NO_ACK TX status reporting

Eric Dumazet (28):
      wifi: rt2x00: use skb_put_padto() for beacon padding
      tcp: add TCPRcvCollapseSkipped counter
      selftests/net: packetdrill: add tcp_rcv_collapse_ratelimit.pkt
      tcp: use SKB_DROP_REASON_SOCKET_RCVBUFF when over sk_rcvbuf
      net: add SKB_DROP_REASON_MEMCG
      selftests/net: packetdrill: add tcp_rcv_collapse.pkt
      net/packet: wait for a single RCU grace period in packet_release()
      tcp: do not accept ACK of our ISS on active opens
      selftests/net: packetdrill: add tests for ACK of ISS
      idpf: batch RCU grace periods when deleting NAPIs
      6lowpan: nhc: use RCU instead of lowpan_nhc_lock
      tap: detach queues from the NETDEV_UNREGISTER notifier
      tap: add a mutex to protect queue management
      tap: do not hold RTNL in open(), release() and queue ioctls
      tap: remove tap_get_tap_dev() and tap_put_tap_dev()
      xfrm: remove three registration spinlocks
      tls: wait for a single RCU grace period in tls_device_down()
      net: do not over-estimate truesize in zerocopy_fill_skb_from_iter()
      tcp: use order-0 page frags in tcp_collapse()
      Bluetooth: hci_nokia: use skb_put_padto()
      tcp: make tcp_tso_segs() honor sk_gso_max_size
      tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative
      selftests: net: packetdrill: check sk_forward_alloc after ooo replace
      tcp: limit tcp_min_snd_mss to 65495
      tcp: restore IPv6 operations when reconnecting a reused dual-stack socket
      ipv4: do not leak RCU protected skb->dev in inet_rtm_getroute()
      ipmr: do not keep skb->dev in queued netlink route queries
      net/sched: pie: clear qdelay and prob in pie_reset() and fq_pie_reset()

Eric Huang (1):
      wifi: rtw89: 8922d: write path diff registers per PHY

Eric Joyner (2):
      ionic: report FEC off as a supported link mode
      ionic: Add .get_fec_stats ethtool handler

Eric Yun Lin Chiang (1):
      mctp i2c: initialise read bytes when no netdev is selected

Ernest Van Hoecke (1):
      dt-bindings: wireless: ath12k: allow calibration variant for WCN7850

Erni Sri Satya Vennela (1):
      net: mana: Allocate queue MSI-X vectors on demand

Ethan Ferguson (1):
      net: remove CONFIG_NETDEVICES requirement for SO_BINDTODEVICE and SO_BINDTOIFINDEX

Ethan Nelson-Moore (3):
      net: ethernet: replace GPLv2 license headers with SPDX-License-Identifier
      net: usb: replace GPLv2 license headers with SPDX-License-Identifier
      can: replace GPLv2 license headers with SPDX-License-Identifier

Facundo Karanik (1):
      wifi: mt76: mt7615: skip MT_TXD5_TX_STATUS_HOST for group frames

Faicker Mo (1):
      net/sched: act_police: fix false drops of pps-only policers

Faisal Hassan (1):
      mailmap: add entry for Faisal Hassan

Fan Gong (4):
      hinic3: Read the queue counters once per u64_stats retry loop
      hinic3: Wrap long lines and rename q_params
      hinic3: Keep max_qps at the hardware maximum when RSS setup fails
      hinic3: Fix the RX stalls in hinic3_rx_poll()

Fan Wu (2):
      can: kvaser_pciefd: fix use-after-free in bec poll timer
      can: ems_usb: use usb_kill_urb() to stop the intr URB

Fang Xieyan (1):
      net: wwan: iosm: drop redundant skb->data check in MUX DL decode

Federico Musto (1):
      net: atl1c: cancel the common_task work in atl1c_remove()

Felix Fietkau (152):
      wifi: mt76: bypass DPD on a scan channel while a monitor is active
      wifi: mt76: honour the more-data flag when releasing buffered frames
      wifi: mt76: mt76x02: serialise wcid drop mask updates
      wifi: mt76: mt76x02: clear the wcid drop mask for all powersave responses
      wifi: mt76: mt7921: validate CLC event length
      wifi: mt76: mt7921: validate NIC capability TLV payload lengths
      wifi: mt76: mt7925: validate NIC capability TLV lengths
      wifi: mt76: mt7925: free the MCU event when linearising fails
      wifi: mt76: mt7996: validate radar, thermal and WED RRO event lengths
      wifi: mt76: connac: validate the RAM firmware region table
      wifi: mt76: mt7996: validate the RAM firmware region table
      wifi: mt76: mt7925: validate CLC firmware regions and records
      wifi: mt76: connac: validate the ROM patch section table
      wifi: mt76: mt7996: validate the ROM patch section table
      wifi: mt76: mt792x: use mt76_connac2_fw_check()
      wifi: mt76: mt7996: take the link of an 802.3 frame from its station
      wifi: mt76: mt7996: do not update beacons while CSA is active
      wifi: mt76: mt7996: only remove a BMC STA_REC that was added
      wifi: mt76: mt7996: pass the puncturing bitmap to the firmware
      wifi: mt76: abort a scan when the chanctx changes
      wifi: mt76: set the channel again when the chanctx puncturing changes
      wifi: mt76: mt7996: advertise preamble puncturing support
      wifi: mt76: mt7996: keep scan and ROC links out of the MLD group
      wifi: mt76: mt7996: factor the vif link teardown out of remove_interface
      wifi: mt76: mt7996: destroy station links before the MLD group is freed
      wifi: mt76: mt7996: send MLD link operations for an AP MLD only
      wifi: mt76: mt7996: set up a vif link again on another radio
      wifi: mt76: mt7996: describe an MLD peer with the PEER_MLD command
      wifi: mt76: mt7915: honour the valid flag in efuse block reads
      wifi: mt76: mt7996: skip MLD address translation for encap offload frames
      wifi: mt76: mt7921: honour the valid flag in efuse block reads
      wifi: mt76: mt7915: upload the CSA beacon only once
      wifi: mt76: read the chanctx of a link once
      wifi: mt76: restart the beacon monitor of a link that gets a chanctx again
      wifi: mt76: publish the beacon monitor interval after its timestamp
      wifi: mt76: mt7996: keep rx header translation off while a monitor runs
      wifi: mt76: mt7996: apply monitor mode again after a full reset
      wifi: mt76: check the RX PN of an MLD peer once per peer
      wifi: mt76: mt7996: send no MLD_SETUP when station links only go away
      wifi: mt76: mt7996: keep a unicast management frame on its MLO link
      wifi: mt76: connac: bound the scan IEs in mt76_connac_mcu_hw_scan()
      wifi: mt76: mt7925: disable NAN again if the PHY setting update fails
      wifi: mt76: don't pin undrainable PS stations in the tx scheduler
      wifi: mt76: mt7996: return a negative error for a firmware status
      wifi: mt76: mt7996: use the default timeout for STA_REC and BSS_INFO
      wifi: mt76: mt7915: use the default timeout for STA_REC and BSS_INFO
      wifi: mt76: delete only the RX NAPIs that were added
      wifi: mt76: mt7996: report radar on the channel context of its band
      wifi: mt76: mt7996: stop WED before the DMA reset of a full reset
      wifi: mt76: skip the radiotap TLVs in mt76_skb_get_hdr()
      wifi: mt76: find the first A-MSDU subframe behind the radiotap data
      wifi: mt76: mark all but the last subframe of an A-MSDU chain
      wifi: mt76: mt7996: set qos_ctl of a frame that hardware reordered
      wifi: mt76: check the PN of a BA session frame at its release
      wifi: mt76: check the RX PN of CCMP-256, GCMP and GCMP-256 keys
      wifi: mt76: connac: return a negative error for a firmware status
      wifi: mt76: guard the tx_list of every phy with one lock
      wifi: mt76: keep an unpublished wcid off the TX and poll lists
      wifi: mt76: mt7925: do not take iflist_mtx under the mutex
      wifi: mt76: mt7925: take each polled link under sta_poll_lock
      wifi: mt76: mt7615: take each polled station under sta_poll_lock
      wifi: mt76: mt7996: limit the SKU TX power to the current channel
      wifi: mt76: use the link struct of a primary station link other than 0
      wifi: mt76: refuse a scan or ROC on a radio during a channel switch
      wifi: mt76: mt7996: keep RX running on a monitor with fcsfail
      wifi: mt76: look up the BA session of a BlockAckReq on the primary link
      wifi: mt76: free a replayed 802.3 frame with all its subframes
      wifi: mt76: keep one remain-on-channel request per interface
      wifi: mt76: mt7996: install station keys on a link without chanctx
      wifi: mt76: keep mac_work running when a ROC request fails
      wifi: mt76: keep mac_work running when a chanctx switch fails
      wifi: mt76: mt7925: install pairwise keys on station links added later
      wifi: mt76: wait for a ROC completion in progress on cancel
      wifi: mt76: mt7925: keep the MLD record until the last link is removed
      wifi: mt76: mt7996: read a new MIB baseline after the firmware reload
      wifi: mt76: mt7915: read a new MIB baseline after the firmware reload
      wifi: mt76: mt7921: skip the ND offload update of a vif not in the driver
      wifi: mt76: mt7925: skip the ND offload update of a vif not in the driver
      wifi: mt76: take the remaining wcids off the phy tx_list at reset
      wifi: mt76: take the remaining wcids off sta_poll_list at reset
      wifi: mt76: mt7915: take the remaining stations off sta_rc_list at reset
      wifi: mt76: mt7996: list only published links on sta_rc_list
      wifi: mt76: mt7996: take the remaining links off sta_rc_list at reset
      wifi: mt76: mt7915: take the TWT flows of a removed station off twt_list
      wifi: mt76: mt7996: take the TWT flows of a removed station off twt_list
      wifi: mt76: mt7915: drop the TWT agreements at a full reset
      wifi: mt76: mt7996: drop the TWT agreements at a full reset
      wifi: mt76: mt7915: read twt_list under the mutex in twt_stats
      wifi: mt76: mt7996: read twt_list under the mutex in twt_stats
      wifi: mt76: mt7915: publish the global wcid again after a full reset
      wifi: mt76: mt7996: publish the global wcid again after a full reset
      wifi: mt76: mt7925: keep the antenna mask across a firmware reload
      wifi: mt76: mt7925: remove mt7925_mcu_del_dev()
      wifi: mt76: mt7921: keep the antenna mask across a firmware reload
      wifi: mt76: mt792x: flush frames that still wait for the TX worker
      wifi: mt76: mt7925: send the deauth of an MLD station on its AC queue
      wifi: mt76: mt7925: free the vif links when all links go
      wifi: mt76: mt7925: free removed vif links after an RCU grace period
      wifi: mt76: remove a replayed station from the driver before the add
      wifi: mt76: mt7925: run the reset link replay under the wiphy lock
      wifi: mt76: mt7925: take the mutex before the link_info_changed lookup
      wifi: mt76: mt7925: hold the mutex for the link lookup in conf_tx
      wifi: mt76: mt7925: skip a polled link without a station
      wifi: mt76: mt7925: skip a link without a link conf in the MLO PS update
      wifi: mt76: mt7925: restore the beacon filter when monitor mode ends
      wifi: mt76: usb: do not park the TX worker again under MT76_RESET
      wifi: mt76: mt7925: keep the default link in the active links
      wifi: mt76: mt7925: read the monitor state under the mutex for deep sleep
      wifi: mt76: clear roc_link before the ROC link is freed
      wifi: mt76: mt792x: handle all interfaces of a channel context
      wifi: mt76: mt792x: set up the sniffer when a monitor gets its channel
      wifi: mt76: buffer Disassociation frames for stations in power save
      wifi: mt76: mt7921: read the monitor state under the mutex for deep sleep
      wifi: mt76: mt7925: wake the device to unassign a channel context
      wifi: mt76: mt7996: keep the firmware log settings across a reload
      wifi: mt76: mt7915: keep the firmware log settings across a reload
      wifi: mt76: mt7996: name a new secondary link to the firmware first
      wifi: mt76: add a helper to point the TXQs of a station at a wcid
      wifi: mt76: mt7925: move the default link to a remaining link
      wifi: mt76: mt7925: keep the deflink wcid index until station removal
      wifi: mt76: mt792x: look up the TX links under RCU
      wifi: mt76: mt7925: read the links under RCU in the IPv6 notifier
      wifi: mt76: mt7925: abort a ROC on the BSS that requested it
      wifi: mt76: mt7925: take the link conf of a removed link from old[]
      wifi: mt76: mt7925: send the MLO ROC only for a station vif
      wifi: mt76: mt7996: send the Beacon rate table again after a full reset
      wifi: mt76: mt7996: restore the operating channel after an L1 SER
      wifi: mt76: reset the DFS state of a phy at a full reset
      wifi: mt76: mt7996: abort a background CAC at a full reset
      wifi: mt76: mt7915: abort a background CAC at a full reset
      wifi: mt76: mt7996: clear the airtime counts with the WTBL counters
      wifi: mt76: mt7996: drop the host WTBL write of a fixed GI
      wifi: mt76: mt7925: don't reset the USB device on probe
      wifi: mt76: mt7925: undo the BSS of a failed interface add
      wifi: mt76: mt7915: read the PS sync state of mt7986 and mt7981
      wifi: mt76: mt7915: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7921: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7925: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7615: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7925: use wcid_to_sta() in mt7925_mac_write_txwi_8023()
      wifi: mt76: log the firmware status of a failed MCU command
      wifi: mt76: mt7996: clear the ADM counters only in the airtime poll
      wifi: mt76: mt7915: send mt7981 only the group units its firmware holds
      wifi: mt76: take the DFS state from the off-channel flag
      wifi: mt76: read roc_phy and roc_link once without the mutex
      wifi: mt76: mt7996: add only the active links of a station MLD's peer
      wifi: mt76: mt7996: resume the radar TX stop at an operating channel set
      wifi: mt76: mt7996: divide by the full TWT wake interval
      wifi: mt76: mt7915: divide by the full TWT wake interval
      wifi: mt76: mt7996: send the SRG bitmaps in one block per band
      wifi: mt76: connac: set the band of an RX block ack scoreboard reset
      wifi: mt76: mt7915: reset the CCA statistics of band 1 on mt7916

Felix Hoffmann (1):
      net: x25: shut down T20 timer before freeing neighbour

Felix Marti (7):
      net: mctp: i3c: read drvdata under busdevs_lock in mctp_i3c_remove()
      net: mctp: i3c: don't deadlock bus removal against a pending TX
      net: mctp: i3c: don't free mi while the TX thread is still unlocking it
      net: mctp: test: take mctp_dev references with mctp_dev_hold()
      net: mctp: test: fix gateway output test teardown
      net: mctp: clean up mctp_dev when register_netdevice() fails
      net: mctp: test: add KUnit test for mctp_register_netdevice() rollback

Fernando Fernandez Mancera (2):
      netfilter: xt_time: fix monthday computation for dates past 2039
      netfilter: conntrack: prevent nf_conntrack_buckets race condition

Fil Dunsky (1):
      net: dsa: qca8k: select two-byte headers during setup

Florent Carli (1):
      veth: disable preemption between the NAPI mark and its wake-up

Florian Fainelli (12):
      net: sb1250-mac: Add ethtool link settings support
      net: sb1250-mac: Advertise and honor RX checksum offload
      net: sb1250-mac: Add ethtool autonegotiation restart support
      net: sb1250-mac: Fix RX checksum status and header offset setup
      net: phy: Map C45 probe read errors to -ENODEV during bus scan
      net: mdio: mdio-bcm-unimac: Define MDIO_OP_SHIFT
      net: mdio: mdio-bcm-unimac: Poll for completion at 1us granularity
      net: mdio: mdio-bcm-unimac: Add Clause 45 support
      MAINTAINERS: Take on the BCMA subsystem maintenance
      net: bgmac: unregister the fixed PHY on probe failure and removal
      net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
      net: bcmgenet: add support for NETIF_F_RXFCS

Florian Westphal (9):
      netfilter: ipset: add rhashtable boilerplate stubs
      netfilter: ipset: replace internal hash table with rhashtable
      netfilter: ipset: re-add IP_SET_HASH_WITH_MULTI support
      netfilter: ipset: re-add forceadd support
      netfilter: conntrack: do not let userspace clear IPS_HELPER
      netfilter: nf_tables: take chain priority into account for validation cache
      netfilter: nft_ct: validate hook and priority for ct zone set
      netfilter: ipset: limit hashsize to 2^30
      netfilter: ipset: remove obsolete data_next stubs

Florin Badita-Nistor (2):
      tcp: avoid false bind exhaustion with odd-sized port ranges
      selftests/net: cover odd-sized local port ranges with one free port

Forest Huang (1):
      net/sched: taprio: drain RCU callbacks before unload

Francesco Dolcini (1):
      net: pcs: xpcs: add 10000baseCR_Full to 10GBASE-R link modes

Frank Li (1):
      net: dma: use dmaengine_desc_set_callback()

Frank.sae (1):
      net: phy: motorcomm: add YT8831 2.5G PHY basic support

Frédéric Mahé (1):
      dt-bindings: net: bluetooth: realtek: Add RTL8852BS

Gabriel Goller (4):
      ipv6: Add NETCONFA_FORCE_FORWARDING to netconf messages
      ipv6: reset all.force_forwarding when disabling all.forwarding
      ipv6: always apply all.force_forwarding to every interface
      vxlan: always report local address

Gal Pressman (2):
      net/mlx5e: Remove documentation of nonexistent counters
      net/mlx5e: Fix incorrect name of rx_symbol_err_phy counter in documentation

Gaole Zhang (1):
      wifi: ath12k: Add EHT capabilities to scan probe frame

Gaston Guevara (1):
      wifi: ath9k: don't check CSA completion on station interfaces

Geliang Tang (5):
      mptcp: add msk_is_mptcp() helper
      mptcp: add missing memory barriers for rcv_data_fin_seq
      mptcp: add mptcp_inq() for SIOCINQ
      mptcp: use SOCK_DONE in mptcp_inq_hint
      mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint

Gerhard Uttenthaler (1):
      can: sja1000: remove the EMS CPC-CARD PCMCIA driver

Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
      net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
      net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup

Gopal Malaviya (1):
      docs: net: fix outdated default values of four sysctls

Goran Sustek (2):
      wifi: ath12k: report size 0 for unsupported target memory types
      wifi: ath12k: skip unknown direct buffer ring module IDs

Guangshuo Li (10):
      wifi: ath12k: Fix potential SRNG configuration leak on init failure
      bnx2x: Fix potential IRO array leak on removal
      octeontx2-pf: Fix potential use-after-free in representor teardown
      net: bgmac: Fix potential MDIO use-after-free during removal
      mctp: i3c: Fix potential thread leak on registration failure
      net: dsa: mv88e6xxx: Fix potential IRQ domain leak in polling setup
      wifi: ath11k: Fix potential SRNG configuration leak on init failure
      wifi: brcmfmac: Fix potential use-after-free on monitor registration failure
      net/mlx4_core: Fix potential special QP allocation leak on setup failure
      net: ethernet: ti: davinci_mdio: Fix potential MDIO bus leak on probe failure

Guanxin Li (1):
      octeontx2-af: Fix partial NPA health reporter cleanup

Guilherme ´Elsa´ Coelho (1):
      Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010

Gustavo Luiz Duarte (4):
      netconsole: finish enabling the target before releasing RTNL
      netconsole: read np.dev under target_list_lock in local_mac_show()
      netconsole: recheck device registration after waiting for carrier
      netconsole: stop waiting for carrier once the device is unregistered

Haishuang Yan (10):
      erspan: drop packets with an unknown ERSPAN version
      virtio_net: Don't DMA map the kernel image for the AF_XDP TX header
      ipip: Enable BIG TCP packets
      gre: Enable BIG TCP packets
      sit: Enable BIG TCP packets
      ip6_tunnel: Enable BIG TCP packets
      ip6_gre: Enable BIG TCP packets
      selftests: net: big_tcp_tunnels: Cover IP tunnels
      sit: use gro_cells on receive
      selftests: net: big_tcp_tunnels: run sit with checksum offload off

Hamza Mahfooz (1):
      net: mana: use software GSO for skbs that the hardware can't segment

Hangbin Liu (11):
      tools: ynl: render operations-level fixed-header in docs
      bonding: check slave xdp_features in bond_xdp_xmit
      bonding: check XDP support before enslaving changes state
      bonding: restore slave addresses and flags when XDP setup fails
      bonding: roll back fail_over_mac if enslave fails
      seg6: split final End process out of flavor processing
      seg6: add RFC8986 flavor support for End.X
      selftests: seg6: move SRv6 End PSP setup into its own helper
      selftests: seg6: explicit cleanup for SRv6 End PSP test
      selftests: seg6: verify PSP flavor on the installed probe route
      selftests: seg6: add PSP flavor testing for SRv6 End.X

Hannes Laimer (1):
      selftests: forwarding: vxlan_reserved: drop redundant in_defer_scope

Hanson Wang (1):
      net: atlantic: quiesce queue wakeups before stopping TX

Hao Jiang (1):
      net: hip04: unregister the netdev before freeing the rings

Haoran Wang (1):
      net: sparx5: check DT port reg against chip port count

Haoxiang Li (1):
      bnx2: Free temporary statistics on netdevice registration failure

Harshitha Prem (1):
      .mailmap: add entry for Harshitha Prem

Hector Martin (6):
      wifi: brcmfmac: Support newer PCIe core startup and interrupts
      wifi: brcmfmac: Negotiate PCIe mailbox transport with firmware
      wifi: brcmfmac: Load signed PCIe firmware images
      wifi: brcmfmac: Accept newer BSS information versions
      wifi: brcmfmac: Support versioned join requests
      wifi: brcmfmac: Add BCM4388 support

Hemanth Selam (1):
      can: ucan: fix repeated word 'is' in comment

Hemendra M. Naik (4):
      net/sched: sch_fq_pie: add per-flow statistics via class ops
      selftests: tc-testing: add fq_pie per-flow class stats test
      net/sched: pie: correct tc_pie_xstats field documentation
      Documentation/netlink/specs: tc: describe fq_pie per-flow class stats

Henry Martin (2):
      net_sched: hfsc: clear el_node linkage in hfsc_reset_class()
      geneve: don't announce options that are not geneve options

Herbert Xu (1):
      rhashtable: Add rhashtable_flush_and_free helper

Hex Lindqvist (1):
      Bluetooth: qca: Disable SoC debug logging for WCN3990

Heyang Tan (1):
      wifi: rt2x00: rt61pci: trim RX skb to reported frame length

Hleb Shauchenka (1):
      net: phy: realtek: return MDIO read errors from hwmon

Ho Jie Feng (14):
      wifi: rtw88: usb: don't report the aggregation buffer as a frame
      wifi: rtlwifi: rc: start no BA session for QoS null frames
      wifi: rtlwifi: rtl8192d: report no signal for frames without PHY status
      wifi: rtlwifi: usb: unify the RX code path
      wifi: rtlwifi: usb: move the radiotap headroom size to usb.h
      wifi: rtlwifi: rtl8192du: enable USB RX aggregation
      wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
      wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
      wifi: rtw88: correctly expose beamformee capabilities
      wifi: rtw88: 88xxa: receive VHT SU beamformed transmissions
      wifi: rtw88: prepare frequency-offset correction for more chips
      wifi: rtw88: 88xxa: correct carrier-frequency offset
      wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits
      wifi: rtl8xxxu: Advertise RX STBC

Hongcheng Zhang (2):
      wifi: mac80211: preserve disabled subchannel bitmap in 6 GHz CSA validation
      wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1

Hongmei Xu (3):
      net: phy: aquantia: Add support for 5GbaseR
      net: phy: aquantia: add get_features() for AQR113C
      net: phy: aquantia: Poll global status register for provision ID

Hongyu Guo (2):
      idpf: fix vport_id used as array index in MAC filter async handler
      eea: do not credit TX completions without a matching descriptor

Hsiao-Yung Chen (1):
      wifi: rtw89: 8922d: add DTP for thermal protection

Hsin-Te Yuan (1):
      r8152: do not (un)register the PM notifier under RTNL

Hui Peng (8):
      ieee802154: ca8210: prevent stack buffer overflow in ca8210_rx_done()
      ieee802154: cc2520: ensure tailroom before skb_put() in promiscuous TX
      ieee802154: cc2520: flush fifop_irqwork before destroying buffer_mutex in probe
      ieee802154: mcr20a: drop corrupted RX frames instead of reading 125 stale bytes
      ieee802154: mcr20a: fix 1-byte out-of-bounds read in mcr20a_handle_tx()
      ieee802154: socket: fix shared skb BUG_ON and double header subtraction in dgram_ioctl()
      net: lapb: fix uninitialized stack frame fields in lapb_decode()
      net: wan: lapbether: validate the frame length in lapbeth_rcv()

Hungyu Lin (9):
      wifi: rtw88: sdio: copy RX status after updating the frequency
      wifi: rtw88: pci: preserve the RX ring DMA address on cleanup
      wifi: rtw88: 8723b: avoid converting RX SNR twice
      wifi: rtw88: 8703b: avoid converting RX SNR twice
      wifi: rtw88: allow key removal when the CAM table is full
      dql: Reset the adjusted limit when resetting the queue
      vlan: remove MII ioctl forwarding
      net: apply the time namespace offset to SCM_TXTIME
      selftests: net: tcp_ao: test listen socket RST to a v4-mapped peer

Hussain Sitamouwala (1):
      wifi: mac80211: remove unused drv_offchannel_tx_cancel_wait tracepoint

Hyunjun Kim (1):
      net: mctp: handle TAG2 ioctls in compat mode

Hyunjung Ko (1):
      net: enc28j60: cancel deferred works on remove to avoid use-after-free

Ian Rogers (8):
      wifi: rtlwifi: Fix octal 024 typo in P2P_PS_OFFLOAD H2C command IDs
      qed: Fix missing bar_id comparison in qed_hw_bar_size()
      ncsi: Initialize vid in set_one_vid() to handle concurrent VLAN removal
      octeontx2-af: Fix uninitialized variables in MCS alloc handlers
      net: lan966x: Free skb when PTP TX timestamp request fails in xmit
      tipc: validate peer address attributes in tipc_nl_peer_rm()
      eth: funeth: Include FEC stats in fun_free_stats_area() DMA free size
      net: pse-pd: pd692x0: Return FW_UPLOAD_ERR_RW_ERROR on I2C send failure

Iaroslav Voitovych (1):
      Bluetooth: MGMT: Fix Read Advertising Features hiding instances

Ido Schimmel (13):
      mlxsw: Disable LAG collector when requested
      bonding: 3ad: Receive packets in COLLECTING state
      selftests: bonding: Add a test for 802.3ad with coupled control disabled
      net: Add Rx enabled state to LAG lower state information
      bonding: 3ad: Notify Rx state changes
      mlxsw: Enable LAG collector independently of distributor
      selftests: bonding: Test notifications in COLLECTING state
      bonding: 3ad: Advertise Collecting only after collection is enabled
      selftests: bonding: Test that Collecting is advertised after notification
      ipv6: Do not keep loopback addresses when MTU is below minimum
      netdevsim: Fix race when toggling psample
      selftests: fib_nexthops: Reduce torture tests run time
      selftests: fib_nexthops: Reduce FDB ageing test run time

Igor Velkov (1):
      net: mdio: mux-meson-g12a: keep the MAC data path when switching MDIO

Imre Kaloz (3):
      net: sgi: ioc3-eth: set platform drvdata in probe
      net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
      net: sgi: ioc3-eth: take the MAC address from a device property

Ivan Vecera (5):
      dpll: zl3073x: factor device CPU reset into a helper
      dpll: zl3073x: track whether the cached device state is valid
      dpll: zl3073x: add device reset via devlink reload
      dpll: zl3073x: fix parsing of the end of firmware file
      dpll: do not overwrite extack messages set by drivers

Jacob Keller (3):
      ice: E825: stop clearing PHY_REG_TX_OFFSET_READY
      ice: E825: clear PHY_TSTAMP memory prior to soft reset
      ice: E825: perform a soft reset when starting the PHY timer

Jacobs Wu (14):
      wifi: mt76: mt7925: send the common scan IEs and size the request
      wifi: mt76: mt7925: assign the interface WTBL to the NAN management TXQ
      wifi: mt76: mt7925: do not deactivate shared NAN BSS on peer STA removal
      wifi: mt76: gate NAN unicast mgmt by peer availability via STA queues
      wifi: mt76: mt7925: hold NAN mgmt TX to the discovery window
      wifi: mt76: mt7925: double the retry budget for NAN unicast management
      wifi: mt76: mt7925: let TX status of DW-held NAN frames outlive the DW period
      wifi: mt76: mt7925: defer the NAN joined-cluster event out of NAN_START
      wifi: mt76: mt7925: steer NAN handshake frames by committed-bitmap state
      wifi: mt76: mt7925: disable only the RX NAPI instances that exist
      wifi: mt76: mt7925: stop queueing resets once the device is being removed
      wifi: mt76: mt7925: bound the lifetime of NAN unicast management frames
      wifi: mt76: mt7925: always deliver the joined-cluster event through the deferred work
      wifi: mt76: mt792x: allow three channels in the NAN combination

Jaeyeong Lee (2):
      dpaa2-switch: fix port cleanup on probe errors
      net/ncsi: lock the channel queue while selecting a TX channel

Jakub Kicinski (130):
      Merge branch 'ice-e825-phy-restart-fixes'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Merge branch 'ipv4-ipv6-convert-the-getsockopt-switches-to-sockopt_t'
      Merge branch 'devlink-do-not-dereference-a-missing-param-item-or-shared-buffer'
      Merge branch 'net-move-system_long_wq-to-system_dfl_long_wq'
      Merge branch 'netconsole-fix-target-enable-race-and-configfs-read-locking'
      Merge branch 'netconsole-support-messages-ratelimit-ing'
      Merge patch series "net/sched: taprio: fix RCU stall from replayed schedule entries"
      Merge branch 'bonding-fix-the-initial-last_rx-seed-for-the-arp-monitor'
      Merge branch 'ionic-report-on-board-sensors-through-an-hwmon-auxiliary-driver'
      Merge branch 'tcp-mptcp-don-t-call-tcp_update_recv_tstamps-if-not-needed'
      Merge branch 'net-macb-two-fixes-for-macb_tx_error_task'
      Merge branch 'selftests-drv-net-hds-fix-state-leaks-and-ioctl-tests'
      Merge branch 'net-bcmgenet-fix-tx-stalls-on-32-descriptor-rings'
      Merge branch 'net-skbuff-follow-ups-to-the-bug_on-removal'
      Merge branch 'bnge-roce-v3' of https://github.com/siva-kallam/linux
      Merge branch 'net-sparx5-add-tc-matchall-port-policer-offload'
      net: opt loopback into instance locking
      Merge branch 'net-stmmac-fix-dma-descriptor-ring-cleanup-issues'
      Merge branch 'net-sched-let-actions-drop-their-per-cpu-memory'
      hv_netvsc: fix the program refcount when the VF refuses XDP
      hv_netvsc: hold the VF's instance lock when installing XDP on it
      hv_netvsc: treat the VF's XDP program the way bonding treats a slave's
      hv_netvsc: let the core take XDP off a netvsc device that is going away
      Merge branch 'tcp-fix-false-exhaustion-of-odd-sized-bind-port-ranges'
      Merge branch 'net-ti-icssg-fix-device_node-handling-in-prueth_probe'
      Merge branch 'net-ixp4xx-fix-of-node-leaks'
      Merge tag 'linux-can-next-for-7.5-20261110' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge branch 'net-sb1250-mac-ethtool-link-updates'
      Merge tag 'batadv-next-pullrequest-20261111' of https://git.open-mesh.org/batadv
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Merge branch 'eth-mpnic-checksum-and-segmentation-offloads'
      Merge branch 'net-usb-lan78xx-do-not-use-uninitialized-data-after-short-reads'
      Merge tag 'bpf-net-xsk-move' of git://git.kernel.org/pub/scm/linux/kernel/git/kuba/linux
      dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()
      dma-direct: add dma_direct_alloc_node()
      iommu/dma: pass the NUMA node to iommu_dma_alloc()
      dma-contiguous: pass the NUMA node to dma_alloc_contiguous()
      eth: libwx: restore the device's NUMA node after ring allocation
      eth: libwx: use dma_alloc_coherent_node()
      eth: ixgbe: use dma_alloc_coherent_node()
      eth: xgbe: use dma_alloc_coherent_node()
      eth: fungible: use dma_alloc_coherent_node()
      eth: mlx5: use dma_alloc_coherent_node()
      eth: mlx4: use dma_alloc_coherent_node()
      Merge branch 'tcp-fix-tcp_base_mss-on-passive-connections-and-test-mtu-probing'
      Merge branch 'enic-retain-admin-dma-resources-and-identify-v2-vfs'
      Merge tag 'linux-can-next-for-7.5-20261113' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge tag 'wireless-next-2026-11-16' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next
      Merge branch 'selftests-net-add-performance-metric-reporting'
      Merge branch 'ptp-add-driver-for-r-car-gen4'
      Merge branch 'net-stmmac-add-mediatek-mt8189-support'
      Merge branch 'tcp-better-visibility-when-receive-queues-are-full'
      Merge branch 'net-macb-add-some-missing-caps'
      netlink: specs: netdev: clarify Tx queue stats
      net: don't safety-check device features for XDP uninstall
      net: move dev_xdp_set_link() and dev_xdp_set_prog() up
      net: record XDP programs propagated to lower devices
      selftests/bpf: check XDP attach on a nested bond slave
      selftests/bpf: check replacing and detaching XDP on a bond through a link
      Merge tag 'dma_alloc_coherent_node' of git://git.kernel.org/pub/scm/linux/kernel/git/kuba/linux
      Merge branch 'net-devmem-size-tx-net_iovs-from-the-dmabuf-layout'
      Merge branch 'net-rds-make-connection-lifetime-reference-counted'
      Merge branch 'net-dsa-add-dsa-support-for-the-lan9645x-switch-chip-family'
      Merge branch 'ipvlan-macvlan-fix-local-rx-byte-accounting'
      Merge branch 'af_unix-drop-msg_oob-support'
      Merge branch 'ax88179_178a-add-support-for-ax88179a-based-chips'
      Merge branch 'net-hinic3-bugfix-for-later-patch-set'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Merge branch 'veth-link-rx-queues-to-their-napi-instances'
      Merge branch 'fbnic-follow-up-fixes-for-the-tx-idle-check-hw-stats-and-fw-mailbox-allocations'
      Merge branch 'eth-mpnic-l2-address-filtering'
      Merge branch 'net-mlx5-lag-preparations-for-lag-over-vfs-sfs'
      Merge branch 'devlink-mlx5-iavf-ice-xlvf-for-iavf'
      Merge branch 'virtio_net-fix-out-of-bounds-accesses-and-a-heap-info-leak-via-the-device-stats-reply'
      Merge branch 'mlxsw-fix-teardown-order-of-cq-napi-instances'
      Merge tag 'batadv-next-pullrequest-20261114' of https://git.open-mesh.org/batadv
      Merge branch 'net-annotate-data-races-around-sysctl-knobs'
      Merge branch 'ipv4-restrict-on-link-fallback-to-lookup-misses'
      Merge tag 'linux-can-next-for-7.5-20261119' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge branch 'add-ethernet-support-for-the-amlogic-t7'
      Merge branch 'net-enetc-s32n79-pseudo-mac-ppm-networking-support'
      Merge branch 'net-dsa-make-a-shorter-bridge-ageing-time-take-effect'
      Merge branch 'vxlan-vnifilter-bound-a-single-request-and-account-per-vni-memory'
      Merge branch 'seg6-fix-skb-checksum-updates-with-checksum_complete'
      Merge branch 'tcp-do-not-accept-ack-of-our-iss-on-active-opens'
      Merge branch 'tcp-prevent-tcp_collapse-from-bloating-queue'
      Merge branch 'tap-do-not-hold-rtnl-in-open-release-and-queue-ioctls'
      Merge branch 'tcp-roccet-fix-idle-restart-on-rto'
      Merge branch 'bnge-make-nq0-persistent-across-open-close'
      Merge branch 'netlink-specs-fill-in-the-missing-ovs-operations'
      Merge tag 'wireless-next-2026-12-16' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next
      Merge branch 'enetc-gso-fixes'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Revert "net: page_pool: Drop fast and slow from the params kernel-doc"
      Merge tag 'wireless-next-2026-12-17' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next
      Merge branch 'ice-fix-dflt-rx-rule-handling-for-promisc-and-switchdev'
      Merge tag 'ieee802154-for-net-2026-12-03' of git://git.kernel.org/pub/scm/linux/kernel/git/wpan/wpan
      Merge branch 'dinghai-msi-x-interrupt-pools-and-async-event-queue'
      Merge branch 'sfc-drop-siena-support-and-remove-falcon-driver'
      Merge branch 'net-phy-as21xxx-fix-a-batch-of-driver-issues'
      Merge branch 'rust-net-phy-pass-device-to-callbacks-without-exclusive-access'
      Merge branch 'net-thunderbolt-various-fixes'
      Merge branch 'net-drop-un-necessary-carrier-off-for-phylink-users'
      Merge branch 'fbnic-fw-mailbox-response-fixes'
      Merge branch 'devlink-mlx5-iavf-ice-xlvf-for-iavf'
      Merge branch 'net-airoha-npu-ppe-irq-device-link-and-stats-lifetime-fixes'
      Merge tag 'nf-next-26-12-19' of git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next
      Merge tag 'nfc-net-next-20261219' of https://codeberg.org/linux-nfc/linux
      Merge tag 'linux-can-next-for-7.5-20261218-2' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge tag 'for-net-next-2026-12-18' of git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next
      Merge tag 'linux-can-drivers-next-for-7.5-20261218' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge branch 'netconsole-give-the-console-of-each-target-a-unique-name'
      Merge tag 'linux-can-next-for-7.5-20261215' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge branch 'net-qualcomm-rmnet-update-mtu-handling-during-format-changes'
      Merge branch 'vsock-test-fix-three-bugs-in-vsock_io_uring_server'
      Merge branch 'net-mlx5-add-controller-number-to-sf-and-vf-phys_port_name'
      Merge branch 'mptcp-misc-fixes-for-v7-5-rc0'
      Merge branch 'net-enetc-add-i-mx952-netc-v4-6-support'
      Merge branch 'veth-recover-a-stalled-txq-with-dev_watchdog'
      Merge branch 'tcp-tsecr-of-acks-sent-by-a-request-socket'
      Merge branch 'net-sched-sch_fq_pie-add-per-flow-class-statistics'
      Merge branch 'net-sched-do-not-commit-a-change-that-fails'
      Merge branch 'ipv4-do-not-let-rtm_getroute-replies-carry-a-stale-skb-dev'
      Merge branch 'net-ethernet-mtk_eth_soc-fix-the-ppe-s-flow-accounting-setup'
      Merge branch 'net-sgi-ioc3-eth-two-changes-for-the-ioc3-on-sgi-ip35-machines'
      Merge branch 'bnxt_en-ring-accounting-fixes'
      Merge branch 'net-stmmac-introduce-xdp-rx-multi-buff-support'
      Merge branch 'net-stmmac-xgmac-deliver-external-timestamp-events'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net

Jamal Hadi Salim (9):
      net/sched: cls_api: drop the filter reference on a failed delete notification
      net: neighbour: skip the stale dst lookup for a redirected skb
      net/sched: validate the size table before a qdisc change
      net/sched: unbind class filters only after a successful delete
      net/sched: cls_fw: publish the head only after the filter is added
      net/sched: sch_fq: validate a change before committing it
      net/sched: sch_fq_pie: validate a change before committing it
      net/sched: sch_gred: validate a change before committing it
      net/sched: taprio: commit per-TC max-sdu and fp only with the schedule

James Clark (8):
      dt-bindings: net: ti,k3-am654-cpts: add ti,gtc-push
      net: ethernet: ti: am65-cpts: wait after each event FIFO pop
      net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
      dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
      net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
      net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
      net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
      net: stmmac: xgmac: enable the timestamp interrupt for external timestamps

James Hilliard (2):
      net: stmmac: rebuild VLAN priority steering when filters change
      net: stmmac: preserve RX checksum capability when offload is disabled

James Sawyer (2):
      ip_tunnel: handle a tunnel MTU below IPV6_MIN_MTU like sit
      ipv6: do not confirm the neighbour on ICMPv6 PMTU updates

Jamie Bainbridge (1):
      sctp: improve memory allocation patterns

Jared Huang (1):
      wifi: mt76: mt7925: add 5.9G channel list and last batch size for sar update

Jason Perlow (1):
      Bluetooth: btbcm: Add entries for BCM4364B3 UART Bluetooth

Jedrzej Jagielski (5):
      net/sched: cls_u32: fix linked hash table refcount leak
      net/sched: cls_u32: remove erroneous refcount_inc()
      net/sched: cls_u32: don't remove old HW rule on failed knode replace
      net/sched: cls_u32: feed u32_replace_hw_knode() with correct set of flags
      selftests: tc-testing: add u32 skip_sw test

Jeff Chen (6):
      wifi: nxpwifi: add P2P mode configuration command
      wifi: nxpwifi: add P2P interface combinations and frame handling
      wifi: nxpwifi: enable P2P interface creation and role switching
      wifi: nxpwifi: add RF test mode support
      wifi: nxpwifi: add RF test mode TX commands
      wifi: nxpwifi: add RF test mode HE trigger based TX commands

Jeff Hsu (1):
      wifi: mt76: mt7925: do not reset WPDMA before stopping NAPI on reset

Jeff Johnson (4):
      wifi: ath10k: Add Loic Poulain as maintainer
      wifi: ath12k: use str_enable_disable() in mac.c
      wifi: ath12k: Use bare functions for ath12k_hw_params::wmi_init
      wifi: ath12k: remove gfp parameter from internal dbring APIs

Jens Axboe (2):
      net: qrtr: tun: honor IOCB_NOWAIT on read
      net: qrtr: tun: report the file as writable in poll

Jens Emil Schulz Østergaard (23):
      net: dsa: add tag driver for LAN9645X
      dt-bindings: net: dsa: add Microchip LAN9645x switch
      net: dsa: lan9645x: add autogenerated register macros
      net: dsa: lan9645x: add basic dsa driver for LAN9645X
      net: sparx5: add l3 routing registers
      net: sparx5: add L3 router legs
      net: sparx5: keep router legs in sync with the bridge
      net: dsa: lan9645x: add the analyzer event register
      net: dsa: lan9645x: add vlan support
      net: dsa: lan9645x: add mac table integration
      net: dsa: lan9645x: add mdb management
      net: dsa: lan9645x: add bridge support
      net: dsa: lan9645x: add port statistics
      net: microchip: vcap: fix rule move for rules of coprime size
      net: microchip: vcap: rate limit the messages of a full VCAP
      net: microchip: vcap: index rule ids with an xarray
      net: microchip: vcap: add lpm vcap to autogen vcap api
      net: microchip: vcap: make vcap actionset decoding type_id aware
      net: microchip: vcap: add vcap_val_add_rule() and LPM debugfs output
      net: sparx5: vcap: add lpm vcap implementation
      net: sparx5: track IPv4 and IPv6 FIB entries
      net: sparx5: trap tracked FIB entries to the CPU
      net: sparx5: report the offload state of trapped routes

Jeremy Dean Clifton (1):
      Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL links

Jesper Dangaard Brouer (4):
      sfc: fix core_txq mapping with efx_separate_tx_channels
      sfc/siena: fix core_txq mapping with efx_separate_tx_channels
      net: sched: limit dev_watchdog() scan to real_num_tx_queues
      net: sched: add timeout count to NETDEV WATCHDOG message

Jia Jia (3):
      vsock/virtio: split socket lookup from locked RX processing
      vsock: factor out connected socket matching
      vsock/virtio: amortize RX socket locking for stream packets

Jiale Yao (30):
      wifi: ath11k: Reject short management RX frames
      wifi: mt76: mt7603: validate MCU response length
      wifi: mt76: mt7915: validate MCU response lengths
      wifi: mt76: mt7915: validate MURU statistics response
      wifi: mt76: mt7915: validate EEPROM response length
      wifi: mt76: mt7915: validate free-block response length
      wifi: mt76: mt7915: validate channel MIB response length
      wifi: mt76: mt7915: validate RX rate response length
      wifi: mt76: mt7915: validate WED TX statistics response
      wifi: mt76: mt7915: validate RF register response length
      wifi: mt76: mt7996: clamp VHT/HE beamforming NSS
      wifi: mt76: mt7996: clamp EHT beamforming NSS
      wifi: mt76: mt7921: validate MCU response lengths
      wifi: mt76: mt7921: validate EEPROM response length
      wifi: mt76: mt7921: validate TX power response length
      wifi: mt76: mt7921: validate testmode query response
      wifi: mt76: mt7925: validate MCU response lengths
      wifi: mt76: mt7925: validate register query response
      wifi: mt76: mt7925: validate EEPROM response length
      wifi: mt76: mt7925: validate temperature response length
      wifi: mt76: mt7925: validate TX power response length
      wifi: mt76: mt7925: validate radio status response
      wifi: mt76: mt792x: bound firmware release-info parsing
      wifi: mt76: mt7996: validate MCU response lengths
      wifi: mt76: mt7996: validate EEPROM response lengths
      wifi: mt76: mt7996: validate free-block response length
      wifi: mt76: mt7996: validate channel MIB response length
      wifi: mt76: mt7996: validate temperature response length
      wifi: mt76: mt7996: validate RF register response length
      wifi: mt76: mt7996: stop radios after add failure

Jiaxin Li (1):
      wifi: rtl818x: rtl8180: reject RX frames longer than MAX_RX_SIZE

Jiayi Zhang (4):
      6lowpan: don't take RTNL in the short_addr debugfs getter
      net: use RCU_INIT_POINTER() to clear sk->sk_wq in sock_orphan()
      net/smc: close non-accepted sockets without holding the listen lock
      ieee802154: read the socket state under the socket lock in dgram_sendmsg()

Jiayuan Chen (20):
      ipv6: restrict gc_elasticity to 31
      ipv4: fix shift-out-of-bounds in ip_rt_send_redirect()
      ipv6: restrict mld_qrv to 255
      ipv4: restrict igmp_qrv to 255
      net: restrict message_cost and message_burst to non-negative values
      net: dropreason: add SKB_DROP_REASON_FRAG_MEM_LIMIT
      inet: frags: annotate data-races around fqdir->timeout and fqdir->max_dist
      ipv6: annotate data-races around icmpv6 reply sysctls
      mptcp: annotate data-races around pernet sysctls
      rds: annotate data-races around core rds sysctls
      net/smc: annotate data-races around smc sysctls
      netdevsim: add TLS device offload emulation
      selftests: drv-net: run tls_hw_offload on netdevsim
      net: xdp: fix generic XDP on skbs without an Ethernet header
      tcp: rstreason: introduce SK_RST_REASON_TCP_LISTEN_OVERFLOW
      tcp: drop SKB_DROP_REASON_TCP_OLD_ACK
      tcp: make tcp_timewait_state_process() drop monitor friendly
      netkit: Add software tx timestamping
      netfilter: conntrack: annotate data-races around conntrack sysctls
      netfilter: conntrack: annotate data-races around timeout and tcp sysctls

Jie Gan (1):
      .mailmap: add entries for Jie Gan

Jie Gu (1):
      net: phy: dp83822: add EDPD support for DP83826

Jie Zhang (1):
      mailmap: add entry for Jie Zhang

Jiebin Sun (1):
      net: dst: avoid false sharing between tclassid and __rcuref

Jijie Shao (4):
      net: hns3: fix vector resource leak in hns3_nic_alloc_vector_data
      net: hns3: fix page_pool leak in hns3_alloc_ring_memory error path
      net: hns3: fix interface stuck after OOM with full hardware rx queue
      net: hns3: fix use-after-free in debugfs read during reset/unload

Jin Li (1):
      selftests: net: forwarding: replace bash brace expansion with seq

Jingjing Xu (8):
      selftests: net: cmsg_sender: retain the resolved address family
      selftests: net: udpgso_bench_tx: honor CPU zero in the affinity option
      selftests: net: py: close the wait pipe after reaping a command
      selftests: net: py: preserve existing namespaces on creation failure
      selftests: net: py: report namespace entry and restoration failures
      selftests: net: report SO_RCV test failures to the runner
      selftests: net: enable receive metadata independently of its value
      selftests: net: cover zero receive mark and priority

Jingyi Sun (1):
      net: phy: micrel: avoid 32-bit truncation in lan8841_rxtstamp()

Jinjie Ruan (1):
      net: hinic: Zero-initialise the VLAN filter request

Jiri Peska (1):
      selftests: netfilter: add UDP flowtable offload test

Jisheng Zhang (3):
      net: stmmac: Disable checksum insertion for XDP frame TX
      dt-bindings: net: Add Synaptics SL2610 DWMAC
      net: stmmac: Add glue layer for Synaptics SL2610 SoC

Joas Antonio dos Santos (1):
      ieee802154: atusb: complete each transmitted frame only once

Joe Damato (8):
      selftests: drv-net: uso: check datagram sizes at the receiver
      selftests: drv-net: uso: add small MSS variants
      net/mlx4: factor VLAN parsing into mlx4_en_prep_vlan()
      net/mlx4: factor csum flags into mlx4_en_csum_flags()
      net/mlx4: factor HW loopback DMAC into mlx4_en_set_loopback_dmac()
      net/mlx4: track whether a TX doorbell is pending
      net/mlx4: flush pending doorbell when dropping a TX skb
      bnxt_en: Re-arm the NQ after a netpoll poll

Johan Hovold (1):
      net: tn40xx: avoid early firmware node release

Johannes Berg (115):
      wifi: mac80211: replace ieee80211_iter_keys_rcu()
      wifi: cfg80211: support C/B/I/GTK per AP in client modes
      wifi: mac80211: clarify per-STA GTK handling code/docs
      wifi: mac80211: use per-STA GTK in client mode
      wifi: mac80211: allow drivers to install AP GTK on STA
      wifi: mac80211: remove lookup_key() dead code
      wifi: mac80211: unify key finding/installation
      wifi: mac80211: refactor tailroom needed checks
      wifi: mac80211: remove wrong unit from TTLM buffer define
      wifi: mac80211: add and use ieee80211_tu_to_ktime()
      wifi: mac80211: expose link STA TX bandwidth in debugfs
      wifi: mac80211: parse and validate UHR parameters update
      wifi: mac80211: refactor UHR code from AP channel determination
      wifi: mac80211: refuse bad UHR parameter update element
      wifi: mac80211: don't apply NPCA/DBE while being disabled
      wifi: mac80211: mlme: refactor ieee80211_config_bw() output
      wifi: mac80211: track APs UHR DBE capabilities
      wifi: ieee80211: check DUO in UHR operation size
      wifi: ieee80211: fix reconfiguration MLE size check
      wifi: ieee80211: fix MAPC element name
      wifi: mac80211: fix UHR Mode Change Tuples
      wifi: mac80211: avoid using dialog token 0
      wifi: mac80211: remove .config method requirement
      wifi: mac80211: handle missing tailroom in SW crypto
      wifi: mac80211: don't synchronize for key tailroom
      wifi: mac80211: simplify tailroom accounting
      wifi: mac80211: don't reserve tailroom for all keys
      wifi: mac80211: free keys asynchronously
      wifi: mac80211: remove force_synchronize from ieee80211_free_keys()
      wifi: mac80211: check for AID assignment issues
      wifi: ieee80211: correct UHR link reconf response
      wifi: ieee80211: remove struct ieee80211_smd_info
      wifi: mac80211: mlme: partially handle UHR updates
      wifi: mac80211: rename ieee80211_sta_activate_link()
      wifi: mac80211: clarify station link handling
      wifi: mac80211: clarify change_vif_links() documentation
      wifi: mac80211: add link_sta::link_conf pointer
      wifi: mac80211: add sta_info_alloc_with_links()
      wifi: mac80211: track sta->active_links
      wifi: mac80211: use sta->active_links in for_each_sta_active_link()
      wifi: mac80211: refactor link handling
      wifi: mac80211: factor out ieee80211_mgd_reset_ap_state()
      wifi: mac80211: expose MLME functions
      wifi: define SMD Transition frame formats
      wifi: mac80211: parse SMD BSS Transition Parameters element
      wifi: mac80211: implement MLE first-profile inheritance
      wifi: mac80211: pass assoc_data to link config
      wifi: mac80211: move assoc request elems into assoc data
      wifi: mac80211: move flush fallback into drv_flush_sta()
      wifi: mac80211: add and use sta_from_pub()
      wifi: mac80211: debugfs: show TX BA size in agg_status
      wifi: mac80211: debugfs: allow sending blockack request
      wifi: cfg80211: move valid_links update into link release
      wifi: mac80211: limit non-MLO STA to EHT
      wifi: mac80211: always limit TX BA buffer size
      wifi: mac80211: batch RCU sync when stopping TX BA sessions
      wifi: cfg80211: free scan requests after RCU grace period
      wifi: mac80211: don't synchronize RCU on scan completion
      wifi: cfg80211: add wiphy_rcu_work
      wifi: mac80211: asynchronously start TX BA sessions
      wifi: mac80211: asynchronously stop TX BA sessions
      wifi: mac80211: destroy AP stations asynchronously
      wifi: brcmsmac: remove unused wlc_info_dbg variable
      wifi: cfg80211: clean up unused/set reg_num_devs_support_basehint
      wifi: qtnfmac: register regulatory before wiphy
      wifi: ath11k: register regulatory before wiphy
      wifi: ath12k: register regulatory before wiphy
      Revert "wifi: iwlwifi: mld: Move regulatory domain initialization"
      wifi: cfg80211: fix regdomain vs. wiphy registration
      wifi: cfg80211: enable context analysis
      wifi: mac80211: enable context analysis
      wifi: mac80211: remove redundant RCU critical sections
      wifi: virtual: enable context analysis
      wifi: cfg80211: add APIs for SMD transition
      wifi: nl80211: avoid double wdev_put()
      Merge tag 'nxpwifi-next-2026-11-06' of https://github.com/nxp-upstream/nxpwifi-next
      Merge tag 'ath-next-20261118' of git://git.kernel.org/pub/scm/linux/kernel/git/ath/ath
      MAINTAINERS: mark purelifi pflxlc driver orphan
      Merge tag 'rtw-next-2026-11-23' of https://github.com/pkshih/rtw
      wifi: mac80211: use constant-time comparison for AES-SIV MAC
      Merge tag 'mm81x-next-2026-11-25' of https://github.com/MorseMicro/linux-wireless
      Merge tag 'mt76-next-2026-11-24' of https://github.com/nbd168/wireless
      wifi: qtnfmac: remove the driver
      Merge tag 'ath9k-pending/2026-12-07' of https://git.kernel.org/pub/scm/linux/kernel/git/toke/ath9k-pending
      Merge tag 'iwlwifi-fixes-2026-12-08' of https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/iwlwifi-next
      Merge tag 'rtw-2026-12-09' of https://github.com/pkshih/rtw
      Merge tag 'rtw-next-2026-12-10' of https://github.com/pkshih/rtw
      Merge tag 'ath-next-20261214' of git://git.kernel.org/pub/scm/linux/kernel/git/ath/ath
      Merge tag 'mm81x-next-2026-12-15' of https://github.com/MorseMicro/linux-wireless
      MAINTAINERS: random drivers are "Odd Fixes"
      Merge tag 'nxpwifi-next-20261216' of https://github.com/nxp-upstream/nxpwifi-next
      wifi: iwlwifi: mld: request per-STA GTKs for the AP
      wifi: iwlwifi: partially enable context analysis
      wifi: iwlwifi: load external FSEQ if present/needed
      wifi: iwlwifi: mld: enable context analysis
      wifi: iwlwifi: mvm: enable context analysis
      wifi: iwlwifi: dvm: enable context analysis
      wifi: iwlwifi: mei: enable context analysis
      wifi: iwlwifi: enable 2x LDPC TX support
      wifi: iwlwifi: mvm: don't take RTNL for NVM/INIT ucode
      wifi: iwlwifi: mld: don't take RTNL for NVM/INIT ucode
      wifi: iwlwifi: mld: unify SCD command flags check
      wifi: iwlwifi: fw: api: update BAID modify API
      wifi: iwlwifi: fw: api: update key API
      wifi: iwlwifi: pcie: release partial allocation page
      wifi: iwlwifi: mld: use link_sta->link_conf
      wifi: iwlwifi: mld: fix 2 MHz narrow RU checks
      wifi: iwlwifi: mld: use wiphy-locked debugfs for reads
      wifi: iwlwifi: mld: don't buffer wiphy-locked debugfs reads
      wifi: iwlwifi: mld: enable DPS/NPCA only from debugfs
      wifi: iwlwifi: mld: add a stricter fw-link lookup variant
      wifi: iwlwifi: mld: handle EMLSR failures in UHR
      Merge tag 'iwlwifi-next-2026-12-17' of https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/iwlwifi-next
      MAINTAINERS: remove quantenna qtnfmac entry again
      wifi: cfg80211: fully validate IR relaxation

John Audia (2):
      net: pse-pd: realtek-pse-mcu: add RTL8238C device ID
      net: phy: mediatek: add LED polarity support for MT7988

John Crispin (1):
      dt-bindings: net: airoha: add AN7589 MDIO controller

John Macias (1):
      wifi: cfg80211/mac80211: apply HE OBSS PD settings on beacon update

John-Michael Mulesa (2):
      net: phy: realtek: rename the 0x001cc862 PHY to RTL8251BE
      net: phy: realtek: add support for the RTL8251B 5Gbps PHY

Johnson Tsai (1):
      wifi: rtw89: add firmware-assisted regulatory domain learning

Jon Maxwell (1):
      net: mana: Clamp the recorded RX queue in mana_select_queue()

Jonas Köppeler (1):
      net/sched: sch_cake: fix unintended tin override with cake_mq

Jose Ignacio Tornos Martinez (1):
      wifi: ath12k: fix wrong register read for RU start index of 80_3 segment

Josef Bacik (19):
      net: skbuff: make skb_copy_and_csum_bits() report unreadable frags
      net: skbuff: add skb_checksum_full() that reports failure
      net: skbuff: fail checksum validation when the skb can't be checksummed
      net: skbuff: fail segmentation when a segment can't be checksummed
      net: skbuff: drop hw csum if trim can't checksum tail
      net: skbuff: add skb_crc32c_full() that reports failure
      net: skbuff: let skb_zerocopy() copy a short skb without head_frag
      net: skbuff: make skb_try_coalesce()'s len unsigned
      net: skbuff: reject data_len > len in copy_and_csum_dev
      net: skbuff: reject a negative length in skb_copy_and_csum_bits()
      net: skbuff: don't run off frag_list in skb_segment()
      net: test the skb layouts skb_segment() refuses
      xen-netfront: don't BUG() when skb_copy_bits() fails in bounce_skb()
      net/tls: don't BUG() on leftover length in __skb_nsg()
      net: update comments that still describe the skb BUG_ON()s
      mptcp: pm: work on a copy of the received RM_ADDR list
      mptcp: pm: don't drop an RM_ADDR behind a pending one
      mptcp: pm: don't drop an RM_ADDR because of an ADD_ADDR
      mptcp: pm: kernel: don't count signal+subflow ID 0 endp

Josef Schlehofer (15):
      wifi: rtw88: 8822b: Relax ETSI EDCCA threshold on 2.4 GHz
      wifi: mt76: allow LEDs with only brightness_set_blocking
      wifi: mt76: mt7925: add LED support for USB adapters
      net: mvneta: lift the per-queue TX rate limits
      net: mvneta: fix the removal of the mqprio offload
      net: mvneta: check the TX queue range of an mqprio offload
      net: mvneta: keep the TX rate limits across open and MTU change
      net: mvneta: validate an mqprio setup before applying it
      net: mvneta: serve the TX queues in weighted round robin
      wifi: rtw89: debug: fix diag_mac crash
      wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band
      wifi: rtw89: fix 6 GHz peer rate lookup
      wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
      wifi: rtw89: share HE and EHT capabilities with P2P interfaces
      wifi: rtw89: allow AP mode on 6 GHz

Joseph Telaak (3):
      dt-bindings: net: dsa: lantiq,gswip: add reset-gpios
      net: dsa: mxl-gsw1xx: reset the switch through reset-gpios
      net: dsa: b53: mirror CPU-bound frames to port 5 when port 8 is unused

João Silva (1):
      netfilter: flowtable: do not clear the offload bit twice

Julian Braha (1):
      wifi: rtlwifi: remove dead halbtc8822bwifionly.c and header

Julius Bairaktaris (2):
      net: phylink: fix function name in phylink_replay_link_end() kernel-doc
      ipmr: do not drop GSO packets that fit the MTU after segmentation

Junlin Li (1):
      net: phy: microchip_rds_ptp: remove matched rx_ts entry under rx_ts_lock

Junyang Han (3):
      dinghai: add firmware version check and RISC-V readiness polling
      dinghai: add MSI-X interrupt pools
      dinghai: add async event queue for firmware notifications

Junyoung Jang (1):
      net/sched: sch_choke: fix skb leak on packet ring wrap

Jérémy Jean (3):
      net: qualcomm: rmnet: bound TX aggregates on byte-limit update
      net: qualcomm: rmnet: avoid stale VND access on TX drop
      net: qualcomm: rmnet: fix TX aggregation teardown race

Kalpesh Solanki (4):
      wifi: rtw88: pci: Add DMI quirk for HP Laptop 15s-fr5xxx
      wifi: rtw88: clear RTW_FLAG_RESTARTING on stop and start failure
      wifi: rtw88: skip already reset station in rtw_sta_remove()
      wifi: rtw88: ps: trigger firmware recovery only after consecutive LPS leave failures on PCI

Kang Yang (1):
      mailmap: add entry for Kang Yang

Karl Mehltretter (1):
      docs: xfrm: Fix the two aevent sysctl paths

Karthikeyan Periyasamy (2):
      .mailmap: add entries for Karthikeyan Periyasamy
      wifi: ath12k: Avoid using dev inside the HAL object

Kenny Hsieh (1):
      mctp i2c: fix double free of midev on netdev register failure

Kerem KIRMACI (1):
      ptp: Create debugfs root before registering posix clock

Kevin Dewald (1):
      Bluetooth: MGMT: Send Connection Subrate on LE connection and update

Khan Zhao (3):
      vsock/test: fix buffer overflow
      vsock/test: handle readv errors and EOF
      vsock/test: close accepted socket in vsock_io_uring_server()

Kim Wooseok (1):
      wifi: rtl8xxxu: isolate the USB register buffer from CPU state

Kiran K (13):
      Bluetooth: btintel: check FIPS status before firmware download
      Bluetooth: btintel_pcie: Add LOG_MASK parsing from debug INI
      Bluetooth: btintel_pcie: Add TX/RX packet dumps under LOG_MASK
      Bluetooth: btintel_pcie: Add alive interrupt logging under LOG_MASK
      Bluetooth: btintel_pcie: Add Sx transition logging under LOG_MASK
      Bluetooth: btintel_pcie: Add MAC access logging under LOG_MASK
      Bluetooth: btintel_pcie: Add target memory read logging under LOG_MASK
      Bluetooth: btintel_pcie: Gate mailbox logging behind LOG_MASK
      Bluetooth: btintel_pcie: Reject user coredump until firmware is operational
      Revert "Bluetooth: btintel_pcie: sync mbox tlv parsing with GP0 alive interrupt"
      Bluetooth: btintel_pcie: Serialize doorbell writes and target reads
      Bluetooth: btintel_pcie: Serialize MAC access requests
      Bluetooth: btintel_pcie: Fix RX hdev publication race

Koral Ilgun (1):
      netfilter: nft_flow_offload: do not offload multicast

Kordian Chmielewski (7):
      wifi: brcmfmac: msgbuf: count tx status only for the current flowring
      net: dsa: bcm_sf2: raise BCM4908 egress queue flow control thresholds
      net: dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used
      net: bcm4908_enet: keep the RX buffer when the refill fails
      net: bcm4908_enet: keep the RX buffers when the RX channel does not stop
      net: bcm4908_enet: fail open() when the RX ring cannot be filled
      net: bcm4908_enet: use netdev_alloc_frag() when open() fills the RX ring

Kory Maincent (1):
      net: pse-pd: fix bogus budget evaluation strategy check in IRQ handler

Krystian Kaniewski (3):
      net/sched: taprio: reject software schedules that overflow their timestamps
      net/sched: taprio: prevent cycle time extension overflow
      net/sched: taprio: do not replay missed entries in advance_sched()

Krzysztof Kozlowski (6):
      net: ipa: Drop unused qmi_elem_info arrays
      wifi: ath10k: Drop unused qmi_elem_info arrays
      dt-bindings: can: renesas,rcar-canfd: Restrict resets in top-level
      net: stmmac: eic7700: Use syscon_regmap_lookup_by_phandle_args
      dt-bindings: net: dsa: nxp,sja1105: Properly apply ports up to 11th port
      dt-bindings: net: dsa: Flag unexpected ethernet ports

Kuan-Chung Chen (3):
      wifi: rtw89: pci: reclaim TXBD before fully draining
      wifi: rtw89: 8922d: enable dynamic antenna gain
      wifi: rtw89: phy: fix antenna gain unit in debug output

Kuniyuki Iwashima (18):
      psp: Check pas->tx.spi in psp_sk_overhead().
      tcp: Subtract psp_sk_overhead() in __tcp_mtu_to_mss() and tcp_mss_to_mtu().
      net: Shrink skc_reuse:4 to 2 bits.
      tcp: Don't call tcp_update_recv_tstamps() if not needed.
      mptcp: Don't call tcp_update_recv_tstamps() if not needed.
      selftests: landlock: Replace MSG_OOB with O_ASYNC+F_SETSIG.
      selftests: bpf: sockmap: Remove AF_UNIX MSG_OOB test case.
      selftests: af_unix: Remove MSG_OOB tests.
      af_unix: Remove MSG_OOB.
      tcp: Refactor the first loop in tcp_collapse().
      tcp: Don't collapse high density skb.
      tcp: Stop collapsing if not bloated.
      tcp: Skip collapsing if collapsed skb is less-dense.
      tcp: Allocate all new skb before collapsing.
      tcp: Batch memory accounting in tcp_collapse().
      selftest: packetdrill: Add test for tcp_collapse().
      tcp: Don't call fl6_update_dst() for non-NULL dst in inet6_csk_route_req().
      tcp: Initialise sk->sk_user_frags with XA_FLAGS_LOCK_BH.

Kyle Pepper (3):
      Bluetooth: request LE data length for MT7922
      Bluetooth: L2CAP: Restrict LE credits to connected CoCs
      Bluetooth: L2CAP: Keep credits from completing security upgrades

Kyle Stanfield (1):
      rust: net: phy: mark trivial C wrappers as inline

Kyuwon Cho (10):
      net: openvswitch: don't WARN on a non-IP packet that needs fragmenting
      bonding: keep non-Ethernet slaves out of 802.3ad bonds
      ipv6: keep the prefix route of an address with an infinite lifetime
      netdevsim: fix the inverted queue count check in flow control
      sctp: fail the association when the INIT-ACK cannot be processed
      net: openvswitch: read timeout identities with rcu_access_pointer()
      macsec: reject lower device type changes
      net: mpls: clear inner_protocol when mpls_forward() pops the last label
      mptcp: pm: keep port-specific endpoints from becoming ID 0
      mptcp: pm: reset MPC endpoint ID after flush

Lachlan Hodges (10):
      wifi: mac80211: include freq offset when comparing frequencies
      wifi: mac80211: remove ieee80211_rx_beacon_freq_valid
      wifi: mm81x: don't rewrite MCS0 rate entries to MCS10
      wifi: mm81x: use the default mac80211 TCP pacing shift
      wifi: mm81x: use guard(rcu)() over scoped_guard()
      wifi: mm81x: use the BCF size advertised by the firmware
      wifi: mm81x: support v57 firmware
      wifi: mm81x: drop probe requests received off channel
      MAINTAINERS: wifi: add git tree for mm81x driver
      wifi: mm81x: zero initialise mmrc rate tables

Lad Prabhakar (19):
      net: dsa: rzn1-a5psw: Fix LK_LEARNCOUNT write mode encoding
      net: dsa: rzn1-a5psw: Fix VLANTransmitted counter offset
      net: dsa: rzn1-a5psw: Fix MDIO clock divider calculation
      net: dsa: rzn1-a5psw: Set driver data in probe
      net: dsa: tag_rzn1_a5psw: Drop redundant ETH_P_DSA_A5PSW definition
      net: dsa: tag_rzn1_a5psw: Fix RZ/N1 tagger module alias
      net: dsa: tag_rzn1_a5psw: Add RZ/T2H ETHSW tag protocol support
      net: pcs: rzn1-miic: Select ETHSW port speed through SWCTRL
      dt-bindings: net: dsa: renesas,rzn1-a5psw: Reject the "ports" node
      dt-bindings: net: dsa: renesas,rzn1-a5psw: Limit port reg values
      dt-bindings: net: dsa: renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW support
      net: dsa: rzn1-a5psw: Add support for optional reset control
      net: dsa: rzn1-a5psw: Add support for optional timestamp clock
      net: dsa: rzn1-a5psw: Make use dev_err_probe()
      net: dsa: rzn1-a5psw: Get switch configuration from OF data
      net: dsa: rzn1-a5psw: Add fixed frame length workaround for management port
      net: dsa: rzn1-a5psw: Get register layout from OF data
      net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
      net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch

Lee Jones (10):
      wifi: mac80211: ignore PM bit in non-bufferable MMPDUs
      wifi: mac80211: send wake nullfunc when TIM bit is set while awake
      Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
      Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
      Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
      Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
      Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
      Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
      Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
      Bluetooth: hci_qca: Cancel memdump work items in qca_close()

Leonardo Costa (4):
      phy: ti: gmii-sel: Add 10GBASE-R mode for J784S4
      net: ethernet: ti: am65-cpsw: Add 10GBASE-R support
      net: ethernet: ti: am65-cpsw: Add PCS for 10GBASE-R ports
      net: ethernet: ti: am65-cpsw: Enable 10GBASE-R/XFI mode for J784S4 CPSW9G

Lewis O'Flynn (1):
      wifi: cfg80211: use self-managed regd after user hint

Li RongQing (3):
      af_unix: Fix wrong socket tested in the symmetric half of unix_state_lock_cmp_fn().
      mlx5: Propagate data direct notifier registration errors
      ice: Reject short IEEE App TLV before the length subtraction

Liam Smith (4):
      ipv4: add FIB_LOOKUP_REPORT_MISS
      ipv4: restrict on-link fallback to lookup misses
      selftests: net: test restricted on-link fallback
      ipv4: replace obsolete routing comment

Lianjie Wang (4):
      virtio_net: reject stats replies for queues outside the request
      virtio_net: zero the stats reply buffer
      virtio_net: keep reads of stats records within the reply buffer
      virtio_net: report a failed stats command as an error

Lin Jiapeng (2):
      net/sched: sch_qfq: bound backward slot rotation
      net: mpls: clear stale inner state on pop

Lin Lei (1):
      mptcp: exclude MSG_PEEK from receive buffer autotuning

Lingfei Cheng (1):
      net: atlantic: unregister hwmon before freeing netdev

Linkui Xiao (7):
      devlink: param: do not dereference a missing param item
      devlink: sb: do not dereference a missing shared buffer
      l2tp: bump tunnel stats before dropping the session reference
      net/sched: act_gact: size TCA_GACT_PROB unconditionally
      net/sched: act_vlan: size push_eth in get_fill_size
      netlabel: fix duplicate IPv4 entries in the staticlist dump
      netlabel: fix a race in netlbl_unlhsh_condremove_iface()

Linus Lüssing (1):
      batman-adv: uapi: add note/clarification on access of reserved bytes/bits

Linus Walleij (4):
      dt-bindings: net: wireless: brcm,bcm4329-fmac: Describe the MAC address
      net: dsa: realtek: rtl8366rb: Move VLAN handling into the driver
      dt-bindings: bluetooth: brcm: Allow a platform BD address
      Bluetooth: hci_bcm: Prefer a valid platform BD address

Liu Changjie (4):
      dt-bindings: can: flexcan: document the SpacemiT K1 controller
      can: flexcan: use 32-bit writes to initialize ECC RAM
      can: flexcan: add support for SpacemiT K1 CAN0
      can: flexcan: document SpacemiT K1 hardware features

Loic Poulain (7):
      Bluetooth: hci_qca: Set 'bt_en_available' from pwrseq controllability
      Bluetooth: hci_qca: Embed bt_power in struct qca_serdev
      Bluetooth: hci_qca: Support QCA2066 on M.2 connector via pwrseq
      Bluetooth: hci_qca: Flatten struct qca_power into struct qca_serdev
      dt-bindings: connector: pcie-m2-e: Add vendor LGA connector compatible
      net: wwan: wwan_hwsim: fix UAF on concurrent destroy writes
      net: wwan: core: don't expose ports before their driver is ready

Lorenzo Bianconi (9):
      net: stmmac: keep est_lock across PTP clock adjustment
      net: airoha: update stats on flow deletion
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: selftests: program the RX filter synchronously
      net: stmmac: keep RXC running while accessing VLAN registers
      net: stmmac: remove software VLAN tag stripping
      net: xdp: add xdp_buff_shrink_tail() helper
      net: xdp: add __xdp_return_buff() helper
      net: stmmac: rework stmmac_rx to support XDP rx multi-buff

Louis-Alexis Eyraud (10):
      dt-bindings: net: mediatek-dwmac: fix unit in rx/tx delay property description
      dt-bindings: net: mediatek-dwmac: deprecate rx/tx delay vendor properties
      dt-bindings: net: mediatek-dwmac: add support for MT8189 SoC
      net: stmmac: mediatek: simplify TX/RX delay handling in mt8195_set_delay
      net: stmmac: mediatek: simplify TX/RX delay handling in mt2712_set_delay
      net: stmmac: mediatek: use standard internal delay properties
      net: stmmac: mediatek: add RX/TX delay stage divider in platform data
      net: stmmac: mediatek: add PERI_ETH_CTRLx register offset in platform data
      net: stmmac: mediatek: add support for TX clock output enable feature
      net: stmmac: mediatek: add support for MT8189 SoC

Luca Weiss (1):
      nfc: st-nci: Use print_hex_dump_debug() in NDLC_DUMP_SKB()

Lucas Tanure (5):
      dt-bindings: net: amlogic,meson-dwmac: list the compatible combinations
      dt-bindings: net: add amlogic,t7-dwmac
      net: stmmac: dwmac-meson8b: add support for the Amlogic T7
      net: stmmac: dwmac-meson8b: follow the generic RGMII delay rules on the T7
      dt-bindings: net: amlogic,g12a-mdio-mux: add the T7 compatible

Lucas Zampieri (1):
      wifi: rtw89: usb: shorten the RX aggregation hold on RTL8852CU over USB 3

Luiz Augusto von Dentz (20):
      Bluetooth: hci_event: Disconnect if the encryption key size is not valid
      Bluetooth: L2CAP: Fix deferred LE channels being disconnected once accepted
      Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
      Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
      Bluetooth: L2CAP: Don't offer deferred channels before security is met
      Bluetooth: btintel_pcie: Allow COMPILE_TEST without ACPI
      Bluetooth: Add initial support for HDT PHY
      Bluetooth: ISO: Add extended QoS with the HDT rates
      Bluetooth: Add initial support for EKS
      Bluetooth: L2CAP: Add MIC length validation for HDT PHY
      Bluetooth: Add HCI_OP_LE_SET_HDT_DEFAULT_PARAMS support
      Bluetooth: Add EKS Opportunistic Encryption support
      Bluetooth: hci_event: Fix not emitting Device Connected event
      Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
      Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
      Bluetooth: btintel_pcie: Restore the controller after failed PCI resets
      Bluetooth: hci_sync: Preserve errors enabling legacy advertising
      Bluetooth: hci_sync: Cache legacy advertising data after success
      Bluetooth: MGMT: Update the controller on discoverable timeout
      Bluetooth: btintel_pcie: Decide SETUP_DONE under reset_gate_lock

Luka Gejak (4):
      wifi: rtw88: sdio: reject oversized RX packets
      wifi: rtw88: 8723b: don't set channel_invalid in query_phy_status()
      wifi: rtw88: 8723b: always report a single spatial stream
      wifi: rtw88: fix coexistence setup for 5 GHz authentication

Lukas Stockmann (1):
      net: dsa: lan9303: add LAX9303 dev id

Maciej Fijalkowski (20):
      selftests/bpf: drop the test_progs AF_XDP wrapper
      selftests: net: add a generic rule for BPF skeletons
      selftests: xsk: move the AF_XDP test suite to selftests/net
      selftests: net: move xdp_hw_metadata from selftests/bpf
      selftests: xsk: drop asm/barrier.h to fix the riscv build
      selftests: xsk: fix the stack overrun in is_adjust_tail_supported()
      selftests: xsk: factor endpoint work out of pthread wrappers
      selftests: xsk: size the TX UMEM in HW_SW_MAX_RING_SIZE
      selftests: xsk: drop the single-interface loopback mode
      selftests: xsk: collect interface capabilities in struct xsk_caps
      selftests: xsk: split xskxceiver main() into setup, run and cleanup
      selftests: xsk: run one test case per xskxceiver invocation
      selftests: xsk: run the RX and TX endpoints in separate processes
      selftests: xsk: send UDP over IPv4 or IPv6 between the interface MACs
      selftests: xsk: prepare xskxceiver for endpoints on two hosts
      selftests: xsk: wait up to --timeout for the RX stats and a busy bind
      selftests: xsk: list the endpoint roles of the test cases
      selftests: drv-net: rename nsim_test to sw_test
      selftests: drv-net: decouple local link setup from netdevsim
      selftests: drv-net: run the AF_XDP tests over veth or a NIC

Madhavan Ganesan (17):
      wifi: ath12k: rename m3_mem_region to ath12k_fw_mem_region
      wifi: ath12k: refactor m3 and aux_uc firmware memory handling
      wifi: ath12k: refactor PCI window selection to per-device layout
      wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
      wifi: ath12k: add QMI support for extended firmware binary download
      wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
      wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
      wifi: ath12k: add unified firmware image support for QCN9575
      wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
      wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
      wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
      wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
      wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
      wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
      wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities

Magnus Aagaard Sørensen (1):
      can: dev: remove unused safe_candev_priv()

Magnus Leatti (2):
      net: stmmac: dwmac-motorcomm: remove the device at shutdown
      net: stmmac: dwmac-motorcomm: support Wake-on-LAN from S5

Mahanta Jambigi (6):
      net/smc: fix sock reference leak on abort_work cancel
      net/smc: keep clcsock until socket release
      net/smc: remove the clcsock release lock
      net/smc: document the clcsock lifetime
      net/smc: unmap the sg table when a DMA map coalesces entries
      net/smc: kill the SMC-D receive tasklet when terminating a link group

Manivannan Sadhasivam (2):
      Bluetooth: hci_qca: Add M.2 Bluetooth device support using pwrseq
      Bluetooth: hci_qca: Rename 'power_ctrl_enabled' to 'bt_en_available'

Manuel Janocha (1):
      net: ethernet: ti: am65-cpsw: check the ALE context allocation

Maoyi Xie (9):
      Bluetooth: btmrvl_sdio: Bound fw dump count by memory table size
      wifi: rtw88: usb: reject oversized RX packets
      wifi: rtw89: pci: reject oversized RX packets
      wifi: rtw89: pci: validate hardware index of BD ring
      wifi: rtw89: fw: check C2H event length
      wifi: rtw89: phy: check cur_idx of TAS power report
      wifi: rtlwifi: pci: reject oversized RX packets
      wifi: brcmfmac: fwsignal: bound the AMPDU reorder indices
      wifi: brcmfmac: fwsignal: bound the MACDESC_ADD interface index

Marc Kleine-Budde (40):
      Merge patch series "can: rcar_canfd: Add support for Renesas RZ/G3S"
      Merge patch series "can: rcar_canfd: Follow-up patches for RZ/G3S"
      Merge patch series "Add support for Renesas RZ/G3L CANFD"
      Merge patch series "dt-bindings: net: can: cc770: convert the binding, fix the driver comment"
      Merge patch series "dt-bindings: net: can: convert three bindings to DT schema"
      Merge patch series "dt-bindings: net: can: grcan: convert to DT schema"
      Merge patch series "can: don't discard the platform_get_irq() error in probe"
      can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
      can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
      can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
      can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
      can: gs_usb: add support for context analysis
      can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
      can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces
      Merge patch series "gs_usb: fixes - part 1"
      Merge patch series "selftests: can: add J1939 socket and transport tests"
      Merge patch series "can: memcg accounting, CAN_ISOTP fixes and cleanups"
      can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
      can: gs_usb: gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id checks here
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
      Merge patch series "gs_usb: fixes part2"
      can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
      can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
      can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
      can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
      can: gs_usb: gs_make_candev(): sort evaluation of device features
      can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
      can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC
      Merge patch series "can: gs_usb: cleanups"
      can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1
      Merge patch series "can: bittiming: fix integer overflows in the userspace bit rate conversion and reject invalid timing constants"
      Merge patch series "can: enable NAPI before starting the controller in two drivers"
      Merge patch series "Add support for the SpacemiT K1 CAN0 controller"
      can: esd: acc_start_xmit(): avoid use-after-free of skb after can_put_echo_skb()
      Merge patch series "net: convert remaining CAN protocols to getsockopt_iter"

Marcin Szycik (1):
      ice: remove excessive memory allocation in ice_create_lag_recipe()

Marco Crivellari (6):
      ibmvnic: Change system_long_wq with system_dfl_long_wq
      net: ti: icssg-stats: Move long delayed work on system_dfl_long_wq
      net: ti: icssg-prueth: Move long delayed work on system_dfl_long_wq
      net: thunderbolt: Move long delayed work on system_dfl_long_wq
      net: usb: pegasus: Move long delayed work on system_dfl_long_wq
      net: usb: r8152: Move long delayed work on system_dfl_long_wq

Marek Majkowski (1):
      netfilter: flowtable: tunnel device poisons h_source of fast-path frames

Mark Syms (1):
      xen-netfront: unwind created queues when page_pool creation fails

Markus Elfring (2):
      net: dsa: bcm_sf2: Use devm_clk_get_optional_enabled() calls in bcm_sf2_sw_probe()
      net: ethernet: cortina: Use devm_clk_get_enabled() in gemini_ethernet_port_probe()

Martin Roessler (1):
      wifi: rtw88: restore channel when leaving idle in monitor mode

Martin Schiller (1):
      net/x25: re-check x25->neighbour after re-acquiring the socket lock

Matheus Barbosa (1):
      net: ethernet: ti: am65-cpsw: advertise asymmetric pause support

Matt Vollrath (1):
      net: reset transport_header for ndo_features_check

Matthieu Baerts (NGI0) (19):
      selftests: drv-net: netpoll_basic: xfail if no hits
      selftests: net: nl_genl_mcast: unload drop_monitor if already loaded
      mptcp: pm: keep an RM_ADDR when computing the MSS
      selftests: mptcp: join: dump stats with right title
      selftests: mptcp: print stats before socket closure
      mptcp: clear sk_err on connect(), as TCP does
      mptcp: clear DEFER_CONNECT on disconnect
      mptcp: no fastclose reset from SYN_SENT subflows
      mptcp: fastopen: keep listeners and connections
      mptcp: don't inherit fastopening from a listener
      mptcp: count a listener once when listen() is called again
      mptcp: don't charge a subflow twice when it joins during accept()
      selftests: mptcp: join: check re-adding signal+subflow ID 0 endp
      mptcp: options: avoid reading past short options
      mptcp: process a DATA_FIN received with old data
      mptcp: set SEND_SHUTDOWN on close by an sf error
      mptcp: keep room for infinite map after fallback
      mptcp: let TCP send orphan data after fallback
      mptcp: pm: kernel: count endpoint listeners as sockets in use

Mauricio Faria de Oliveira (1):
      wifi: rtw88: fix skb leak in hw_scan probe request length check

Max Boone (1):
      net: lwtunnel: use GFP_KERNEL in build_state paths

Maxime Chevallier (13):
      net: stmmac: selftests: Add missing endianness conversions
      net: stmmac: xgmac: Report the VLAN tag type from the descriptor
      net: stmmac: dwmac-sun8i: allow controlling TX and RX flow control separately
      net: stmmac: dwmac-sun8i: emit pause frames when the RX FIFO fills
      net: stmmac: dwmac-sun8i: configure the pause time for TX flow control
      net: stmmac: dwmac-sun8i: set the RX FIFO flow control in the RX mode setup
      net: mvneta: Don't set the carrier state off when stopping the MAC
      net: macb: Let phylink manage the carrier state
      net: dpaa: Let phylink manage the carrier state
      net: dsa: Let phylink manage the carrier state for user ports
      eth: fbnic: Let phylink manage the carrier state
      selftests: net: Add missing system defines for mips to bpf.mk
      net: stmmac: selftests: Prevent RXC from being disabled in LPI

Maxime Chevallier (Netdev Foundation) (1):
      selftests: drv-net: pause: ensure the link partner sees the link when probed

Maximilian Zimmermann (1):
      can: xilinx_can: set CAN FD flags on received frames

Mehmet Fide (15):
      wifi: ath9k_htc: clear csa_vif when a switch is aborted
      wifi: ath9k_htc: count a frame as queued before it is sent
      wifi: ath9k_htc: do not fetch the beacon of a finished countdown
      wifi: rtw88: program the beacon interval
      wifi: ath9k_htc: free an unsent frame with ieee80211_free_txskb()
      wifi: rtw88: find an associated station without allocating
      wifi: rtw88: free the reserved pages of an interface on firmware recovery
      wifi: rtw88: report the frames purged from the TX report queue
      wifi: rtw88: do not drop stations when collecting them for an iteration
      wifi: rtw88: reset the stations outside of RCU on firmware recovery
      wifi: rtw88: download the beacon the reserved page was built with
      wifi: rtw88: support channel switch in AP mode
      wifi: rtw88: time the countdown downloads from the TBTT
      wifi: rtl8xxxu: keep the A-MPDU session state per station
      wifi: rtl8xxxu: append the FCS to received frames

Mengyuan Lou (4):
      net: libwx: fix VF PM suspend/resume flow
      net: wangxun: protect ring accesses with RCU
      net: wangxun: access queue counts consistently
      net: libwx: determine the device role without pci_dev::is_virtfn

Michael Baikov (1):
      net: sfc: run all the packets through GRO

Michael Chan (13):
      bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
      bnxt_en: Clear bp->total_irqs when disabling IRQs
      bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
      bnxt_en: Refactor RSS table check logic
      bnxt_en: Refactor IRQs required logic
      bnxt_en: Don't move the ULP MSI-X base when irq_re_init is false
      bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
      bnxt_en: Remove support for the old NITRO A0 chip
      bnxt_en: Rebuild the default RSS table in the reservation path
      bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
      bnxt_en: Restore the TC configuration if the reopen fails
      bnxt_en: Fix ring accounting/validation when rings are constrained by FW
      bnxt_en: Fix ring accounting/validation when IRQs are constrained

Michael Gur (4):
      net/mlx5: Add NIC_RX_CLASS IFC bits
      net/mlx5: fs, treat ALLOW as a conflicting action upon merge
      net/mlx5: fs, refactor RDMA transport manager root namespace init/cleanup
      net/mlx5: fs, add NIC_RX_CLASS steering domain support

Michael McAllister (1):
      Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Michael Reeves (6):
      wifi: brcmfmac: pcie: Report the detected chip ID to the bus
      wifi: brcmfmac: Match complete firmware capability names
      wifi: brcmfmac: Fall back to RSSI-only default join preferences
      wifi: brcmfmac: Use event_msgs_ext for event masks
      wifi: brcmfmac: Handle larger firmware band lists
      wifi: brcmfmac: Handle extended PMK command payloads

Michail Andreas Michalopoulos (2):
      wifi: ath9k: don't read past short WMI command responses
      wifi: ath9k: drop WMI command responses when no command is pending

Michał Mirosław (1):
      wifi: mt76: mt7925: deduplicate MLD support code in mt7925_mac_link_sta_add

Mika Westerberg (Intel) (4):
      net: thunderbolt: Fix race condition when the link is torn down
      net: thunderbolt: Stop queueing Rx buffers if allocation fails
      net: thunderbolt: Prevent Tx descriptor leak in tbnet_start_xmit()
      net: thunderbolt: Free partially completed skb when the link is torn down

Mike Rapoport (Microsoft) (1):
      ptp: ocp: replace __get_free_page() with kmalloc()

Mikołaj Pisula (1):
      wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed start

Mina Almasry (6):
      net: devmem: unmap dma_buf synchronously on queue uninstall
      net: devmem: detach TX bindings on NETDEV_UNREGISTER
      netdevsim: support devmem RX and TX bindings
      selftests: net: add devmem RX and TX netdev unregister tests
      page_pool: make page_pool_alloc_pages() static inline
      page_pool: mark net_iov unlikely in __page_pool_page_can_be_recycled()

Minghui Zhang (1):
      selftests: nettest: reject negative and out-of-range values

Mingming Cao (23):
      ibmveth: drop TX on a queue whose long term buffer was freed
      ibmveth: do not reopen a device that was set down before reset ran
      ibmveth: Prepare MQ RX adapter data structures
      ibmveth: Refactor RX resource allocation for MQ RX bring-up
      ibmveth: Refactor buffer pool management for per-queue MQ RX
      ibmveth: Refactor RX interrupt control for MQ RX queues
      ibmveth: Refactor TX resource allocation in open/close paths
      ibmveth: Add RX queue register helpers for MQ
      ibmveth: Pass the RX queue index through replenish and poll
      ibmveth: Split RX poll into per-slot helpers for MQ
      ibmveth: Keep a buffer pool enabled after its allocation fails
      ibmveth: Keep TX statistics per queue
      powerpc/pseries: Add hcall numbers for multi-queue virtual ethernet
      ibmveth: Add RX queue handles
      ibmveth: Register subordinate RX queues
      ibmveth: Add subordinate RX queue interrupt control
      ibmveth: Add the MQ RX buffer submit hypercall
      ibmveth: Start every RX queue on open and resume
      ibmveth: Keep RX statistics per queue
      ibmveth: Keep rx_no_buffer across ifdown/up
      ibmveth: Report per-queue statistics through netdev_stat_ops
      ibmveth: Enable multi-queue RX
      ibmveth: Allow changing the RX queue count

Mingshu Liu (1):
      Bluetooth: virtio_bt: fix skb double-free when send fails

Minxi Hou (4):
      netlink: specs: add ovs_flow del and set operations
      netlink: specs: add ovs datapath and vport set operations
      netlink: specs: correct the ovs specs where they do not match the kernel
      selftests/net/openvswitch: terminate namespace processes before deletion

Miri Korenblit (39):
      wifi: iwlwifi: rename IWL_MAX_CMD_TBS_PER_TFD
      wifi: iwlwifi: mld: dump the FW error logs from dump_error
      wifi: iwlwifi: dbg: rename the time point sync argument
      wifi: iwlwifi: don't send sync host commands from atomic context
      wifi: iwlwifi: mld: PHC: don't read GP2 under the PTP spinlock
      wifi: iwlwifi: mld: take the PTP lock for the monitor timestamp
      wifi: iwlwifi: mld: remove unused variables
      wifi: iwlwifi: let the op_mode send the TXQ allocation command
      wifi: iwlwifi: ctx-info: align structure layout to the FW
      wifi: iwlwifi: give each op mode its own configure_rxq()
      wifi: iwlwifi: dbg: apply the debug config only when the FW isn't running
      wifi: iwlwifi: mld: validate the iwl_wowlan_info_notif
      wifi: iwlwifi: pcie: don't send commands with irq off
      wifi: iwlwifi: validate host commands in the transport layer
      wifi: iwlwifi: move the fragmented PNVM indication to trans conf
      wifi: iwlwifi: rework the PNVM transport APIs
      wifi: iwlwifi: stop supporting cores 102 to 106
      wifi: iwlwifi: mld: stop supporting UCODE_ALIVE_NTFY version 7
      wifi: iwlwifi: mld: stop supporting TX_CMD version 11
      wifi: iwlwifi: mld: stop supporting SCAN_REQ_UMAC version 17
      wifi: iwlwifi: mld: stop supporting BEACON_TEMPLATE_CMD version 14
      wifi: iwlwifi: mld: stop supporting REDUCE_TX_POWER_CMD version 10
      wifi: iwlwifi: mld: stop supporting MAC_PM_POWER_TABLE version 2
      wifi: iwlwifi: mld: stop supporting MCC_UPDATE_CMD response version 8
      wifi: iwlwifi: mld: stop supporting MAC_CONFIG_CMD version 3
      wifi: iwlwifi: mld: stop supporting STA_CONFIG_CMD version 2
      wifi: iwlwifi: mld: stop supporting PER_CHAIN_LIMIT_OFFSET_CMD version 5
      wifi: iwlwifi: mld: stop supporting PER_PLATFORM_ANT_GAIN_CMD version 7
      wifi: iwlwifi: mld: stop supporting RFH_QUEUE_CONFIG_CMD version 2
      wifi: iwlwifi: mld: stop supporting WOWLAN_INFO_NOTIFICATION version 5
      wifi: iwlwifi: mld: stop supporting LARI_CONFIG_CHANGE versions 12 and 13
      wifi: iwlwifi: mld: stop supporting MCC_ALLOWED_AP_TYPE_CMD version 1
      wifi: iwlwifi: mld: stop supporting STATISTICS_OPER_NOTIF version 3
      wifi: iwlwifi: mld: assume RSC_NOTIF is always supported
      wifi: iwlwifi: mld: stop supporting NAN_CFG_CMD version 1
      wifi: iwlwifi: mld: stop supporting NAN_SCHEDULE_CMD version 1
      wifi: iwlwifi: bump core version for BZ/SC/DR to 110
      wifi: iwlwifi: remove stale comment in iwl_tx_tso_segment()
      wifi: iwlwifi: simplify selection of the next fw_index

Mohammad Shahid (1):
      net/mlx4: fix error propagation in mlx4_load_one()

Mohammed Afifi (1):
      wifi: rtw88: usb: Download the reserved page synchronously

Mohammed Alquraini (1):
      Bluetooth: L2CAP: Fix accepting channels with insufficient security

Mohsin Bashir (13):
      selftests: drv-net: pause: Avoid cleanup failures for unsupported link settings
      net: mlx5: Allow police as the last action of a TC rule
      selftests: drv-net: Iperf3Runner: Support UDP and server side results
      selftests: drv-net: Add tc-flower police offload test
      selftests: drv-net: tc_flower_police: Test that rules do not leak
      selftests: drv-net: tc_flower_police: Test the policed rate and its scope
      selftests: drv-net: tc_flower_police: Test destination prefix rules
      selftests: drv-net: tc_flower_police: Test police parameters
      selftests: drv-net: tc_flower_police: Test multiple policers
      selftests: drv-net: tc_flower_police: Test rule removal
      selftests: drv-net: tc_flower_police: Test policing across reconfiguration
      selftests: drv-net: tc_flower_police: Test policing with ntuple steering
      selftests: drv-net: tc_flower_police: Test policing with RSS contexts

Moshe Shemesh (4):
      net/mlx5: Extend nic_cap_reg layout to its full register size
      net/mlx5: Add IFC bits for SW RoCE monitor matched packets counter
      net/mlx5: Move vNIC diagnostic counters buffer off the stack
      net/mlx5: Expose SW RoCE monitor matched packets counter

Muhammad Umer (2):
      net/sched: act_api: reject binding actions that jump to another block
      selftests/tc-testing: add gact goto chain cross-block bind tests

Murali Krishna (1):
      net: qrtr: ns: reject BYE from local sockets

Nagarajan Maran (1):
      wifi: ath12k: move arsta grouping from rhashtable to per-radio hashtable

Narcisa Vasile (2):
      eth: bnxt: report TX HW GSO queue stats
      eth: bnxt: split TX buffers that don't fit in a single BD

Nazim Amirul (3):
      net: stmmac: dwmac-socfpga: Enable multi-IRQ when per-queue IRQs present
      dt-bindings: net: altr,socfpga-stmmac: Add altr,socfpga-stmmac-agilex5-tsn compatible
      net: stmmac: dwmac-socfpga: Add support for Agilex5 TSN GMAC with FPGA converter

Nerijus Bendžiūnas (8):
      wifi: ath9k: return an error from a failed multi-register read
      wifi: ath9k_htc: fix the byte count of a full RMW buffer flush
      wifi: ath9k_htc: refuse a command that fills whole USB packets
      wifi: ath9k: stop a failed register read from opening the RX filter
      wifi: ath9k: clear the PHY error filter when a spectral scan is disabled
      wifi: ath9k: count spectral samples in the driver's own RX stats
      wifi: ath9k_htc: pass CRC-tagged spectral samples to the FFT parser
      wifi: ath9k_htc: derive the PHY error filter bits from software state

Nev Young (3):
      wifi: mm81x: mmrc: update evidence only for processed rates
      wifi: mm81x: mmrc: precompute lookaround candidates once per cycle
      wifi: mm81x: mmrc: cap the third retry rate at MCS4

Nguyen Dinh Phi (1):
      vhost/vsock: annotate lockless accesses to guest_cid

Nguyen Ngoc Thang (2):
      netdevsim: check the driver is bound in new_port/del_port
      net/x25: don't call lock_sock() from softirq in x25_kill_by_neigh()

Nick Hainke (1):
      wifi: cfg80211: map LE DSCP to UP 1

Nicolai Buchwitz (14):
      octeontx2-pf: fix XDP frames freed as skbs on interface down
      net: macb: credit unsent frames to BQL in macb_tx_error_task()
      net: macb: take tx_ptr_lock in macb_tx_error_task()
      net: bcmgenet: cap the Tx queue threshold at the ring size
      net: bcmgenet: flatten frames that cannot fit the ring
      net: bcmgenet: write the Tx producer index when a frame is dropped
      net: bcmgenet: let the caller decide whether to start the PHY
      net: bcmgenet: allow a continuation descriptor without the alignment pad
      net: bcmgenet: rename ENET_MAX_MTU_SIZE to ENET_MAX_FRAME_LEN
      net: bcmgenet: derive the receive buffer length from the MTU
      net: bcmgenet: split transmit frames at the packet ready threshold
      net: bcmgenet: build the DMA rings before giving up the running ones
      net: bcmgenet: allow the MTU to be changed
      net: bcmgenet: reassemble jumbo frames from status block fragments

Nicolas Schier (1):
      wifi: rtw89: 8922au: Add support for FRITZ!WLAN Stick 6700

Nihal Kumar Gupta (1):
      .mailmap: add entries for Nihal Kumar Gupta

Nikhil P. Rao (6):
      ionic: register auxiliary devices from a table of device types
      ionic: add an auxiliary device for hardware monitoring
      ionic: access the extra_stats counters one at a time
      ionic: report the configured FEC mode in ethtool_fecparam.fec
      ionic: map the FEC type through a helper in ionic_get_fecparam()
      ionic: report the operational FEC mode from ethtool --show-fec

Niklas Söderlund (2):
      dt-bindings: ptp: renesas,rcar-gen4-gptp: Add R-Car Gen4
      ptp: Add driver for R-Car Gen4

Nikolai Dokutovich (1):
      net: dcb: correct the enum values named in the dcbnl kernel-doc

Nikolay Aleksandrov (3):
      net: bridge: avoid VLAN lookups for multicast router forwarding
      net: bridge: mdb: index port groups by VLAN
      net: bridge: mdb: avoid VLAN lookups in listener forwarding

Nilay Vaish (3):
      virtio_net: use page_private() accessors for the big-packets page chain
      eth: mpnic: use netmem_get_pp() instead of page->pp
      net: selftests: use netmem_get_pp_ref_count_ref() in net_test

Octavian Purdila (3):
      tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
      tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
      selftests: net: add TCP_ZEROCOPY_RECEIVE leftover and hint tests

Oleh Shcherba (1):
      wifi: mt76: mt7603: remove dead WEP handling code

Oleksij Rempel (29):
      net: ieee8021q: print traffic type and queue count with %u
      net: ieee8021q: add pcp_to_tt()
      net: ieee8021q: clarify the tt_to_tc() traffic-class mapping
      net: ieee8021q: add tt_to_pcp()
      net: dsa: realtek: rtl8365mb: describe the ports of each chip
      net: dsa: realtek: rtl8365mb: store the egress queue count per chip
      net: dsa: realtek: rtl8365mb: add QoS baseline and DCB default prio
      net: dsa: realtek: rtl8365mb: program the PCP of untagged frames
      net: dsa: realtek: rtl8365mb: offload DCB apptrust
      net: dsa: realtek: rtl8365mb: report the DCB DSCP-to-priority map
      net: dsa: microchip: ksz9477: apply a shorter ageing time at once
      net: dsa: ignore the old ageing time of the port being changed
      net: dsa: forget the port ageing time when the port leaves the bridge
      selftests: can: install net/lib.sh with the CAN tests
      selftests: can: add J1939 test helper header and library
      selftests: can: add J1939 base functional tests
      selftests: can: add J1939 socket option and metadata tests
      selftests: can: add J1939 addressing and concurrency tests
      selftests: can: add J1939 wire-format tests against CAN_RAW
      selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW
      selftests: can: cover J1939 transport abort and timeout paths
      selftests: can: check SO_J1939_PROMISC receive effect
      net: dsa: add dsa_link_local_offload_fwd_mark()
      net: dsa: tag_mxl862xx: use dsa_link_local_offload_fwd_mark()
      net: dsa: tag_ksz: do not mark trapped link-local frames as forwarded
      net: dsa: microchip: ksz9477: do not keep the learned port in FDB entries
      net: dsa: microchip: ksz9477: do not learn addresses on the CPU port
      net: dsa: microchip: ksz9477: refuse FDB/MDB entries for trapped groups
      net: dsa: microchip: ksz9477: report the trapped link-local groups

Oliver Hartkopp (26):
      can: remove Softing CANcard driver
      can: raw: read socket options under conf_lock in raw_getsockopt()
      can: isotp: read socket options under conf_lock in isotp_getsockopt()
      can: enable memcg accounting for user triggered allocations
      can: isotp: do not send FC.OVFLW in listen mode
      can: isotp: check the CAN_ISOTP_OPTS values before applying them
      can: isotp: add the frame transmission time to the CF broadcast gap
      can: isotp: limit the frame transmission time to the N_As/N_Ar timeout
      can: isotp: add N_As timeout monitoring for SF/FF/CF
      can: isotp: add N_Ar timeout monitoring for FC
      can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
      can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
      can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
      can: isotp: drop frames without N_PCI
      can: isotp: drop FF frames with invalid length extension
      can: isotp: check the minimum FF_DL
      can: isotp: check the data length of the last CF
      can: isotp: drop inline keyword, let the compiler decide
      can: isotp: rename rx_lock as it has become state machine lock
      can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
      can: isotp: rename variable for the required content length
      can: isotp: rename checkpad functions returning bool values
      can: isotp: change return type of functions to void
      can: isotp: rename pointer in isotp_rcv() prototype
      can: isotp: introduce CAN_ISOTP_MIN_TX_DL
      can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions

Omar Ramadan (1):
      netlink: specs: rt-link: add the amt link kind

Omokefe Emmanuel Onanaroghene (6):
      selftests: net: arp_ndisc_evict_nocarrier: propagate the last test failure
      selftests: net: reuseport_addr_any: report epoll_wait timeouts honestly
      selftests: net: sk_connect_zero_addr: fix mislabeled connect diagnostic
      selftests: net: veth: derive invalid-tx test value from kernel max
      selftests: net: veth: propagate check failures to exit status
      selftests: net: socket: fix inverted failure diagnostic

Orel Fichman (1):
      wifi: ath10k: reset TXBF before taking the vdev down on disassoc

P Praneesh (1):
      .mailmap: add entries for P Praneesh

Pablo Neira Ayuso (10):
      netfilter: flowtable: do not hw offload flows in teardown state
      netfilter: flowtable: retrieve stats on flow deletion
      net: ethernet: mtk_ppe: update stats on flow deletion
      netfilter: flowtable: purge entries immediately when destroying the flowtable
      netfilter: flowtable: do not scrub as crossing netns
      netfilter: flowtable: unify hardware offload handling in GC worker
      netfilter: flowtable: remove HW_DYING bit after new pending bit
      netfilter: flowtable: remove redundant ifidx field in tuple output union
      netfilter: flowtable: GC skips dst check for flows in teardown state
      netfilter: flowtable: consolidate device lookup in xmit path

Pagadala Yesu Anjaneyulu (4):
      wifi: iwlwifi: move UEFI GUID lock status to transport
      wifi: iwlwifi: add PDGC platform config reader
      wifi: iwlwifi: support mandatory external FSEQ images for SCP2 platforms
      wifi: iwlwifi: fw: add Alienware to TAS allow list

Pan Chuang (1):
      NFC: trf7970a: Remove redundant dev_err()

Paolo Abeni (63):
      Merge branch 'net-devmem-fix-rx-and-tx-binding-teardown-on-device-unregistration'
      Merge branch 'tcp-let-non-psp-and-psp-share-mtu-and-advmss'
      Merge branch 'net-fix-misc-signed-overflows-caused-by-bad-sysctl-values'
      Merge branch 'net-add-so_passcred_thread-to-get-a-thread-specific-scm_credentials'
      Merge branch 'seg6-fixes-for-the-psp-flavor-of-srv6-end'
      Merge branch 'hdlc_cisco-hdlc_fr-shut-down-protocol-timers-on-detach'
      Merge branch 'hv_netvsc-make-xdp-propagation-act-more-like-bonding'
      Merge branch 'seg6-skip-route-refcounts-in-seg6local-lookups'
      Merge branch 'net-sched-get_fill_size-budget-fixes-for-act_gact-and-act_vlan'
      Merge branch 'net-dsa-motorcomm-mib-fixup'
      Merge branch 'net-make-xdp-config-checks-effective-vs-netif_xdp_propagate'
      Merge tag 'nf-next-26-11-16' of git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next
      Merge branch 'net-lan969x-skew-the-core-clock-by-200-ppm'
      Merge branch 'net-dsa-realtek-rtl8365mb-dcb-ingress-qos-offload'
      Merge branch 'net-wwan-qcom_bam_dmux-add-restricted-dma-pool-support'
      Merge branch 'net-dsa-mxl-gsw1xx-reset-the-switch-through-reset-gpios'
      Merge branch 'mlx5-next' of git://git.kernel.org/pub/scm/linux/kernel/git/mellanox/linux
      Merge branch 'psp-support-rekeying-psp-protected-tcp-connections'
      Merge branch 'bonding-3ad-support-independent-control-with-lag-offload'
      Merge branch 'net-mlx5e-batch-rcu-grace-periods-on-channel-open-and-close'
      Merge branch 'netdevsim-add-tls-device-offload-emulation-and-test'
      Merge branch 'net-dsa-qca8k-fix-the-mib-autocast-and-management-frame-handlers'
      Merge branch 'net-mlx5-declare-no-dma-segment-boundary-restriction'
      Merge branch 'net-mlx5e-fix-mlx5e-counters-documentation-errors'
      Merge branch 'net-wangxun-protect-ring-accesses-with-rcu'
      Merge branch 'net-hns3-fix-multiple-bugs-in-reset-error-paths'
      Merge branch 'net-pse-pd-assorted-lifetime-and-error-path-fixes'
      Merge branch 'net-mvneta-fix-the-tx-queue-arbitration-and-the-mqprio-offload'
      Merge branch 'net-bridge-optimize-vlan-multicast-forwarding'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Merge branch 'net-dsa-netc-add-ptp-support-for-netc-switch'
      Merge branch 'net-introduce-quic-infrastructure-and-core-subcomponents'
      Merge branch 'net-dsa-fix-various-issues-in-rzn1-a5psw-driver'
      Merge branch 'ipv4-don-t-cache-a-pmtu-above-the-device-mtu-of-a-path'
      Merge branch 'fbnic-fw-coredump-fixes'
      Merge tag 'batadv-next-pullrequest-20261123' of https://git.open-mesh.org/batadv
      Merge tag 'linux-can-next-for-7.5-20261201' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge branch 'net-mlx5-lag-over-vfs-sfs-virtual-lag'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Merge branch 'net-ethernet-ti-am65-cpsw-add-10gbase-r-xfi-support-for-j784s4'
      Merge branch 'net-stmmac-dwmac-sun8i-fix-the-ephy-and-mdio-mux-ordering'
      Merge tag 'batadv-next-pullrequest-20261206' of https://git.open-mesh.org/batadv
      Merge branch 'net-smc-fix-clcsock-lifetime-vs-asynchronous-paths'
      Merge branch 'net-bcm4908_enet-rx-buffer-fixes'
      Merge branch 'net-fix-resource-release-in-three-old-drivers'
      Merge branch 'net-ethernet-ti-am65-cpts-add-ptp_sys_offset_precise-support'
      Merge branch 'ice-devlink-fixes-needed-for-xlvf'
      Merge branch 'add-features-to-bnge'
      Merge branch 'net-dsa-microchip-let-the-bridge-decide-about-link-local-frames'
      Merge tag 'nf-next-26-12-08' of git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next
      Merge branch 'ionic-fec-reporting-fixes-and-get_fec_stats-handler'
      Merge tag 'wireless-next-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next
      Merge branch 'intel-wired-lan-driver-updates-2026-12-02-ice'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net
      Merge tag 'linux-can-next-for-7.5-20261210' of git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next
      Merge tag 'for-net-next-2026-12-09' of git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next
      Merge branch 'net-report-requester-s-port-id-in-fdb-notifications'
      Merge branch 'ibmveth-add-multi-queue-rx-support'
      Merge branch 'rtase-fix-ring-cleanup-on-open-and-reinitialization'
      Merge branch 'net-dsa-sja1105-preserve-the-ptp_clk-pin-function-on-disable'
      Merge branch 'net-mlx5e-count-frags-freed-by-xdp-on-every-path'
      Merge branch 'net-hix5hd2_gmac-fix-hix5hd2_free_dma_desc_rings'
      Merge branch 'net-tls-fix-offload-teardown-on-device-shutdown'

Patrick Zhang (2):
      can: ctucanfd: enable NAPI before starting the controller
      can: xilinx_can: enable NAPI before starting the controller

Paul Louvel (1):
      dt-bindings: net: dsa: lan9303: add Microchip LAN9354 compatible

Paulson Raja L (1):
      wifi: ath12k: Extend BA buffer size to 1024 for EHT capable links

Pavan Chebbi (1):
      tg3: Add support for boards integrated with security SoCs

Pavel Shpakovskiy (1):
      Bluetooth: hci_event: keep unrelated replies from waking event waiters

Peter Hunt (1):
      net: wwan: mhi_wwan_ctrl: say the DTR drop flush is best effort

Peter Morrow (1):
      net/mlx4: drop the unused is_supported callback

Petr Machata (26):
      net: neighbour: Avoid sending RTM_NEWNEIGH for a dead neighbor
      mlxsw: pci: Process EQ in the IRQ handler instead of a tasklet
      mlxsw: pci: Fix teardown order of CQ NAPI instances
      net: Introduce struct ndo_fdb_parms
      net: Pass struct ndo_fdb_parms to ndo_dflt_fdb_{add,del}()
      net: Pass portid to ndo_fdb_get through the structure
      net: bridge: Pass struct ndo_fdb_parms a bit further
      net: bridge: Pass portid through FDB notifications
      net: vxlan: Pass portid through FDB notifications
      net: rtnetlink: Report port ID in bridge and VXLAN FDB notifications
      net: rtnetlink: Report port ID in bulk FDB delete notifications
      net: rtnetlink: Report port ID in fallback FDB notifications
      netlink: specs: rt-neigh: Extend the delneigh request attributes
      tools: ynl: Add NLM_F_BULK
      selftests: net: lib: py: Add RtnlNeighFamily
      selftests: net: Add a test for port ID in FDB notifications
      mlxsw: spectrum_ptp: Serialize PTP shaper work against hwtstamp_set()
      mlxsw: spectrum_ptp: Zero-initialize new_config on Spectrum-2
      mlxsw: spectrum_ptp: Pass proposed state to mlxsw_sp1_ptp_port_shaper_check()
      mlxsw: spectrum: Drop the last parsing depth reference after the write
      mlxsw: spectrum: Add a fallible parsing depth decrease
      mlxsw: spectrum_ptp: Split up mlxsw_sp1_ptp_mtpppc_update()
      mlxsw: spectrum_ptp: Do not roll back during teardown
      mlxsw: spectrum_ptp: Do not roll back during teardown on Spectrum-2
      mlxsw: spectrum_ptp: Roll back failed reconfiguration on Spectrum-1
      mlxsw: spectrum_ptp: Spectrum-1: Roll back on failure to reconfigure shaper

Petr Oros (19):
      ice: describe generic DPLL pins from firmware pin classification
      dpll: dpllsim: Add simulated DPLL device driver
      selftests: dpll: add test library and device lifecycle tests
      dpll: dpllsim: Add configurable pins
      selftests: dpll: add pin enumeration and property tests
      dpll: dpllsim: Add support to set input pin state
      selftests: dpll: add pin state tests
      dpll: dpllsim: Add support to get/set priority on input pins
      selftests: dpll: add pin priority test
      dpll: dpllsim: Add support to set frequency on pins
      selftests: dpll: add pin frequency test
      dpll: dpllsim: Add support to adjust phase
      selftests: dpll: add pin phase adjust test
      selftests: dpll: add concurrency stress tests
      selftests: dpll: add reference leak tests
      ice: stop the service task before the PF is unloaded
      ice: do not leave switchdev mode while subfunction ports exist
      ice: resync uplink filters after a switchdev session
      ice: use a VLAN agnostic multicast promisc rule pair for PF VSIs

Pierpaolo Iannelli (1):
      octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill

Ping-Ke Shih (7):
      wifi: rtlwifi: correct unit of center_freq as KHZ passing to freq_reg_info()
      wifi: rtw89: 8922d: use efuse bias for CCK RX gain
      wifi: rtw89: 8922d: set CFR clip threshold while setting channel
      wifi: rtw89: 8922d: correct thermal trim range to -16~+16 programmed in efuse
      wifi: rtw88: debug: explicitly cast to u8 for %02x format in rtw_debugfs_get_tx_pwr_tbl()
      MAINTAINERS: add a generic entry for Realtek WiFi drivers
      wifi: rtw89: correct reported RX freq to prevent dropping by mac80211

Po-Hao Huang (1):
      wifi: rtw89: Update sequence for MLO link switch

Praneeth Balasubramanian (4):
      net: usb: qmi_wwan: unlink mux devices outside the RCU read-side section
      net: phy: motorcomm: Take the MDIO bus lock in the YT8521 LED callbacks
      ipmr: Take mrt_lock when filling the output list of a new MFC entry
      ip6mr: Take mrt_lock when filling the output list of a new MFC entry

Prasad Kumpatla (1):
      .mailmap: update email address for Prasad Kumpatla

Prashanth K (1):
      .mailmap: add entries for Prashanth K

Prashanth Kumar KR (1):
      MAINTAINERS: Update AMD XGBE driver maintainers

Przemek Kitszel (6):
      devlink, mlx5: add init/fini ops for shared devlink
      ice: use shared devlink to store ice_adapters instead of custom xarray
      ice: move only the valid VF queues on LAG reclaim and reset rebuild
      devlink: make room for many nested instances in a dev message
      iavf: keep RSS config across resets
      ice: prepare RSS LUT config for runtime LUT changes

Qian Hu (1):
      ipv4: protect skb->dev access in ip_mc_output()

Qiliang Yuan (1):
      veth: set the real number of queues before registering the devices

Qingfang Deng (6):
      ppp: remove SC_MUST_COMP
      l2tp: ppp: remove unused backlog callback
      l2tp: unexport l2tp_udp_encap_recv()
      pppoe: use sk_node for session hash chains
      ppp: restore uncompressed fallback during CCP negotiation
      ppp: retire BSD-Compress

Quanye Yang (3):
      mptcp: annotate lockless access to msk->scaling_ratio
      selftests: mptcp: sockopt: pass total bytes to do_getsockopts
      selftests: mptcp: sockopt: drop unreachable FIN accounting

Quchaosheng (6):
      dt-bindings: net: can: ifi,canfd-1.0: Convert to DT schema
      dt-bindings: net: can: holt,hi311x: Convert to DT schema
      dt-bindings: net: can: fsl,mpc5xxx-mscan: Convert to DT schema
      dt-bindings: net: can: convert grcan to DT schema
      net: can: grcan: update the binding file reference in the driver comment
      can: cc770: fix the clock divider check on the platform bus

Rafał Miłecki (1):
      net: dsa: b53: Drop unused "cpu_port" field again

Raj Kumar Bhagat (1):
      .mailmap: add entries for Raj Kumar Bhagat

Ralf Lici (5):
      ipv6: stamp the default route node with a fresh serial on link failure
      ipv6: allocate the flush serial under each table's lock
      ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
      ipv6: check nexthop-object dsts under RCU and require their route
      net: dst: release a bundle's route child after a grace period

Ramakrishna Koduri (3):
      bnge: Add HSI definitions for register dump
      bnge: Register dump support for extended PCIe statistics
      bnge: Register dump support for adaptive QoS TX/RX MBUF counters

Rameshkumar Sundaram (1):
      wifi: ath12k: Fix HE BA mode configuration for AP mode

Ramses de Norre (4):
      bonding: fix initial last_rx vs ARP-monitor slack window
      bonding: give a slave that starts UP a full arp_missed_max window
      bonding: reseed the ARP monitor when it starts
      selftests: bonding: test that the ARP monitor keeps UP slaves when it starts

Ramya Gnanasekar (6):
      wifi: ath12k: Refactor peer handling for Wi-Fi 8
      wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
      wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
      wifi: ath12k: Authorize AP self peer and use correct peer auth mode
      wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
      wifi: ath12k: Add dp peer assoc arch ops and mac integration

Ravindra (1):
      Bluetooth: btintel: Gate UEFI configuration on GUID lock status

Ricardo Pardini (1):
      dt-bindings: net: add Realtek RTL8125 PCIe Ethernet

Rob Herring (Arm) (3):
      dt-bindings: net: Convert snps,dwc-qos-ethernet to DT schema
      net: hisilicon: Remove orphan femac driver
      dt-bindings: net: Convert HiSilicon GMAC v1/2 to DT schema

Robert Ijtsma (8):
      dt-bindings: net: qcom,ipa: add qcom,sc8180x-ipa compatible
      net: ipa: add IPA v4.1 register definitions
      net: ipa: add SC8180X (IPA v4.1) configuration data
      net: ipa: preserve DDR QSB_MAX_READS fields when configuring PCIe
      net: ipa: set DDR max_reads_beats to 120 for IPA v4.1
      net: ipa: drop unused group 2 HPS_DMARS limit for IPA v4.1
      net: ipa: clean up IPA v4.1 configuration data style
      net: ipa: clean up IPA v4.1 register definition formatting

Roland Waltersson (1):
      net: via-velocity: Stop the device on shutdown

Romit Sagu (1):
      net: sfp: add quirk for OEM SFP+ONU-XGSPON

Rongguang Wei (1):
      bpf: unexport sk_attach_filter() and sk_detach_filter()

Rosen Penev (13):
      wifi: ath11k: don't select ATH_COMMON
      wifi: ar5523: don't select ATH_COMMON
      net: bgmac: stop advertising TX checksum offload
      net: ag71xx: let both QCA9550 MACs use MII, RGMII and SGMII
      wifi: ath9k: don't re-request the LED GPIO in ath9k_stop()
      wifi: rtw89: acpi: skip _DSM when there is no ACPI companion
      wifi: brcmsmac: embed bandstate arrays instead of separate allocation
      wifi: brcmsmac: embed modulecb array instead of separate allocation
      wifi: brcmsmac: embed macstat_snapshot in brcms_core
      wifi: brcmsmac: embed default_bss in brcms_c_info
      wifi: brcmsmac: embed brcms_protection in brcms_c_info
      wifi: brcmsmac: embed brcms_core in brcms_c_info
      wifi: brcmsmac: embed brcms_bss_cfg in brcms_c_info

Roshan Kumar (1):
      ieee802154: hwsim: free the current PIB on registration failure

Ruibo Lu (1):
      net: bridge: hand the untagged skb back from br_allowed_ingress()

Ruide Cao (2):
      switchdev: fix deferred item flex-array allocation size
      l2tp: revalidate IPv6 flowlabel after ancillary data

Ruslan Vagner (1):
      NFC: fix comment typo in i2c drivers

Russell Senior (1):
      net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management

Ryan Brue (4):
      wifi: mt76: mt7663s: don't advertise random MAC address scans
      wifi: mt76: mt7615: wait while Bluetooth downloads the MT7663 patch
      wifi: mt76: sdio: use CMD52 to mask and unmask the interrupt
      wifi: mt76: mt7663s: use RX enhance mode

Ryan Prinz (1):
      net: usb: cdc_ncm: fix out-of-bounds read of chained NDP32 offset

Ryosuke Iwahashi (1):
      net: validate interface names before requesting modules in dev_load()

Sachin Holla (1):
      bnge: Reserve ring resources for upcoming RoCE MPC support

Sagar Cheluvegowda (1):
      net: stmmac: xgmac: fix RX split header length on multi-descriptor frames

Sagi Maimon (1):
      ptp: ocp: add support for the ADVA TimeCard X2

Sahil Chandna (1):
      net: mana: Add CQE polling as first level TX timeout recovery

Sai Teja Aluvala (6):
      Bluetooth: Add HCI interface for HW rfkill events
      Bluetooth: btintel_pcie: add HW rfkill interrupt/doorbell flow
      Bluetooth: btintel_pcie: Move debug INI parsing to debug file
      Bluetooth: btintel_pcie: Add fatal error injection test mode
      Bluetooth: btintel_pcie: DBGC flush doorbell and dump rate-limit
      Bluetooth: btintel: Add UEFI standalone static SAR support

Sam Agazaryan (1):
      net: mctp: i3c: fix deadlock on device removal

Sam Chapman (2):
      wifi: mm81x: mmrc: don't credit failed frames as successes
      wifi: mm81x: mmrc: widen attempts field to hold firmware retry counts

Sam McNally (1):
      ipv4: route: do not allocate unreachable dst for non-IP packets

Sang-Heon Jeon (1):
      can: raw: remove redundant NULL check before netdev_hold()

Sangmin Lee (1):
      docs: networking: correct skb_shared_info field reference

Sarika Sharma (1):
      .mailmap: add entry for Sarika Sharma

Sasha Levin (8):
      selftests: mptcp: pm_nl_ctl: print sizeof() with %zu
      selftests: net: fix format warnings on 32-bit architectures
      selftests: net: tcp_ao: don't shift a size_t by 32
      selftests: net: tcp_ao: make the netstat column pointer const
      selftests: netfilter: nf_queue: drop the no-op loop initializer
      Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
      wifi: iwlwifi: mld: annotate iwl_mld_rx_with_sta() as called under RCU
      net: niu: take netdev_lock before np->lock in niu_resume()

Saswati Das (2):
      bnge: Pass BAR1 doorbell mapping to RoCE auxiliary device
      bnge: Update HSI

Satish Kharat (2):
      enic: retain admin-channel DMA until queues stop
      enic: require DEVCMD2 and set the V2 VF mailbox source

Savvas Etairidis (1):
      net: stmmac: hold the MDIO bus lock during the MAC soft reset

Sebastian Andrzej Siewior (1):
      wifi: wil6210: Replace %pK with %p

Sergey Armodin (1):
      wifi: brcmfmac: pcie: restore FEM control pin mode on Apple BCM43602

SeungJong Ha (3):
      netdevsim: fix use-after-free of skb in nsim_napi_rx()
      rust: net: phy: make &mut Device mean exclusive access
      rust: net: phy: pass &Device to suspend, read_mmd and write_mmd

Shahar Tzarfati (1):
      wifi: iwlwifi: mld: return standard errno from iwl_mld_tx_mpdu()

Sharath Srinivasan (3):
      net/rds: split connection destroy into quiesce and kref-governed free
      net/rds: wait for connections to be freed on transport unload
      net/rds: hold connection references in lookup, sockets and c_passive

Shashank Mohan Jain (1):
      netfilter: ctnetlink: support port filters for SCTP

Shawn Shao (1):
      Bluetooth: l2cap: drop empty ECRED continuations

Shay Drory (16):
      net/mlx5: Distinguish VFs/SFs in the SW system image GUID for LAG grouping
      net/mlx5: LAG, select the MPESW master from the live member snapshot
      net/mlx5: LAG, skip phys LAG prerequisites for a virt LAG
      net/mlx5: LAG, treat virt LAG as a software managed LAG
      net/mlx5: LAG, decouple iteration end-of-walk from MLX5_MAX_PORTS
      net/mlx5: LAG, rename PF naming to fn
      net/mlx5: LAG, resolve affinity indices only in queue-affinity mode
      net/mlx5: LAG: replace fixed MLX5_MAX_PORTS arrays with dynamic allocation
      net/mlx5: LAG, drop MLX5_MAX_PORTS scratch array from device rescan
      net/mlx5: LAG, do not add a device to an already-active virt LAG
      net/mlx5: E-switch, add match-metadata allocator for nested VF/SF eswitches
      net/mlx5: E-switch, match master egress rule by vport metadata
      net/mlx5: E-switch, drop master egress rule under a SW vport LAG
      net/mlx5e: Register eswitch-manager VF/SF self-port with switch-id
      net/mlx5: LAG, enable LAG over functions that do not represent a physical port
      net/mlx5: LAG, allocate an ldev for single-port SD functions

Shazad Hussain (1):
      .mailmap: add entries for Shazad Hussain

Shiji Yang (2):
      wifi: mt76: simplify power calculation for mt7603 and mt7615
      wifi: mt76: connac: remove useless tx_power calculation

Shirong Zhao (1):
      wifi: rtw89: read the beacon header from the skb data

Shitalkumar Gandhi (1):
      wifi: wcn36xx: validate HAL message length in rx callback

Shuangpeng Bai (1):
      can: gs_usb: fix hardware timestamp state for mixed channels

Shubhang Kaushik (Ampere) (1):
      net/sched: sch_cake: skip redundant cake_mq rate updates

Shuo Qin (3):
      wifi: rtw88: Unregister all hardware state when PCI IRQ setup fails
      bna: Keep debugfs accesses within the device resource lifetime
      net: marvell: prestera: Zero SDMA buffer arrays before ring setup

Simon Horman (2):
      tools: ynl-gen: avoid shadow local variable declarations
      MAINTAINERS: Add dcbnl.h to NETWORKING [GENERAL]

Simon Mikuda (5):
      Bluetooth: L2CAP: Don't lower the MPS of a credit based channel
      Bluetooth: btbcm: Add default address for BCM4345C0
      Bluetooth: hci_sync: Fix closing all BISes while their BIG is created
      Bluetooth: L2CAP: Fix missing key size check for L2CAP_ECRED_CONN_REQ
      Bluetooth: lib: Map Connection Failed to be Established to ETIMEDOUT

Simon Schippers (3):
      ptr_ring: add PTR_RING_BATCH
      veth: wake the peer txq in the middle of the NAPI poll
      veth: stop the txq as soon as the ptr_ring is full

Sowmiya Sree Elavalagan (7):
      wifi: ath12k: Add hardware parameter for QCN6432
      wifi: ath12k: Add hardware ring mask for QCN6432
      wifi: ath12k: add hardware registers for QCN6432
      wifi: ath12k: Add hif operation support for QCN6432
      wifi: ath12k: Enable MSI interrupt support for DP interrupt
      wifi: ath12k: store and use MSI data per CE and DP interrupt group for QCN6432
      wifi: ath12k: Derive QMI service instance ID per protection domain

Srinivas Neeli (1):
      net: xilinx: axienet: Derive RX frame length from residue in dmaengine path

Sriram R (3):
      wifi: ath12k: update peer index translation and ML peer ID allocation
      wifi: ath12k: Add peer create confirmation event support
      wifi: ath12k: Add CUMAC device configuration command support

Stanislav Fomichev (12):
      selftests: net: py: add metric output
      selftests: drv-net: add an iperf performance test
      selftests: drv-net: add a kperf runner
      selftests: drv-net: measure devmem performance with kperf
      net: devmem: charge the frag length to TX skb truesize
      net: devmem: use niov_shift in net_devmem_get_niov_at()
      net: devmem: size TX net_iovs from the dmabuf sg table
      selftests: drv-net: devmem: TX from a hugepage-backed dmabuf
      selftests: drv-net: kperf: support request-response tests
      selftests: drv-net: add a closed-loop request-response test
      selftests: drv-net: add a kperf stream test
      selftests: drv-net: remove the iperf performance test

Stanislaw Gruszka (3):
      wifi: iwlegacy: remove configurable watchdog timeout
      wifi: iwlegacy: remove channels debugfs file
      wifi: iwlegacy: remove disable_ht40 debugfs file

Stanislaw Pal (4):
      net: dsa: qca8k: read each register into its own word over MDIO
      net: dsa: qca8k: drop MIB autocast frames once the request is over
      net: dsa: qca8k: check the length of MIB autocast frames
      net: dsa: qca8k: bound the data of a management ack frame

Stefano Garzarella (1):
      MAINTAINERS: Update Stefano Garzarella's email address

Stefano Munari (1):
      net: usb: lan78xx: fix error handling in lan78xx_open()

Stella Stamou (1):
      selftests: net: nat6to4.sh: clean up network namespace on exit

Stephen Hemminger (1):
      net/sched: Retire ipt ematch

Stéphane Grosjean (1):
      MAINTAINERS: add entry for PEAK-System CAN drivers

Subash Abhinov Kasiviswanathan (5):
      net: qualcomm: rmnet: Account for V5 checksum header in headroom
      net: qualcomm: rmnet: Size the first device from the requested data format
      net: qualcomm: rmnet: Fix MTU underflow and clamp to the maximum packet size
      net: qualcomm: rmnet: Publish data format and mux_id only after the MTU update
      net: qualcomm: rmnet: Resize endpoints with dev_set_mtu() and restore on failure

Subbaraya Sundeep (1):
      octeontx2-af: skip NPC_AF_MATCH_STATX access on cn20k

Sumit Kumar (1):
      mailmap: add entry for Sumit Kumar

Sureshkumar S (1):
      can: bittiming: can_calc_bittiming(): fix potential divide-by-zero

Suyuan Wang (5):
      vlan: require real device netns admin to change GVRP and MVRP
      qede: Don't advertise XDP features on VFs without XDP support
      l2tp: require CAP_NET_ADMIN to join the l2tp multicast group
      net: cpsw: don't disable NAPI on early open errors
      net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume

Sven Eckelmann (59):
      batman-adv: mcast: explicitly initialize mcast.num_want_all_rtr{4,6)
      batman-adv: mcast: explicitly initialize mcast.want_all_rtr{4,6}_list
      batman-adv: avoid torn u64 counter reads on 32-bit systems
      batman-adv: bat_v: initialize last_unicast_tx on neighbor creation
      batman-adv: dat: annotate last_update with READ/WRITE_ONCE
      batman-adv: bla: avoid negative reported BATADV_ATTR_LAST_SEEN_MSECS
      batman-adv: tt: annotate last_seen with READ/WRITE_ONCE
      batman-adv: annotate originator last_seen with READ/WRITE_ONCE
      batman-adv: annotate neigh_node last_seen with READ/WRITE_ONCE
      batman-adv: annotate hardif_neigh_node last_seen with READ/WRITE_ONCE
      batman-adv: use matching return types for bool and void functions
      batman-adv: mark read-only MAC address parameters as const
      batman-adv: use bool for boolean flags
      batman-adv: mcast: document the value stored in is_routable
      batman-adv: bla: use dedicated key type for claim hash
      batman-adv: bla: use dedicated key type for backbone gateway hash
      batman-adv: dat: use dedicated key type for DAT hash
      batman-adv: tt: use dedicated key type for hashes
      batman-adv: originator: pass explicit key to orig_hash
      batman-adv: hash: document key argument of hash operations
      batman-adv: never consume skb in BLA rx and DAT incoming snooping
      batman-adv: always consume skb in batadv_forw_packet_alloc()
      batman-adv: split fragment forwarding into lookup and forward
      batman-adv: document skb ownership of always-consuming functions
      batman-adv: tt: increase hash generation when purging clients
      batman-adv: dat: increase hash generation when purging entries
      batman-adv: bla: increase hash generation when purging entries
      batman-adv: increase orig hash generation when purging originators
      batman-adv: document refcount of returned objects
      batman-adv: annotate functions returning objects with __must_check
      batman-adv: mcast: use mla_lock also during mcast_free
      batman-adv: mark functions inheriting critical sections
      batman-adv: bla: register own backbone gw when claiming for local node
      batman-adv: tt: unhash local entries with hlist_del_init_rcu()
      batman-adv: tt: refresh local entry in single flags_lock section
      batman-adv: tt: don't remove unhashed local entries
      batman-adv: tt: don't queue local events for unhashed entries
      batman-adv: tt: remove unannounced local entries via pending state
      batman-adv: tt: keep local entry unchanged when ADD can't be queued
      batman-adv: tt: requeue DEL of pending local entry after failed allocation
      batman-adv: tt: extract removal of pending local entry
      batman-adv: tt: commit only the announced local changes
      batman-adv: tt: avoid list_lock for unchanged local clients
      batman-adv: tt: drop ADD+DEL events of never announced clients
      Revert "batman-adv: tt: drop ADD+DEL events of never announced clients"
      batman-adv: remove unused debug log setup declarations
      batman-adv: tt: don't allocate for updates of queued local changes
      batman-adv: tt: fix return value of batadv_tt_init
      batman-adv: tt: commit sync flags of local entries with their ADD
      batman-adv: tt: limit response for other node to single TVLV size
      batman-adv: tvlv: don't send unicast TVLV with truncated length
      batman-adv: bat_v: don't compare throughput of neighbors by subtraction
      batman-adv: mcast: document rtr want lists in want_lists_lock
      batman-adv: tt: sync requirements of unhash helpers for local entries
      batman-adv: tt: clarify uncounted state of new local entries
      batman-adv: tt: mention purge of pending clients as concurrent removal
      batman-adv: unify kernel-doc about refcount of returned objects
      batman-adv: fix typos in kernel-doc
      batman-adv: correct kernel-doc of return values

TAKANO Mitsuhiro (1):
      net: page_pool: Drop fast and slow from the params kernel-doc

Tamaki Yanagawa (1):
      netfilter: nfnetlink_queue: make skb writable before writing NFQA_L2HDR

Tamizh Chelvam Raja (1):
      .mailmap: add entries for Tamizh Chelvam Raja

Tanuj Sharma (1):
      wifi: rtlwifi: fix P2P NoA bounds check using truncated length

Tariq Toukan (5):
      net/mlx5e: psp: Fix stack info leak in PSP device stats
      net/mlx5e: Fix the UMR padding estimate in the ICOSQ size
      net/mlx5e: Fix the missing WQE count of large striding RQs
      net/mlx5e: Drain old TX SQs before activating new channels
      net/mlx5e: SHAMPO, Reset gso_size of packets the flow dissector rejects

Thanh Nguyen (1):
      netdevsim: allow reload_down when current netns is exiting

Thomas Fourier (4):
      wifi: qtnfmac: topaz: Fix dma_unmap_single() size
      net: mvpp2: fix double free of the replaced rule in mvpp2_ethtool_cls_rule_ins()
      wifi: mt76: sdio: Fix possible data race when dequeuing skb
      octeontx2-af: Prevent double free in nix_setup_txvlan()

Thomas Gerner (1):
      Bluetooth: btbcm: disable read tx power for BeagleV-Ahead

Thorsten Blum (1):
      rust: netlink: remove unnecessary bitfield transmutes

Théo Lebrun (3):
      net: macb: add QUEUE_DISABLE capability to 3 compatibles
      net: macb: add QBV capability to 4 compatibles
      net: macb: move macb_tx_complete() ahead

Tianyi Gao (5):
      veth: refactor NAPI enable paths
      veth: link RX queues to their NAPI instances
      selftests: net: veth: test RX queue NAPI links
      veth: use persistent NAPI config
      selftests: net: veth: test that RX queues keep their NAPI IDs

Tim Douglas (1):
      net: lib8390: avoid truncating the expected receive page

Timo Könnecke (1):
      Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event

Tobias Klauser (5):
      net: altera: Remove unused link state fields
      liquidio: omit unnecessary memset of netdev private data
      qca_spi: omit unnecessary memset of netdev private data
      net/mlx4: omit unnecessary memset of netdev private data
      net: altera: Don't leak priv->rx_ring in free_skbufs()

Tobias Wiesing (2):
      tcp: record the TSval of ACKs sent by a request socket
      selftests/net: packetdrill: add a TSecr test for ACKs of a request socket

Todd Freed (2):
      psp: only give time-wait sockets of PSP connections a validator
      selftests: tc-testing: run dependsOn probes in the base netns

Tomas Paukrt (1):
      wifi: ath10k: add hw_params for Atheros QCA9377-7

Tomasz Figa (1):
      net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition

Ton Sharp (1):
      Bluetooth: hci_event: strip Broadcom vendor bits from legacy adv report type

Tony-TC Lee (3):
      wifi: mt76: mt7925: zero the whole testmode command buffer
      wifi: mt76: mt7925: report an error for an unknown testmode query id
      wifi: mt76: mt7925: accept testmode replies shorter than the buffer

Triet Hoang (1):
      can: convert to DEFINE_SIMPLE_DEV_PM_OPS()

Tristan Madani (1):
      xfrm: check state validity under lock in xfrm_state_find()

Tristram Ha (3):
      net: dsa: microchip: Correct the text encoding of the apostrophe
      net: usb: lan78xx: Start statistics monitoring when link up
      net: usb: lan78xx: Fix a display message

Tung Nguyen (1):
      tipc: remove dangling link in cluster_scope list in tipc_service_delete()

Tuo Li (1):
      Bluetooth: hci_bcm: fix NULL pointer dereference in bcm_set_baudrate()

Umang Pokhriyal (1):
      tun: don't steer a flow to a queue index that no longer exists

Uri Dar (1):
      net/mlx5: E-Switch, Size FDB peer groups for asymmetric peers

Uwe Kleine-König (1):
      wifi: ath10k: sdio: Use pm_sleep_ptr instead of #ifdef CONFIG_PM_SLEEP

Uwe Kleine-König (The Capable Hub) (1):
      Bluetooth: hci_bcm4377: Use named initializers for pci_device_id array

Venkat Yadlapati (1):
      Bluetooth: hci_sync: Check the command support of Read Sync Train Params

Victor Nogueira (1):
      net/sched: em_text: pad the text pattern in the ematch dump

Vignesh Viswanathan (1):
      .mailmap: Add entry for Vignesh Viswanathan

Vikas Gupta (11):
      bnge: restructure VNIC and filter code
      bnge: add NTUPLE/ARFS VNIC
      bnge: add helper functions for multi RSS contexts
      bnge: add RXFH ethtool support
      bnge: add ethtool support to manage RSS contexts
      bnge: remove refcount from L2 filter
      bnge: add NTUPLE filter infrastructure
      bnge: add NTUPLE filter support in ethtool
      bnge: add aRFS flow steering ndo support
      bnge: add cpu_rmap support for IRQ affinity
      bnge: preserve additional RSS context tables

Vincent Bernat (1):
      net/ipv4: check RTNH_F_LINKDOWN before ip_ignore_linkdown()

Vincent Choiniere (1):
      ice: fix Tx hang dump using stale tx_buf[0].skb

Vincent Larkin (1):
      Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851

Vincent Schurink (1):
      wifi: rtw89: set RA init rate level when the station RSSI is known

Vishnu Santhosh (2):
      dt-bindings: net: qcom,bam-dmux: Add memory-region and qcom,vmid properties
      net: wwan: qcom_bam_dmux: Assign restricted DMA pool to remote processor

Vitor Soares (1):
      wifi: ath12k: report TX status for broadcast and multicast frames

Vladimir Oltean (6):
      net: pass the XDP action to generic_xdp_tx() for tracing
      net: validate xmit skbs in generic_xdp_tx()
      net: enetc: let core segment GSO skb when TSO would not fit the TX ring
      net: enetc: reserve VLAN extension BDs for software TSO
      net: enetc: fall back to software TX csum for too long L3 headers
      net: enetc: let core segment GSO skb when headers exceed TSO_HEADER_SIZE

Vladimir Vdovin (2):
      ipv4: Don't cache a pmtu above the device mtu of a path
      selftests: net: pmtu: Add a multipath test with paths of different MTU

Wang Yan (1):
      selftests: bonding: fix shebang of bond-break-lacpdu-tx.sh

Wanhui Fu (13):
      net: marvell: prestera: Add fini function under label err_fdb_init
      net/mlx5: Free the table after storing failure in mlx5dr_domain_get_recalc_cs_ft_addr()
      wifi: rtlwifi: usb: Fix a memory leak on URB submission failure
      net: emac: Unmap emac phy base address and digital block
      wifi: rtw88: Free the H2C skb if PCI TX fails
      net: wan: fsl_ucc_hdlc: Fix resource leak on probe failure
      net: stmmac: rk: Fix clock reference leak on probe failure
      net: dsa: mv88e6xxx: Free irq if checker setup fails
      net: ksz884x: skip buffer cleanup for unallocated descriptor rings
      rtase: Make RX ring cleanup safe to retry
      rtase: Unlink rings when restarting or failing initialization
      rtase: Release RX rings and page pool on IRQ setup failure
      net: stmmac: rk: Fix PHY reset control leak on probe failure

Wei Fang (11):
      ptp: netc: use ioread64_lo_hi/iowrite64_lo_hi for 64-bit register access
      ptp: netc: remove unnecessary pcie_flr() call in probe
      ptp: netc: export netc_timer_get_current_time() for cross-driver use
      net: dsa: netc: tie setup resources and reset to DSA setup/teardown
      net: dsa: netc: use entry ID instead of pointer to track host flood rule
      net: dsa: netc: check return value of ntmp_ipft_delete_entry()
      net: dsa: netc: enable ingress port filtering lookup by default
      net: dsa: netc: add PTP two-step timestamping support
      net: dsa: netc: add PTP one-step timestamping support
      net: dsa: tag_netc: improve log printing in netc_rcv()
      net: dsa: netc: break tstamp_queue walk on first non-expired skb

Wei Jie Law (2):
      net: usb: lan78xx: do not update statistics after a failed read
      net: usb: lan78xx: reject short register and statistics transfers

Wei Tao (2):
      net/sched: cls_fw: allow filter replace without re-specifying mask
      net/sched: cls_flow: avoid integer overflow in perturb_period

Wei Zhang (1):
      .mailmap: add entry for Wei Zhang

Weidong Wang (2):
      cxgb4: reject zero-length write to the MPS trace debugfs files
      net: dsa: sja1105: Limit the bridge ageing time to the MAXAGE range

Weihong Guan (1):
      Bluetooth: hci_event: Use the fallback address when no Local RPA

Wenbo Sun (3):
      ipv4: igmp: report IFA_TARGET_NETNSID in multicast address dumps
      net: hsr: clean up synced addresses and allmulti in hsr_del_port()
      ipv6: check mc_forwarding before calling ip6mr_get_route()

Wenmeng Liu (1):
      .mailmap: add entries for Wenmeng Liu

Wentao Guan (1):
      tcp: cancel cloned request timers without waiting

Wentao Liang (11):
      mlxsw: core_hwmon: unregister the hwmon device on event ops failure
      net: prestera: release the ruleset in prestera_flower_prio_get
      net: mvpp2: free pending TX timestamp skbs when the port is stopped
      mlxsw: spectrum_ptp: release parsing depth on MTPPPC write failure
      net: stmmac: release MDIO node if bus data allocation fails
      can: sun4i_can: sun4ican_probe(): fix clk leak on unbound
      ieee802154: drop the extra phy reference in del_iface
      ieee802154: fakelb: release platform device if driver registration fails
      ieee802154: atusb: drop the URB reference after a failed resubmit
      net/smc: deregister the MR when SG mapping fails
      can: flexcan: flexcan_setup_stop_mode_gpr: fix OF node reference leak

Willem de Bruijn (81):
      net: skbuff: replace ubuf_info ops ptr with type id
      Merge branch 'ionic-make-the-device-command-timeout-configurable'
      Merge branch 'net-stmmac-dwmac-sun8i-enable-flow-control'
      Merge branch 'net-sparx5-lan969x-add-support-for-changing-the-mtu'
      Merge branch 'net-stmmac-add-rk3572-support'
      Merge branch 'tcp-document-and-test-mtu-probing-black-hole-fallback'
      Merge branch 'tunnels-add-core-and-gre-drop-reasons'
      Merge branch 'selftests-drv-net-uso-test-small-mss'
      Merge branch 'bonding-keep-non-ethernet-slaves-out-of-802-3ad-bonds'
      Merge branch 'tcp-mptcp-prevent-blackhole-timeout-arithmetic-wraparound'
      Merge branch 'net-mdio-clause-45-support-for-mdio-bcm-unimac'
      Merge branch 'ibmveth-two-tx-and-reset-fixes'
      Merge branch 'ibmveth-prepare-the-rx-path-for-multi-queue'
      Merge branch 'net-mlx4-tx-helpers-and-deferred-doorbell-fix'
      Merge branch 'ip-tunnels-enable-big-tcp-packets'
      Merge branch 'veth-earlier-txq-wake-and-stop-under-backpressure'
      Merge branch 'net-sparx5-add-router-legs-for-l3-routing-offload'
      Merge branch 'selftests-net-fix-receive-metadata-and-failure-reporting'
      Merge branch 'net-hix5hd2_gmac-support-fixed-link'
      Merge branch 'net-mlx5-speed-up-device-teardown-by-avoiding-rcu-grace-periods'
      Merge branch 'tun-trim-per-packet-work-on-the-write-path'
      Merge branch 'selftests-net-adjust-xskxceiver-to-drv-net'
      Merge branch 'net-dsa-lan9645x-add-vlan-and-bridge-offload'
      Merge branch 'selftests-net-veth-propagate-check-failures-to-exit-status'
      Merge branch 'net-mlx5e-prepare-for-psp-decapsulation'
      Merge branch 'net-ipa-add-qualcomm-sc8180x-ipa-v4-1-support'
      Merge branch 'net-stmmac-dwmac-motorcomm-shutdown-hook-and-wake-on-lan-from-s5'
      Merge branch 'net-qualcomm-rmnet-fix-tx-aggregation-bugs'
      Merge branch 'net-sched-fix-the-add-notification-of-matchall-and-cgroup'
      Merge branch 'ieee802154-hwsim-fix-pib-lifetime-during-teardown-and-error-unwind'
      Merge branch 'net-bcmgenet-support-larger-mtus'
      Merge branch 'dpll-zl3073x-add-device-reset-via-devlink-reload'
      Merge branch 'net-mlx5-expose-sw-roce-monitor-counter-in-vnic-reporter'
      Merge branch 'net-phy-dap8211r-add-led-control-support'
      Merge branch 'seg6-add-end-x-psp-flavor-support-and-selftests'
      Merge branch 'add-ethsw-support-for-renesas-rz-t2h-and-rz-n2h-socs'
      Merge branch 'net-sched-u32_change-fixes'
      Merge branch 'net-stmmac-dwmac-socfpga-add-agilex5-tsn-gmac-support'
      Merge branch 'net-phy-realtek-add-the-mass-production-rtl8251b'
      Merge branch 'net-mctp-avoid-a-zero-refcount-socket-hold'
      Merge branch 'eth-fbnic-queue-stop-fixes'
      Merge branch 'net-sched-reject-binding-actions-with-a-goto-chain-of-another-block'
      Merge branch 'net-lapb-fix-lock-cycles-between-lapb-and-lapbeth'
      Merge branch 'ipv6-keep-fib6-node-serials-from-going-backwards'
      Merge branch 'net-x25-don-t-call-lock_sock-from-softirq-in-x25_kill_by_neigh'
      Merge branch 'mptcp-misc-improvements-for-v7-5'
      Merge branch 'selftests-fib_nexthops-reduce-run-time-to-under-a-minute'
      Merge branch 'tcp-fix-zerocopy-leftover-copy-and-mid-frag-recv_skip_hint'
      Merge branch 'net-mlx5e-fixes-for-the-umr-posting-of-striding-rqs'
      Merge branch 'net-keep-address-dumps-complete-on-device-removal'
      Merge branch 'ipmr-ip6mr-take-mrt_lock-when-filling-the-output-list-of-a-new-mfc-entry'
      Merge branch 'net-rnpgbe-add-basic-management-and-statistics'
      Merge branch 'net-read-dev-mc-under-rcu-for-mc-dump-and-dev_mcast'
      Merge branch 'net-sfp-fix-work-and-hwmon-teardown'
      Merge branch 'bonding-reseed-the-arp-monitor-when-it-starts'
      Merge branch 'net-bcm4908_enet-fix-filling-the-rx-ring-in-open'
      Merge branch 'sit-use-gro_cells-on-receive'
      Merge branch 'flower-offload-refuse-a-tunnel-key-wider-than-the-vni'
      Merge branch 'dpll-add-a-simulated-dpll-device-driver'
      Merge branch 'net-ethernet-mtk_eth_soc-fix-pdma-transmit-dma-bookkeeping'
      Merge branch 'ipv6-move-superseded-pcpu-dsts-to-the-uncached-list'
      Merge branch 'vsock-virtio-reduce-rx-per-packet-socket-overhead'
      Merge branch 'bnge-add-ethtool-register-dump-support'
      Merge branch 'net-stmmac-add-sl2610-ethernet-support'
      Merge branch 'net-stmmac-dwmac-socfpga-route-the-auxiliary-snapshot-trigger-from-the-fpga'
      Merge branch 'selftests-replace-iperf-with-kperf-and-add-rr'
      Merge tag 'ipsec-next-2026-12-16' of git://git.kernel.org/pub/scm/linux/kernel/git/klassert/ipsec-next into local_net-next
      Merge branch 'net-phylink-minor-fixup-to-pcs-handling'
      Merge branch 'eth-mpnic-default-rss-context'
      Merge branch 'tcp-do-not-let-tcp_data_queue_ofo-drive-sk_forward_alloc-negative'
      Merge branch 'mptcp-misc-non-urgent-fixes-for-v7-5'
      Merge branch 'net-mlx5-prepare-for-socket-direct-rdma-in-roce-lag'
      Merge branch 'net-mctp-i3c-fix-bus-removal-and-driver-unbind-races'
      Merge branch 'net-ipa-qsb_max_reads-fix-and-ipa-v4-1-post-review-cleanups'
      Merge branch 'mlxsw-clean-up-error-handling-in-ptp-and-parsing-depth-config'
      Merge branch 'net-bcmgenet-support-for-netif_f_rxfcs'
      Merge branch 'net-stmmac-preliminary-rxc-gating-fixes'
      Merge branch 'net-mctp-test-fix-rcu-usage-and-gateway-test-teardown'
      Merge branch 'net-mctp-undo-mctp_add_dev-when-netdev-registration-fails'
      Merge branch 'selftests-drv-net-test-tc-flower-police-offload'
      Merge branch 'net-sparx5-track-fib-entries-and-trap-them-to-the-cpu'

Xia Yan (9):
      ipv4/ipv6: preserve multicast filters after a failed source leave
      net: dsa: hellcreek: fix device_node leak in hellcreek_led_setup()
      net: ethernet: adi: adin1110: Fix phy_device leak in probe_netdevs()
      net: ethernet: mtk-star-emac: fix device_node leak in mtk_star_probe()
      net: wwan: mhi_wwan_mbim: fix dangling links on registration failure
      ipvlan: fix RX byte accounting for local traffic
      macvlan: fix RX byte accounting for local broadcast and multicast
      ip6_gre: fix changelink conflict checks for L2 tunnels
      NFC: digital: fix target leak after Type 1 Tag discovery

Xiang Mei (1):
      geneve: fix out-of-bounds read in the DF inherit path

Xiangwu Lai (5):
      net: ti: icssg-prueth: Fix device_node refcount leak in prueth_probe()
      net: ti: icssg-prueth-sr1: Fix device_node refcount leak in prueth_probe()
      net: ti: icssg-prueth: Fix port scan issues in prueth_probe()
      net: ti: icssg-prueth-sr1: Fix port scan issues in prueth_probe()
      wifi: mt76: mt7915: fix clock leak in mt798x_wmac_init()

Xin Long (17):
      net: define IPPROTO_QUIC and SOL_QUIC constants
      net: build socket infrastructure for QUIC protocol
      quic: provide common utilities and data structures
      quic: provide family ops for address and protocol
      quic: provide quic.h header files for kernel and userspace
      quic: add stream management
      quic: add connection id management
      quic: add path management
      quic: add congestion control
      quic: add packet number space
      quic: add crypto key derivation and installation
      quic: add crypto packet encryption and decryption
      quic: add timer management
      quic: add packet builder base
      quic: add packet parser base
      sctp: diag: fix stack garbage in IPv6 scope_id during dump_one lookup
      sctp: copy endpoint settings to accepted and peeled-off sockets

Xincheng Wang (1):
      net: ksz884x: remove __init from netdev_init()

Xu Rao (2):
      Bluetooth: hci_vhci: Report write readiness with queued input
      can: bcm: Document cyclic transmission failures

Xuanqiang Luo (5):
      igb/igbvf: disable work items before device removal
      net/mlx5e: kTLS, Simplify error unwind in mlx5e_ktls_set_feature_rx()
      net/mlx5e: TX, Do not open a multi-packet WQE for a single packet
      tcp: do not queue post-FIN segments in tcp_rcv_state_process()
      selftests: net: packetdrill: add test for post-FIN segments

Yadu M G (1):
      mailmap: add entry for Yadu M G

YanXin Li (1):
      net/sched: act_ife: return -EAGAIN after dropping rtnl_lock in load_metaops_and_vet()

Yanghan Ye (3):
      net: airoha: npu: acknowledge only the requested WLAN RX IRQ
      net: airoha: autoremove offload provider device links on consumer unbind
      net: airoha: npu: release PPE statistics mapping on deinit

Yannick Müller (1):
      net: hso: fix use-after-free after failed tty open

Yaohan Li (2):
      Bluetooth: hci_serdev: serialize receive callbacks with protocol teardown
      Bluetooth: hci_serdev: initialize HCI state before publishing protocol readiness

Yifei Sun (1):
      selftests: net: test IPv4 and IPv6 nexthop fallback

Yige Jiang (4):
      net: ti: icssm-prueth: Retain port node references until remove
      fsl/fman: Fix device reference leak in fman_bind() and fman_port_bind()
      tun: release BPF program reference when attaching it fails
      atm: Fix atm_dev reference leak on VCC close for built-in drivers

Yin-Ming Li (3):
      wifi: mt76: mt7921: quiesce work before unregistering
      wifi: mt76: mt7921: drain PCIe activity before freeing queues
      wifi: mt76: mt7921: disable SDIO work before bus teardown

Yingjie Wang (5):
      net: preserve rps_default_mask on failed writes
      tcp: avoid wrapping Fast Open blackhole timeout
      mptcp: avoid wrapping blackhole timeout
      keys, dns: Limit the payload dump in dns_resolver_preparse()
      netdevsim: fix use-after-free of peer cfg in nsim_start_xmit()

Yingying Tang (1):
      .mailmap: add entries for Yingying Tang

Yishai Hadas (2):
      net/mlx5: Declare no DMA segment boundary restriction
      net/mlx5: Declare no DMA segment boundary for data direct device

Yong Liu (1):
      sctp: fix use-after-free after association migration

Yongjian Wang (6):
      tcp: initialize MTU probing before syncing MSS at connection setup
      selftests/net: packetdrill: test tcp_base_mss on passive connections
      selftests/net: packetdrill: add TCP black hole detection tests
      selftests/net: packetdrill: add TCP MTU probing test
      tcp: document black hole detection for tcp_mtu_probing
      selftests/net: packetdrill: test tcp_mtu_probe_floor

Yousef Alhouseen (1):
      ieee802154: hwsim: free PIB after unregistering hardware

Youssef Samir (1):
      net: qrtr: ns: Increase the maximum lookup count

Yu Gao (3):
      net: lapb: drop lapb_list_lock before waiting for users
      net: lapbether: bound the receive queue
      net: lapb: don't transmit lapbeth frames under lapb->lock

Yu Zhang(Yuriy) (1):
      .mailmap: add entry for Yu Zhang(Yuriy)

YuanZhe Liu (6):
      wifi: libertas: check workqueue creation in lbs_add_card()
      wifi: libertas: cancel fw_timeout on disconnect
      wifi: rtw88: usb: drop RX frames received before the device is started
      wifi: mm81x: kill the bulk URB when the wait is interrupted
      wifi: mm81x: report a failed command urb to the caller
      can: bittiming: register_candev(): reject unusable bit-timing constants

Yuanfu Xie (9):
      net: smsc9420: init spinlocks before register_netdev()
      pktgen: set t->net before publishing the proc entry
      net: mvpp2: create stats workqueue before registering ports
      Bluetooth: hci_aml: initialize aml_dev_data earlier in probe
      bcm63xx_enet: init pdev and net_dev before register_netdev
      net: phy: micrel: init PTP state before registering the PHC
      net: hns3: shut down timer and work in hclge_state_uninit
      cxgb: cancel MAC statistics delayed work synchronously
      e100: create the command block pool before register_netdev()

Yuanhe Shu (1):
      selftests: mptcp: sockopt: mask ECN bits when comparing IP_TOS

Yuansheng Yang (4):
      vxlan: fix out-of-bounds read in DF inherit path
      net: mvpp2: clear rxq->descs after dma_free_coherent() on init failure
      sfc: clear efx->xdp_tx_queues after freeing in efx_remove_channels()
      dpaa2-eth: defer freeing S/G table page until after Rx processing

Yuehong Wu (1):
      net: ethernet: adi: adin1110: mask the RX IRQ of the port being stopped

Yuho Choi (2):
      Bluetooth: btintel_pcie: Clear bus master before freeing DMA buffers
      net: ena: reset the device before freeing admin queues on restore error

Yun Wang (1):
      net/smc: reject CLC ACCEPT with version greater than SMC_V2

Yuqi Xu (1):
      net: openvswitch: keep the CT limit RCU pointer type

Yuwei Chen (1):
      net: ti: netcp: fix device node leak in init_slave()

Yuya Kusakabe (2):
      seg6: skip the route refcount in seg6local IPv6 lookups
      seg6: skip the route refcount in seg6local IPv4 lookups

Yuyang Huang (7):
      net: replace mc_dev with a flag in netdev_hw_addr_list
      net: use dev_net_rcu() in __hw_addr_changed()
      net: do not skip addresses when the dumped device is gone
      selftests: net: test address dumps when a device goes away
      net: store the address length in struct netdev_hw_addr
      net: annotate in-place writes of netdev_hw_addr fields
      net: walk dev->mc under RCU in mc dump and dev_mcast

Zeshan Ahmed Nobin (1):
      wifi: rtw88: 8822c: validate bw and nrx read from registers

Zhao Feng (2):
      net: ethernet: ixp4xx: fix OF node leaks in ixp4xx_of_get_platdata()
      net: ixp4xx_hss: fix OF node leaks in ixp4xx_hss_probe()

Zhao Gongyi (1):
      ethtool: tsinfo: avoid holding a netdev reference across dumps

Zhao Li (12):
      wifi: rtw88: usb: stop RX work before unregistering hardware
      wifi: rtw89: update PN state only from correctly decrypted frames
      gve: mark the flow rule cache out of sync when a rule update fails
      wifi: mt76: mt7996: check the RX WCID before using its station link
      wifi: mac80211_hwsim: drain address lookup users before radio removal
      Bluetooth: L2CAP: Fix remote removal of fixed channels
      Bluetooth: L2CAP: preserve queued frame FCS format
      Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
      Bluetooth: L2CAP: keep ERTM state when resending a frame fails
      net: phy: air_en8811h: check PBUS register read errors
      net: sfp: disable state-machine work before releasing GPIOs
      net: sfp: remove hwmon device during SFP teardown

Zheng Shuhao (1):
      Bluetooth: RFCOMM: do not match listener sessions

Zhengchuan Liang (3):
      net: avoid hashing the namespace pointer for device names
      net: openvswitch: avoid hashing the network namespace pointer
      net: stop exposing device base address to userspace

Zhenwen Liang (2):
      net/rds: use wq_has_sleeper() in rds_ib_ring_free()
      net/rds: wake the shutdown waiter after returning the FRWR slot

Zhi-Jun You (1):
      net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer

Zhiqi Zhang (6):
      tcp: roccet: do not restart from idle on RTO retransmission
      selftests: net: packetdrill: add ROCCET RTO test
      tools: ynl: reject missing regen path argument
      selftests: netfilter: fix nft_nat_zones.sh diagnostics
      net: airoha: deinit PPE on offload setup failures
      net: dpaa2-eth: recycle XDP_TX buffers on partial enqueue

Zhu Jun (1):
      can: gw: avoid losing statistics updates on concurrent receive

Ziheng Wei (6):
      wifi: mt76: mt7925: fix mt7925_reverse_frag0_hdr_trans() for MLO
      wifi: mt76: connac: use wcid_to_sta() when dequeuing PM frames
      net: do not use SOCK_INODE() in sock_init_data_uid()
      octeontx2-pf: propagate ME IRQ registration failures
      mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
      sfc: siena: use reset_work in efx_siena_sriov_reset_vf_work()

Zijie Zhao (1):
      net: usb: smsc95xx: check for a full RX header in each loop iteration

Zijun Hu (4):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel 8087:0a2a
      Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for QCA2066

Zizhen Liu (1):
      xen-netback: set SKBFL_SHARED_FRAG in xenvif_skb_zerocopy_prepare()

Zong-Zhe Yang (5):
      wifi: rtw89: debug: support to disable regd learn
      wifi: rtw89: introduce bitmap of supported bands to deal with quirks
      wifi: rtw89: get default channel based on supported bands
      wifi: rtw89: fix band assignment in rtw89_core_update_rx_freq_from_ie()
      wifi: rtw89: leave PS mode before switching chanctx

Zxyan Zhu (4):
      net: stmmac: program the FSM timeout timer
      net: stmmac: enable the XGMAC CSR parity checker
      net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
      net: stmmac: xgmac: read the timestamp status register at the XGMAC address

allen.chien (3):
      wifi: mt76: mt7925: skip WoW ctrl for unassociated stations
      wifi: mt76: mt7925: program the fixed rate table via MCU on MT7928
      wifi: mt76: clamp channel power to the s8 range

huanglicheng (1):
      bridge: match the leaving host when shortening the group timer

james-ly huang (8):
      wifi: mt76: mt7925: drop probe frames received on a foreign channel
      wifi: mt76: mt7925: bound the TX lifetime of P2P mgmt frames
      wifi: mt76: mt7925: give every P2P interface a BMC wcid of its own
      wifi: mt76: mt7925: harden the ROC channel-grant handshake
      wifi: mt76: mt7925: describe the real chandef in ROC requests
      wifi: mt76: mt7925: request the channel before programming a GO BSS
      wifi: mt76: mt7925: inject the deauth for an aging-timeout SAP event
      wifi: mt76: mt7925: track BSS absence and drop stale GO probe responses

luob87709@gmail.com (2):
      Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
      Bluetooth: 6lowpan: unlink closing device and protect RCU lookups

tongzhiwei (1):
      lib: objagg: Fix stats imbalance on hinted-parent error path

xujiahao (4):
      sfc: avoid truncating MCDI hwmon attribute names
      netxen: fix the ring interrupt name buffer
      liquidio: enlarge the interrupt name buffer
      net: xgene: Fix the size of the IRQ name buffer

yusuhao (1):
      mlxbf_gige: propagate IRQ lookup errors

Ömer Mete Kaya (1):
      netdevsim: reject port addition and clean up ports after a failed reload

 .mailmap                                           |   28 +-
 Documentation/ABI/testing/sysfs-timecard           |    4 +-
 Documentation/core-api/dma-api.rst                 |   17 +
 .../bindings/connector/pcie-m2-e-connector.yaml    |    8 +-
 .../bindings/net/airoha,an7583-mdio.yaml           |   25 +-
 .../bindings/net/allwinner,sun8i-a83t-emac.yaml    |    3 +
 .../bindings/net/altr,socfpga-stmmac.yaml          |   19 +-
 .../bindings/net/amlogic,g12a-mdio-mux.yaml        |    6 +-
 .../bindings/net/amlogic,meson-dwmac.yaml          |   29 +-
 .../devicetree/bindings/net/amlogic,t7-dwmac.yaml  |  112 +
 .../bindings/net/bluetooth/brcm,bluetooth.yaml     |    2 +
 .../bindings/net/bluetooth/realtek,bluetooth.yaml  |   11 +-
 .../bindings/net/can/aeroflexgaisler,grcan.yaml    |   65 +
 .../devicetree/bindings/net/can/bosch,cc770.yaml   |  109 +
 .../devicetree/bindings/net/can/cc770.txt          |   53 -
 .../devicetree/bindings/net/can/fsl,flexcan.yaml   |   21 +-
 .../bindings/net/can/fsl,mpc5xxx-mscan.yaml        |  109 +
 .../devicetree/bindings/net/can/grcan.txt          |   28 -
 .../devicetree/bindings/net/can/holt,hi311x.yaml   |   67 +
 .../devicetree/bindings/net/can/holt_hi311x.txt    |   23 -
 .../devicetree/bindings/net/can/ifi,canfd.yaml     |   46 +
 .../devicetree/bindings/net/can/ifi_canfd.txt      |   15 -
 .../devicetree/bindings/net/can/mpc5xxx-mscan.txt  |   53 -
 .../bindings/net/can/renesas,rcar-canfd.yaml       |   57 +-
 .../devicetree/bindings/net/dsa/lantiq,gswip.yaml  |   16 +-
 .../bindings/net/dsa/mediatek,mt7530.yaml          |    9 +-
 .../devicetree/bindings/net/dsa/microchip,ksz.yaml |    4 +-
 .../bindings/net/dsa/microchip,lan937x.yaml        |    7 +-
 .../net/dsa/microchip,lan96455s-switch.yaml        |  212 ++
 .../devicetree/bindings/net/dsa/nxp,sja1105.yaml   |    7 +-
 .../devicetree/bindings/net/dsa/qca8k.yaml         |    4 +-
 .../bindings/net/dsa/renesas,rzn1-a5psw.yaml       |  165 +-
 .../devicetree/bindings/net/dsa/smsc,lan9303.yaml  |   10 +-
 .../bindings/net/hisilicon,hisi-gmac-v1.yaml       |  119 +
 .../bindings/net/hisilicon-femac-mdio.txt          |   22 -
 .../devicetree/bindings/net/hisilicon-femac.txt    |   41 -
 .../bindings/net/hisilicon-hix5hd2-gmac.txt        |   60 -
 Documentation/devicetree/bindings/net/mdio.yaml    |    7 +-
 .../devicetree/bindings/net/mediatek-dwmac.yaml    |   52 +-
 .../bindings/net/nfc/samsung,s3fwrn5.yaml          |    5 +
 .../devicetree/bindings/net/nxp,netc-blk-ctrl.yaml |    1 +
 .../devicetree/bindings/net/qcom,bam-dmux.yaml     |   36 +-
 .../devicetree/bindings/net/qcom,ipa.yaml          |    1 +
 .../devicetree/bindings/net/realtek,rtl8125.yaml   |   43 +
 .../devicetree/bindings/net/rockchip-dwmac.yaml    |   15 +
 .../bindings/net/snps,dwc-qos-ethernet-4.10.yaml   |  224 ++
 .../bindings/net/snps,dwc-qos-ethernet.txt         |  168 -
 .../devicetree/bindings/net/snps,dwmac-common.yaml |   20 +
 .../devicetree/bindings/net/snps,dwmac.yaml        |   22 +-
 .../devicetree/bindings/net/syna,sl2610-dwmac.yaml |  134 +
 .../devicetree/bindings/net/ti,k3-am654-cpts.yaml  |   17 +
 .../bindings/net/wireless/brcm,bcm4329-fmac.yaml   |    8 +
 .../bindings/net/wireless/qcom,ath12k.yaml         |    6 +
 .../bindings/net/wireless/qcom,qcn6432.yaml        |  149 +
 .../bindings/ptp/renesas,rcar-gen4-gptp.yaml       |   64 +
 Documentation/driver-api/dpllsim.rst               |  107 +
 Documentation/driver-api/index.rst                 |    1 +
 Documentation/hwmon/index.rst                      |    1 +
 Documentation/hwmon/ionic-hwmon.rst                |   61 +
 Documentation/netlink/specs/devlink.yaml           |    1 +
 Documentation/netlink/specs/netdev.yaml            |   10 +-
 Documentation/netlink/specs/ovs_datapath.yaml      |   53 +-
 Documentation/netlink/specs/ovs_flow.yaml          |  110 +-
 Documentation/netlink/specs/ovs_packet.yaml        |   22 +-
 Documentation/netlink/specs/ovs_vport.yaml         |   55 +-
 Documentation/netlink/specs/psp.yaml               |    8 +-
 Documentation/netlink/specs/rt-link.yaml           |   50 +
 Documentation/netlink/specs/rt-neigh.yaml          |    4 +
 Documentation/netlink/specs/tc.yaml                |   57 +-
 Documentation/networking/af_xdp.rst                |    6 +-
 Documentation/networking/can.rst                   |   23 +
 .../ethernet/mellanox/mlx5/counters.rst            |   30 +-
 .../device_drivers/ethernet/microsoft/netvsc.rst   |   11 +-
 .../networking/devlink/devlink-shared.rst          |   19 +-
 Documentation/networking/devlink/index.rst         |    1 +
 Documentation/networking/devlink/ionic.rst         |   27 +
 Documentation/networking/devlink/mlx5.rst          |    6 +
 Documentation/networking/devlink/ptp_ocp.rst       |   30 +-
 Documentation/networking/devlink/yt921x.rst        |   37 +
 Documentation/networking/devlink/zl3073x.rst       |   25 +
 Documentation/networking/ip-sysctl.rst             |   80 +-
 Documentation/networking/iso15765-2.rst            |   37 +-
 Documentation/networking/lapb-module.rst           |   22 +-
 Documentation/networking/mptcp-sysctl.rst          |    1 +
 .../networking/net_cachelines/net_device.rst       |    1 +
 .../net_cachelines/netns_ipv4_sysctl.rst           |    2 +-
 .../networking/net_cachelines/tcp_sock.rst         |    1 +
 Documentation/networking/netconsole.rst            |   79 +-
 Documentation/networking/netdev-features.rst       |   10 +-
 Documentation/networking/ppp_generic.rst           |   11 +-
 Documentation/networking/psp.rst                   |   68 +-
 Documentation/networking/scaling.rst               |    9 +
 Documentation/networking/skbuff.rst                |    2 +-
 Documentation/networking/snmp_counter.rst          |    7 +
 Documentation/networking/xfrm/xfrm_sync.rst        |    4 +-
 Documentation/networking/xsk-tx-metadata.rst       |    2 +-
 MAINTAINERS                                        |  107 +-
 arch/alpha/include/uapi/asm/socket.h               |    2 +
 arch/arm/configs/footbridge_defconfig              |    1 -
 arch/arm/configs/h3600_defconfig                   |    1 -
 arch/arm/configs/nhk8815_defconfig                 |    1 -
 arch/arm/configs/omap1_defconfig                   |    1 -
 arch/arm/configs/omap2plus_defconfig               |    1 -
 arch/arm/configs/pxa_defconfig                     |    1 -
 arch/arm/configs/spitz_defconfig                   |    1 -
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts       |    4 +
 arch/arm64/boot/dts/freescale/s32n79.dtsi          |   24 +
 arch/loongarch/configs/loongson32_defconfig        |    3 +-
 arch/loongarch/configs/loongson64_defconfig        |    3 +-
 arch/m68k/configs/amiga_defconfig                  |    1 -
 arch/m68k/configs/apollo_defconfig                 |    1 -
 arch/m68k/configs/atari_defconfig                  |    1 -
 arch/m68k/configs/bvme6000_defconfig               |    1 -
 arch/m68k/configs/hp300_defconfig                  |    1 -
 arch/m68k/configs/mac_defconfig                    |    1 -
 arch/m68k/configs/multi_defconfig                  |    1 -
 arch/m68k/configs/mvme147_defconfig                |    1 -
 arch/m68k/configs/mvme16x_defconfig                |    1 -
 arch/m68k/configs/q40_defconfig                    |    1 -
 arch/m68k/configs/sun3_defconfig                   |    1 -
 arch/m68k/configs/sun3x_defconfig                  |    1 -
 arch/mips/configs/bigsur_defconfig                 |    1 -
 arch/mips/configs/fuloong2e_defconfig              |    1 -
 arch/mips/configs/gpr_defconfig                    |    1 -
 arch/mips/configs/loongson2k_defconfig             |    1 -
 arch/mips/configs/loongson3_defconfig              |    1 -
 arch/mips/configs/mtx1_defconfig                   |    1 -
 arch/mips/configs/rb532_defconfig                  |    1 -
 arch/mips/include/uapi/asm/socket.h                |    2 +
 arch/parisc/configs/generic-32bit_defconfig        |    1 -
 arch/parisc/include/uapi/asm/socket.h              |    2 +
 arch/powerpc/configs/85xx/ge_imp3a_defconfig       |    1 -
 arch/powerpc/configs/amigaone_defconfig            |    1 -
 arch/powerpc/configs/chrp32_defconfig              |    1 -
 arch/powerpc/configs/g5_defconfig                  |    1 -
 arch/powerpc/configs/pmac32_defconfig              |    1 -
 arch/powerpc/configs/ppc64_defconfig               |    1 -
 arch/powerpc/configs/ppc64e_defconfig              |    1 -
 arch/powerpc/include/asm/hvcall.h                  |    5 +-
 arch/s390/configs/debug_defconfig                  |    1 -
 arch/s390/configs/defconfig                        |    1 -
 arch/sh/configs/titan_defconfig                    |    1 -
 arch/sparc/configs/sparc64_defconfig               |    1 -
 arch/sparc/include/uapi/asm/socket.h               |    2 +
 drivers/bluetooth/Kconfig                          |    2 +-
 drivers/bluetooth/Makefile                         |    2 +-
 drivers/bluetooth/btbcm.c                          |   16 +
 drivers/bluetooth/btintel.c                        |  526 +++-
 drivers/bluetooth/btintel.h                        |   21 +
 drivers/bluetooth/btintel_pcie.c                   | 3117 ++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h                   |  244 +-
 drivers/bluetooth/btintel_pcie_debug.c             | 1150 +++++++
 drivers/bluetooth/btintel_pcie_debug.h             |  522 ++++
 drivers/bluetooth/btmrvl_sdio.c                    |    4 +
 drivers/bluetooth/btmtk.c                          |   12 +-
 drivers/bluetooth/btmtksdio.c                      |    8 +-
 drivers/bluetooth/btmtkuart.c                      |   11 +-
 drivers/bluetooth/btqca.c                          |    1 +
 drivers/bluetooth/btusb_main.c                     |   56 +-
 drivers/bluetooth/hci_aml.c                        |    4 +-
 drivers/bluetooth/hci_bcm.c                        |   32 +-
 drivers/bluetooth/hci_bcm4377.c                    |   11 +-
 drivers/bluetooth/hci_nokia.c                      |    9 +-
 drivers/bluetooth/hci_qca.c                        |  221 +-
 drivers/bluetooth/hci_serdev.c                     |   70 +-
 drivers/bluetooth/hci_vhci.c                       |    5 +-
 drivers/bluetooth/virtio_bt.c                      |    2 +-
 drivers/dibs/dibs_loopback.c                       |   14 +-
 drivers/dpll/Kconfig                               |    1 +
 drivers/dpll/Makefile                              |    1 +
 drivers/dpll/dpll_netlink.c                        |   36 +-
 drivers/dpll/dpllsim/Kconfig                       |   16 +
 drivers/dpll/dpllsim/Makefile                      |    4 +
 drivers/dpll/dpllsim/core.c                        |  488 +++
 drivers/dpll/dpllsim/dpll.c                        |  507 ++++
 drivers/dpll/dpllsim/dpllsim.h                     |  111 +
 drivers/dpll/zl3073x/core.c                        |   81 +-
 drivers/dpll/zl3073x/core.h                        |   10 +-
 drivers/dpll/zl3073x/devlink.c                     |   83 +-
 drivers/dpll/zl3073x/flash.c                       |   84 +-
 drivers/dpll/zl3073x/fw.c                          |   33 +-
 drivers/hwmon/Kconfig                              |   13 +
 drivers/hwmon/Makefile                             |    1 +
 drivers/hwmon/ionic-hwmon.c                        |  492 +++
 drivers/infiniband/hw/ionic/ionic_admin.c          |    9 +-
 drivers/infiniband/hw/mlx5/mlx5_ib.h               |    3 +
 drivers/iommu/dma-iommu.c                          |   30 +-
 drivers/net/Kconfig                                |    1 +
 drivers/net/Makefile                               |    1 -
 drivers/net/bonding/bond_3ad.c                     |   24 +-
 drivers/net/bonding/bond_main.c                    |  179 +-
 drivers/net/bonding/bond_options.c                 |    6 +-
 drivers/net/can/Kconfig                            |    1 -
 drivers/net/can/Makefile                           |    1 -
 drivers/net/can/at91_can.c                         |    9 +-
 drivers/net/can/bxcan.c                            |    8 +-
 drivers/net/can/c_can/c_can.h                      |    5 +-
 drivers/net/can/c_can/c_can_main.c                 |    5 +-
 drivers/net/can/c_can/c_can_pci.c                  |    5 +-
 drivers/net/can/c_can/c_can_platform.c             |    5 +-
 drivers/net/can/cc770/cc770_platform.c             |   13 +-
 drivers/net/can/ctucanfd/ctucanfd_base.c           |    6 +-
 drivers/net/can/dev/bittiming.c                    |    8 +-
 drivers/net/can/dev/calc_bittiming.c               |    8 +-
 drivers/net/can/dev/dev.c                          |  105 +-
 drivers/net/can/esd/esdacc.c                       |   12 +-
 drivers/net/can/flexcan/flexcan-core.c             |   29 +-
 drivers/net/can/flexcan/flexcan.h                  |    1 +
 drivers/net/can/grcan.c                            |    4 +-
 drivers/net/can/ifi_canfd/ifi_canfd.c              |    7 +-
 drivers/net/can/janz-ican3.c                       |    2 +-
 drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c |    3 +-
 drivers/net/can/m_can/m_can_pci.c                  |    8 +-
 drivers/net/can/rcar/rcar_canfd.c                  |  109 +-
 drivers/net/can/sja1000/Kconfig                    |    7 -
 drivers/net/can/sja1000/Makefile                   |    1 -
 drivers/net/can/sja1000/ems_pcmcia.c               |  316 --
 drivers/net/can/softing/Kconfig                    |   31 -
 drivers/net/can/softing/Makefile                   |    5 -
 drivers/net/can/softing/softing.h                  |  168 -
 drivers/net/can/softing/softing_cs.c               |  335 --
 drivers/net/can/softing/softing_fw.c               |  700 -----
 drivers/net/can/softing/softing_main.c             |  864 ------
 drivers/net/can/softing/softing_platform.h         |   41 -
 drivers/net/can/spi/hi311x.c                       |    8 +-
 drivers/net/can/spi/mcp251x.c                      |    8 +-
 drivers/net/can/sun4i_can.c                        |    9 +-
 drivers/net/can/usb/Makefile                       |    2 +
 drivers/net/can/usb/ems_usb.c                      |    2 +-
 drivers/net/can/usb/gs_usb.c                       |  541 ++--
 drivers/net/can/usb/kvaser_usb/kvaser_usb.h        |    2 -
 drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c   |   19 +-
 drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c  |  166 +-
 drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c   |   30 +-
 drivers/net/can/usb/ucan.c                         |    2 +-
 drivers/net/can/xilinx_can.c                       |   12 +-
 drivers/net/dsa/Kconfig                            |   11 +-
 drivers/net/dsa/b53/b53_common.c                   |   79 +-
 drivers/net/dsa/b53/b53_priv.h                     |    1 +
 drivers/net/dsa/bcm_sf2.c                          |   77 +-
 drivers/net/dsa/bcm_sf2_regs.h                     |   11 +
 drivers/net/dsa/hirschmann/hellcreek_ptp.c         |    1 +
 drivers/net/dsa/lan9303-core.c                     |    9 +-
 drivers/net/dsa/lantiq/Kconfig                     |    5 +
 drivers/net/dsa/lantiq/mxl-gsw1xx.c                |   26 +
 drivers/net/dsa/lantiq/mxl-gsw1xx.h                |    6 +
 drivers/net/dsa/microchip/Makefile                 |    1 +
 drivers/net/dsa/microchip/ksz9477.c                |  144 +-
 drivers/net/dsa/microchip/ksz_common.c             |    9 +
 drivers/net/dsa/microchip/ksz_common.h             |   12 +-
 drivers/net/dsa/microchip/lan937x_main.c           |   10 +-
 drivers/net/dsa/microchip/lan9645x/Kconfig         |   12 +
 drivers/net/dsa/microchip/lan9645x/Makefile        |   12 +
 drivers/net/dsa/microchip/lan9645x/lan9645x_mac.c  |  264 ++
 drivers/net/dsa/microchip/lan9645x/lan9645x_main.c | 1157 +++++++
 drivers/net/dsa/microchip/lan9645x/lan9645x_main.h |  430 +++
 drivers/net/dsa/microchip/lan9645x/lan9645x_mdb.c  |  256 ++
 drivers/net/dsa/microchip/lan9645x/lan9645x_npi.c  |  116 +
 .../net/dsa/microchip/lan9645x/lan9645x_phylink.c  |  315 ++
 drivers/net/dsa/microchip/lan9645x/lan9645x_port.c |  180 ++
 drivers/net/dsa/microchip/lan9645x/lan9645x_regs.h | 2128 +++++++++++++
 .../net/dsa/microchip/lan9645x/lan9645x_stats.c    |  854 ++++++
 .../net/dsa/microchip/lan9645x/lan9645x_stats.h    |  229 ++
 drivers/net/dsa/microchip/lan9645x/lan9645x_vlan.c |  429 +++
 drivers/net/dsa/motorcomm/Makefile                 |    1 +
 drivers/net/dsa/motorcomm/chip.c                   |  161 +-
 drivers/net/dsa/motorcomm/devlink.c                |  107 +
 drivers/net/dsa/motorcomm/devlink.h                |   18 +
 drivers/net/dsa/motorcomm/mdio_bus.c               |   36 +-
 drivers/net/dsa/motorcomm/mdio_bus.h               |    2 +
 drivers/net/dsa/motorcomm/mib.c                    |   43 +-
 drivers/net/dsa/motorcomm/smi.c                    |   35 +
 drivers/net/dsa/motorcomm/smi.h                    |    2 +
 drivers/net/dsa/mt7530.c                           |    6 +-
 drivers/net/dsa/mv88e6xxx/chip.c                   |    4 +-
 drivers/net/dsa/mv88e6xxx/pcs-639x.c               |    5 +-
 drivers/net/dsa/netc/Kconfig                       |    2 +
 drivers/net/dsa/netc/Makefile                      |    3 +-
 drivers/net/dsa/netc/netc_main.c                   |  421 ++-
 drivers/net/dsa/netc/netc_platform.c               |    1 +
 drivers/net/dsa/netc/netc_ptp.c                    |  890 ++++++
 drivers/net/dsa/netc/netc_switch.h                 |   67 +-
 drivers/net/dsa/netc/netc_switch_hw.h              |    5 +
 drivers/net/dsa/qca/qca8k-8xxx.c                   |   92 +-
 drivers/net/dsa/qca/qca8k-common.c                 |    8 +-
 drivers/net/dsa/qca/qca8k.h                        |   13 +-
 drivers/net/dsa/realtek/Kconfig                    |    1 +
 drivers/net/dsa/realtek/Makefile                   |    5 +-
 drivers/net/dsa/realtek/realtek.h                  |   81 +-
 drivers/net/dsa/realtek/rtl8365mb_main.c           |   69 +-
 drivers/net/dsa/realtek/rtl8365mb_qos.c            |  508 ++++
 drivers/net/dsa/realtek/rtl8365mb_qos.h            |   33 +
 drivers/net/dsa/realtek/rtl8366-core.c             |  379 ---
 drivers/net/dsa/realtek/rtl8366rb.c                |  419 ++-
 drivers/net/dsa/realtek/rtl8366rb.h                |    2 +
 drivers/net/dsa/realtek/rtl83xx-qos.c              |  210 ++
 drivers/net/dsa/realtek/rtl83xx-qos.h              |   20 +
 drivers/net/dsa/rzn1_a5psw.c                       |  235 +-
 drivers/net/dsa/rzn1_a5psw.h                       |   53 +-
 drivers/net/dsa/sja1105/sja1105_main.c             |    3 +
 drivers/net/dsa/sja1105/sja1105_ptp.c              |   16 +-
 drivers/net/ethernet/8390/lib8390.c                |    3 +-
 drivers/net/ethernet/adi/adin1110.c                |   35 +-
 drivers/net/ethernet/airoha/airoha_npu.c           |    9 +-
 drivers/net/ethernet/airoha/airoha_ppe.c           |   39 +-
 drivers/net/ethernet/alibaba/eea/eea_ring.c        |   12 +-
 drivers/net/ethernet/alibaba/eea/eea_ring.h        |    1 +
 drivers/net/ethernet/alibaba/eea/eea_tx.c          |   12 +-
 drivers/net/ethernet/allwinner/sun4i-emac.c        |    8 +-
 drivers/net/ethernet/allwinner/sun4i-emac.h        |    5 +-
 drivers/net/ethernet/altera/altera_tse.h           |    3 -
 drivers/net/ethernet/altera/altera_tse_main.c      |    2 +-
 drivers/net/ethernet/amazon/ena/ena_netdev.c       |    2 +-
 drivers/net/ethernet/amd/xgbe/xgbe-desc.c          |    6 +-
 drivers/net/ethernet/apm/xgene/xgene_enet_main.h   |    2 +-
 .../net/ethernet/aquantia/atlantic/aq_drvinfo.c    |   24 +-
 .../net/ethernet/aquantia/atlantic/aq_drvinfo.h    |    1 +
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c    |   17 +-
 drivers/net/ethernet/aquantia/atlantic/aq_nic.h    |    3 +
 .../net/ethernet/aquantia/atlantic/aq_pci_func.c   |    1 +
 drivers/net/ethernet/aquantia/atlantic/aq_ring.c   |   11 +
 drivers/net/ethernet/atheros/ag71xx.c              |    6 +-
 drivers/net/ethernet/atheros/atl1c/atl1c_main.c    |    1 +
 drivers/net/ethernet/broadcom/bcm4908_enet.c       |  133 +-
 drivers/net/ethernet/broadcom/bcm63xx_enet.c       |   16 +-
 drivers/net/ethernet/broadcom/bgmac-bcma.c         |    2 +-
 drivers/net/ethernet/broadcom/bgmac.c              |   27 +-
 drivers/net/ethernet/broadcom/bnge/Makefile        |    4 +-
 drivers/net/ethernet/broadcom/bnge/bnge.h          |   84 +-
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.c     |    5 +-
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.h     |    1 +
 drivers/net/ethernet/broadcom/bnge/bnge_core.c     |   13 +
 drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c  | 1320 ++++++++
 drivers/net/ethernet/broadcom/bnge/bnge_ethtool.h  |   22 +
 drivers/net/ethernet/broadcom/bnge/bnge_filter.c   |  839 +++++
 drivers/net/ethernet/broadcom/bnge/bnge_filter.h   |  137 +
 drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c |  382 ++-
 drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.h |   14 +-
 drivers/net/ethernet/broadcom/bnge/bnge_netdev.c   | 1213 +++++---
 drivers/net/ethernet/broadcom/bnge/bnge_netdev.h   |  118 +-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.c     |  214 +-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.h     |   11 +-
 drivers/net/ethernet/broadcom/bnge/bnge_rmem.c     |   10 -
 drivers/net/ethernet/broadcom/bnge/bnge_txrx.c     |   60 +-
 drivers/net/ethernet/broadcom/bnge/bnge_txrx.h     |    3 +
 drivers/net/ethernet/broadcom/bnge/bnge_vnic.c     |  333 ++
 drivers/net/ethernet/broadcom/bnge/bnge_vnic.h     |   95 +
 drivers/net/ethernet/broadcom/bnx2.c               |    1 +
 drivers/net/ethernet/broadcom/bnx2x/bnx2x_main.c   |    1 +
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  825 ++---
 drivers/net/ethernet/broadcom/bnxt/bnxt.h          |   48 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c  |   28 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c      |   30 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c      |    6 +-
 drivers/net/ethernet/broadcom/genet/bcmgenet.c     |  872 ++++--
 drivers/net/ethernet/broadcom/genet/bcmgenet.h     |   41 +-
 drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c |    7 +-
 drivers/net/ethernet/broadcom/sb1250-mac.c         |   27 +-
 drivers/net/ethernet/broadcom/tg3.c                |   51 +-
 drivers/net/ethernet/broadcom/tg3.h                |   13 +
 drivers/net/ethernet/brocade/bna/bnad.c            |   21 +-
 drivers/net/ethernet/cadence/macb_main.c           |  315 +-
 drivers/net/ethernet/cavium/liquidio/lio_vf_rep.c  |    2 -
 .../net/ethernet/cavium/liquidio/liquidio_common.h |    2 +-
 drivers/net/ethernet/chelsio/cxgb/cxgb2.c          |    2 +-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c |    2 +
 .../net/ethernet/chelsio/cxgb4/cxgb4_tc_flower.c   |   11 +
 drivers/net/ethernet/cirrus/ep93xx_eth.c           |   26 +-
 drivers/net/ethernet/cisco/enic/enic.h             |   21 +-
 drivers/net/ethernet/cisco/enic/enic_admin.c       |  242 +-
 drivers/net/ethernet/cisco/enic/enic_admin.h       |    4 +-
 drivers/net/ethernet/cisco/enic/enic_dev.c         |   44 +
 drivers/net/ethernet/cisco/enic/enic_dev.h         |    3 +
 drivers/net/ethernet/cisco/enic/enic_main.c        |  129 +-
 drivers/net/ethernet/cisco/enic/enic_mbox.c        |   12 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.c         |   85 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.h         |   15 +
 drivers/net/ethernet/cisco/enic/vnic_devcmd.h      |   34 +
 drivers/net/ethernet/cortina/gemini.c              |   32 +-
 drivers/net/ethernet/faraday/ftmac100.c            |    4 +-
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c     |    3 -
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   |   13 +-
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    |   18 +-
 drivers/net/ethernet/freescale/enetc/Kconfig       |    2 +
 drivers/net/ethernet/freescale/enetc/enetc.c       |  129 +-
 drivers/net/ethernet/freescale/enetc/enetc.h       |    7 +-
 drivers/net/ethernet/freescale/enetc/enetc4_pf.c   |  110 +-
 .../net/ethernet/freescale/enetc/enetc_ethtool.c   |    4 +-
 drivers/net/ethernet/freescale/enetc/enetc_hw.h    |    9 +-
 drivers/net/ethernet/freescale/enetc/enetc_pf.c    |    1 +
 drivers/net/ethernet/freescale/enetc/enetc_pf.h    |    2 +
 .../net/ethernet/freescale/enetc/enetc_pf_common.c |   41 +-
 .../net/ethernet/freescale/enetc/enetc_pf_common.h |    1 +
 drivers/net/ethernet/freescale/enetc/enetc_vf.c    |    2 +
 .../net/ethernet/freescale/enetc/netc_blk_ctrl.c   |  369 +--
 drivers/net/ethernet/freescale/fec_mpc52xx.c       |    6 +-
 drivers/net/ethernet/freescale/fec_mpc52xx.h       |    8 +-
 drivers/net/ethernet/freescale/fec_mpc52xx_phy.c   |    5 +-
 drivers/net/ethernet/freescale/fman/fman.c         |    7 +-
 drivers/net/ethernet/freescale/fman/fman_port.c    |    7 +-
 drivers/net/ethernet/freescale/xgmac_mdio.c        |    5 +-
 drivers/net/ethernet/fungible/funcore/fun_queue.c  |    8 +-
 drivers/net/ethernet/fungible/funeth/funeth_main.c |   17 +-
 drivers/net/ethernet/google/gve/gve.h              |    1 +
 drivers/net/ethernet/google/gve/gve_adminq.c       |    3 +-
 drivers/net/ethernet/google/gve/gve_ethtool.c      |   17 +-
 drivers/net/ethernet/google/gve/gve_rx_dqo.c       |    3 +
 drivers/net/ethernet/hisilicon/Kconfig             |   12 -
 drivers/net/ethernet/hisilicon/Makefile            |    1 -
 drivers/net/ethernet/hisilicon/hip04_eth.c         |    2 +-
 drivers/net/ethernet/hisilicon/hisi_femac.c        |  974 ------
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c      |  100 +-
 drivers/net/ethernet/hisilicon/hns3/hnae3.h        |    1 +
 drivers/net/ethernet/hisilicon/hns3/hns3_debugfs.c |  129 +-
 drivers/net/ethernet/hisilicon/hns3/hns3_enet.c    |   79 +-
 drivers/net/ethernet/hisilicon/hns3/hns3_enet.h    |   18 +
 drivers/net/ethernet/hisilicon/hns3/hns3_ethtool.c |    3 +
 .../ethernet/hisilicon/hns3/hns3pf/hclge_main.c    |    4 +-
 drivers/net/ethernet/huawei/hinic/hinic_port.c     |    2 +-
 drivers/net/ethernet/huawei/hinic3/hinic3_irq.c    |   10 +
 drivers/net/ethernet/huawei/hinic3/hinic3_main.c   |   63 +-
 .../net/ethernet/huawei/hinic3/hinic3_netdev_ops.c |   77 +-
 .../net/ethernet/huawei/hinic3/hinic3_nic_dev.h    |    3 +
 drivers/net/ethernet/huawei/hinic3/hinic3_rss.c    |    7 +-
 drivers/net/ethernet/huawei/hinic3/hinic3_rx.c     |   26 +-
 drivers/net/ethernet/ibm/ibmveth.c                 | 2366 +++++++++++----
 drivers/net/ethernet/ibm/ibmveth.h                 |  183 +-
 drivers/net/ethernet/ibm/ibmvnic.c                 |    6 +-
 drivers/net/ethernet/intel/e100.c                  |   12 +-
 drivers/net/ethernet/intel/i40e/i40e_main.c        |   29 +-
 drivers/net/ethernet/intel/iavf/iavf.h             |    1 +
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c     |   11 +-
 drivers/net/ethernet/intel/iavf/iavf_main.c        |  145 +-
 drivers/net/ethernet/intel/iavf/iavf_virtchnl.c    |    5 +-
 drivers/net/ethernet/intel/ice/devlink/devlink.c   |   11 +-
 drivers/net/ethernet/intel/ice/devlink/devlink.h   |    2 +-
 drivers/net/ethernet/intel/ice/devlink/health.c    |  114 +-
 drivers/net/ethernet/intel/ice/devlink/health.h    |    6 +
 drivers/net/ethernet/intel/ice/ice.h               |    4 +-
 drivers/net/ethernet/intel/ice/ice_adapter.c       |  102 +-
 drivers/net/ethernet/intel/ice/ice_adapter.h       |   12 +-
 drivers/net/ethernet/intel/ice/ice_dcb.c           |    7 +
 drivers/net/ethernet/intel/ice/ice_dcb.h           |    3 +
 drivers/net/ethernet/intel/ice/ice_dpll.c          |   72 +-
 drivers/net/ethernet/intel/ice/ice_dpll.h          |    2 +
 drivers/net/ethernet/intel/ice/ice_eswitch.c       |   48 +-
 drivers/net/ethernet/intel/ice/ice_ethtool.c       |   94 +-
 drivers/net/ethernet/intel/ice/ice_idc.c           |   24 +-
 drivers/net/ethernet/intel/ice/ice_lag.c           |    8 +-
 drivers/net/ethernet/intel/ice/ice_lib.c           |  112 +-
 drivers/net/ethernet/intel/ice/ice_lib.h           |    2 +
 drivers/net/ethernet/intel/ice/ice_main.c          |  322 +-
 drivers/net/ethernet/intel/ice/ice_ptp.c           |   43 +-
 drivers/net/ethernet/intel/ice/ice_ptp.h           |    5 +-
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c        |  186 +-
 drivers/net/ethernet/intel/ice/ice_ptp_hw.h        |    4 +-
 drivers/net/ethernet/intel/ice/ice_switch.c        |   11 +-
 drivers/net/ethernet/intel/ice/ice_switch.h        |    3 +-
 drivers/net/ethernet/intel/idpf/idpf_txrx.c        |    5 +-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c    |   11 +-
 drivers/net/ethernet/intel/igb/igb_main.c          |   18 +-
 drivers/net/ethernet/intel/igbvf/netdev.c          |    4 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c      |   34 +-
 drivers/net/ethernet/marvell/mvmdio.c              |    5 +-
 drivers/net/ethernet/marvell/mvneta.c              |  201 +-
 drivers/net/ethernet/marvell/mvneta_bm.c           |    5 +-
 drivers/net/ethernet/marvell/mvneta_bm.h           |    5 +-
 drivers/net/ethernet/marvell/mvpp2/mvpp2_cls.c     |    1 +
 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c    |   49 +-
 .../net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c |   11 +-
 .../ethernet/marvell/octeontx2/af/rvu_debugfs.c    |    6 +-
 .../ethernet/marvell/octeontx2/af/rvu_devlink.c    |   90 +-
 .../net/ethernet/marvell/octeontx2/af/rvu_nix.c    |    1 +
 .../net/ethernet/marvell/octeontx2/af/rvu_npc_fs.c |    2 +-
 .../net/ethernet/marvell/octeontx2/nic/otx2_pf.c   |   29 +-
 .../net/ethernet/marvell/octeontx2/nic/otx2_txrx.c |   12 +-
 drivers/net/ethernet/marvell/octeontx2/nic/rep.c   |    2 +-
 .../ethernet/marvell/prestera/prestera_devlink.c   |    2 +-
 .../ethernet/marvell/prestera/prestera_flower.c    |    2 +
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |    6 +-
 .../ethernet/marvell/prestera/prestera_switchdev.c |    1 +
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |   52 +-
 drivers/net/ethernet/mediatek/mtk_ppe.c            |   26 +-
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c    |   32 +-
 drivers/net/ethernet/mediatek/mtk_star_emac.c      |   10 +
 drivers/net/ethernet/mediatek/mtk_wed.c            |    4 +-
 drivers/net/ethernet/mellanox/mlx4/alloc.c         |   12 +-
 drivers/net/ethernet/mellanox/mlx4/en_cq.c         |    9 +-
 drivers/net/ethernet/mellanox/mlx4/en_netdev.c     |    3 +-
 drivers/net/ethernet/mellanox/mlx4/en_rx.c         |    5 +-
 drivers/net/ethernet/mellanox/mlx4/en_tx.c         |  100 +-
 drivers/net/ethernet/mellanox/mlx4/intf.c          |   44 +-
 drivers/net/ethernet/mellanox/mlx4/main.c          |   16 +-
 drivers/net/ethernet/mellanox/mlx4/mlx4_en.h       |    3 +-
 drivers/net/ethernet/mellanox/mlx5/core/alloc.c    |   24 +-
 drivers/net/ethernet/mellanox/mlx5/core/cmd.c      |    1 +
 .../net/ethernet/mellanox/mlx5/core/data_direct.c  |    5 +-
 .../mellanox/mlx5/core/diag/reporter_vnic.c        |   86 +-
 .../mellanox/mlx5/core/diag/reporter_vnic.h        |    6 +-
 drivers/net/ethernet/mellanox/mlx5/core/en.h       |   10 +-
 .../net/ethernet/mellanox/mlx5/core/en/devlink.c   |    5 +
 .../net/ethernet/mellanox/mlx5/core/en/params.c    |   32 +-
 drivers/net/ethernet/mellanox/mlx5/core/en/ptp.c   |   29 +-
 drivers/net/ethernet/mellanox/mlx5/core/en/ptp.h   |    4 +-
 drivers/net/ethernet/mellanox/mlx5/core/en/qos.c   |   42 +-
 drivers/net/ethernet/mellanox/mlx5/core/en/qos.h   |    5 +-
 .../ethernet/mellanox/mlx5/core/en/tc/act/police.c |   59 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c |    9 +
 .../ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c  |    8 +
 drivers/net/ethernet/mellanox/mlx5/core/en/txrx.h  |    1 +
 drivers/net/ethernet/mellanox/mlx5/core/en/xdp.h   |    2 -
 .../net/ethernet/mellanox/mlx5/core/en/xsk/setup.c |   22 +-
 .../net/ethernet/mellanox/mlx5/core/en/xsk/setup.h |    2 +
 .../mellanox/mlx5/core/en_accel/en_accel.h         |   22 +
 .../mellanox/mlx5/core/en_accel/flow_tag.h         |   45 +
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         |   56 +-
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.h       |    8 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ktls.c    |   27 +-
 .../ethernet/mellanox/mlx5/core/en_accel/macsec.c  |   37 +-
 .../ethernet/mellanox/mlx5/core/en_accel/macsec.h  |    4 +-
 .../net/ethernet/mellanox/mlx5/core/en_accel/psp.c |   52 +-
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h         |    9 +-
 .../net/ethernet/mellanox/mlx5/core/en_ethtool.c   |   21 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  268 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |  107 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   86 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.h    |    7 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |   51 +-
 .../ethernet/mellanox/mlx5/core/esw/devlink_port.c |   30 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c  |  143 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h  |   29 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |  206 +-
 drivers/net/ethernet/mellanox/mlx5/core/events.c   |   78 +-
 drivers/net/ethernet/mellanox/mlx5/core/fs_cmd.c   |    5 +
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c  |  179 +-
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.h  |   16 +-
 .../net/ethernet/mellanox/mlx5/core/fs_counters.c  |    1 +
 .../net/ethernet/mellanox/mlx5/core/lag/debugfs.c  |    2 +-
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c  |  626 ++--
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.h  |   62 +-
 drivers/net/ethernet/mellanox/mlx5/core/lag/mp.c   |   29 +-
 .../net/ethernet/mellanox/mlx5/core/lag/mpesw.c    |  130 +-
 .../net/ethernet/mellanox/mlx5/core/lag/mpesw.h    |    2 +-
 .../net/ethernet/mellanox/mlx5/core/lag/port_sel.c |   25 +-
 .../ethernet/mellanox/mlx5/core/lag/shared_fdb.c   |  108 +-
 .../ethernet/mellanox/mlx5/core/lib/macsec_fs.c    |   21 +-
 .../ethernet/mellanox/mlx5/core/lib/macsec_fs.h    |    9 +-
 drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c   |  118 +-
 drivers/net/ethernet/mellanox/mlx5/core/main.c     |    6 +-
 .../net/ethernet/mellanox/mlx5/core/mlx5_core.h    |    2 +
 drivers/net/ethernet/mellanox/mlx5/core/pci_irq.c  |   28 +-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.h   |   12 +
 .../net/ethernet/mellanox/mlx5/core/sf/devlink.c   |   61 +-
 .../net/ethernet/mellanox/mlx5/core/sf/hw_table.c  |   62 +-
 drivers/net/ethernet/mellanox/mlx5/core/sf/priv.h  |   12 +-
 .../net/ethernet/mellanox/mlx5/core/sh_devlink.c   |    6 +-
 .../mellanox/mlx5/core/steering/sws/dr_domain.c    |    4 +-
 drivers/net/ethernet/mellanox/mlx5/core/vport.c    |   40 +-
 .../ethernet/mellanox/mlxbf_gige/mlxbf_gige_main.c |   14 +
 drivers/net/ethernet/mellanox/mlxsw/core_hwmon.c   |    2 +-
 drivers/net/ethernet/mellanox/mlxsw/pci.c          |   77 +-
 drivers/net/ethernet/mellanox/mlxsw/reg.h          |    2 +-
 drivers/net/ethernet/mellanox/mlxsw/spectrum.c     |   49 +-
 drivers/net/ethernet/mellanox/mlxsw/spectrum.h     |    3 +
 drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.c |  185 +-
 drivers/net/ethernet/mellanox/mlxsw/spectrum_ptp.h |   14 +
 .../ethernet/mellanox/mlxsw/spectrum_switchdev.c   |    2 +-
 drivers/net/ethernet/meta/fbnic/fbnic_devlink.c    |   16 +-
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c         |   60 +-
 drivers/net/ethernet/meta/fbnic/fbnic_fw.h         |    5 +
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c   |    8 +
 drivers/net/ethernet/meta/fbnic/fbnic_mac.c        |   12 +
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c     |    5 +-
 drivers/net/ethernet/meta/fbnic/fbnic_tlv.c        |   51 +-
 drivers/net/ethernet/meta/fbnic/fbnic_tlv.h        |    6 +-
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c       |   97 +-
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.h       |    1 +
 drivers/net/ethernet/meta/mpnic/Makefile           |    2 +
 drivers/net/ethernet/meta/mpnic/mpnic.h            |    3 +
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h        |  153 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c    |  167 +
 drivers/net/ethernet/meta/mpnic/mpnic_init.c       |   36 +-
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c     |  162 +-
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h     |   15 +
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c        |  276 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h        |   67 +
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c       |  287 +-
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.h       |    8 +
 drivers/net/ethernet/micrel/ks8842.c               |    6 +-
 drivers/net/ethernet/micrel/ksz884x.c              |    5 +-
 drivers/net/ethernet/microchip/enc28j60.c          |    3 +
 .../net/ethernet/microchip/lan966x/lan966x_fdma.c  |    9 +-
 .../net/ethernet/microchip/lan966x/lan966x_main.c  |   29 +-
 .../net/ethernet/microchip/lan966x/lan966x_ptp.c   |    2 +-
 .../ethernet/microchip/lan966x/lan966x_vcap_impl.c |    4 +-
 drivers/net/ethernet/microchip/sparx5/Makefile     |    2 +-
 .../ethernet/microchip/sparx5/lan969x/lan969x.c    |   12 +
 .../ethernet/microchip/sparx5/lan969x/lan969x.h    |    2 +
 .../microchip/sparx5/lan969x/lan969x_fdma.c        |  185 +-
 .../microchip/sparx5/lan969x/lan969x_regs.c        |   18 +
 .../microchip/sparx5/lan969x/lan969x_vcap_ag_api.c |  367 ++-
 .../microchip/sparx5/lan969x/lan969x_vcap_impl.c   |   12 +
 .../net/ethernet/microchip/sparx5/sparx5_ethtool.c |    8 +-
 .../net/ethernet/microchip/sparx5/sparx5_fdma.c    |  322 +-
 .../net/ethernet/microchip/sparx5/sparx5_main.c    |  149 +-
 .../net/ethernet/microchip/sparx5/sparx5_main.h    |  106 +-
 .../ethernet/microchip/sparx5/sparx5_main_regs.h   |  761 ++++-
 .../net/ethernet/microchip/sparx5/sparx5_netdev.c  |   48 +-
 .../net/ethernet/microchip/sparx5/sparx5_police.c  |  431 ++-
 .../net/ethernet/microchip/sparx5/sparx5_port.c    |  123 +-
 .../net/ethernet/microchip/sparx5/sparx5_port.h    |    5 +
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c |   54 +-
 drivers/net/ethernet/microchip/sparx5/sparx5_qos.c |    4 +
 .../net/ethernet/microchip/sparx5/sparx5_regs.c    |   18 +
 .../net/ethernet/microchip/sparx5/sparx5_regs.h    |   18 +
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 2014 ++++++++++++
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   |  112 +-
 drivers/net/ethernet/microchip/sparx5/sparx5_tas.c |   43 +-
 drivers/net/ethernet/microchip/sparx5/sparx5_tc.c  |   14 +-
 .../ethernet/microchip/sparx5/sparx5_tc_flower.c   |    7 +-
 .../ethernet/microchip/sparx5/sparx5_tc_matchall.c |   57 +
 .../ethernet/microchip/sparx5/sparx5_vcap_ag_api.c |  367 ++-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.c   |   57 +-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.h   |    5 +
 .../net/ethernet/microchip/sparx5/sparx5_vlan.c    |    2 +
 drivers/net/ethernet/microchip/vcap/vcap_ag_api.h  |   88 +-
 drivers/net/ethernet/microchip/vcap/vcap_api.c     |  320 +-
 drivers/net/ethernet/microchip/vcap/vcap_api.h     |    6 +-
 .../net/ethernet/microchip/vcap/vcap_api_client.h  |    2 +
 .../net/ethernet/microchip/vcap/vcap_api_debugfs.c |   11 +-
 .../microchip/vcap/vcap_api_debugfs_kunit.c        |    1 +
 .../net/ethernet/microchip/vcap/vcap_api_kunit.c   |  143 +-
 drivers/net/ethernet/microsoft/mana/gdma_main.c    |   50 +-
 drivers/net/ethernet/microsoft/mana/gdma_pci.c     |  181 +-
 drivers/net/ethernet/microsoft/mana/mana_en.c      |  122 +-
 drivers/net/ethernet/microsoft/mana/mana_ethtool.c |    2 +
 drivers/net/ethernet/moxa/moxart_ether.c           |    5 +-
 drivers/net/ethernet/moxa/moxart_ether.h           |    5 +-
 drivers/net/ethernet/mscc/ocelot.c                 |    9 +
 drivers/net/ethernet/mscc/ocelot_net.c             |   19 +-
 drivers/net/ethernet/mucse/rnpgbe/Makefile         |    2 +
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe.h         |   23 +-
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_chip.c    |   57 +-
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c |  254 ++
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_hw.h      |    3 +
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c     |   45 +-
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_main.c    |   21 +-
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.c  |   42 +-
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_mbx_fw.h  |   26 +
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c   |  241 ++
 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.h   |   37 +
 drivers/net/ethernet/natsemi/xtsonic.c             |    9 +-
 drivers/net/ethernet/netronome/nfp/ccm_mbox.c      |   11 +-
 .../net/ethernet/netronome/nfp/flower/offload.c    |   22 +
 drivers/net/ethernet/pensando/ionic/ionic.h        |   13 +-
 drivers/net/ethernet/pensando/ionic/ionic_api.h    |    8 +
 drivers/net/ethernet/pensando/ionic/ionic_aux.c    |  211 +-
 drivers/net/ethernet/pensando/ionic/ionic_aux.h    |    2 +-
 .../net/ethernet/pensando/ionic/ionic_bus_pci.c    |   17 +-
 drivers/net/ethernet/pensando/ionic/ionic_dev.c    |   70 +-
 drivers/net/ethernet/pensando/ionic/ionic_dev.h    |   10 +
 .../net/ethernet/pensando/ionic/ionic_devlink.c    |   77 +
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    |  152 +-
 drivers/net/ethernet/pensando/ionic/ionic_fw.c     |    8 +-
 drivers/net/ethernet/pensando/ionic/ionic_if.h     |  112 +
 drivers/net/ethernet/pensando/ionic/ionic_lif.c    |   11 +-
 drivers/net/ethernet/pensando/ionic/ionic_lif.h    |    8 +-
 drivers/net/ethernet/pensando/ionic/ionic_main.c   |   31 +-
 drivers/net/ethernet/pensando/ionic/ionic_stats.c  |    8 +-
 drivers/net/ethernet/pensando/ionic/ionic_stats.h  |    2 +
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h    |    2 +-
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c   |    3 +-
 drivers/net/ethernet/qlogic/qed/qed_dev.c          |    4 +-
 drivers/net/ethernet/qlogic/qede/qede_main.c       |    7 +-
 drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c   |   38 +-
 drivers/net/ethernet/qualcomm/emac/emac.c          |    6 +-
 drivers/net/ethernet/qualcomm/qca_spi.c            |    3 -
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c |   89 +-
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.h |    2 +-
 .../net/ethernet/qualcomm/rmnet/rmnet_map_data.c   |   36 +-
 drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c    |  116 +-
 drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.h    |    4 +-
 drivers/net/ethernet/realtek/r8169_main.c          |   43 +-
 drivers/net/ethernet/realtek/rtase/rtase_main.c    |   65 +-
 drivers/net/ethernet/sfc/Kconfig                   |    1 -
 drivers/net/ethernet/sfc/Makefile                  |    1 -
 drivers/net/ethernet/sfc/efx_channels.c            |    1 +
 drivers/net/ethernet/sfc/falcon/Kconfig            |   22 -
 drivers/net/ethernet/sfc/falcon/Makefile           |    7 -
 drivers/net/ethernet/sfc/falcon/bitfield.h         |  539 ----
 drivers/net/ethernet/sfc/falcon/efx.c              | 3203 --------------------
 drivers/net/ethernet/sfc/falcon/efx.h              |  273 --
 drivers/net/ethernet/sfc/falcon/enum.h             |  167 -
 drivers/net/ethernet/sfc/falcon/ethtool.c          | 1363 ---------
 drivers/net/ethernet/sfc/falcon/falcon.c           | 2903 ------------------
 drivers/net/ethernet/sfc/falcon/falcon_boards.c    |  761 -----
 drivers/net/ethernet/sfc/falcon/farch.c            | 2859 -----------------
 drivers/net/ethernet/sfc/falcon/farch_regs.h       | 2929 ------------------
 drivers/net/ethernet/sfc/falcon/filter.h           |  269 --
 drivers/net/ethernet/sfc/falcon/io.h               |  285 --
 drivers/net/ethernet/sfc/falcon/mdio_10g.c         |  332 --
 drivers/net/ethernet/sfc/falcon/mdio_10g.h         |  108 -
 drivers/net/ethernet/sfc/falcon/mtd.c              |  121 -
 drivers/net/ethernet/sfc/falcon/net_driver.h       | 1336 --------
 drivers/net/ethernet/sfc/falcon/nic.c              |  510 ----
 drivers/net/ethernet/sfc/falcon/nic.h              |  507 ----
 drivers/net/ethernet/sfc/falcon/phy.h              |   47 -
 drivers/net/ethernet/sfc/falcon/qt202x_phy.c       |  493 ---
 drivers/net/ethernet/sfc/falcon/rx.c               |  978 ------
 drivers/net/ethernet/sfc/falcon/selftest.c         |  815 -----
 drivers/net/ethernet/sfc/falcon/selftest.h         |   52 -
 drivers/net/ethernet/sfc/falcon/tenxpress.c        |  491 ---
 drivers/net/ethernet/sfc/falcon/tx.c               |  645 ----
 drivers/net/ethernet/sfc/falcon/tx.h               |   21 -
 drivers/net/ethernet/sfc/falcon/txc43128_phy.c     |  558 ----
 drivers/net/ethernet/sfc/falcon/workarounds.h      |   41 -
 drivers/net/ethernet/sfc/mcdi_mon.c                |    4 +-
 drivers/net/ethernet/sfc/ptp.c                     |   26 +-
 drivers/net/ethernet/sfc/rx.c                      |    2 +-
 drivers/net/ethernet/sfc/siena/mcdi_mon.c          |    4 +-
 drivers/net/ethernet/sfc/siena/siena_sriov.c       |    2 +-
 drivers/net/ethernet/sfc/siena/tx.c                |    3 +-
 drivers/net/ethernet/sfc/tx.c                      |    3 +-
 drivers/net/ethernet/sgi/ioc3-eth.c                |   30 +-
 drivers/net/ethernet/smsc/smsc9420.c               |    6 +-
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   14 +
 drivers/net/ethernet/stmicro/stmmac/Makefile       |    1 +
 drivers/net/ethernet/stmicro/stmmac/common.h       |   22 +
 .../net/ethernet/stmicro/stmmac/dwmac-eic7700.c    |   30 +-
 .../net/ethernet/stmicro/stmmac/dwmac-generic.c    |    5 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c  |    6 -
 .../net/ethernet/stmicro/stmmac/dwmac-lpc18xx.c    |    5 +-
 .../net/ethernet/stmicro/stmmac/dwmac-mediatek.c   |  372 ++-
 .../net/ethernet/stmicro/stmmac/dwmac-meson8b.c    |   61 +-
 .../net/ethernet/stmicro/stmmac/dwmac-motorcomm.c  |   35 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  206 +-
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c    |  184 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  |  124 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c   |  175 ++
 drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c  |    4 +-
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   16 +-
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    |   10 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   17 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |   17 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h       |    6 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |    6 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  152 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_descs.c   |   22 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |    6 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |   14 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   21 +-
 .../net/ethernet/stmicro/stmmac/stmmac_hwtstamp.c  |   12 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  591 ++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_mdio.c  |   11 +
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  |   19 +-
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |    1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c   |   12 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.h   |    2 +
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   20 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c    |   97 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_vlan.c  |    6 +-
 drivers/net/ethernet/sun/niu.c                     |    2 +-
 drivers/net/ethernet/sun/sunvnet_common.c          |   10 +-
 drivers/net/ethernet/sunplus/spl2sw_driver.c       |   17 +-
 drivers/net/ethernet/tehuti/tn40_mdio.c            |   18 +-
 drivers/net/ethernet/ti/am65-cpsw-nuss.c           |   80 +-
 drivers/net/ethernet/ti/am65-cpsw-nuss.h           |    2 +
 drivers/net/ethernet/ti/am65-cpts.c                |  313 ++
 drivers/net/ethernet/ti/cpsw.c                     |    5 +-
 drivers/net/ethernet/ti/davinci_mdio.c             |   19 +-
 drivers/net/ethernet/ti/icssg/icssg_prueth.c       |   34 +-
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c   |   34 +-
 drivers/net/ethernet/ti/icssg/icssg_stats.c        |    2 +-
 drivers/net/ethernet/ti/icssm/icssm_prueth.c       |    4 -
 drivers/net/ethernet/ti/netcp_ethss.c              |    3 +
 drivers/net/ethernet/via/via-velocity.c            |   27 +
 drivers/net/ethernet/wangxun/libwx/wx_err.c        |   25 +-
 drivers/net/ethernet/wangxun/libwx/wx_ethtool.c    |   15 +-
 drivers/net/ethernet/wangxun/libwx/wx_hw.c         |   96 +-
 drivers/net/ethernet/wangxun/libwx/wx_lib.c        |  195 +-
 drivers/net/ethernet/wangxun/libwx/wx_ptp.c        |   11 +-
 drivers/net/ethernet/wangxun/libwx/wx_type.h       |   19 +-
 drivers/net/ethernet/wangxun/libwx/wx_vf.c         |    4 +-
 drivers/net/ethernet/wangxun/libwx/wx_vf.h         |    2 +
 drivers/net/ethernet/wangxun/libwx/wx_vf_common.c  |  125 +-
 drivers/net/ethernet/wangxun/libwx/wx_vf_common.h  |    2 +-
 drivers/net/ethernet/wangxun/libwx/wx_vf_lib.c     |    7 +-
 drivers/net/ethernet/wangxun/ngbe/ngbe_ethtool.c   |    4 +-
 drivers/net/ethernet/wangxun/ngbe/ngbe_main.c      |   11 +-
 drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c  |    5 +-
 drivers/net/ethernet/wangxun/txgbe/txgbe_aml.c     |    4 +-
 drivers/net/ethernet/wangxun/txgbe/txgbe_ethtool.c |    6 +-
 drivers/net/ethernet/wangxun/txgbe/txgbe_fdir.c    |    2 +-
 drivers/net/ethernet/wangxun/txgbe/txgbe_main.c    |    4 +-
 drivers/net/ethernet/wangxun/txgbe/txgbe_type.h    |    3 -
 .../net/ethernet/wangxun/txgbevf/txgbevf_main.c    |   11 +-
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c  |   20 +-
 drivers/net/ethernet/xircom/xirc2ps_cs.c           |    7 +-
 drivers/net/ethernet/xscale/ixp4xx_eth.c           |    3 +
 drivers/net/ethernet/zte/dinghai/Kconfig           |    1 +
 drivers/net/ethernet/zte/dinghai/Makefile          |    2 +-
 drivers/net/ethernet/zte/dinghai/en_pf.c           |  250 ++
 drivers/net/ethernet/zte/dinghai/en_pf.h           |   56 +
 drivers/net/ethernet/zte/dinghai/zxdh_eq.c         |  142 +
 drivers/net/ethernet/zte/dinghai/zxdh_eq.h         |   62 +
 drivers/net/ethernet/zte/dinghai/zxdh_irq.c        |  401 +++
 drivers/net/ethernet/zte/dinghai/zxdh_irq.h        |   77 +
 drivers/net/geneve.c                               |   25 +-
 drivers/net/hyperv/netvsc_bpf.c                    |   70 +-
 drivers/net/hyperv/netvsc_drv.c                    |   66 +-
 drivers/net/ieee802154/atusb.c                     |   24 +-
 drivers/net/ieee802154/ca8210.c                    |    2 +-
 drivers/net/ieee802154/cc2520.c                    |   10 +-
 drivers/net/ieee802154/fakelb.c                    |   10 +-
 drivers/net/ieee802154/mac802154_hwsim.c           |    8 +-
 drivers/net/ieee802154/mcr20a.c                    |    6 +-
 drivers/net/ipa/Makefile                           |    4 +-
 drivers/net/ipa/data/ipa_data-v4.1.c               |  467 +++
 drivers/net/ipa/gsi_reg.c                          |    1 +
 drivers/net/ipa/ipa_data.h                         |    1 +
 drivers/net/ipa/ipa_main.c                         |    6 +-
 drivers/net/ipa/ipa_qmi_msg.c                      |   25 +-
 drivers/net/ipa/ipa_qmi_msg.h                      |    3 -
 drivers/net/ipa/ipa_reg.c                          |    2 +
 drivers/net/ipa/ipa_reg.h                          |    1 +
 drivers/net/ipa/reg/ipa_reg-v4.1.c                 |  477 +++
 drivers/net/ipvlan/ipvlan_core.c                   |    4 +-
 drivers/net/ipvlan/ipvtap.c                        |   23 +-
 drivers/net/loopback.c                             |    2 +
 drivers/net/macsec.c                               |    2 +
 drivers/net/macvlan.c                              |   39 +-
 drivers/net/macvtap.c                              |   24 +-
 drivers/net/mctp/mctp-i2c.c                        |   80 +-
 drivers/net/mctp/mctp-i3c.c                        |   63 +-
 drivers/net/mdio/Kconfig                           |    7 -
 drivers/net/mdio/Makefile                          |    1 -
 drivers/net/mdio/mdio-bcm-unimac.c                 |  164 +-
 drivers/net/mdio/mdio-hisi-femac.c                 |  150 -
 drivers/net/mdio/mdio-mux-meson-g12a.c             |   50 +-
 drivers/net/net_failover.c                         |    1 +
 drivers/net/netconsole.c                           |  415 ++-
 drivers/net/netdevsim/Makefile                     |    4 +
 drivers/net/netdevsim/bus.c                        |   26 +-
 drivers/net/netdevsim/dev.c                        |   13 +-
 drivers/net/netdevsim/ethtool.c                    |    2 +
 drivers/net/netdevsim/netdev.c                     |   63 +-
 drivers/net/netdevsim/netdevsim.h                  |   40 +
 drivers/net/netdevsim/psample.c                    |    7 +
 drivers/net/netdevsim/tls.c                        |  453 +++
 drivers/net/netkit.c                               |    2 +
 drivers/net/pcs/pcs-rzn1-miic.c                    |   46 +-
 drivers/net/pcs/pcs-xpcs-rk.c                      |   10 +
 drivers/net/pcs/pcs-xpcs.c                         |    4 +
 drivers/net/phy/air_en8811h.c                      |   66 +-
 drivers/net/phy/aquantia/aquantia_main.c           |   58 +-
 drivers/net/phy/as21xxx.c                          |   76 +-
 drivers/net/phy/ax88796b.c                         |  165 +
 drivers/net/phy/ax88796b_rust.rs                   |    4 +-
 drivers/net/phy/dap8211r.c                         |  279 +-
 drivers/net/phy/dp83822.c                          |   71 +
 drivers/net/phy/marvell.c                          |   40 +-
 drivers/net/phy/mediatek/mtk-ge-soc.c              |   31 +
 drivers/net/phy/micrel.c                           |   14 +-
 drivers/net/phy/microchip_rds_ptp.c                |    5 +-
 drivers/net/phy/motorcomm.c                        |  444 ++-
 drivers/net/phy/phy.c                              |    7 +
 drivers/net/phy/phy_device.c                       |   45 +-
 drivers/net/phy/phylink.c                          |   64 +-
 drivers/net/phy/realtek/realtek_hwmon.c            |   12 +-
 drivers/net/phy/realtek/realtek_main.c             |   35 +-
 drivers/net/phy/sfp.c                              |   46 +-
 drivers/net/ppp/Kconfig                            |   18 -
 drivers/net/ppp/Makefile                           |    1 -
 drivers/net/ppp/bsd_comp.c                         | 1170 -------
 drivers/net/ppp/ppp_generic.c                      |   30 +-
 drivers/net/ppp/pppoe.c                            |  101 +-
 drivers/net/pse-pd/pd692x0.c                       |   35 +-
 drivers/net/pse-pd/pse_core.c                      |  306 +-
 drivers/net/pse-pd/realtek-pse-mcu-core.c          |   48 +-
 drivers/net/pse-pd/tps23881.c                      |    7 +-
 drivers/net/tap.c                                  |  192 +-
 drivers/net/team/team_core.c                       |   29 +-
 drivers/net/thunderbolt/main.c                     |  155 +-
 drivers/net/tun.c                                  |   87 +-
 drivers/net/usb/Kconfig                            |   11 +-
 drivers/net/usb/Makefile                           |    3 +-
 drivers/net/usb/aqc111.c                           |   14 +-
 drivers/net/usb/ax88179_178a.c                     |  659 +---
 drivers/net/usb/ax88179_lib.c                      |  545 ++++
 drivers/net/usb/ax88179_lib.h                      |  360 +++
 drivers/net/usb/ax88179a_devices.c                 | 1311 ++++++++
 drivers/net/usb/cdc_ncm.c                          |    5 +-
 drivers/net/usb/ch9200.c                           |    6 +-
 drivers/net/usb/dm9601.c                           |    5 +-
 drivers/net/usb/hso.c                              |   21 +-
 drivers/net/usb/lan78xx.c                          |   38 +-
 drivers/net/usb/pegasus.c                          |    9 +-
 drivers/net/usb/qmi_wwan.c                         |   17 +-
 drivers/net/usb/r8152.c                            |   53 +-
 drivers/net/usb/smsc95xx.c                         |    6 +
 drivers/net/usb/sr9700.c                           |    5 +-
 drivers/net/usb/sr9800.c                           |    5 +-
 drivers/net/usb/sr9800.h                           |    5 +-
 drivers/net/veth.c                                 |  164 +-
 drivers/net/virtio_net.c                           |   74 +-
 drivers/net/vmxnet3/vmxnet3_drv.c                  |   19 +-
 drivers/net/vmxnet3/vmxnet3_int.h                  |    1 -
 drivers/net/vxlan/vxlan_core.c                     |  143 +-
 drivers/net/vxlan/vxlan_private.h                  |    5 +-
 drivers/net/vxlan/vxlan_vnifilter.c                |   24 +-
 drivers/net/wan/fsl_ucc_hdlc.c                     |    4 +-
 drivers/net/wan/hdlc_cisco.c                       |   10 +-
 drivers/net/wan/hdlc_fr.c                          |    5 +-
 drivers/net/wan/ixp4xx_hss.c                       |    7 +
 drivers/net/wan/lapbether.c                        |   73 +-
 drivers/net/wireless/Kconfig                       |    1 -
 drivers/net/wireless/Makefile                      |    1 -
 drivers/net/wireless/ath/ar5523/Kconfig            |    1 -
 drivers/net/wireless/ath/ath.h                     |    2 +-
 drivers/net/wireless/ath/ath10k/core.c             |   57 +-
 drivers/net/wireless/ath/ath10k/hw.h               |    2 -
 drivers/net/wireless/ath/ath10k/mac.c              |   25 +-
 drivers/net/wireless/ath/ath10k/qmi_wlfw_v01.c     |  929 ------
 drivers/net/wireless/ath/ath10k/qmi_wlfw_v01.h     |  278 --
 drivers/net/wireless/ath/ath10k/sdio.c             |   16 +-
 drivers/net/wireless/ath/ath11k/Kconfig            |    1 -
 drivers/net/wireless/ath/ath11k/core.c             |    1 +
 drivers/net/wireless/ath/ath11k/hal.c              |    6 +-
 drivers/net/wireless/ath/ath11k/mac.c              |   47 +-
 drivers/net/wireless/ath/ath11k/wmi.c              |    3 +-
 drivers/net/wireless/ath/ath12k/Kconfig            |    2 +
 drivers/net/wireless/ath/ath12k/Makefile           |    3 +-
 drivers/net/wireless/ath/ath12k/ahb.c              |   54 +-
 drivers/net/wireless/ath/ath12k/ahb.h              |   16 +-
 drivers/net/wireless/ath/ath12k/ce.c               |    7 +-
 drivers/net/wireless/ath/ath12k/ce.h               |    6 +
 drivers/net/wireless/ath/ath12k/cmn_defs.h         |    2 +
 drivers/net/wireless/ath/ath12k/core.c             |   94 +-
 drivers/net/wireless/ath/ath12k/core.h             |   69 +-
 drivers/net/wireless/ath/ath12k/dbring.c           |   16 +-
 drivers/net/wireless/ath/ath12k/dp.c               |   57 +-
 drivers/net/wireless/ath/ath12k/dp.h               |   95 +-
 drivers/net/wireless/ath/ath12k/dp_cmn.h           |   23 +-
 drivers/net/wireless/ath/ath12k/dp_htt.c           |   19 +-
 drivers/net/wireless/ath/ath12k/dp_htt.h           |   15 +
 drivers/net/wireless/ath/ath12k/dp_peer.c          |  358 ++-
 drivers/net/wireless/ath/ath12k/dp_peer.h          |   89 +-
 drivers/net/wireless/ath/ath12k/dp_rx.c            |   10 +-
 drivers/net/wireless/ath/ath12k/dp_rx.h            |   16 +-
 drivers/net/wireless/ath/ath12k/fw.c               |    8 +
 drivers/net/wireless/ath/ath12k/fw.h               |    1 +
 drivers/net/wireless/ath/ath12k/hal.c              |   20 +-
 drivers/net/wireless/ath/ath12k/hal.h              |   17 +-
 drivers/net/wireless/ath/ath12k/hif.h              |   30 +
 drivers/net/wireless/ath/ath12k/htc.c              |   18 +-
 drivers/net/wireless/ath/ath12k/htc.h              |    8 +
 drivers/net/wireless/ath/ath12k/hw.h               |   36 +-
 drivers/net/wireless/ath/ath12k/mac.c              |  641 ++--
 drivers/net/wireless/ath/ath12k/mac.h              |    1 -
 drivers/net/wireless/ath/ath12k/mhi.c              |    8 +-
 drivers/net/wireless/ath/ath12k/pci.c              |  157 +-
 drivers/net/wireless/ath/ath12k/pci.h              |   24 +-
 drivers/net/wireless/ath/ath12k/pcic.c             |  442 +++
 drivers/net/wireless/ath/ath12k/pcic.h             |   24 +
 drivers/net/wireless/ath/ath12k/peer.c             |  235 +-
 drivers/net/wireless/ath/ath12k/peer.h             |   13 +-
 drivers/net/wireless/ath/ath12k/qmi.c              |  734 ++++-
 drivers/net/wireless/ath/ath12k/qmi.h              |   76 +-
 drivers/net/wireless/ath/ath12k/reg.c              |    4 +
 drivers/net/wireless/ath/ath12k/wifi7/Makefile     |    3 +-
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   51 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c         |    4 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c     |    4 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c    |   98 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h    |   18 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c      |  112 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h      |    8 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c      |   32 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c        |   14 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h        |    9 -
 .../net/wireless/ath/ath12k/wifi7/hal_qcc2072.c    |    8 +-
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.c    |  101 +-
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.h    |    2 +-
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.c    |   17 +-
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.h    |    6 +-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  196 +-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   26 +-
 drivers/net/wireless/ath/ath12k/wifi7/pci.h        |    8 +
 drivers/net/wireless/ath/ath12k/wifi8/Makefile     |   10 +
 drivers/net/wireless/ath/ath12k/wifi8/ce.c         |  404 +++
 drivers/net/wireless/ath/ath12k/wifi8/ce.h         |   13 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c       |   31 +
 drivers/net/wireless/ath/ath12k/wifi8/hal.c        |  435 +++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h        |  171 ++
 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |   88 +
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    |  124 +
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |   15 +
 drivers/net/wireless/ath/ath12k/wifi8/hw.c         |  250 ++
 drivers/net/wireless/ath/ath12k/wifi8/hw.h         |   14 +
 drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |   70 +
 drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |   10 +
 drivers/net/wireless/ath/ath12k/wifi8/pci.c        |  105 +
 drivers/net/wireless/ath/ath12k/wifi8/pci.h        |   11 +
 drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |   57 +
 drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |   13 +
 drivers/net/wireless/ath/ath12k/wmi.c              |  636 +++-
 drivers/net/wireless/ath/ath12k/wmi.h              |  180 ++
 drivers/net/wireless/ath/ath9k/ani.c               |    4 +-
 drivers/net/wireless/ath/ath9k/beacon.c            |    4 +
 drivers/net/wireless/ath/ath9k/common-spectral.c   |   41 +-
 drivers/net/wireless/ath/ath9k/common-spectral.h   |   10 +-
 drivers/net/wireless/ath/ath9k/debug.c             |    3 +-
 drivers/net/wireless/ath/ath9k/eeprom.c            |   10 +-
 drivers/net/wireless/ath/ath9k/eeprom.h            |    2 +-
 drivers/net/wireless/ath/ath9k/eeprom_4k.c         |    4 +-
 drivers/net/wireless/ath/ath9k/eeprom_9287.c       |    7 +-
 drivers/net/wireless/ath/ath9k/eeprom_def.c        |    5 +-
 drivers/net/wireless/ath/ath9k/gpio.c              |    2 -
 drivers/net/wireless/ath/ath9k/hif_usb.c           |    7 +
 drivers/net/wireless/ath/ath9k/htc.h               |    3 +-
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c    |   36 +-
 drivers/net/wireless/ath/ath9k/htc_drv_debug.c     |    3 +-
 drivers/net/wireless/ath/ath9k/htc_drv_init.c      |    9 +-
 drivers/net/wireless/ath/ath9k/htc_drv_main.c      |   26 +-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c      |   50 +-
 drivers/net/wireless/ath/ath9k/hw.c                |   46 +
 drivers/net/wireless/ath/ath9k/hw.h                |    2 +
 drivers/net/wireless/ath/ath9k/init.c              |   11 +-
 drivers/net/wireless/ath/ath9k/main.c              |    4 +-
 drivers/net/wireless/ath/ath9k/wmi.c               |   47 +-
 drivers/net/wireless/ath/ath9k/wmi.h               |    2 +-
 drivers/net/wireless/ath/ath9k/xmit.c              |    6 +-
 drivers/net/wireless/ath/wcn36xx/smd.c             |    5 +
 drivers/net/wireless/ath/wil6210/debugfs.c         |    2 +-
 .../wireless/broadcom/brcm80211/brcmfmac/Makefile  |    1 +
 .../net/wireless/broadcom/brcm80211/brcmfmac/bus.h |    9 +
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         |  380 ++-
 .../wireless/broadcom/brcm80211/brcmfmac/chip.c    |   36 +-
 .../wireless/broadcom/brcm80211/brcmfmac/common.c  |   42 +-
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |   32 +-
 .../wireless/broadcom/brcm80211/brcmfmac/core.h    |   20 +
 .../wireless/broadcom/brcm80211/brcmfmac/feature.c |  139 +-
 .../wireless/broadcom/brcm80211/brcmfmac/feature.h |    2 +
 .../wireless/broadcom/brcm80211/brcmfmac/fweh.c    |  130 +-
 .../wireless/broadcom/brcm80211/brcmfmac/fweh.h    |    1 +
 .../broadcom/brcm80211/brcmfmac/fwil_types.h       |  141 +-
 .../broadcom/brcm80211/brcmfmac/fwsignal.c         |   26 +-
 .../wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  |   96 +-
 .../wireless/broadcom/brcm80211/brcmfmac/msgbuf.h  |    9 +-
 .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    |  659 +++-
 .../broadcom/brcm80211/brcmfmac/scan_param.c       |  416 +++
 .../broadcom/brcm80211/brcmfmac/scan_param.h       |   13 +
 .../wireless/broadcom/brcm80211/brcmfmac/sdio.c    |   12 +-
 .../wireless/broadcom/brcm80211/brcmsmac/ampdu.c   |    2 +-
 .../wireless/broadcom/brcm80211/brcmsmac/channel.c |   14 +-
 .../wireless/broadcom/brcm80211/brcmsmac/debug.c   |    2 +-
 .../broadcom/brcm80211/brcmsmac/mac80211_if.c      |    4 +-
 .../wireless/broadcom/brcm80211/brcmsmac/main.c    |  238 +-
 .../wireless/broadcom/brcm80211/brcmsmac/main.h    |   83 +-
 .../net/wireless/broadcom/brcm80211/brcmsmac/stf.c |   22 +-
 .../broadcom/brcm80211/include/brcm_hw_ids.h       |    2 +
 .../broadcom/brcm80211/include/chipcommon.h        |    5 +
 drivers/net/wireless/intel/iwlegacy/3945-mac.c     |    2 +-
 drivers/net/wireless/intel/iwlegacy/3945.c         |    2 -
 drivers/net/wireless/intel/iwlegacy/4965-mac.c     |    2 +-
 drivers/net/wireless/intel/iwlegacy/4965.c         |    1 -
 drivers/net/wireless/intel/iwlegacy/common.c       |   36 +-
 drivers/net/wireless/intel/iwlegacy/common.h       |   10 +-
 drivers/net/wireless/intel/iwlegacy/debug.c        |  149 -
 drivers/net/wireless/intel/iwlwifi/Makefile        |    2 +
 drivers/net/wireless/intel/iwlwifi/cfg/bz.c        |    4 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c        |    4 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c        |    4 +-
 drivers/net/wireless/intel/iwlwifi/dvm/Makefile    |    2 +
 drivers/net/wireless/intel/iwlwifi/dvm/agn.h       |    5 +-
 drivers/net/wireless/intel/iwlwifi/dvm/rx.c        |    6 +
 drivers/net/wireless/intel/iwlwifi/fw/acpi.c       |   43 +-
 drivers/net/wireless/intel/iwlwifi/fw/acpi.h       |   16 +-
 .../wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h   |    8 +-
 .../net/wireless/intel/iwlwifi/fw/api/datapath.h   |   41 +-
 .../net/wireless/intel/iwlwifi/fw/api/mac-cfg.h    |   55 +-
 drivers/net/wireless/intel/iwlwifi/fw/api/rx.h     |   40 +-
 drivers/net/wireless/intel/iwlwifi/fw/api/tx.h     |   11 +-
 drivers/net/wireless/intel/iwlwifi/fw/dbg-old.c    |    3 +
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c        |   28 +-
 drivers/net/wireless/intel/iwlwifi/fw/file.h       |   12 +-
 drivers/net/wireless/intel/iwlwifi/fw/img.h        |    5 +
 drivers/net/wireless/intel/iwlwifi/fw/init.c       |   64 -
 drivers/net/wireless/intel/iwlwifi/fw/notif-wait.c |    7 +-
 drivers/net/wireless/intel/iwlwifi/fw/notif-wait.h |   20 +-
 drivers/net/wireless/intel/iwlwifi/fw/pnvm.c       |   23 +-
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.c |   49 +-
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.h |    5 +-
 drivers/net/wireless/intel/iwlwifi/fw/runtime.h    |    5 -
 drivers/net/wireless/intel/iwlwifi/fw/uefi.c       |   52 +-
 drivers/net/wireless/intel/iwlwifi/fw/uefi.h       |   22 +-
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c   |   36 +-
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.h   |    2 +-
 .../wireless/intel/iwlwifi/iwl-devtrace-iwlwifi.h  |    4 +-
 drivers/net/wireless/intel/iwlwifi/iwl-devtrace.c  |   12 +-
 drivers/net/wireless/intel/iwlwifi/iwl-devtrace.h  |   10 +-
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c       |  234 +-
 drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c |   10 +-
 drivers/net/wireless/intel/iwlwifi/iwl-prph.h      |    1 -
 drivers/net/wireless/intel/iwlwifi/iwl-trans.c     |  111 +-
 drivers/net/wireless/intel/iwlwifi/iwl-trans.h     |  247 +-
 drivers/net/wireless/intel/iwlwifi/iwl-utils.c     |    8 +-
 drivers/net/wireless/intel/iwlwifi/mei/Makefile    |    2 +
 drivers/net/wireless/intel/iwlwifi/mei/main.c      |    8 +-
 drivers/net/wireless/intel/iwlwifi/mld/Makefile    |    2 +
 drivers/net/wireless/intel/iwlwifi/mld/ap.c        |    4 -
 drivers/net/wireless/intel/iwlwifi/mld/constants.h |    7 -
 drivers/net/wireless/intel/iwlwifi/mld/d3.c        |  486 ++-
 drivers/net/wireless/intel/iwlwifi/mld/debugfs.c   |   93 +-
 drivers/net/wireless/intel/iwlwifi/mld/debugfs.h   |  115 +-
 drivers/net/wireless/intel/iwlwifi/mld/fw.c        |   79 +-
 drivers/net/wireless/intel/iwlwifi/mld/iface.c     |   20 +-
 drivers/net/wireless/intel/iwlwifi/mld/key.c       |   67 +-
 drivers/net/wireless/intel/iwlwifi/mld/key.h       |    6 +-
 drivers/net/wireless/intel/iwlwifi/mld/link.c      |   92 +-
 drivers/net/wireless/intel/iwlwifi/mld/link.h      |   15 +
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c  |  281 +-
 drivers/net/wireless/intel/iwlwifi/mld/mcc.c       |   20 -
 drivers/net/wireless/intel/iwlwifi/mld/mld.c       |   46 +-
 drivers/net/wireless/intel/iwlwifi/mld/mld.h       |   90 +-
 drivers/net/wireless/intel/iwlwifi/mld/mlo.c       |   32 +-
 drivers/net/wireless/intel/iwlwifi/mld/mlo.h       |    5 +-
 drivers/net/wireless/intel/iwlwifi/mld/nan.c       |  112 +-
 drivers/net/wireless/intel/iwlwifi/mld/nan.h       |    2 -
 drivers/net/wireless/intel/iwlwifi/mld/notif.c     |   14 +-
 drivers/net/wireless/intel/iwlwifi/mld/power.c     |  176 +-
 drivers/net/wireless/intel/iwlwifi/mld/ptp.c       |   10 +-
 .../net/wireless/intel/iwlwifi/mld/regulatory.c    |  194 +-
 drivers/net/wireless/intel/iwlwifi/mld/rx.c        |  148 +-
 drivers/net/wireless/intel/iwlwifi/mld/scan.c      |   42 +-
 drivers/net/wireless/intel/iwlwifi/mld/sta.c       |  105 +-
 drivers/net/wireless/intel/iwlwifi/mld/stats.c     |   33 +-
 .../net/wireless/intel/iwlwifi/mld/tests/utils.c   |    1 +
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c       |    9 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c        |  102 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.h        |    6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/Makefile    |    2 +
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c        |    5 +-
 drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c   |   10 +-
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c        |   59 +-
 drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c  |   11 +-
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c  |   27 +-
 .../net/wireless/intel/iwlwifi/mvm/mld-mac80211.c  |    6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/mld-sta.c   |   14 +-
 drivers/net/wireless/intel/iwlwifi/mvm/mvm.h       |    5 -
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c       |   56 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c        |    6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c      |   19 +-
 drivers/net/wireless/intel/iwlwifi/mvm/sta.c       |   90 +-
 .../net/wireless/intel/iwlwifi/mvm/time-event.c    |    1 +
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c        |   24 +-
 drivers/net/wireless/intel/iwlwifi/mvm/utils.c     |    4 +-
 .../net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c |  226 +-
 drivers/net/wireless/intel/iwlwifi/pcie/internal.h |   42 +-
 .../intel/iwlwifi/pcie/iwl-context-info-v2.h       |   16 +-
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c       |  433 +--
 .../net/wireless/intel/iwlwifi/pcie/trans-gen2.c   |    3 +
 drivers/net/wireless/intel/iwlwifi/pcie/trans.c    |   22 +-
 drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c  |  173 +-
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c       |   69 +-
 drivers/net/wireless/intel/iwlwifi/pcie/utils.h    |    7 +-
 drivers/net/wireless/marvell/libertas/if_usb.c     |    6 +
 drivers/net/wireless/marvell/libertas/main.c       |    9 +
 drivers/net/wireless/mediatek/mt76/agg-rx.c        |   13 +-
 drivers/net/wireless/mediatek/mt76/channel.c       |  144 +-
 drivers/net/wireless/mediatek/mt76/debugfs.c       |    3 +
 drivers/net/wireless/mediatek/mt76/dma.c           |    3 +-
 drivers/net/wireless/mediatek/mt76/mac80211.c      |  350 ++-
 drivers/net/wireless/mediatek/mt76/mt76.h          |  117 +-
 drivers/net/wireless/mediatek/mt76/mt7603/mac.c    |   27 +-
 drivers/net/wireless/mediatek/mt76/mt7603/main.c   |    8 +-
 drivers/net/wireless/mediatek/mt76/mt7603/mcu.c    |    8 +-
 drivers/net/wireless/mediatek/mt76/mt7603/mt7603.h |    1 +
 drivers/net/wireless/mediatek/mt76/mt7615/init.c   |    6 +
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c    |   20 +-
 drivers/net/wireless/mediatek/mt76/mt7615/mcu.c    |   33 +-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c   |   28 +-
 drivers/net/wireless/mediatek/mt76/mt7615/usb.c    |    2 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mac.c   |    3 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.c   |   94 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.h   |   30 +-
 drivers/net/wireless/mediatek/mt76/mt76x0/pci.c    |    4 +-
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c    |    3 +-
 drivers/net/wireless/mediatek/mt76/mt76x02.h       |    2 +
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c   |   22 +-
 drivers/net/wireless/mediatek/mt76/mt76x02_mmio.c  |   31 +-
 drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c  |   25 +-
 drivers/net/wireless/mediatek/mt76/mt76x02_util.c  |   11 +-
 drivers/net/wireless/mediatek/mt76/mt76x2/pci.c    |    3 +-
 .../net/wireless/mediatek/mt76/mt76x2/pci_main.c   |    1 +
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c    |    3 +-
 .../net/wireless/mediatek/mt76/mt7915/debugfs.c    |   55 +-
 drivers/net/wireless/mediatek/mt76/mt7915/eeprom.c |    2 +-
 drivers/net/wireless/mediatek/mt76/mt7915/eeprom.h |    2 +
 drivers/net/wireless/mediatek/mt76/mt7915/init.c   |   29 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c    |   51 +-
 drivers/net/wireless/mediatek/mt76/mt7915/main.c   |   27 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.c    |  164 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.h    |   10 +
 drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h |    3 +
 drivers/net/wireless/mediatek/mt76/mt7915/soc.c    |    8 +-
 .../net/wireless/mediatek/mt76/mt7921/debugfs.c    |    3 +-
 drivers/net/wireless/mediatek/mt76/mt7921/init.c   |   31 +
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c    |    7 +-
 drivers/net/wireless/mediatek/mt76/mt7921/main.c   |   56 +-
 drivers/net/wireless/mediatek/mt76/mt7921/mcu.c    |  143 +-
 drivers/net/wireless/mediatek/mt76/mt7921/pci.c    |   40 +-
 drivers/net/wireless/mediatek/mt76/mt7921/sdio.c   |   17 +-
 .../net/wireless/mediatek/mt76/mt7921/testmode.c   |    4 +
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c    |    3 -
 drivers/net/wireless/mediatek/mt76/mt7925/Makefile |    2 +-
 .../net/wireless/mediatek/mt76/mt7925/debugfs.c    |    8 +-
 drivers/net/wireless/mediatek/mt76/mt7925/init.c   |   54 +
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c    |  131 +-
 drivers/net/wireless/mediatek/mt76/mt7925/main.c   |  721 ++++-
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c    |  489 ++-
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.h    |   13 +-
 drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h |   26 +-
 drivers/net/wireless/mediatek/mt76/mt7925/nan.c    |  604 +++-
 drivers/net/wireless/mediatek/mt76/mt7925/nan.h    |  118 +
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c    |  534 ++++
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.h    |   82 +
 drivers/net/wireless/mediatek/mt76/mt7925/pci.c    |   13 +
 .../net/wireless/mediatek/mt76/mt7925/pci_mac.c    |   63 +-
 drivers/net/wireless/mediatek/mt76/mt7925/regs.h   |    8 +
 .../net/wireless/mediatek/mt76/mt7925/testmode.c   |   15 +-
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c    |    4 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h        |  154 +-
 drivers/net/wireless/mediatek/mt76/mt792x_core.c   |  142 +-
 drivers/net/wireless/mediatek/mt76/mt792x_dma.c    |    3 +
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c    |    4 +
 .../net/wireless/mediatek/mt76/mt7996/debugfs.c    |   58 +-
 drivers/net/wireless/mediatek/mt76/mt7996/dma.c    |   25 +-
 drivers/net/wireless/mediatek/mt76/mt7996/init.c   |   35 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c    |  147 +-
 drivers/net/wireless/mediatek/mt76/mt7996/main.c   |  545 ++--
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c    |  415 ++-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h    |   63 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h |   14 +
 drivers/net/wireless/mediatek/mt76/mt7996/regs.h   |    6 +
 drivers/net/wireless/mediatek/mt76/scan.c          |    7 +-
 drivers/net/wireless/mediatek/mt76/sdio.c          |   20 +-
 drivers/net/wireless/mediatek/mt76/sdio_txrx.c     |   28 +-
 drivers/net/wireless/mediatek/mt76/tx.c            |  110 +-
 drivers/net/wireless/mediatek/mt76/usb.c           |    8 +-
 drivers/net/wireless/morsemicro/mm81x/command.c    |   30 +-
 .../net/wireless/morsemicro/mm81x/command_defs.h   |   38 +-
 drivers/net/wireless/morsemicro/mm81x/core.h       |    1 +
 drivers/net/wireless/morsemicro/mm81x/fw.c         |   27 +-
 drivers/net/wireless/morsemicro/mm81x/fw.h         |    3 +-
 drivers/net/wireless/morsemicro/mm81x/hw.c         |    3 +-
 drivers/net/wireless/morsemicro/mm81x/mac.c        |  162 +-
 drivers/net/wireless/morsemicro/mm81x/mmrc.c       |  257 +-
 drivers/net/wireless/morsemicro/mm81x/mmrc.h       |   13 +-
 drivers/net/wireless/morsemicro/mm81x/rc.c         |   18 +-
 drivers/net/wireless/morsemicro/mm81x/skbq.h       |   22 +-
 drivers/net/wireless/morsemicro/mm81x/usb.c        |    5 +-
 drivers/net/wireless/morsemicro/mm81x/yaps.c       |   17 +-
 drivers/net/wireless/nxp/nxpwifi/11n.c             |    3 +-
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c   |    6 +-
 drivers/net/wireless/nxp/nxpwifi/cfg.h             |  151 +
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c        |  294 +-
 drivers/net/wireless/nxp/nxpwifi/cfp.c             |    3 +-
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c          |   11 +
 drivers/net/wireless/nxp/nxpwifi/cmdevt.h          |    1 +
 drivers/net/wireless/nxp/nxpwifi/debugfs.c         |  711 +++++
 drivers/net/wireless/nxp/nxpwifi/fw.h              |  129 +
 drivers/net/wireless/nxp/nxpwifi/init.c            |    2 +
 drivers/net/wireless/nxp/nxpwifi/join.c            |    1 +
 drivers/net/wireless/nxp/nxpwifi/main.c            |    5 +-
 drivers/net/wireless/nxp/nxpwifi/main.h            |    5 +-
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c         |  232 ++
 drivers/net/wireless/nxp/nxpwifi/sta_event.c       |    3 +-
 drivers/net/wireless/purelifi/plfxlc/mac.c         |    6 -
 drivers/net/wireless/quantenna/Kconfig             |   17 -
 drivers/net/wireless/quantenna/Makefile            |    7 -
 drivers/net/wireless/quantenna/qtnfmac/Kconfig     |   21 -
 drivers/net/wireless/quantenna/qtnfmac/Makefile    |   30 -
 drivers/net/wireless/quantenna/qtnfmac/bus.h       |  158 -
 drivers/net/wireless/quantenna/qtnfmac/cfg80211.c  | 1293 --------
 drivers/net/wireless/quantenna/qtnfmac/cfg80211.h  |   18 -
 drivers/net/wireless/quantenna/qtnfmac/commands.c  | 2765 -----------------
 drivers/net/wireless/quantenna/qtnfmac/commands.h  |   82 -
 drivers/net/wireless/quantenna/qtnfmac/core.c      |  933 ------
 drivers/net/wireless/quantenna/qtnfmac/core.h      |  159 -
 drivers/net/wireless/quantenna/qtnfmac/debug.c     |   23 -
 drivers/net/wireless/quantenna/qtnfmac/debug.h     |   37 -
 drivers/net/wireless/quantenna/qtnfmac/event.c     |  797 -----
 drivers/net/wireless/quantenna/qtnfmac/event.h     |   14 -
 drivers/net/wireless/quantenna/qtnfmac/pcie/pcie.c |  493 ---
 .../wireless/quantenna/qtnfmac/pcie/pcie_priv.h    |   90 -
 .../wireless/quantenna/qtnfmac/pcie/pearl_pcie.c   | 1199 --------
 .../quantenna/qtnfmac/pcie/pearl_pcie_ipc.h        |   82 -
 .../quantenna/qtnfmac/pcie/pearl_pcie_regs.h       |  121 -
 .../wireless/quantenna/qtnfmac/pcie/topaz_pcie.c   | 1234 --------
 .../quantenna/qtnfmac/pcie/topaz_pcie_ipc.h        |   94 -
 .../quantenna/qtnfmac/pcie/topaz_pcie_regs.h       |   45 -
 drivers/net/wireless/quantenna/qtnfmac/qlink.h     | 1891 ------------
 .../net/wireless/quantenna/qtnfmac/qlink_util.c    |  303 --
 .../net/wireless/quantenna/qtnfmac/qlink_util.h    |   73 -
 .../net/wireless/quantenna/qtnfmac/qtn_hw_ids.h    |   35 -
 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.c   |  162 -
 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.h   |   65 -
 .../net/wireless/quantenna/qtnfmac/shm_ipc_defs.h  |   33 -
 drivers/net/wireless/quantenna/qtnfmac/switchdev.h |   24 -
 drivers/net/wireless/quantenna/qtnfmac/trans.c     |  213 --
 drivers/net/wireless/quantenna/qtnfmac/trans.h     |   44 -
 drivers/net/wireless/quantenna/qtnfmac/util.c      |  123 -
 drivers/net/wireless/quantenna/qtnfmac/util.h      |   34 -
 drivers/net/wireless/ralink/rt2x00/rt2800lib.c     |    8 +-
 drivers/net/wireless/ralink/rt2x00/rt61pci.c       |   10 +-
 drivers/net/wireless/ralink/rt2x00/rt73usb.c       |    8 +-
 drivers/net/wireless/realtek/rtl818x/rtl8180/dev.c |   10 +-
 drivers/net/wireless/realtek/rtl8xxxu/8192c.c      |    1 +
 drivers/net/wireless/realtek/rtl8xxxu/core.c       |  274 +-
 drivers/net/wireless/realtek/rtl8xxxu/regs.h       |    9 +
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h   |   12 +-
 .../rtlwifi/btcoexist/halbtc8822bwifionly.c        |   44 -
 .../rtlwifi/btcoexist/halbtc8822bwifionly.h        |   14 -
 drivers/net/wireless/realtek/rtlwifi/pci.c         |   18 +-
 drivers/net/wireless/realtek/rtlwifi/ps.c          |    8 +-
 drivers/net/wireless/realtek/rtlwifi/rc.c          |    2 +-
 drivers/net/wireless/realtek/rtlwifi/regd.c        |    6 +-
 .../net/wireless/realtek/rtlwifi/rtl8188ee/fw.h    |    2 +-
 .../net/wireless/realtek/rtlwifi/rtl8192ce/trx.c   |    2 +
 .../net/wireless/realtek/rtlwifi/rtl8192d/reg.h    |    4 +
 .../wireless/realtek/rtlwifi/rtl8192d/trx_common.c |    2 +
 .../net/wireless/realtek/rtlwifi/rtl8192du/hw.c    |   18 +-
 .../net/wireless/realtek/rtlwifi/rtl8192du/sw.c    |    2 +-
 .../net/wireless/realtek/rtlwifi/rtl8192du/trx.c   |   45 +
 .../net/wireless/realtek/rtlwifi/rtl8192du/trx.h   |    4 +
 .../net/wireless/realtek/rtlwifi/rtl8192ee/fw.h    |    2 +-
 .../net/wireless/realtek/rtlwifi/rtl8821ae/fw.h    |    2 +-
 drivers/net/wireless/realtek/rtlwifi/usb.c         |   62 +-
 drivers/net/wireless/realtek/rtlwifi/usb.h         |    1 +
 drivers/net/wireless/realtek/rtw88/bf.h            |    7 +
 drivers/net/wireless/realtek/rtw88/debug.c         |    4 +-
 drivers/net/wireless/realtek/rtw88/efuse.c         |    2 +-
 drivers/net/wireless/realtek/rtw88/fw.c            |  185 +-
 drivers/net/wireless/realtek/rtw88/fw.h            |    5 +
 drivers/net/wireless/realtek/rtw88/mac80211.c      |  114 +-
 drivers/net/wireless/realtek/rtw88/main.c          |   79 +-
 drivers/net/wireless/realtek/rtw88/main.h          |   13 +-
 drivers/net/wireless/realtek/rtw88/pci.c           |   48 +-
 drivers/net/wireless/realtek/rtw88/phy.c           |  109 +-
 drivers/net/wireless/realtek/rtw88/phy.h           |    8 +
 drivers/net/wireless/realtek/rtw88/ps.c            |    9 +
 drivers/net/wireless/realtek/rtw88/ps.h            |    1 +
 drivers/net/wireless/realtek/rtw88/reg.h           |    4 +
 drivers/net/wireless/realtek/rtw88/rtw8703b.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/rtw8723b.c      |   64 +-
 drivers/net/wireless/realtek/rtw88/rtw8723b.h      |   14 +
 drivers/net/wireless/realtek/rtw88/rtw8723du.c     |   10 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.h      |    7 +-
 drivers/net/wireless/realtek/rtw88/rtw8812a.c      |   16 +-
 drivers/net/wireless/realtek/rtw88/rtw8812au.c     |  140 +-
 drivers/net/wireless/realtek/rtw88/rtw8814a.c      |   77 +-
 drivers/net/wireless/realtek/rtw88/rtw8814au.c     |   50 +-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c      |   15 +-
 drivers/net/wireless/realtek/rtw88/rtw8821au.c     |  106 +-
 drivers/net/wireless/realtek/rtw88/rtw8821c.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw8821cu.c     |   51 +-
 drivers/net/wireless/realtek/rtw88/rtw8822b.c      |    8 +-
 drivers/net/wireless/realtek/rtw88/rtw8822b.h      |    2 +
 drivers/net/wireless/realtek/rtw88/rtw8822bu.c     |  144 +-
 drivers/net/wireless/realtek/rtw88/rtw8822c.c      |  105 +-
 drivers/net/wireless/realtek/rtw88/rtw8822c.h      |    3 -
 drivers/net/wireless/realtek/rtw88/rtw8822cu.c     |   25 +-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c      |  122 +-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.h      |    5 +-
 drivers/net/wireless/realtek/rtw88/sdio.c          |  219 +-
 drivers/net/wireless/realtek/rtw88/sdio.h          |    3 +
 drivers/net/wireless/realtek/rtw88/tx.c            |   25 +-
 drivers/net/wireless/realtek/rtw88/tx.h            |    1 +
 drivers/net/wireless/realtek/rtw88/usb.c           |   92 +-
 drivers/net/wireless/realtek/rtw88/usb.h           |    3 +-
 drivers/net/wireless/realtek/rtw88/util.c          |   23 +-
 drivers/net/wireless/realtek/rtw88/util.h          |    4 +-
 drivers/net/wireless/realtek/rtw88/wow.c           |    2 +-
 drivers/net/wireless/realtek/rtw89/acpi.c          |    9 +-
 drivers/net/wireless/realtek/rtw89/cam.c           |    3 +
 drivers/net/wireless/realtek/rtw89/chan.c          |   15 +-
 drivers/net/wireless/realtek/rtw89/chan.h          |    3 +-
 drivers/net/wireless/realtek/rtw89/coex.c          |   62 +
 drivers/net/wireless/realtek/rtw89/coex.h          |   11 +
 drivers/net/wireless/realtek/rtw89/core.c          |  187 +-
 drivers/net/wireless/realtek/rtw89/core.h          |   90 +-
 drivers/net/wireless/realtek/rtw89/debug.c         |   14 +-
 drivers/net/wireless/realtek/rtw89/fw.c            |  120 +-
 drivers/net/wireless/realtek/rtw89/fw.h            |   44 +
 drivers/net/wireless/realtek/rtw89/mac.c           |   77 +-
 drivers/net/wireless/realtek/rtw89/mac.h           |   34 +-
 drivers/net/wireless/realtek/rtw89/mac80211.c      |   77 +-
 drivers/net/wireless/realtek/rtw89/mac_be.c        |   49 +-
 drivers/net/wireless/realtek/rtw89/pci.c           |   37 +-
 drivers/net/wireless/realtek/rtw89/pci.h           |    1 +
 drivers/net/wireless/realtek/rtw89/phy.c           |  424 ++-
 drivers/net/wireless/realtek/rtw89/phy.h           |   12 +
 drivers/net/wireless/realtek/rtw89/phy_be.c        |   78 +
 drivers/net/wireless/realtek/rtw89/ps.c            |    3 +-
 drivers/net/wireless/realtek/rtw89/ps.h            |    5 +-
 drivers/net/wireless/realtek/rtw89/reg.h           |   26 +
 drivers/net/wireless/realtek/rtw89/regd.c          |  340 ++-
 drivers/net/wireless/realtek/rtw89/rtw8851b.c      |    5 +
 drivers/net/wireless/realtek/rtw89/rtw8852a.c      |    5 +
 drivers/net/wireless/realtek/rtw89/rtw8852au.c     |    2 +
 drivers/net/wireless/realtek/rtw89/rtw8852b.c      |    5 +
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c  |    4 +-
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h  |    1 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt.c     |    4 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c |    4 +-
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h |    1 +
 drivers/net/wireless/realtek/rtw89/rtw8852c.c      |    5 +
 drivers/net/wireless/realtek/rtw89/rtw8922a.c      |   19 +-
 drivers/net/wireless/realtek/rtw89/rtw8922au.c     |    2 +
 drivers/net/wireless/realtek/rtw89/rtw8922d.c      |  119 +-
 drivers/net/wireless/realtek/rtw89/ser.c           |    1 +
 drivers/net/wireless/realtek/rtw89/usb.c           |   14 +-
 drivers/net/wireless/realtek/rtw89/util.h          |    8 +
 drivers/net/wireless/realtek/rtw89/wow.c           |    5 +-
 drivers/net/wireless/silabs/wfx/main.c             |    1 -
 drivers/net/wireless/silabs/wfx/sta.c              |    5 -
 drivers/net/wireless/silabs/wfx/sta.h              |    1 -
 drivers/net/wireless/virtual/Makefile              |    2 +
 drivers/net/wireless/virtual/mac80211_hwsim_i.h    |    4 +
 drivers/net/wireless/virtual/mac80211_hwsim_main.c |   47 +-
 drivers/net/wireless/virtual/mac80211_hwsim_nan.c  |    2 +-
 drivers/net/wwan/Kconfig                           |    1 +
 drivers/net/wwan/iosm/iosm_ipc_imem.c              |   10 +-
 drivers/net/wwan/iosm/iosm_ipc_mux_codec.c         |    3 -
 drivers/net/wwan/iosm/iosm_ipc_port.c              |   23 +-
 drivers/net/wwan/iosm/iosm_ipc_port.h              |   17 +-
 drivers/net/wwan/mhi_wwan_ctrl.c                   |   26 +-
 drivers/net/wwan/mhi_wwan_mbim.c                   |    7 +-
 drivers/net/wwan/qcom_bam_dmux.c                   |  113 +-
 drivers/net/wwan/rpmsg_wwan_ctrl.c                 |   11 +-
 drivers/net/wwan/t7xx/t7xx_pci.c                   |    6 -
 drivers/net/wwan/t7xx/t7xx_port_wwan.c             |   36 +-
 drivers/net/wwan/wwan_core.c                       |   78 +-
 drivers/net/wwan/wwan_hwsim.c                      |   26 +-
 drivers/net/xen-netback/common.h                   |    5 +-
 drivers/net/xen-netback/interface.c                |    6 +-
 drivers/net/xen-netback/netback.c                  |   10 +-
 drivers/net/xen-netfront.c                         |   27 +-
 drivers/nfc/microread/i2c.c                        |    2 +-
 drivers/nfc/nfcmrvl/usb.c                          |   28 +-
 drivers/nfc/pn544/i2c.c                            |    2 +-
 drivers/nfc/s3fwrn5/i2c.c                          |    7 +
 drivers/nfc/st-nci/ndlc.c                          |    2 +-
 drivers/nfc/st21nfca/i2c.c                         |    2 +-
 drivers/nfc/trf7970a.c                             |    4 +-
 drivers/pci/quirks.c                               |    2 +
 drivers/phy/ti/phy-gmii-sel.c                      |    5 +-
 drivers/ptp/Kconfig                                |   12 +
 drivers/ptp/Makefile                               |    1 +
 drivers/ptp/ptp_chardev.c                          |    8 +-
 drivers/ptp/ptp_clock.c                            |    9 +-
 drivers/ptp/ptp_netc.c                             |  143 +-
 drivers/ptp/ptp_ocp.c                              |  274 +-
 drivers/ptp/ptp_rcar_gen4.c                        |  225 ++
 drivers/usb/class/cdc-wdm.c                        |   23 +-
 drivers/vhost/net.c                                |   18 +-
 drivers/vhost/vsock.c                              |   14 +-
 include/linux/bnge/hsi.h                           |  310 ++
 include/linux/can/dev.h                            |    3 -
 include/linux/davinci_emac.h                       |    7 +-
 include/linux/dma-direct.h                         |   11 +-
 include/linux/dma-map-ops.h                        |    5 +-
 include/linux/dma-mapping.h                        |   14 +
 include/linux/dsa/ksz_common.h                     |    5 +
 include/linux/dsa/lan9645x.h                       |   54 +
 include/linux/dsa/tag_netc.h                       |   38 +
 include/linux/fsl/netc_global.h                    |   10 +
 include/linux/ieee80211-eht.h                      |   14 +-
 include/linux/ieee80211-uhr.h                      |  561 +++-
 include/linux/ieee80211.h                          |   15 +-
 include/linux/if_macvlan.h                         |    2 +
 include/linux/if_pppox.h                           |    1 -
 include/linux/if_tap.h                             |   12 +
 include/linux/igmp.h                               |    4 +-
 include/linux/io_uring/net.h                       |   20 +
 include/linux/iommu-dma.h                          |    2 +-
 include/linux/ionic/ionic_hwmon.h                  |  178 ++
 include/linux/jiffies.h                            |    2 +
 include/linux/lapb.h                               |    6 +
 include/linux/mlx4/device.h                        |    2 +-
 include/linux/mlx5/device.h                        |    3 +
 include/linux/mlx5/driver.h                        |   17 +-
 include/linux/mlx5/eswitch.h                       |    6 +
 include/linux/mlx5/fs.h                            |   25 +-
 include/linux/mlx5/mlx5_ifc.h                      |   30 +-
 include/linux/mroute.h                             |    4 +-
 include/linux/mroute6.h                            |    5 +-
 include/linux/net.h                                |   30 +-
 include/linux/netdevice.h                          |   99 +-
 include/linux/netlink.h                            |    7 +
 include/linux/phy.h                                |    1 +
 include/linux/phylink.h                            |    1 +
 include/linux/ppp-comp.h                           |    3 -
 include/linux/pse-pd/pse.h                         |    5 +
 include/linux/ptr_ring.h                           |    7 +-
 include/linux/quic.h                               |   38 +
 include/linux/rhashtable.h                         |   40 +-
 include/linux/rtnetlink.h                          |    9 +-
 include/linux/skbuff.h                             |   41 +-
 include/linux/socket.h                             |    2 +
 include/linux/stmmac.h                             |    3 +
 include/linux/tcp.h                                |    3 +-
 include/linux/virtio_vsock.h                       |   10 +-
 include/linux/wwan.h                               |   47 +
 include/net/act_api.h                              |    6 +-
 include/net/addrconf.h                             |   12 +-
 include/net/af_unix.h                              |    3 -
 include/net/af_vsock.h                             |   13 +-
 include/net/bluetooth/bluetooth.h                  |  102 +
 include/net/bluetooth/hci.h                        |  244 +-
 include/net/bluetooth/hci_core.h                   |  116 +-
 include/net/bluetooth/hci_sync.h                   |   13 +-
 include/net/bluetooth/l2cap.h                      |   33 +-
 include/net/bluetooth/mgmt.h                       |    1 +
 include/net/bonding.h                              |   27 +-
 include/net/cfg80211.h                             |  309 +-
 include/net/devlink.h                              |   30 +
 include/net/dropreason-core.h                      |   53 +-
 include/net/dsa.h                                  |    4 +
 include/net/dst.h                                  |    8 +-
 include/net/fib_rules.h                            |    1 +
 include/net/gre.h                                  |    5 +-
 include/net/ieee8021q.h                            |   21 +-
 include/net/inet_frag.h                            |    3 +-
 include/net/ip.h                                   |    3 +-
 include/net/ip6_route.h                            |    7 +-
 include/net/ip_fib.h                               |    6 +-
 include/net/ip_tunnels.h                           |   20 +-
 include/net/ipv6.h                                 |    8 +-
 include/net/lapb.h                                 |    9 +
 include/net/mac80211.h                             |   86 +-
 include/net/mana/gdma.h                            |   12 +-
 include/net/mana/mana.h                            |    3 +
 include/net/mptcp.h                                |   12 +
 include/net/netfilter/nf_conntrack_acct.h          |    6 +-
 include/net/netfilter/nf_conntrack_timestamp.h     |    2 +-
 include/net/netfilter/nf_flow_table.h              |    7 +-
 include/net/netfilter/nf_tables.h                  |    4 +
 include/net/netns/ipv4.h                           |    2 +-
 include/net/netns/ipv6.h                           |    2 +-
 include/net/page_pool/memory_provider.h            |    4 +-
 include/net/page_pool/types.h                      |    8 +-
 include/net/pie.h                                  |   12 +
 include/net/psp/functions.h                        |   14 +-
 include/net/psp/types.h                            |   35 +-
 include/net/rps.h                                  |    1 +
 include/net/rstreason.h                            |   12 +-
 include/net/sch_generic.h                          |    2 +-
 include/net/sctp/auth.h                            |    4 +-
 include/net/sctp/command.h                         |    4 -
 include/net/sctp/structs.h                         |    2 +
 include/net/seg6.h                                 |    4 +-
 include/net/sock.h                                 |   44 +-
 include/net/tcp.h                                  |   11 +-
 include/net/tls.h                                  |   11 +-
 include/net/x25.h                                  |    5 +-
 include/net/xdp.h                                  |   10 +-
 include/trace/events/mptcp.h                       |    2 +-
 include/trace/events/sock.h                        |    3 +-
 include/uapi/asm-generic/socket.h                  |    2 +
 include/uapi/linux/batadv_packet.h                 |   28 +-
 include/uapi/linux/can/bcm.h                       |    1 +
 include/uapi/linux/can/isotp.h                     |   23 +-
 include/uapi/linux/dcbnl.h                         |    7 +-
 include/uapi/linux/if_ether.h                      |    2 +-
 include/uapi/linux/in.h                            |    2 +
 include/uapi/linux/netfilter/nf_conntrack_common.h |    7 +-
 include/uapi/linux/nl80211.h                       |   96 +
 include/uapi/linux/openvswitch.h                   |   51 +-
 include/uapi/linux/pkt_cls.h                       |    2 +-
 include/uapi/linux/pkt_sched.h                     |   23 +-
 include/uapi/linux/ppp-ioctl.h                     |    4 +-
 include/uapi/linux/quic.h                          |  242 ++
 include/uapi/linux/snmp.h                          |    1 +
 include/uapi/linux/tc_ematch/tc_em_ipt.h           |    1 +
 io_uring/notif.c                                   |   13 +-
 io_uring/notif.h                                   |    3 +-
 kernel/bpf/devmap.c                                |    2 +-
 kernel/dma/contiguous.c                            |   12 +-
 kernel/dma/direct.c                                |   22 +-
 kernel/dma/mapping.c                               |   40 +-
 kernel/dma/ops_helpers.c                           |    5 +-
 kernel/time/jiffies.c                              |   40 +
 lib/dynamic_queue_limits.c                         |    1 +
 lib/objagg.c                                       |    2 +-
 lib/rhashtable.c                                   |  186 +-
 net/6lowpan/debugfs.c                              |    4 +-
 net/6lowpan/nhc.c                                  |   77 +-
 net/8021q/vlan_dev.c                               |   30 +-
 net/Kconfig                                        |    1 +
 net/Makefile                                       |    1 +
 net/atm/common.c                                   |    2 +-
 net/batman-adv/bat_iv_ogm.c                        |   72 +-
 net/batman-adv/bat_v.c                             |   26 +-
 net/batman-adv/bat_v_elp.c                         |   18 +-
 net/batman-adv/bat_v_ogm.c                         |   14 +-
 net/batman-adv/bat_v_ogm.h                         |    4 +-
 net/batman-adv/bridge_loop_avoidance.c             |  274 +-
 net/batman-adv/bridge_loop_avoidance.h             |   11 +-
 net/batman-adv/distributed-arp-table.c             |  123 +-
 net/batman-adv/distributed-arp-table.h             |    3 +-
 net/batman-adv/fragmentation.c                     |  118 +-
 net/batman-adv/fragmentation.h                     |   10 +-
 net/batman-adv/gateway_client.c                    |    8 +-
 net/batman-adv/gateway_client.h                    |    9 +-
 net/batman-adv/hard-interface.c                    |   12 +-
 net/batman-adv/hard-interface.h                    |   15 +-
 net/batman-adv/hash.h                              |   17 +-
 net/batman-adv/log.h                               |   18 -
 net/batman-adv/main.c                              |    4 +-
 net/batman-adv/main.h                              |   15 +-
 net/batman-adv/mesh-interface.c                    |   35 +-
 net/batman-adv/mesh-interface.h                    |    4 +-
 net/batman-adv/multicast.c                         |   45 +-
 net/batman-adv/multicast.h                         |    3 +-
 net/batman-adv/multicast_forw.c                    |   38 +-
 net/batman-adv/netlink.c                           |   38 +-
 net/batman-adv/netlink.h                           |    5 +-
 net/batman-adv/originator.c                        |   92 +-
 net/batman-adv/originator.h                        |   30 +-
 net/batman-adv/routing.c                           |   43 +-
 net/batman-adv/routing.h                           |    2 +-
 net/batman-adv/send.c                              |   43 +-
 net/batman-adv/send.h                              |    2 +-
 net/batman-adv/tp_meter.c                          |   24 +-
 net/batman-adv/translation-table.c                 | 1181 +++++---
 net/batman-adv/translation-table.h                 |   17 +-
 net/batman-adv/tvlv.c                              |   20 +-
 net/batman-adv/types.h                             |   97 +-
 net/bluetooth/6lowpan.c                            |  194 +-
 net/bluetooth/af_bluetooth.c                       |    6 +-
 net/bluetooth/hci_conn.c                           |  315 +-
 net/bluetooth/hci_core.c                           |  114 +-
 net/bluetooth/hci_event.c                          | 1007 +++++-
 net/bluetooth/hci_sync.c                           |  848 +++++-
 net/bluetooth/iso.c                                |  386 ++-
 net/bluetooth/l2cap_core.c                         |  564 +++-
 net/bluetooth/l2cap_sock.c                         |  158 +-
 net/bluetooth/lib.c                                |    1 +
 net/bluetooth/mgmt.c                               |   22 +-
 net/bluetooth/mgmt_config.c                        |  109 +-
 net/bluetooth/rfcomm/core.c                        |    4 +
 net/bluetooth/rfcomm/sock.c                        |   15 +-
 net/bluetooth/rfcomm/tty.c                         |   11 +-
 net/bluetooth/sco.c                                |   76 +-
 net/bluetooth/smp.c                                |   96 +-
 net/bluetooth/smp.h                                |    2 +
 net/bridge/br.c                                    |    2 +-
 net/bridge/br_device.c                             |    2 +-
 net/bridge/br_fdb.c                                |  177 +-
 net/bridge/br_forward.c                            |   21 +-
 net/bridge/br_input.c                              |    2 +-
 net/bridge/br_multicast.c                          |   33 +-
 net/bridge/br_netlink.c                            |    4 +-
 net/bridge/br_private.h                            |   54 +-
 net/bridge/br_sysfs_br.c                           |    2 +-
 net/bridge/br_vlan.c                               |   12 +-
 net/can/af_can.c                                   |   12 +-
 net/can/bcm.c                                      |   60 +-
 net/can/gw.c                                       |   43 +-
 net/can/isotp.c                                    |  496 +--
 net/can/j1939/main.c                               |    2 +-
 net/can/j1939/socket.c                             |   33 +-
 net/can/raw.c                                      |   81 +-
 net/core/datagram.c                                |   11 +-
 net/core/dev.c                                     |  242 +-
 net/core/dev_addr_lists.c                          |   48 +-
 net/core/dev_ioctl.c                               |   13 +-
 net/core/devmem.c                                  |  217 +-
 net/core/devmem.h                                  |   37 +-
 net/core/dst.c                                     |   12 +-
 net/core/filter.c                                  |  126 +-
 net/core/gro.c                                     |   11 +-
 net/core/ieee8021q_helpers.c                       |  103 +-
 net/core/lwt_bpf.c                                 |    2 +-
 net/core/lwtunnel.c                                |    2 +-
 net/core/neighbour.c                               |    7 +-
 net/core/net-procfs.c                              |    9 +-
 net/core/net_test.c                                |  293 +-
 net/core/netdev-genl.c                             |   18 +-
 net/core/netdev_rx_queue.c                         |   26 +-
 net/core/page_pool.c                               |   16 +-
 net/core/pktgen.c                                  |   22 +-
 net/core/rtnetlink.c                               |  100 +-
 net/core/scm.c                                     |   32 +-
 net/core/skbuff.c                                  |  569 +++-
 net/core/sock.c                                    |  141 +-
 net/core/sysctl_net_core.c                         |   49 +-
 net/core/xdp.c                                     |   98 +-
 net/devlink/core.c                                 |   13 +
 net/devlink/dev.c                                  |   48 +-
 net/devlink/devl_internal.h                        |    2 +
 net/devlink/netlink.c                              |   14 +-
 net/devlink/netlink_gen.c                          |    1 +
 net/devlink/netlink_gen.h                          |    1 +
 net/devlink/param.c                                |    3 +-
 net/devlink/sb.c                                   |    3 +-
 net/devlink/sh_dev.c                               |   57 +-
 net/dns_resolver/dns_key.c                         |    2 +-
 net/dsa/Kconfig                                    |   20 +-
 net/dsa/Makefile                                   |    1 +
 net/dsa/port.c                                     |   13 +-
 net/dsa/switch.c                                   |   17 +-
 net/dsa/switch.h                                   |    1 +
 net/dsa/tag.h                                      |   25 +
 net/dsa/tag_ksz.c                                  |   25 +-
 net/dsa/tag_lan9645x.c                             |  514 ++++
 net/dsa/tag_mxl862xx.c                             |    3 +-
 net/dsa/tag_netc.c                                 |  232 +-
 net/dsa/tag_rzn1_a5psw.c                           |   24 +-
 net/dsa/user.c                                     |    2 -
 net/ethtool/common.c                               |    8 +-
 net/ethtool/tsinfo.c                               |   15 +-
 net/hsr/hsr_slave.c                                |    8 +-
 net/ieee802154/6lowpan/reassembly.c                |    2 +-
 net/ieee802154/nl-phy.c                            |    2 +
 net/ieee802154/socket.c                            |   39 +-
 net/ipv4/datagram.c                                |    3 +
 net/ipv4/devinet.c                                 |    7 +
 net/ipv4/fib_rules.c                               |    2 +-
 net/ipv4/fib_trie.c                                |    6 +-
 net/ipv4/gre_demux.c                               |   64 +-
 net/ipv4/icmp.c                                    |    9 +-
 net/ipv4/igmp.c                                    |  136 +-
 net/ipv4/inet_connection_sock.c                    |   15 +-
 net/ipv4/inet_fragment.c                           |   10 +-
 net/ipv4/ip_fragment.c                             |   16 +-
 net/ipv4/ip_gre.c                                  |  211 +-
 net/ipv4/ip_output.c                               |   30 +-
 net/ipv4/ip_sockglue.c                             |  118 +-
 net/ipv4/ip_tunnel.c                               |   74 +-
 net/ipv4/ipip.c                                    |    1 +
 net/ipv4/ipmr.c                                    |   27 +-
 net/ipv4/ping.c                                    |    8 +-
 net/ipv4/proc.c                                    |    1 +
 net/ipv4/route.c                                   |   55 +-
 net/ipv4/sysctl_net_ipv4.c                         |    9 +-
 net/ipv4/tcp.c                                     |   32 +-
 net/ipv4/tcp_ao.c                                  |    2 +-
 net/ipv4/tcp_diag.c                                |   17 +-
 net/ipv4/tcp_fastopen.c                            |    4 +-
 net/ipv4/tcp_input.c                               |  338 ++-
 net/ipv4/tcp_ipv4.c                                |   10 +-
 net/ipv4/tcp_minisocks.c                           |   11 +-
 net/ipv4/tcp_output.c                              |   30 +-
 net/ipv4/tcp_roccet.c                              |    8 +-
 net/ipv4/udp_tunnel_core.c                         |   12 +-
 net/ipv6/addrconf.c                                |   78 +-
 net/ipv6/datagram.c                                |    6 +
 net/ipv6/exthdrs.c                                 |    8 +
 net/ipv6/icmp.c                                    |   17 +-
 net/ipv6/ila/ila_lwt.c                             |    2 +-
 net/ipv6/inet6_connection_sock.c                   |   10 +-
 net/ipv6/ioam6_iptunnel.c                          |    2 +-
 net/ipv6/ip6_fib.c                                 |   14 +-
 net/ipv6/ip6_gre.c                                 |   75 +-
 net/ipv6/ip6_output.c                              |   11 +-
 net/ipv6/ip6_tunnel.c                              |   46 +-
 net/ipv6/ip6mr.c                                   |   15 +-
 net/ipv6/ipv6_sockglue.c                           |  122 +-
 net/ipv6/mcast.c                                   |   28 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c            |    2 +-
 net/ipv6/reassembly.c                              |   10 +-
 net/ipv6/route.c                                   |  106 +-
 net/ipv6/rpl_iptunnel.c                            |    2 +-
 net/ipv6/seg6_iptunnel.c                           |    6 +-
 net/ipv6/seg6_local.c                              |  201 +-
 net/ipv6/sit.c                                     |   13 +-
 net/ipv6/sysctl_net_ipv6.c                         |    4 +-
 net/ipv6/tcp_ao.c                                  |    2 +-
 net/ipv6/tcp_ipv6.c                                |   27 +-
 net/l2tp/l2tp_core.c                               |   30 +-
 net/l2tp/l2tp_core.h                               |    7 +-
 net/l2tp/l2tp_eth.c                                |   13 +-
 net/l2tp/l2tp_netlink.c                            |   23 +-
 net/l2tp/l2tp_ppp.c                                |   18 +-
 net/lapb/lapb_iface.c                              |   89 +-
 net/lapb/lapb_subr.c                               |    1 +
 net/mac80211/Makefile                              |    2 +
 net/mac80211/agg-tx.c                              |  256 +-
 net/mac80211/airtime.c                             |    5 +-
 net/mac80211/ap.c                                  |    8 +-
 net/mac80211/cfg.c                                 |  248 +-
 net/mac80211/debugfs.c                             |   10 +-
 net/mac80211/debugfs_sta.c                         |   48 +-
 net/mac80211/driver-ops.c                          |   40 +-
 net/mac80211/driver-ops.h                          |   30 +-
 net/mac80211/fils_aead.c                           |    2 +-
 net/mac80211/he.c                                  |    6 +-
 net/mac80211/ht.c                                  |   50 +-
 net/mac80211/ibss.c                                |    4 +-
 net/mac80211/ieee80211_i.h                         |  119 +-
 net/mac80211/iface.c                               |   18 +-
 net/mac80211/key.c                                 |  837 ++---
 net/mac80211/key.h                                 |   60 +-
 net/mac80211/link.c                                |  132 +-
 net/mac80211/main.c                                |   15 +-
 net/mac80211/mesh.c                                |    3 +-
 net/mac80211/mesh.h                                |   21 +-
 net/mac80211/mesh_hwmp.c                           |    8 +
 net/mac80211/mesh_pathtbl.c                        |    5 +
 net/mac80211/mesh_plink.c                          |    2 +-
 net/mac80211/mlme.c                                | 1169 +++++--
 net/mac80211/mlme.h                                |   70 +
 net/mac80211/ocb.c                                 |    2 +-
 net/mac80211/parse.c                               |  167 +-
 net/mac80211/pm.c                                  |    6 +-
 net/mac80211/rate.c                                |    6 +-
 net/mac80211/rc80211_minstrel_ht.c                 |    4 +-
 net/mac80211/rx.c                                  |  160 +-
 net/mac80211/scan.c                                |    2 -
 net/mac80211/spectmgmt.c                           |   14 +-
 net/mac80211/sta_info.c                            |  285 +-
 net/mac80211/sta_info.h                            |   55 +-
 net/mac80211/status.c                              |    8 +-
 net/mac80211/trace.h                               |    5 -
 net/mac80211/tx.c                                  |   57 +-
 net/mac80211/uhr.c                                 |   64 +-
 net/mac80211/util.c                                |   23 +-
 net/mac80211/wep.c                                 |    4 +-
 net/mac80211/wpa.c                                 |   38 +-
 net/mac802154/main.c                               |    3 +-
 net/mac802154/scan.c                               |    8 +-
 net/mctp/af_mctp.c                                 |   11 +-
 net/mctp/device.c                                  |   11 +-
 net/mctp/route.c                                   |    5 +-
 net/mctp/test/device-test.c                        |   65 +
 net/mctp/test/route-test.c                         |   95 +-
 net/mctp/test/utils.c                              |    2 +-
 net/mpls/af_mpls.c                                 |    3 +
 net/mptcp/ctrl.c                                   |   24 +-
 net/mptcp/options.c                                |   29 +-
 net/mptcp/pm.c                                     |   38 +-
 net/mptcp/pm_kernel.c                              |   22 +-
 net/mptcp/protocol.c                               |  132 +-
 net/mptcp/protocol.h                               |   18 +-
 net/mptcp/subflow.c                                |   32 +-
 net/ncsi/ncsi-manage.c                             |   36 +-
 net/netfilter/ipset/ip_set_hash_gen.h              | 2267 ++++++++------
 net/netfilter/ipset/ip_set_hash_ip.c               |   11 +-
 net/netfilter/ipset/ip_set_hash_ipmac.c            |   19 +-
 net/netfilter/ipset/ip_set_hash_ipmark.c           |   12 +-
 net/netfilter/ipset/ip_set_hash_ipport.c           |   13 +-
 net/netfilter/ipset/ip_set_hash_ipportip.c         |   13 +-
 net/netfilter/ipset/ip_set_hash_ipportnet.c        |   13 +-
 net/netfilter/ipset/ip_set_hash_mac.c              |    9 +-
 net/netfilter/ipset/ip_set_hash_net.c              |   12 +-
 net/netfilter/ipset/ip_set_hash_netiface.c         |   79 +-
 net/netfilter/ipset/ip_set_hash_netnet.c           |   12 +-
 net/netfilter/ipset/ip_set_hash_netport.c          |   13 +-
 net/netfilter/ipset/ip_set_hash_netportnet.c       |   13 +-
 net/netfilter/nf_conntrack_core.c                  |    8 +-
 net/netfilter/nf_conntrack_ecache.c                |    2 +-
 net/netfilter/nf_conntrack_expect.c                |    2 +-
 net/netfilter/nf_conntrack_netlink.c               |    5 +-
 net/netfilter/nf_conntrack_proto.c                 |    6 +-
 net/netfilter/nf_conntrack_proto_gre.c             |    4 +-
 net/netfilter/nf_conntrack_proto_icmp.c            |    4 +-
 net/netfilter/nf_conntrack_proto_icmpv6.c          |    4 +-
 net/netfilter/nf_conntrack_proto_sctp.c            |    4 +-
 net/netfilter/nf_conntrack_proto_tcp.c             |   39 +-
 net/netfilter/nf_conntrack_proto_udp.c             |    8 +-
 net/netfilter/nf_conntrack_standalone.c            |   18 +-
 net/netfilter/nf_flow_table_core.c                 |   78 +-
 net/netfilter/nf_flow_table_ip.c                   |   40 +-
 net/netfilter/nf_flow_table_offload.c              |   84 +-
 net/netfilter/nf_flow_table_path.c                 |    7 +-
 net/netfilter/nf_tables_api.c                      |   51 +-
 net/netfilter/nfnetlink_queue.c                    |    7 +-
 net/netfilter/nft_ct.c                             |   42 +
 net/netfilter/nft_flow_offload.c                   |    5 +
 net/netfilter/xt_time.c                            |   82 +-
 net/netlabel/netlabel_unlabeled.c                  |   10 +-
 net/nfc/digital_technology.c                       |   13 +-
 net/nfc/llcp_sock.c                                |   25 +-
 net/openvswitch/actions.c                          |    6 +-
 net/openvswitch/conntrack.c                        |   10 +-
 net/openvswitch/vport.c                            |    4 +-
 net/packet/af_packet.c                             |   46 +-
 net/phonet/socket.c                                |    2 +
 net/psp/Kconfig                                    |    1 +
 net/psp/Makefile                                   |    2 +-
 net/psp/psp.h                                      |    8 +-
 net/psp/psp_deferred_del.c                         |  231 ++
 net/psp/psp_main.c                                 |   31 +-
 net/psp/psp_sock.c                                 |  131 +-
 net/qrtr/ns.c                                      |    6 +-
 net/qrtr/smd.c                                     |  180 +-
 net/qrtr/tun.c                                     |    7 +-
 net/quic/Kconfig                                   |   37 +
 net/quic/Makefile                                  |    9 +
 net/quic/common.c                                  |  567 ++++
 net/quic/common.h                                  |  220 ++
 net/quic/cong.c                                    |  292 ++
 net/quic/cong.h                                    |  144 +
 net/quic/connid.c                                  |  313 ++
 net/quic/connid.h                                  |  191 ++
 net/quic/crypto.c                                  | 1324 ++++++++
 net/quic/crypto.h                                  |  104 +
 net/quic/family.c                                  |  441 +++
 net/quic/family.h                                  |   48 +
 net/quic/packet.c                                  | 1093 +++++++
 net/quic/packet.h                                  |  109 +
 net/quic/path.c                                    |  608 ++++
 net/quic/path.h                                    |  192 ++
 net/quic/pnspace.c                                 |  273 ++
 net/quic/pnspace.h                                 |  201 ++
 net/quic/protocol.c                                |  405 +++
 net/quic/protocol.h                                |   57 +
 net/quic/socket.c                                  |  693 +++++
 net/quic/socket.h                                  |  243 ++
 net/quic/stream.c                                  |  426 +++
 net/quic/stream.h                                  |  133 +
 net/quic/timer.c                                   |  154 +
 net/quic/timer.h                                   |   45 +
 net/rds/af_rds.c                                   |   26 +-
 net/rds/connection.c                               |  346 ++-
 net/rds/ib.c                                       |   27 +-
 net/rds/ib.h                                       |   11 +-
 net/rds/ib_cm.c                                    |   59 +-
 net/rds/ib_frmr.c                                  |   18 +-
 net/rds/ib_rdma.c                                  |   81 +-
 net/rds/ib_recv.c                                  |    6 +-
 net/rds/ib_ring.c                                  |    2 +-
 net/rds/ib_send.c                                  |   18 +-
 net/rds/loop.c                                     |   61 +-
 net/rds/message.c                                  |   16 +-
 net/rds/rdma_transport.c                           |    7 +
 net/rds/rds.h                                      |   64 +-
 net/rds/recv.c                                     |   29 +-
 net/rds/send.c                                     |   90 +-
 net/rds/tcp.c                                      |   53 +-
 net/rds/tcp_listen.c                               |   22 +-
 net/rds/threads.c                                  |    4 +-
 net/rxrpc/ar-internal.h                            |    2 +-
 net/rxrpc/input_rack.c                             |   20 +-
 net/sched/Kconfig                                  |   12 -
 net/sched/Makefile                                 |    1 -
 net/sched/act_api.c                                |   60 +-
 net/sched/act_bpf.c                                |    6 +-
 net/sched/act_connmark.c                           |    4 +-
 net/sched/act_csum.c                               |    4 +-
 net/sched/act_ct.c                                 |    4 +-
 net/sched/act_ctinfo.c                             |    4 +-
 net/sched/act_gact.c                               |   11 +-
 net/sched/act_gate.c                               |    4 +-
 net/sched/act_ife.c                                |   28 +-
 net/sched/act_mirred.c                             |    4 +-
 net/sched/act_mpls.c                               |    8 +-
 net/sched/act_nat.c                                |    4 +-
 net/sched/act_pedit.c                              |    4 +-
 net/sched/act_police.c                             |    9 +-
 net/sched/act_sample.c                             |    4 +-
 net/sched/act_simple.c                             |    5 +-
 net/sched/act_skbedit.c                            |    6 +-
 net/sched/act_skbmod.c                             |    6 +-
 net/sched/act_tunnel_key.c                         |   15 +-
 net/sched/act_vlan.c                               |    7 +-
 net/sched/cls_api.c                                |   15 +-
 net/sched/cls_cgroup.c                             |    1 +
 net/sched/cls_flow.c                               |    9 +-
 net/sched/cls_fw.c                                 |   30 +-
 net/sched/cls_matchall.c                           |    2 +-
 net/sched/cls_u32.c                                |   26 +-
 net/sched/em_ipt.c                                 |  300 --
 net/sched/em_text.c                                |    4 +-
 net/sched/sch_api.c                                |   24 +-
 net/sched/sch_cake.c                               |    9 +-
 net/sched/sch_choke.c                              |   34 +-
 net/sched/sch_fq.c                                 |  140 +-
 net/sched/sch_fq_pie.c                             |  130 +-
 net/sched/sch_generic.c                            |    9 +-
 net/sched/sch_gred.c                               |   17 +-
 net/sched/sch_hfsc.c                               |    4 +
 net/sched/sch_htb.c                                |    9 +
 net/sched/sch_pie.c                                |    2 +-
 net/sched/sch_qfq.c                                |   23 +-
 net/sched/sch_taprio.c                             |  281 +-
 net/sctp/associola.c                               |    4 +-
 net/sctp/auth.c                                    |   56 +-
 net/sctp/chunk.c                                   |    2 +-
 net/sctp/diag.c                                    |    2 +-
 net/sctp/input.c                                   |   49 +-
 net/sctp/ipv6.c                                    |   13 +-
 net/sctp/protocol.c                                |    4 +-
 net/sctp/sm_sideeffect.c                           |   85 +-
 net/sctp/sm_statefuns.c                            |   19 +-
 net/sctp/socket.c                                  |   17 +
 net/sctp/stream.c                                  |    2 +-
 net/sctp/transport.c                               |    4 +
 net/smc/af_smc.c                                   |  136 +-
 net/smc/smc.h                                      |    8 +-
 net/smc/smc_clc.c                                  |    8 +-
 net/smc/smc_close.c                                |   37 +-
 net/smc/smc_core.c                                 |   39 +-
 net/smc/smc_diag.c                                 |    3 +
 net/smc/smc_ib.c                                   |   33 +-
 net/smc/smc_inet.c                                 |    9 +-
 net/smc/smc_tx.c                                   |    8 +-
 net/sunrpc/socklib.c                               |    9 +-
 net/switchdev/switchdev.c                          |    2 +-
 net/tipc/msg.c                                     |    3 +-
 net/tipc/name_table.c                              |   12 +
 net/tipc/node.c                                    |    9 +-
 net/tls/tls_device.c                               |   40 +-
 net/tls/tls_main.c                                 |   34 +-
 net/tls/tls_sw.c                                   |    8 +-
 net/unix/Kconfig                                   |    7 -
 net/unix/af_unix.c                                 |  260 +-
 net/vmw_vsock/af_vsock.c                           |    9 +-
 net/vmw_vsock/af_vsock_tap.c                       |   10 +-
 net/vmw_vsock/virtio_transport.c                   |   49 +-
 net/vmw_vsock/virtio_transport_common.c            |  217 +-
 net/vmw_vsock/vsock_loopback.c                     |    2 +-
 net/wireless/Makefile                              |    2 +
 net/wireless/chan.c                                |   52 +-
 net/wireless/core.c                                |  160 +-
 net/wireless/core.h                                |   13 +-
 net/wireless/mlme.c                                |  226 +-
 net/wireless/nl80211.c                             |  481 ++-
 net/wireless/nl80211.h                             |   11 +
 net/wireless/rdev-ops.h                            |   48 +
 net/wireless/reg.c                                 |   82 +-
 net/wireless/scan.c                                |   38 +-
 net/wireless/sme.c                                 |    6 +-
 net/wireless/tests/Makefile                        |    2 +-
 net/wireless/tests/reg.c                           |  276 ++
 net/wireless/trace.h                               |  228 ++
 net/wireless/util.c                                |   53 +-
 net/wireless/wext-compat.c                         |    5 +
 net/x25/af_x25.c                                   |  130 +-
 net/x25/x25_in.c                                   |    7 +-
 net/x25/x25_link.c                                 |    3 +
 net/x25/x25_out.c                                  |    9 +-
 net/x25/x25_subr.c                                 |    4 +
 net/xfrm/xfrm_state.c                              |   65 +-
 rust/kernel/net/netlink.rs                         |    9 +-
 rust/kernel/net/phy.rs                             |  181 +-
 rust/kernel/net/phy/reg.rs                         |    6 +
 tools/include/uapi/linux/in.h                      |    2 +
 tools/net/ynl/pyynl/lib/doc_generator.py           |   18 +-
 tools/net/ynl/pyynl/lib/ynl.py                     |    2 +
 tools/net/ynl/pyynl/ynl_gen_c.py                   |   19 +-
 tools/net/ynl/tests/ovs.c                          |    5 +-
 tools/net/ynl/ynl-regen.sh                         |   11 +-
 tools/perf/trace/beauty/include/linux/socket.h     |    1 +
 tools/testing/selftests/Makefile                   |    3 +-
 tools/testing/selftests/bpf/.gitignore             |    2 -
 tools/testing/selftests/bpf/Makefile               |   29 +-
 tools/testing/selftests/bpf/Makefile.buildvars     |    6 +-
 tools/testing/selftests/bpf/network_helpers.c      |   48 -
 tools/testing/selftests/bpf/network_helpers.h      |    2 -
 .../selftests/bpf/prog_tests/sockmap_redir.c       |   45 +-
 .../testing/selftests/bpf/prog_tests/xdp_bonding.c |  120 +-
 tools/testing/selftests/bpf/prog_tests/xsk.c       |  170 --
 tools/testing/selftests/bpf/test_xsk.sh            |  246 --
 tools/testing/selftests/bpf/xsk_prereqs.sh         |   93 -
 tools/testing/selftests/bpf/xskxceiver.c           |  479 ---
 tools/testing/selftests/drivers/dpll/Makefile      |   17 +
 tools/testing/selftests/drivers/dpll/config        |    8 +
 tools/testing/selftests/drivers/dpll/dpll_basic.sh |  256 ++
 .../selftests/drivers/dpll/dpll_features.sh        | 1069 +++++++
 tools/testing/selftests/drivers/dpll/dpll_lib.sh   | 1285 ++++++++
 .../selftests/drivers/dpll/dpll_reftrack.sh        |  111 +
 .../testing/selftests/drivers/dpll/dpll_stress.sh  |  647 ++++
 tools/testing/selftests/drivers/dpll/settings      |    1 +
 tools/testing/selftests/drivers/net/Makefile       |    1 +
 tools/testing/selftests/drivers/net/README.rst     |   16 +
 .../testing/selftests/drivers/net/bonding/Makefile |    2 +
 .../drivers/net/bonding/bond-break-lacpdu-tx.sh    |    2 +-
 .../drivers/net/bonding/bond_arp_monitor_start.sh  |  145 +
 .../net/bonding/bond_lacp_independent_control.sh   |  234 ++
 tools/testing/selftests/drivers/net/bonding/config |    6 +
 tools/testing/selftests/drivers/net/config         |    3 +
 tools/testing/selftests/drivers/net/hds.py         |    7 +-
 tools/testing/selftests/drivers/net/hw/Makefile    |    1 +
 tools/testing/selftests/drivers/net/hw/config      |    2 +
 tools/testing/selftests/drivers/net/hw/csum.py     |    2 +-
 .../drivers/net/hw/devlink_rate_cross_esw.py       |    2 +-
 .../selftests/drivers/net/hw/devlink_rate_tc_bw.py |    2 +-
 tools/testing/selftests/drivers/net/hw/devmem.py   |   10 +-
 .../testing/selftests/drivers/net/hw/devmem_lib.py |   43 +-
 .../testing/selftests/drivers/net/hw/gro_stats.py  |    2 +-
 .../selftests/drivers/net/hw/ipsec_vxlan.py        |    2 +-
 tools/testing/selftests/drivers/net/hw/irq.py      |    2 +-
 .../selftests/drivers/net/hw/lib/py/__init__.py    |    4 +-
 tools/testing/selftests/drivers/net/hw/ncdevmem.c  |    8 +-
 .../selftests/drivers/net/hw/nic_timestamp.py      |    2 +-
 .../testing/selftests/drivers/net/hw/nk_devmem.py  |   11 +-
 tools/testing/selftests/drivers/net/hw/ntuple.py   |    2 +-
 tools/testing/selftests/drivers/net/hw/pause.py    |   71 +-
 .../selftests/drivers/net/hw/pp_alloc_fail.py      |    2 +-
 tools/testing/selftests/drivers/net/hw/rss_api.py  |    2 +-
 tools/testing/selftests/drivers/net/hw/rss_ctx.py  |    2 +-
 .../selftests/drivers/net/hw/rss_flow_label.py     |    2 +-
 .../selftests/drivers/net/hw/rss_input_xfrm.py     |    2 +-
 .../selftests/drivers/net/hw/tc_flower_police.py   |  823 +++++
 .../selftests/drivers/net/hw/tls_hw_offload.py     |    5 +-
 tools/testing/selftests/drivers/net/hw/tso.py      |   10 +-
 tools/testing/selftests/drivers/net/hw/uso.py      |   17 +-
 .../selftests/drivers/net/hw/xsk_reconfig.py       |    2 +-
 .../selftests/drivers/net/lib/py/__init__.py       |    4 +-
 tools/testing/selftests/drivers/net/lib/py/env.py  |   83 +-
 .../testing/selftests/drivers/net/lib/py/kperf.py  |  186 ++
 tools/testing/selftests/drivers/net/lib/py/load.py |   69 +-
 .../selftests/drivers/net/netconsole/Makefile      |    1 +
 .../drivers/net/netconsole/netcons_console_name.sh |   54 +
 .../drivers/net/netconsole/netcons_torture.sh      |    1 +
 .../testing/selftests/drivers/net/netpoll_basic.py |    3 +-
 tools/testing/selftests/drivers/net/perf/Makefile  |   13 +
 tools/testing/selftests/drivers/net/perf/config    |    4 +
 tools/testing/selftests/drivers/net/perf/devmem.py |   96 +
 .../selftests/drivers/net/perf/lib/py/__init__.py  |   59 +
 tools/testing/selftests/drivers/net/perf/rr.py     |   47 +
 tools/testing/selftests/drivers/net/perf/settings  |    1 +
 tools/testing/selftests/drivers/net/perf/stream.py |   40 +
 tools/testing/selftests/drivers/net/psp.py         |  252 +-
 .../testing/selftests/drivers/net/psp_responder.c  |  192 +-
 tools/testing/selftests/drivers/net/xsk.py         |  453 +++
 tools/testing/selftests/landlock/config            |    1 -
 .../selftests/landlock/scoped_signal_test.c        |   55 +-
 tools/testing/selftests/net/.gitignore             |    3 +
 tools/testing/selftests/net/Makefile               |   23 +
 tools/testing/selftests/net/af_unix/.gitignore     |    1 -
 tools/testing/selftests/net/af_unix/Makefile       |    1 -
 tools/testing/selftests/net/af_unix/config         |    1 -
 tools/testing/selftests/net/af_unix/msg_oob.c      |  958 ------
 tools/testing/selftests/net/af_unix/scm_pidfd.c    |  229 +-
 tools/testing/selftests/net/af_unix/scm_rights.c   |   45 +-
 .../selftests/net/arp_ndisc_evict_nocarrier.sh     |    1 +
 tools/testing/selftests/net/big_tcp_tunnels.sh     |  134 +-
 tools/testing/selftests/net/bpf.mk                 |   16 +-
 tools/testing/selftests/net/can/.gitignore         |    6 +
 tools/testing/selftests/net/can/Makefile           |   26 +-
 tools/testing/selftests/net/can/config             |    3 +
 tools/testing/selftests/net/can/j1939_gw.c         |  130 +
 tools/testing/selftests/net/can/j1939_helpers.c    |  583 ++++
 tools/testing/selftests/net/can/j1939_helpers.h    |  327 ++
 tools/testing/selftests/net/can/j1939_lib.sh       |  171 ++
 tools/testing/selftests/net/can/j1939_tests.h      |   99 +
 tools/testing/selftests/net/can/test_j1939_addr.c  |  233 ++
 tools/testing/selftests/net/can/test_j1939_addr.sh |    4 +
 tools/testing/selftests/net/can/test_j1939_base.c  |  241 ++
 tools/testing/selftests/net/can/test_j1939_base.sh |    7 +
 tools/testing/selftests/net/can/test_j1939_multi.c |  964 ++++++
 .../testing/selftests/net/can/test_j1939_multi.sh  |    4 +
 tools/testing/selftests/net/can/test_j1939_opts.c  |  437 +++
 tools/testing/selftests/net/can/test_j1939_opts.sh |    4 +
 tools/testing/selftests/net/can/test_j1939_wire.c  |  202 ++
 tools/testing/selftests/net/can/test_j1939_wire.sh |    4 +
 tools/testing/selftests/net/cmsg_sender.c          |    1 +
 tools/testing/selftests/net/config                 |    9 +
 tools/testing/selftests/net/fcnal-test.sh          |   54 +-
 tools/testing/selftests/net/fdb_notify_portid.py   |  301 ++
 tools/testing/selftests/net/fib_nexthops.sh        |  124 +-
 tools/testing/selftests/net/fib_tests.sh           |   92 +
 .../net/forwarding/custom_multipath_hash.sh        |    8 +-
 .../net/forwarding/gre_custom_multipath_hash.sh    |    8 +-
 .../net/forwarding/ip6gre_custom_multipath_hash.sh |    8 +-
 .../selftests/net/forwarding/vxlan_reserved.sh     |   39 +-
 tools/testing/selftests/net/getsockopt_iter.c      |  372 +++
 tools/testing/selftests/net/ip_local_port_range.c  |   67 +-
 tools/testing/selftests/net/ipsec.c                |    2 +-
 .../testing/selftests/net/ipv6_force_forwarding.sh |   51 +
 tools/testing/selftests/net/lib/.gitignore         |    2 +
 tools/testing/selftests/net/lib/Makefile           |   25 +
 tools/testing/selftests/net/lib/py/__init__.py     |   15 +-
 tools/testing/selftests/net/lib/py/ksft.py         |   20 +
 tools/testing/selftests/net/lib/py/netns.py        |   32 +-
 tools/testing/selftests/net/lib/py/utils.py        |    3 +
 tools/testing/selftests/net/lib/py/ynl.py          |   10 +-
 .../{bpf/prog_tests => net/lib/xsk}/test_xsk.c     | 1017 ++++---
 .../{bpf/prog_tests => net/lib/xsk}/test_xsk.h     |  156 +-
 tools/testing/selftests/{bpf => net/lib/xsk}/xsk.c |  154 +-
 tools/testing/selftests/{bpf => net/lib/xsk}/xsk.h |    7 +
 tools/testing/selftests/net/lib/xsk/xsk_peer.c     |  339 +++
 tools/testing/selftests/net/lib/xsk/xsk_peer.h     |   21 +
 .../{bpf => net/lib/xsk}/xsk_xdp_common.h          |    3 +-
 .../lib/xsk/xsk_xdp_progs.bpf.c}                   |   91 +-
 tools/testing/selftests/net/lib/xsk/xskxceiver.c   |  646 ++++
 .../selftests/{bpf => net/lib/xsk}/xskxceiver.h    |    1 -
 tools/testing/selftests/net/mptcp/mptcp_connect.c  |   15 +
 tools/testing/selftests/net/mptcp/mptcp_join.sh    |   15 +-
 tools/testing/selftests/net/mptcp/mptcp_sockopt.c  |   18 +-
 tools/testing/selftests/net/mptcp/pm_nl_ctl.c      |    2 +-
 tools/testing/selftests/net/nat6to4.sh             |    8 +
 tools/testing/selftests/net/netfilter/Makefile     |    1 +
 tools/testing/selftests/net/netfilter/nf_queue.c   |    2 +-
 .../selftests/net/netfilter/nft_flowtable_udp.sh   |  238 ++
 .../selftests/net/netfilter/nft_nat_zones.sh       |   13 +-
 tools/testing/selftests/net/nettest.c              |   28 +-
 tools/testing/selftests/net/nl_genl_mcast.py       |   12 +-
 tools/testing/selftests/net/nl_netdev.py           |  125 +-
 .../selftests/net/openvswitch/openvswitch.sh       |   22 +-
 tools/testing/selftests/net/packetdrill/config     |    2 +
 .../selftests/net/packetdrill/ksft_runner.sh       |    9 +
 .../net/packetdrill/tcp_mtu_probing_blackhole.pkt  |   38 +
 .../tcp_mtu_probing_blackhole_floor.pkt            |   37 +
 ..._mtu_probing_blackhole_no_tlp_retries1_is_1.pkt |   38 +
 .../net/packetdrill/tcp_mtu_probing_passive.pkt    |   27 +
 .../net/packetdrill/tcp_mtu_probing_search.pkt     |   42 +
 .../net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt  |   53 +
 .../selftests/net/packetdrill/tcp_rcv_collapse.pkt |  230 ++
 .../net/packetdrill/tcp_rcv_collapse_bloated.pkt   |  135 +
 .../net/packetdrill/tcp_rcv_collapse_ratelimit.pkt |   96 +
 .../selftests/net/packetdrill/tcp_rcv_post_fin.pkt |  159 +
 .../net/packetdrill/tcp_rfc5961_ack-iss-client.pkt |   46 +
 .../tcp_rfc5961_ack-iss-fastopen-client.pkt        |   40 +
 .../net/packetdrill/tcp_rfc5961_ack-iss-server.pkt |   45 +
 .../tcp_rfc5961_ack-iss-simultaneous-open.pkt      |   42 +
 .../selftests/net/packetdrill/tcp_roccet_rto.pkt   |   63 +
 .../net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt     |   30 +
 tools/testing/selftests/net/pmtu.sh                |   74 +-
 tools/testing/selftests/net/ppp/config             |    1 -
 tools/testing/selftests/net/reuseport_addr_any.c   |    2 +
 tools/testing/selftests/net/rtnetlink.py           |   83 +
 tools/testing/selftests/net/sk_connect_zero_addr.c |    2 +-
 tools/testing/selftests/net/so_rcv_listener.c      |    4 +-
 tools/testing/selftests/net/socket.c               |    5 +-
 .../testing/selftests/net/srv6_csum_complete.bpf.c |   65 +
 .../selftests/net/srv6_csum_complete_test.sh       |  627 ++++
 .../testing/selftests/net/srv6_end_flavors_test.sh | 1116 ++++++-
 tools/testing/selftests/net/tcp_ao/lib/aolib.h     |    4 +-
 .../testing/selftests/net/tcp_ao/lib/ftrace-tcp.c  |    2 +-
 tools/testing/selftests/net/tcp_ao/lib/proc.c      |    2 +-
 tools/testing/selftests/net/tcp_ao/lib/sock.c      |   14 +-
 tools/testing/selftests/net/tcp_ao/rst.c           |  107 +-
 tools/testing/selftests/net/tcp_zerocopy_receive.c |  428 +++
 tools/testing/selftests/net/test_so_rcv.sh         |    6 +-
 tools/testing/selftests/net/txtimestamp.c          |    9 +-
 tools/testing/selftests/net/udpgso_bench_tx.c      |    2 +-
 tools/testing/selftests/net/veth.sh                |  139 +-
 .../xdp_hw_metadata.bpf.c}                         |   35 +-
 .../selftests/{bpf => net}/xdp_hw_metadata.c       |   81 +-
 tools/testing/selftests/net/xdp_metadata.h         |   67 +
 tools/testing/selftests/tc-testing/README          |    5 +
 tools/testing/selftests/tc-testing/TdcPlugin.py    |    2 +
 tools/testing/selftests/tc-testing/config          |    1 -
 .../tc-testing/creating-plugins/AddingPlugins.txt  |    2 +
 .../creating-testcases/AddingTestCases.txt         |    4 +-
 .../tc-tests/actions/gact-goto-chain-block.json    |   54 +
 .../tc-testing/tc-tests/filters/cgroup.json        |   22 +
 .../tc-testing/tc-tests/filters/matchall.json      |   22 +
 .../selftests/tc-testing/tc-tests/filters/u32.json |   22 +
 .../tc-testing/tc-tests/qdiscs/fq_pie.json         |   27 +
 tools/testing/selftests/tc-testing/tdc.py          |    2 +-
 tools/testing/selftests/tc-testing/tdc.sh          |    1 -
 tools/testing/vsock/vsock_uring_test.c             |   13 +-
 usr/include/Makefile                               |    1 +
 2261 files changed, 125411 insertions(+), 70250 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/amlogic,t7-dwmac.yaml
 create mode 100644 Documentation/devicetree/bindings/net/can/aeroflexgaisler,grcan.yaml
 create mode 100644 Documentation/devicetree/bindings/net/can/bosch,cc770.yaml
 delete mode 100644 Documentation/devicetree/bindings/net/can/cc770.txt
 create mode 100644 Documentation/devicetree/bindings/net/can/fsl,mpc5xxx-mscan.yaml
 delete mode 100644 Documentation/devicetree/bindings/net/can/grcan.txt
 create mode 100644 Documentation/devicetree/bindings/net/can/holt,hi311x.yaml
 delete mode 100644 Documentation/devicetree/bindings/net/can/holt_hi311x.txt
 create mode 100644 Documentation/devicetree/bindings/net/can/ifi,canfd.yaml
 delete mode 100644 Documentation/devicetree/bindings/net/can/ifi_canfd.txt
 delete mode 100644 Documentation/devicetree/bindings/net/can/mpc5xxx-mscan.txt
 create mode 100644 Documentation/devicetree/bindings/net/dsa/microchip,lan96455s-switch.yaml
 create mode 100644 Documentation/devicetree/bindings/net/hisilicon,hisi-gmac-v1.yaml
 delete mode 100644 Documentation/devicetree/bindings/net/hisilicon-femac-mdio.txt
 delete mode 100644 Documentation/devicetree/bindings/net/hisilicon-femac.txt
 delete mode 100644 Documentation/devicetree/bindings/net/hisilicon-hix5hd2-gmac.txt
 create mode 100644 Documentation/devicetree/bindings/net/realtek,rtl8125.yaml
 create mode 100644 Documentation/devicetree/bindings/net/snps,dwc-qos-ethernet-4.10.yaml
 delete mode 100644 Documentation/devicetree/bindings/net/snps,dwc-qos-ethernet.txt
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
 create mode 100644 Documentation/devicetree/bindings/ptp/renesas,rcar-gen4-gptp.yaml
 create mode 100644 Documentation/driver-api/dpllsim.rst
 create mode 100644 Documentation/hwmon/ionic-hwmon.rst
 create mode 100644 Documentation/networking/devlink/yt921x.rst
 create mode 100644 drivers/bluetooth/btintel_pcie_debug.c
 create mode 100644 drivers/bluetooth/btintel_pcie_debug.h
 create mode 100644 drivers/dpll/dpllsim/Kconfig
 create mode 100644 drivers/dpll/dpllsim/Makefile
 create mode 100644 drivers/dpll/dpllsim/core.c
 create mode 100644 drivers/dpll/dpllsim/dpll.c
 create mode 100644 drivers/dpll/dpllsim/dpllsim.h
 create mode 100644 drivers/hwmon/ionic-hwmon.c
 delete mode 100644 drivers/net/can/sja1000/ems_pcmcia.c
 delete mode 100644 drivers/net/can/softing/Kconfig
 delete mode 100644 drivers/net/can/softing/Makefile
 delete mode 100644 drivers/net/can/softing/softing.h
 delete mode 100644 drivers/net/can/softing/softing_cs.c
 delete mode 100644 drivers/net/can/softing/softing_fw.c
 delete mode 100644 drivers/net/can/softing/softing_main.c
 delete mode 100644 drivers/net/can/softing/softing_platform.h
 create mode 100644 drivers/net/dsa/microchip/lan9645x/Kconfig
 create mode 100644 drivers/net/dsa/microchip/lan9645x/Makefile
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_mac.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_main.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_main.h
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_mdb.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_npi.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_phylink.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_port.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_regs.h
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_stats.h
 create mode 100644 drivers/net/dsa/microchip/lan9645x/lan9645x_vlan.c
 create mode 100644 drivers/net/dsa/motorcomm/devlink.c
 create mode 100644 drivers/net/dsa/motorcomm/devlink.h
 create mode 100644 drivers/net/dsa/netc/netc_ptp.c
 create mode 100644 drivers/net/dsa/realtek/rtl8365mb_qos.c
 create mode 100644 drivers/net/dsa/realtek/rtl8365mb_qos.h
 create mode 100644 drivers/net/dsa/realtek/rtl83xx-qos.c
 create mode 100644 drivers/net/dsa/realtek/rtl83xx-qos.h
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.h
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
 delete mode 100644 drivers/net/ethernet/hisilicon/hisi_femac.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h
 create mode 100644 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
 create mode 100644 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
 create mode 100644 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
 create mode 100644 drivers/net/ethernet/microchip/sparx5/sparx5_router.c
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_ethtool.c
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c
 create mode 100644 drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/Kconfig
 delete mode 100644 drivers/net/ethernet/sfc/falcon/Makefile
 delete mode 100644 drivers/net/ethernet/sfc/falcon/bitfield.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/efx.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/efx.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/enum.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/ethtool.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/falcon.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/falcon_boards.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/farch.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/farch_regs.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/filter.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/io.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/mdio_10g.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/mdio_10g.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/mtd.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/net_driver.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/nic.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/nic.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/phy.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/qt202x_phy.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/rx.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/selftest.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/selftest.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/tenxpress.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/tx.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/tx.h
 delete mode 100644 drivers/net/ethernet/sfc/falcon/txc43128_phy.c
 delete mode 100644 drivers/net/ethernet/sfc/falcon/workarounds.h
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_eq.c
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_eq.h
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_irq.c
 create mode 100644 drivers/net/ethernet/zte/dinghai/zxdh_irq.h
 create mode 100644 drivers/net/ipa/data/ipa_data-v4.1.c
 create mode 100644 drivers/net/ipa/reg/ipa_reg-v4.1.c
 delete mode 100644 drivers/net/mdio/mdio-hisi-femac.c
 create mode 100644 drivers/net/netdevsim/tls.c
 delete mode 100644 drivers/net/ppp/bsd_comp.c
 create mode 100644 drivers/net/usb/ax88179_lib.c
 create mode 100644 drivers/net/usb/ax88179_lib.h
 create mode 100644 drivers/net/usb/ax88179a_devices.c
 create mode 100644 drivers/net/wireless/ath/ath12k/pcic.c
 create mode 100644 drivers/net/wireless/ath/ath12k/pcic.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/Makefile
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmfmac/scan_param.h
 create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
 create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/p2p.h
 delete mode 100644 drivers/net/wireless/quantenna/Kconfig
 delete mode 100644 drivers/net/wireless/quantenna/Makefile
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/Kconfig
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/Makefile
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/bus.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/cfg80211.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/cfg80211.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/commands.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/commands.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/core.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/core.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/debug.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/debug.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/event.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/event.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pcie.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pcie_priv.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pearl_pcie.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pearl_pcie_ipc.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pearl_pcie_regs.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/topaz_pcie.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/topaz_pcie_ipc.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/topaz_pcie_regs.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qlink.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qlink_util.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qlink_util.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qtn_hw_ids.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/shm_ipc_defs.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/switchdev.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/trans.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/trans.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/util.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/util.h
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h
 create mode 100644 drivers/ptp/ptp_rcar_gen4.c
 create mode 100644 include/linux/dsa/lan9645x.h
 create mode 100644 include/linux/ionic/ionic_hwmon.h
 create mode 100644 include/linux/quic.h
 create mode 100644 include/uapi/linux/quic.h
 create mode 100644 net/dsa/tag_lan9645x.c
 create mode 100644 net/mac80211/mlme.h
 create mode 100644 net/mctp/test/device-test.c
 create mode 100644 net/psp/psp_deferred_del.c
 create mode 100644 net/quic/Kconfig
 create mode 100644 net/quic/Makefile
 create mode 100644 net/quic/common.c
 create mode 100644 net/quic/common.h
 create mode 100644 net/quic/cong.c
 create mode 100644 net/quic/cong.h
 create mode 100644 net/quic/connid.c
 create mode 100644 net/quic/connid.h
 create mode 100644 net/quic/crypto.c
 create mode 100644 net/quic/crypto.h
 create mode 100644 net/quic/family.c
 create mode 100644 net/quic/family.h
 create mode 100644 net/quic/packet.c
 create mode 100644 net/quic/packet.h
 create mode 100644 net/quic/path.c
 create mode 100644 net/quic/path.h
 create mode 100644 net/quic/pnspace.c
 create mode 100644 net/quic/pnspace.h
 create mode 100644 net/quic/protocol.c
 create mode 100644 net/quic/protocol.h
 create mode 100644 net/quic/socket.c
 create mode 100644 net/quic/socket.h
 create mode 100644 net/quic/stream.c
 create mode 100644 net/quic/stream.h
 create mode 100644 net/quic/timer.c
 create mode 100644 net/quic/timer.h
 delete mode 100644 net/sched/em_ipt.c
 create mode 100644 net/wireless/tests/reg.c
 delete mode 100644 tools/testing/selftests/bpf/prog_tests/xsk.c
 delete mode 100755 tools/testing/selftests/bpf/test_xsk.sh
 delete mode 100755 tools/testing/selftests/bpf/xsk_prereqs.sh
 delete mode 100644 tools/testing/selftests/bpf/xskxceiver.c
 create mode 100644 tools/testing/selftests/drivers/dpll/Makefile
 create mode 100644 tools/testing/selftests/drivers/dpll/config
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_basic.sh
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_features.sh
 create mode 100644 tools/testing/selftests/drivers/dpll/dpll_lib.sh
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_reftrack.sh
 create mode 100755 tools/testing/selftests/drivers/dpll/dpll_stress.sh
 create mode 100644 tools/testing/selftests/drivers/dpll/settings
 create mode 100755 tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh
 create mode 100755 tools/testing/selftests/drivers/net/bonding/bond_lacp_independent_control.sh
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py
 create mode 100644 tools/testing/selftests/drivers/net/lib/py/kperf.py
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
 create mode 100644 tools/testing/selftests/drivers/net/perf/Makefile
 create mode 100644 tools/testing/selftests/drivers/net/perf/config
 create mode 100755 tools/testing/selftests/drivers/net/perf/devmem.py
 create mode 100644 tools/testing/selftests/drivers/net/perf/lib/py/__init__.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
 create mode 100644 tools/testing/selftests/drivers/net/perf/settings
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py
 create mode 100755 tools/testing/selftests/drivers/net/xsk.py
 delete mode 100644 tools/testing/selftests/net/af_unix/msg_oob.c
 create mode 100644 tools/testing/selftests/net/can/j1939_gw.c
 create mode 100644 tools/testing/selftests/net/can/j1939_helpers.c
 create mode 100644 tools/testing/selftests/net/can/j1939_helpers.h
 create mode 100644 tools/testing/selftests/net/can/j1939_lib.sh
 create mode 100644 tools/testing/selftests/net/can/j1939_tests.h
 create mode 100644 tools/testing/selftests/net/can/test_j1939_addr.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_addr.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_base.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_base.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_multi.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_multi.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_opts.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_opts.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_wire.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_wire.sh
 create mode 100755 tools/testing/selftests/net/fdb_notify_portid.py
 rename tools/testing/selftests/{bpf/prog_tests => net/lib/xsk}/test_xsk.c (76%)
 rename tools/testing/selftests/{bpf/prog_tests => net/lib/xsk}/test_xsk.h (78%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xsk.c (83%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xsk.h (95%)
 create mode 100644 tools/testing/selftests/net/lib/xsk/xsk_peer.c
 create mode 100644 tools/testing/selftests/net/lib/xsk/xsk_peer.h
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xsk_xdp_common.h (67%)
 rename tools/testing/selftests/{bpf/progs/xsk_xdp_progs.c => net/lib/xsk/xsk_xdp_progs.bpf.c} (57%)
 create mode 100644 tools/testing/selftests/net/lib/xsk/xskxceiver.c
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xskxceiver.h (95%)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_flowtable_udp.sh
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_mtu_probing_blackhole.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_mtu_probing_blackhole_floor.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_mtu_probing_blackhole_no_tlp_retries1_is_1.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_mtu_probing_passive.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_mtu_probing_search.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_collapse.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_collapse_bloated.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_collapse_ratelimit.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rfc5961_ack-iss-client.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rfc5961_ack-iss-fastopen-client.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rfc5961_ack-iss-server.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rfc5961_ack-iss-simultaneous-open.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_roccet_rto.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt
 create mode 100644 tools/testing/selftests/net/srv6_csum_complete.bpf.c
 create mode 100755 tools/testing/selftests/net/srv6_csum_complete_test.sh
 create mode 100644 tools/testing/selftests/net/tcp_zerocopy_receive.c
 rename tools/testing/selftests/{bpf/progs/xdp_hw_metadata.c => net/xdp_hw_metadata.bpf.c} (75%)
 rename tools/testing/selftests/{bpf => net}/xdp_hw_metadata.c (92%)
 create mode 100644 tools/testing/selftests/net/xdp_metadata.h
 create mode 100644 tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json
