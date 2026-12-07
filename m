Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670293;
	b=izbOXsEsE9IRQHD7A+Fctmu/laGygwO8pHpvJsc16d48Zx5uG/kTQgugk5xFi3/gBYB+
	 E7la+Egpflfp7OfSsXlnSay5oNHCQtPL/S02IAvVZMK+MFLAbVq3l2k27QIIoLKI3kjA+
	 CJDEUSB14LdjyOIHecrIeAQMSo9Bku+CpKXfQYd1HGSDIu2BHDVoJwRwHP81kTXile2jR
	 EGYB4dAyy+wbWioFXVRWiAwmQti5CqNuaDC/QzQTaohA0jpVkFO9iShlAuk7cXma2kYC/
	 Xp7RqIUWmUzmJLTEKmbpEUBynVUyoQyZhXY1hDOB24wo6JSy6QpW9d3OurGlbmychTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670293;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=C/muRQ2wCToJxgN5dZWm7Ad8CRbpCuAzsL3KP9cxy7s=;
	b=DBFkdi7Alhjo00sGeVZMKVPcHgH65/DWtazMfrkhHjAMStP3YN4Wu84thYMZj0YiMrBl
	 P5Q1W3B0HIQO/tfN3I4nM2BHAmpB1R1MQiVpKpkyTyZ5lBpXFhCoBwZ4Kd2wP0bsiff9h
	 f1YN6j6wITOet3lw+U/y31eoTs0L5eaeAi28EO8VK7L801g/v0IqJR7AagPZmUEXUd8Wk
	 maBJ/K6J0LhBsAV/lRjj0zpqW7RwVszdhkoKKVbo9YxMcmQx01DA3oQte3BogiiU0X87x
	 CO+Tw0QpmvCohaM+xd/jwKlSOr9NB8GZ9Gdx4lSpDD/jHs2gjv2Kk7sB4aIfPCr+vzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8GBubSa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FECA606A681;
	Mon,  7 Dec 2026 19:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8GBubSa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796670293;
	b=WDrJHcfoFfMxgbNJoU/jAf9x5wGB2NIazYqAgnirMH33SFOokqvukX+pONCOUH1U9EEm
	 vNa7WGYiOf+yrn3q5OtXUgAg+dW+V1RW8wurdVvgOw+HogtLtnaQaJXzc6wdK7mUuaJsP
	 TNDJdXoWITR3hoWQawzLIPpcf4HJBncasND+RQ12yXM8vI2CKV7FbiYOsLHpImha/84K1
	 mWLG2eBRoMXE8PfHje78qvyCqv5qjIRXC8NnNDxgHkUqfMAw4MabXYFLjqNQYu3zGaU+m
	 jYSyFIcQgu+Ff6SK+J/MAPpXcZDAdljnHWGaHgNQsaPMaElTkxwIdoGwbfF2MCwWdRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670293;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C/muRQ2wCToJxgN5dZWm7Ad8CRbpCuAzsL3KP9cxy7s=;
	b=MbTopQZvnR74PItQmk9ZiuT81xKf2BsC7FJcv+dC+CDCSKrkAfXdEOCWVWcgdP6ZeoKE
	 FmtDF621y1N1Hk3ePNiA7LowrnaIwWnmUA+5IP4Y7Lurx2HuKaqNeM8xLu42XU2E6JyD9
	 rwhDq2ol0+E3mqFhm+wfqIMo2YJlp3KqLnvafrlA9JLmR1Aabd4KZNFWSYXicesQTmD4g
	 hzx2Ke4Bd27Lu6L+4FDuQWiT+7OsYlOA0Hw/29S5zkkR6nKZiWyrtk7X0s8ay61gdjgO8
	 1y3ivnI0N+15xmIqotUOke8bi2obU1PR2iM8QIi/rEq9wxSIPAV6//f7Izyk+vEY4Bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1244E1F00A13;
	Mon,  7 Dec 2026 19:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670293;
	bh=C/muRQ2wCToJxgN5dZWm7Ad8CRbpCuAzsL3KP9cxy7s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=U8GBubSaMIrO8virgEP1MUkPyB8yXQkWa4c/DbDByQX4rnkxrkV1pVGeCtZbBFVR2
	 3SynYW9yjYYyMOcCQmCHYS0mmYvNS1UXvZg2yoLI+aFA+Y//S3vtspXSXGfe7kYSwd
	 i2Wskl+oe43llP4UqD07BG219X/q8t5QKYOMblu1xDN5Y9QXC8IMV9hQxebEKu3WqC
	 eQNpGC/bAbgw2RkBr2FH7Oaf6G6S35YBqnviehXPXwoa+nhwwQzK4/+vHienpXuWoZ
	 oUtbQSENwRVB8qL6v92dtcHVfTraxVDclbIJn5obZq3yHRaVkLo+Cxgyvo+bv37a1P
	 kRaYGqOk4EXoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 524B750E90;
	Mon,  7 Dec 2026 19:04:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v11 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Mon, 07 Dec 2026 22:04:49 +0300
