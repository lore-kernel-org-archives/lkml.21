Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255759;
	b=xc492hugM/xhEpRUWmnzPp2XOF9Rc7WbxrYHY6St4YzeTjcdiIcAK7zh07uWah0g/ACJ
	 qcEUVpkxJMi5qMZLmMXS3+6fs3H96PZmujFEKQpB3B1RI0eW5+vzNj6k4USkBxn4m6xaJ
	 TbgHwN+bFQ/ig64Rx/SB49c4sCW4krX35WnPfQzXqTD+rjYpbZTvaktkLEI2Vnn60lp+r
	 VcoOUWCR71T3okQtryxMasyFjv06i3jvFH1D0jcRzvzCa4fPA3r3I5pjKpp+SIhTZbte9
	 5Pls9ywyr/7uJD4dkmATLEuNQUHAA1VpsggVljJ9a+cfjimfJSK5G2RUsEdf7yYX+bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255759;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HJ/GsQf8KygwRVEwNxXjdUmjvYpweWR9nnm/6NgPboQ=;
	b=QrkVrBbuAeCdMXExDlRI8+pQQp/ZZS1nx2e5SWcZ6xktaDygbtuJJwzxTHnVyVsX9B+a
	 Hon8eRjJN7dUD0oB8xaQAnKFd64C41wZMbShkM1ofxcPeHx/4LoWEYXVzSCWR+Ld91E6m
	 XHon4gra04nxos6GITFirm3tP9xPn78XEtMBMtxAFT6xWXh7zBB0YiZOV9XPCZeLI/Uw8
	 3kMtJxqirdjHklf5+llxLOwnF9EB2nfd5/z4jrz+FdTkNuC7d+7VWI8PIjy3puNC0Wg+X
	 jG0HuyLfFGo2VOiCJFPwjhJ5b5SXOx99DtxuzLNixruXLRXzU7Er706qGgYp9+IGf6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiCCZgcX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88932606A322;
	Wed,  2 Dec 2026 23:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiCCZgcX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796255759;
	b=tPt7rOGZcOOlvfj1vMA1fSriC9/0Pk1yrVgBrJiD23G/Ue83Q/opt9oiZVSZriZWP4vP
	 4WVFjOUTHMMSacqYbIkFzZ2LEsuL8OEoEsYrYruSHlPVEicSAUw0/oyzfsV9ve3NlwbcL
	 spKtWm4G9JmAe5aULeRrs9+Pk9y6CYkzRQyGUUW2rMCbEi56oZ5NBm/Q3rvojbQiU5XWn
	 OoT/YSaJM/Bx1aY3VVzh/9CHI1+SWg/Yiw9leW9d8+VjYfjBFzvzL4U//iBZTUV9c/M5Y
	 2562yDkQG1u4jy91P+X088ZssoigVOnKMLleOTuQW2zltlYZBNGxnHHruhSKfQccsNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796255759;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HJ/GsQf8KygwRVEwNxXjdUmjvYpweWR9nnm/6NgPboQ=;
	b=PSDa0fj1pG/PZuh0uYzVxctMfbtWXsITJZzJqlz8J3U1ikoYzQsQ42UVbJc4Gb2yMy8m
	 8+XHgk5dwYxrqsFmwwutsdrsqZRE1DTppFSw8UPVV/LOn2iU9Hizec0QO2j2vddU9ZS0H
	 N8KIa02YxsHyaUM6aPbvIos8b7E07AyBD08zQlkJ6W+J+C4srq7E7hSUXOji6BGdtVjuv
	 lA0QqtbmnQnYCXPz2YELOoquiUW9TIfmivp4r2FvzMaYBm9T0/uhJ51RiNmYOjKmcdxZF
	 k7ZZlRr1jOI1qJjfFyS1Sny321eRx/W8KaqV1FZ+iQ+2D8PIMDj62z3Ph+1HyIRSTjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFCFA1F00893;
	Wed,  2 Dec 2026 23:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255759;
	bh=HJ/GsQf8KygwRVEwNxXjdUmjvYpweWR9nnm/6NgPboQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EiCCZgcXL926nrrJNLYtDq5VtOrDnmgjb58oP2kvom50zOIXcuDOQntsX6lmOpzlD
	 OiBfM5dr4qRIsaGioPg0xRH8BGMGk0aGg94Q2qvmP+UacdTDOXjdQYziDWAaE9vKTK
	 Vo2uhY1rwdwqAzUP8TW9mVCOfOPkzfE+eWI0f/6upbmJLBC3QiqVnKSKBo70jCKU1v
	 mz7UUUk88UXwfmtiisHNQ9DVDxgNHfP9tL7cKPLM2KnSV+b84Hqs4gDw5OC/8lYoZr
	 kyADdD6afwgUQbIfo4n1Z6ZGbtU14kHYM4pGMmYMdDGZUyI8GxPWapKXCp3u/WjjFm
	 6zASjq4U1jPUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 118B24F6E8;
	Wed,  2 Dec 2026 23:55:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v7 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Thu, 03 Dec 2026 02:55:52 +0300
