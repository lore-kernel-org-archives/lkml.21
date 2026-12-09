Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812814;
	b=0ouTMhuoM6FsekL9Jf+RkamRxxew+Jrrerhzk7RdnaTztihsjpgEL/xhR2DQ4MYidi5A
	 4apBti2dAc2CsTKKW518jQi5bXssGh63618ifgDNtjRD5RXmwvRrZiT7UFGQbnDkZx9kv
	 WziULax8nlCHfFDNj3DYPXWLwiinhCMOsPmx4wiN12Bhz2W1+Pwd8WLs8x3DKLCxZ1UMC
	 UsW69yyubBTmk5wFCpwi34WmCgQEY2q+qRf/H34y87V0rR6tDPHzzuUzU0XUSh3sEiuuO
	 pgY34lt2bNci86/gNxlx91/czIUfMaCBtcFaTvsTS7275gvTia0fc9VgMS9iqhBlRpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812814;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ucGCCl6nfNftk0Fg6bY86z4ba4E3BCF1wYXraCJcaDY=;
	b=VHyl2i3MgmE4Ss3QBpP4dNSlhy3E0n5jDtgkkmkMohfvTOPT0pF5l119VYGjQ6di5Pj8
	 7vK2IQOnLSCmFcGXYKPn9wQch4e7BDfRn4Ope+P79cNqTSgDnnXf+a9Z1hj5KmRXwQ7gQ
	 RjmXbfr4dAy6dvg20jdgZgS9GYzO86UHUXxehB1AI8YCa4iWZp5W02ZmshwQN4QbyMx98
	 EiuAFGjDV0LxSWPEpLO65c966A+XYXHTRDdDKMF28ZMAsJLhwZtYLQwcNkMWOQMWnlOQY
	 46SdBuZ/iLAoUe9ruDXtfOxhLQtDA60VfpUF6qIbFeGUHR+qG+OXFpDVrrBlaNRAHBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2h51XcS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16863606A31D;
	Wed,  9 Dec 2026 10:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2h51XcS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812813;
	b=yksiGEjk3AHXtW44QAjk6sd91jwkynMxcLZlAd0yKxVISC3/XvtsLAoilrYo1UepMtct
	 AJ3KCx+yVc+R32t5YecttS3Pi5HWx+jKO+BJMG424SB7sOGA9xm20rPuU4nHk8iAZMTUB
	 fJGdF5hBBXkQkqTAwkakJzDxn6qFbr9QZAv/No36nYmHiQoCWTgM2rXbzJ3IvfIBbEWLY
	 2E7yJaN8Ivj9i4MvKxeYKUxPwZSFzqt4NmJ6+5stEkaOt8yfbyY1FkMJY4u4C6xzBtYSp
	 y7aRhOGbFvCCTtisOSnOUsq0DYrdIORb2V7Uu2AtlPWRtd0Nwag0puOS6gIpg56XPww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812813;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ucGCCl6nfNftk0Fg6bY86z4ba4E3BCF1wYXraCJcaDY=;
	b=ZneTIdeICaYPMHp4TwHMj073KOFMz+/2GdgZV06Re9/ygRQXK9W8vzaL+f10atikyysB
	 GmDoXPxw4LBgq2dgosumHlDHkW8vLi6dOJTC/nnAXiTM/twJeuTQHhnV9glIT41HnxJCC
	 yi17hJzcX1ekZ5lhXLEFy+7Zktj45FUW8hIYxFBBauw2yTcVR2p5sP3C/k9LRJS0FwYHG
	 JcPm/5NcXBVcCrvPjdECP4hyspz1WJZ3IdRAP3v7T/rSCgtC8PXHu09p21iGgsAvkkCof
	 7/pP6yVO3jrooCKaPD1bCRAXlE5uMdU8VrY4xAVfSrRlBqj3LMDbc/HrB6ekxa1gV7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BF261F0092B;
	Wed,  9 Dec 2026 10:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812813;
	bh=ucGCCl6nfNftk0Fg6bY86z4ba4E3BCF1wYXraCJcaDY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=D2h51XcS/R5GcFB/DMQmaJxg4w4Yb3VAN8MRVHneiS6o5h33kq5/wm/pynAZWHuwR
	 RwIP7zPO7QfkIGI2XV+jbLIOcr3U+Wmq7p7TPCKB4PVJZZiOY+lQZxxQg/7CBg+C0A
	 zUXt3UeX4EVQz70V4J44YbVMBrxulZsAl4OLU5vgF7ALH26ITHFOY6ylSGfD8yvWlP
	 OTOSTlBHkZguFdde+el/FxEpsYT3ywykGrde4b7oc8adu8Gxk9iAKR0j4BoFJgj1FV
	 LtzhDUpJDm2fO2bjtUstK9vRRqnsJx12CXBcn0zvcJWLOTaCV5gInIB8tXcFmQ/Ig/
	 QCOe/G88QFr7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F4695186E;
	Wed,  9 Dec 2026 10:40:12 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v12 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Wed, 09 Dec 2026 13:40:10 +0300
