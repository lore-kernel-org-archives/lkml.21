Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087488;
	b=ObPAHs6GbN3i3tG4xd8MMm30YoYc+9oOwrh+IILcSkYdHiBurhxibB/abrn+bUXC+LVN
	 9HHL2vncrcHaxmPw4NYnEg76jVQwfSLrsjWjYGrWXh0vm8t4VH0X4R9IrjVbJjkxvG9Va
	 I8IM5DOQikuAamnPLsDQXiLWkDbHwsKBqyN0r3xNBhuKkchobzWRiNVbQdeRGJ1lSpaBI
	 THP67vuunMGTpqELf0c5CHa79c55nK4ve/eZSRgaQzDE6rZe2G63k3kSoxYhO0YXJDL4/
	 Rb1p9aV0InPbJedVF1XbqWySF70B5S2tp6YxmpDI2r5NPkRqoPICvBnp22C0MW8w8rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087488;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HtGezZacsqpY3t2bzAkus/n1GdmVf5iSTBXKPIQPg/4=;
	b=ObHNYzQFILkszXRJxBSrpO1ZsrGyAo8Q+UVTi3zF2bBIgNkbcKKEfV9N0jxDgV/4kXwD
	 BgvU+0OCItJLRwRL5KlPW3KUG2ZE8dQ+tJkjyJbJftcJWd0CSJXA5lGsPri+G2/6avs2j
	 3+tg0Em7Yi5zZqKFlDsiwV8w4h5Sv5oApt8qIH23PMi9b1TG6pjhU6bEi35z8Fc46t9SK
	 N4BY3nMMVBA8KotFS/97OR0MuobWluiSAfBNAnh2F6UgKfALdK2igeSi7edY92zI6IV+7
	 pP9LkVAyrH0WMb9uq21hX7G0E23UjDipi36OW4Yer0M42qvvTIamGTJujYkXSyo7isA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ3Twclo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E673606A31A;
	Sat, 12 Dec 2026 14:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ3Twclo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087487;
	b=3LxBj4j9ygDITRRx8JYFsySiRikYbfJK2f0lTIWEJlBIjSF44R8hN/pPvJKm4DnRs7jH
	 Mk0EEXGxd4o1Ovof/Ged6Cm06f02ttNrzx/ITmoSafpS+zZdzpyO73L752yqvj7Rn4i8e
	 OM2DIb7OshkK8uR2/zHPWc8EZRIwSWSFUbeovvw5HqR8HPXNGp3jFSSAYOzVIOIkdefcX
	 1P82IvwwwHXaqCVXnZiBRY9TnpwAjI/9rj+1w3o2bW/5rYNTwGGN7jNT4xcSJp7Xv2t/4
	 2bnPuC/NBnjbc5IOo3ASR3TEIHIYXzTPsrIO4m3VoZaMAOusVtLMKSWS3k+5Sx6ScKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087487;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HtGezZacsqpY3t2bzAkus/n1GdmVf5iSTBXKPIQPg/4=;
	b=OxvcA1rDb6Hc9dafeZE3Oqy3sOlGmMES5yFk9lSrslbblcKtAzfK5iiYnjbFVqROsGLR
	 WG1yBpvR0jy5tlj2zoiUUhr3UWSs5BBuc0BMEdS+n8HOSCMNJ8n7P1ASQiMFEp5VHY1ZZ
	 vAMlKos246uok0I5pxz319NtopOKWxdpCOm8Oh4UV7J+ZX4K0qoO6gw/z2DDF4sTcgoi8
	 FiLgUROX9A75VQus1OIa+NkRQfFT0KpeX9g4iwkXPVr9srJ1E+NkVCyc7GghmfRJfk4DA
	 bE9hvRj1+MSiTzUEXn9CcRmF2KrWFOZ63EfHrXeUevivwnVwB7UuxN3Np4+FvW3lLkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EABB21F01562;
	Sat, 12 Dec 2026 14:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087487;
	bh=HtGezZacsqpY3t2bzAkus/n1GdmVf5iSTBXKPIQPg/4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MZ3Twcloly1eKIA63FE6o9CVEunxfOYg5UvoxAolWjCBKIaFl2VW5yLv06V9jU0OY
	 Qk4Ro5W1L6QfN9agy6RnoWuxf7wIRvPwbNQxhpb/9rEWklIIjkyqI5v6NuMDNBB6gQ
	 NgQ7dM+disG3rnnBIpftLw5edst1bHS94766rotKDn1v5NmqZDGNHWG1UO5wCR0z9y
	 +cAcWXhTbe3TvhmFW/+SrBO8dLVnxuH5Sdq3uWk+/SWFEz2PjPDFY66vKmBHt/8GxS
	 5NJVHnUQf+OZ6EhsXfBuNjB6a6k3w3telirEU1L7WAfgeCVYf0f9+qLcgXJgIIaerB
	 gYVOx0EWw8xoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BCB552F33;
	Sat, 12 Dec 2026 14:58:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v15 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Sat, 12 Dec 2026 17:58:04 +0300