Message-Id: <20261203-b4-cs7542-ethernet-v7-0-5d9a6ff7bc96@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33RS07DMBAG4KtUXmPkt50KIe6BWNjjcRtEEojTq
 FXVu+OEokYlYml55pt/7DPJ2NeYyXZzJj2Oda67thzsw4bA3rc7pHUsZyKYMJwLSYOikK1WguK
 wx77FgeoKuI4BLFokpfGzx1QfZ/SVTAUtHgfy9nOTD+EdYZjMa22PX4cyd7g2BJ+RQtc09bDdB
 OOr5KUCVNxZCKaKErRzXoWQEkgOWCa7NFEN5uznwNvN0zVv9Rs2nzJ0LR0NZVRrGUEB48qwl13
 j64/HMu95Triv89D1p/k9Rj4H+m/1kRcvxaDRgYiauZs3c6NYEnqVEIWIDL0Eg0FafU/IJWFWC
 TltVVJEaQXyEO8JtSTsKqEKgV5FB9Fg4n8W0TdCML5K6EIwYLZKFbjAwz1hloRYJabv8Q54xTS
 m8vVL4nK5fAMbjJTGrwIAAA==
X-Change-ID: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796255752; l=7540;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=hz5XOkbOmDME/3wnb0BP/XsWhPwPOLx2eV7Tw8X+aGc=;
 b=LfxLq4osNOKqtNiPrQnJPkNa3qc5tAn+OA20VWcbBFxjZmFQOA6m8CjFW4YdhFVEtcCwbgMmF
 50NNb0jwGLgA7wMG1MzgMs8AIPvSOxscwLwBlOYinjYih6f2IljPsps
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

Add the CS7542 CPU network datapath with phylink for three GMACs.
Almond+ connects two GMACs to QCA8337 CPU ports handled by DSA.

This series depends on the combined CS7542 global controls v6 series,
posted separately against Linux v7.4-rc4. The consumer acquires the NI,
FE, TM, SCH, QM, DMA and NI-XRAM reset controls exclusively. Board DTS
support is separate. The verified 64 MiB no-map queue-manager reservation
is required. NAND uses PIO; a separate SSP DMA consumer cannot run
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
Cortina did not generate PAUSE frames under offered line-rate traffic
or when NAPI stopped draining the RX ring, so this series leaves hardware
flow control disabled.

The driver exposes no MAC-level Wake-on-LAN support. The NI
magic-packet comparator uses the
shared MAC prefix and cannot follow arbitrary independent netdev MAC
addresses. PHY-based wake support can be considered separately once
the PHY capability and board wake path are verified.

The driver compiles for ARM with warnings as errors. On Almond+ an
OpenWrt RAM build exercised LAN1 over each of the two QCA8337 CPU
ports with the standard two-byte QCA tag. Five two-packet ICMP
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

---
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

To: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>
To: Linus Walleij <linusw@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 network engine
      net: cortina: Add CS7542 CPU network datapath
      MAINTAINERS: Add CS7542 network engine support

 .../bindings/net/cortina,cs7542-ethernet.yaml      |  162 ++
 MAINTAINERS                                        |    7 +
 drivers/net/ethernet/cortina/Kconfig               |   13 +
 drivers/net/ethernet/cortina/Makefile              |    3 +
 drivers/net/ethernet/cortina/cs752x_fe.c           |  475 +++++
 drivers/net/ethernet/cortina/cs752x_ne.c           | 1893 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  688 +++++++
 8 files changed, 3254 insertions(+)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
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