Message-Id: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33S7YrcIBQG4FsZ8rsWv/UMpfQ+Sn/o8biT0sm0M
 Rt2Webea9ItlYwUQiBGH4++520oNI9UhvPpbZhpHct4m+qHkB9OA17C9ERsTHVgkFxaIaRiUTM
 szmjJaLnQPNHCDKAwKaIjR0Nd+HOmPL7s6tdhmzDRyzJ8+/OnPMfvhMtmvs+d6ddz3Xh5XxBDI
 Ya363VczicJMiBECyoHjhiNFiHWN1oevOGuPkjK6o26UilhL/h8+rTXK7n/W2x5LXib2OoYZ6A
 jqmi8Beu/PF3D+ONj3e/zXuFlLMttft0vZBV7Qf87+iqql1M05FEmwxtv51bZEqZLyEokTkGhp
 aicORKqJWyXUJWoCZiknCQR05HQLeG6hK4EBZ08JktZPBzE/CMkF13CVIIjd5ABfRTxSNiWkF3
 CViJ4FMAN5QD5SLiW6Cfi9ruAYHN2EcEeCd8Sukv4SuhopUGCTF4eCWiJfqhQCZ9jdqSU0OEhV
 MFbo5+q4FtnOB8ANdTmgAdEtEg/V7F1KAbKnlLQEFSL3O/33zhEQjIDBAAA
X-Change-ID: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812811; l=8249;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=d0GZ+2hKDybF7WsVXM0ld4xfBJm7bZRwEYyTO4+WwqY=;
 b=M9Ew+rYAZEz2nM/jAURtoutHHFIGqlDPO0TanY+35vWh0y2NlrFzDMuxIsf5EZsUAvnB2BLiC
 k4RoMtmJ4WPDhxXkNdl0GFIk4uMy0/t/KGw9lRUaeezm/jLkEe/sbla
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add the network engine used by the Cortina Systems CS7542. Almond+
connects two of its three GMACs to the CPU ports of a QCA8337 switch.
The driver uses phylink, shared NAPI RX and per-port TX. It supports
scatter-gather TX and multi-buffer RX. The queue manager needs a
64 MiB reserved-memory region.

The binding example and driver use the reset IDs from CS7542 global
controls v7. The board DTS is separate.

I tested v12 on Almond+ with LAN1 and WAN routed through different
GMACs. Both ports carried simultaneous bidirectional TCP traffic
before and after closing and reopening both ports. All 16 NAND
partitions were read-only and the board returned to USB Debian.

Changes in v12:
- Refill shared RX FIFOs fairly across three GMACs, with a bound on the
  number of buffer addresses posted per kick.
- Recycle RX buffers in NAPI batches and move XArray lookups out of the
  buffer ownership critical section.
- Make the reset-controller dependency explicit, use the per-CPU
  workqueue API and reuse TX DMA unmapping during teardown.
- Update the global-controls dependency to v7.
- Link to review: https://lore.kernel.org/all/sashiko-outbox-257300@kernel.org/
- Link to v11: https://patch.msgid.link/20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com

Changes in v11:
- Serialize RX interrupt acknowledgment, mask updates and completion.
  A poll that started later is responsible for rearming the interrupt.
- Require usable DMA mappings and the shared reset framework in Kconfig.
- Resolve RX-only PAUSE through phylink on asymmetric fixed links.
- Preserve the NI register address-space annotation with IOMEM_ERR_PTR().
- Move the lore reference to the driver commit trailer block.
- Link to review: https://lore.kernel.org/all/sashiko-outbox-254374@kernel.org/
- Link to v10: https://patch.msgid.link/20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com

Changes in v10:
- Reject frames above the TX descriptor limit before DMA mapping.
- Map TX buffers before taking the shared ring lock and consume completed
  SKBs after dropping it. Initialize the TX lock once during probe.
- Retain the pending RX refill deadline, use bottom-half locking and
  batch DMA buffer reposting.
- Validate XRAM links and buffer pools. Use order-zero pages for jumbo
  RX payload and recheck the write pointer after clearing IRQ status.
- Preserve the receive calendar slots of enabled GE2 ports.
- Link to review: https://lore.kernel.org/all/sashiko-outbox-252467@kernel.org/
- Link to v9: https://patch.msgid.link/20261205-b4-cs7542-ethernet-v9-0-8fbf7e3314a5@gmail.com

Changes in v9:
- Disable netpoll for the shared TX lock and acquire the GMAC OF node
  through phylink and netdev teardown.
- Use standard drop/error counters and sleepable RX pool allocation.
- Drain RX from the refreshed write pointer and preserve the vendor
  tail settle time.
- Write little-endian TX descriptors, publish the head after the full
  mapping succeeds and program the shared DRR shaper once per port.