Message-Id: <20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33S227cIBAG4FdZ+bquGGA4rKqq71H1gsOQddX1J
 saxEkX77sVOoiIb9ZLTx8D8b12maaDcnU9v3UTLkIfbWAaAX05duLjxgfohlomOM64AuOi97EP
 WKHlP84WmkeYebQCMPmjS1JWDjxOl4WVTf3brhpFe5u7X+0p+9r8pzKv5sXeip+dy8fxxwLtMf
 bhdr8N8PhmOijkdCGPUwjEwqDyUQiQZSNEoQ9onlCt1pZzdVvD59G2rlzPzWWx+zeE29ovuWW+
 lD8KjUVaZHw9XN/z5Wu77vlV4GfJ8m163D1lgK+h/T1+geCl6JBN4RFZ5G7fwmsAmwQsRGTkRF
 HmhcU+ImlBNQhSidACj0JzAxz0ha0I3CVkIcjKaEBUlODwE/xGcQZPAQrDAtE02GA9+T6ia4E1
 CFcKZAJYhJWfTntA10e6I3v7COpWS9sGqPWFqQjYJUwjpFcdANpHhe8LWRLupthAm+aRJCJDu0
 FRgtdHuKrA1Gdo4G6Qt4bAHBGqk3VdYExocJUPRSevEAeE1YtvImlFhSsa5lRwYHJAqpGW9jaw
 pZRx9SlYh6CMia6SdMVhzyi1yYURJqmQ1cr/f/wKqou1P0gQAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087484; l=3857;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=cbeSgimzlEbhJhNU4MEnvqsCOC7oXHhkRcwIA5nzBLM=;
 b=mi9NU4sBqBa3N2rrXruF+4iJ8p4d9HqW7wilqXWpf+JhDhDv35BU1560hRI2B/x+iyslmlj69
 Borjd+YWvn2A/xnYYLWR1ONuTuA6kc+8tQJKaNh0j8bs9SsNVXm9/SE
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

This series adds the three-GMAC network engine used by Cortina CS7542.
It depends on the reset IDs and provider in CS7542 global-controls v7.

I tested the RX changes on Almond+ with three RAM boots. Each run
completed 128 TCP connections via LAN1 with verified replies. Neither
the CPU port nor LAN1 recorded RX errors, drops or FIFO errors. This
was a functional test on one port. I did not measure throughput or
contention between ports.

Changes in v15:
- Use one lock per RX pool to claim buffers and hand them back to
  the queue manager. Keep a shared lock for the FIFO and refill lists.
- Defer RX tail and ownership retries with a per-port timer. Preserve
  the settling time for DMA and report the actual NAPI work done.
- Add MODULE_AUTHOR() and keep review links in the cover letter.
- Review: https://lore.kernel.org/netdev/sashiko-outbox-265579@kernel.org/
- Link to v14: https://patch.msgid.link/20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com

Changes in v14:
- Drop the RESET_CONTROLLER Kconfig dependency following Philipp
  Zabel's review. Probe continues to require the seven exclusive reset
  controls. The ARM module also builds with reset support disabled.
- Follow DT property order in the binding and example, and separate
  the fixed-link node from the preceding property.
- Expedite an already pending RX refill when the batch budget is
  exhausted. Keep the existing retry when the hardware FIFO is full.
- Preserve the DDR tail settle delay and limit it to once per NAPI
  poll. Repoll before waiting on a second tail.
- Link to v13: https://patch.msgid.link/20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com

Changes in v13:
- Refer to global-controls v7 in the binding and describe hardware.
- Gate the driver on CS7542 or COMPILE_TEST.
- Verify RX buffer ownership before claiming an RX descriptor and
  require rebinding if ownership cannot be established.
- Let phylink handle carrier and fixed-link GPIO. Apply RX-only PAUSE
  to full-duplex asymmetric fixed links in the MAC.
- Preserve the unused QM MTU field and document the XRAM and VOQ setup.
- Recheck the XRAM tail before completing NAPI, batch QM FIFO refills
  and keep RX interrupt coalescing disabled.

Series dependencies: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
Review: https://lore.kernel.org/netdev/c6ff9d655a384d2d8d0a1932fbf45306656f4f8f.camel@pengutronix.de/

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
 drivers/net/ethernet/cortina/cs752x_ne.c           | 2119 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  690 +++++++
 8 files changed, 3483 insertions(+)
---
base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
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