Message-Id: <20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33S207EIBAG4FfZ9FoM58PGGN/DeAHD4Na4XS210
 Zh9d2ldI6nES04f/zB8dhnHHnO33312I8597k9DGTB2tevg4IdHJH0sEx2nXDPGBQmSQDZKcoL
 TAccBJ6IcMBUDGDTYlYMvI6b+fVXvu2XDgO9T9/C9kt/CE8K0mJe9I76+lYuny4HgMxI4HY/9t
 N959DqiTzoIsJ5TySX3EjxLMXCNFo2MqBIs1BFz9mvg/e7mktf9hM0fGU4DmTWhRCkRQQJlUtO
 7x6Pvn6/LfbdrwkOfp9P4sT7IzNZA/5U+s+KVLAot8Kio/fVWbuY1oZoEL0Sk6AVoDMKoLSFqQ
 jcJsVRVUkRhOLIQt4SsCdMkZCHQy2ghakzsTyHql+CUNQlVCArUuOTABha2hK4J3iSW9ngLzFG
 Fybu0JUxNtDti1rdwXqdkAji9JWxNyCZhCyGD5grQJbR8S7iaaDfVFcKmkAwKwaT/01RGa6PdV
 UaXn2GsdyBd+RyuRs7n8xf3E9bYvgMAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796670290; l=10477;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=8gvjkrUxNcTWjU9ntY3OFfpWzbIE/eWk+qWKuM4EFNw=;
 b=Sk06Ws4fD2vsfF0ZwT6ieC6T9POxRZncCpTYar3Efvkl3w3oomW2yZ+VJyYdP1dkwsd8rYMgS
 qGINgjVEctYB2+AcH1DIfaiNQdD2lvCcfeSrP1bKWKpkDPvsRcm07cl
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add the CS7542 CPU network datapath with phylink for three GMACs.
Almond+ connects two GMACs to QCA8337 CPU ports handled by DSA.

This series depends on the combined CS7542 global controls v6 series.
The consumer exclusively acquires NI, FE, TM, SCH, QM, DMA and NI-XRAM
reset controls. Board DTS support is separate. The verified 64 MiB
no-map queue-manager reservation is required. NAND uses PIO; a separate SSP DMA consumer cannot run
concurrently with the shared DMA reset domain.

Use normal NAPI weight 64 and external-DDR QM/TM setup, with no module
parameters. Support scatter-gather TX and multi-buffer RX, bounded
initialization, tracked DMA ownership, shared NI register serialization
and protective reset before freeing active mappings. No checksum/NAT
offload or performance capability is added.

The port byte counters previously wrapped at 4 GiB on 32-bit ARM.
Use the network core's 64-bit per-CPU totals and preserve the existing
error and drop counters. Allow independent MAC addresses on each
netdev. With PAUSE temporarily enabled for testing, QCA8337 PAUSE
frames stopped transmission on both GMACs with different addresses.
The MAC accepts PAUSE on full-duplex fixed links to a partner described
as asymmetric-only. The board DTS change uses the standard asym-pause
property and is separate. On Almond+ with TX PAUSE enabled for testing,
no outgoing PAUSE frames were observed when the CPU RX ring filled on
either GMAC. Leave hardware generation disabled and omit symmetric
PAUSE from the advertised MAC capabilities.

The driver exposes no MAC-level Wake-on-LAN support. The NI
magic-packet comparator uses the shared MAC prefix and cannot follow
arbitrary independent netdev MAC addresses. PHY-based wake support can be considered separately once
the PHY capability and board wake path are verified.

The driver builds for ARM with W=1 and warnings as errors, both as a
module and built in. Full allmodconfig and allyesconfig builds complete
with W=1 after leaving pre-existing base-tree warnings non-fatal.
On Almond+, an OpenWrt RAM build exercised LAN1 over each QCA8337
CPU port with the standard two-byte QCA tag. Five two-packet ICMP
exchanges succeeded while assigning and changing different MAC
addresses for the two GMACs. RX/TX counters increased on the
selected GMAC in each case. All MTD partitions were read-only and
the watchdog returned to OpenWrt.

Earlier combined-kernel Almond+ checks covered reset/probe/removal, LAN1
protected-data transfers and automatic watchdog return to normal OpenWrt.
Separate earlier fixtures checked 600 UDP echoes, 20 ICMPv6 replies and
448 scatter-gather/jumbo frames. Protected-region hashes and flash layout
matched; unrelated concurrent settings activity was excluded from any
unchanged-settings claim. These observations predate the new retry/context
fixes and are integration/functional checks, not throughput or offload
results.

The v10 driver also builds on ARM with W=1 and -Werror. In a native
Linux RAM boot, Almond+ passed bidirectional TCP and UDP and ICMP on
both external ports. LAN passed 8000-byte ICMP and UDP payloads.
All NAND partitions were read-only and the board returned to the
installed system automatically.

On Almond+, the v11 driver passed bidirectional TCP and UDP and ICMP
on LAN1 and WAN in a native RAM boot with socket busy polling enabled.
All 16 NAND partitions remained read-only. The board returned to the
installed USB Debian automatically.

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
 drivers/net/ethernet/cortina/cs752x_ne.c           | 2046 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  689 +++++++
 8 files changed, 3409 insertions(+)
---
base-commit: aea6deaf6b3c8a204242a4ca1fdb26e8e74de5fc
change-id: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
prerequisite-message-id: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
prerequisite-patch-id: 27fe25055bcadb3c3fbc8b6788f31c2fb791df38
prerequisite-patch-id: ae69b5cca6f4604972300a89411bdca0ea19ab57
prerequisite-patch-id: 55dc4f1e91fc85340c4422438225f50fdf636799
prerequisite-patch-id: 66fccae72a8f951ac0ee182490e98543af29bd89
prerequisite-patch-id: 7fbe9405265ef3d1ec62811415a46c0061afd7c8
prerequisite-patch-id: 01ece2c91e080d5cae6af81944159373776484ca

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