- Honour RX PAUSE on fixed asymmetric links. In an Almond+ register
  A/B/A test with a congested receiver, the TCP retransmit counts were
  1838 with RX PAUSE off, 75 with it on, and 1066 with it off again.
- Publish consumed RX descriptors in eight-packet batches. In paired
  200 Mbit/s receive tests on the combined image, the ring was nearly
  full in 3.80% and 0.89% of samples, with 142 and 38 TCP retransmits.
  The combined image includes the board DTS and downstream support.
- Link to the v8 review: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/
- Link to v8: https://patch.msgid.link/20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com

Changes in v8:
- Rebase onto current net-next (Willem de Bruijn).
- Anchor MAINTAINERS independently of the global-controls entry.
- Pick up Rob Herring's Reviewed-by on the unchanged binding.
- Link to v7: https://patch.msgid.link/20261203-b4-cs7542-ethernet-v7-0-5d9a6ff7bc96@gmail.com

Changes in v7:
- Address Andrew Lunn's review. Simplify the FE return path and order
  local declarations. Separate RX packet handling from the NAPI loop.
- Allow independent MAC addresses, retain NVMEM probe deferral and
  leave hardware pause disabled.
- Link to v6: https://patch.msgid.link/20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com

Changes in v6:
- Keep zero-budget NAPI polling limited to TX completions.
- Link to v5: https://lore.kernel.org/r/20261201-b4-cs7542-ethernet-v5-0-0c079f9c8b1b@gmail.com

Changes in v5:
- Use the network core's 64-bit per-CPU packet and byte totals.
- Pack the MAC register value with get_unaligned_le32().
- Update the global-controls dependency to v6.
- Link to v4: https://lore.kernel.org/all/20261127-b4-cs7542-ethernet-v4-0-ea4d8cd6ef18@gmail.com/

Changes in v4:
- Bound DMA-owned RX head polling and defer retries with the IRQ masked.
- Schedule NAPI with bottom halves disabled from process context.
- Link to v3: https://lore.kernel.org/all/20261126-b4-cs7542-ethernet-v3-0-5db5d372e1bd@gmail.com/

Changes in v3:
- Include FCS in RX buffer recycling and retry transient descriptor ownership.
- Validate the shared MAC prefix and reject sibling-clobbering changes.
- Drop the RESET_CONTROLLER select from the Ethernet consumer.
- Rely on reset provider error propagation instead of redundant status reads.
- Use bulk deassert on bring-up; preserve all protective assertions on teardown.
- Link to v2: https://patch.msgid.link/20261125-b4-cs7542-ethernet-v2-0-d0ea3c6eb375@gmail.com

Changes in v2:
- Use the common parent provider and all seven exclusive reset lines;
  remove the virtual reset child, duplicate provider and consumer hook.
- Assert and verify every line without protective-assert rollback;
  retain active DMA allocations on any error and deassert in reverse order.
- Use rgmii-id in the binding example for switch-inserted RX/TX delays.
- Remove module parameters and unused internal-buffer mode; retain the
  previous default external-DDR initialization policy.
- Use NAPI weight64, plain static MMIO helpers and goto-based open cleanup;
  retain the lock-protected publication and stopping gates.
- Serialize shared NI RMW and stop on the first scheduler command error.
- Keep MAC preflight before hardware cleanup registration and preserve
  a late NVMEM probe defer instead of replacing it with a random MAC.
- Recycle bounded RX fragments also when the frame is dropped.
- Poll already queued RX after open and retain safe closed-port TX reaping.
- Review Sashiko 231860: existing NI/SCH/NAPI fixes address the older v1;
  temporary BM initialization bypass clearing follows the vendor sequence.
- Link to v1: https://lore.kernel.org/all/20261123-b4-cs7542-ethernet-v1-0-fdb5e8c2d508@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 network engine
      net: cortina: Add CS7542 CPU network datapath
      MAINTAINERS: Add CS7542 network engine support

 .../bindings/net/cortina,cs7542-ethernet.yaml      |  162 ++
 MAINTAINERS                                        |    7 +
 drivers/net/ethernet/cortina/Kconfig               |   14 +
 drivers/net/ethernet/cortina/Makefile              |    3 +
 drivers/net/ethernet/cortina/cs752x_fe.c           |  475 +++++
 drivers/net/ethernet/cortina/cs752x_ne.c           | 2080 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  689 +++++++
 8 files changed, 3443 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
prerequisite-message-id: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
prerequisite-patch-id: 27fe25055bcadb3c3fbc8b6788f31c2fb791df38
prerequisite-patch-id: 3a72bfb97a8b8d54a532e67116fac24ef8e4cddf
prerequisite-patch-id: ba09f70c0f7c0acf2fe012c5ef8e06a05710657a
prerequisite-patch-id: 66fccae72a8f951ac0ee182490e98543af29bd89
prerequisite-patch-id: 7fbe9405265ef3d1ec62811415a46c0061afd7c8
prerequisite-patch-id: dc663ae1878ed0321a83eb8062ecf4fc379f122b

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


