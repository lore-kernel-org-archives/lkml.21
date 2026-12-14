Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267193;
	b=BUMasDfVBB6TPqxK1tmZm1LYiTKlKz4T72R/AGN+wI5zEC0ENKsiCCkBvT4dutZmYeMh
	 zL1AI9KCqyYqvo1za2IExi4Lu9e+stBWNNnyJ9nrvAhXk0AL9iqlkn5SB9UJYTckk5n8r
	 gNcbYuYWqC/17WyGWfwKAgt0nYGOWDneWNpxlzB0VWhgG7tCXg8jNqZM0yvvnDXVGTZVC
	 QgJPH5eHvcx+iEzsgJrQV34TH2GYwWb6+Mim9F7zmc1Usjcf751/bs1EkDIpA85d/8/KE
	 XpDHeOb05Pue0Y4xiYDsUsbIaXyISkTi30PPmvGRJePpL3xnL7kt29QNRIrvdBi8Nxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267193;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ReW7arp8NwHe6on1EJ5z94hKwc8edTXlgrShTkZyI5M=;
	b=zdp510DjKrtmbgY1gFD60mjB1M2fBvckNT5QB4hARdo4q/2TQiAHyFsDiMRynYeO7poo
	 5GCVKrw4J3VCCQZN6QwZk4OZPsy6iXQdjMyY5+orofRh/8vGQWCGwQFe4Ig9C6WG5YK+j
	 DjEn41nsGohDDtFfjlcPJt/9aeN8p4YYYMXmdN++Scj4nbadHNaD/z3nX4tyBX21Qhc9Q
	 IUVEQSdNG+ZJLWEiwakvFyQlLgx17RzLNCk+Ceoz9vtzXbSw1/6el79lYgarmEhhWTI6h
	 NedQHe5H/sCOhEjwf8upctFgLMaWoR1aejoNUPo16Z7vIrArDPsrbpvHfmkL9tzs61Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da+gy1GT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A2D606A685;
	Mon, 14 Dec 2026 16:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da+gy1GT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267193;
	b=dtDkXwir5zwbqKKRya+5VELdIaApvrYB4L3axvDel62CC0RIbunruTYQyt3U9DMatW59
	 +/btyN+FTaoLzFbwz2hMBo4i8S2rjArEhx7eZRstCrY25+cS6H44uAYlj3ocrTGrGf0GK
	 9LJRTNAeE7B+hDJHt/iSR18jTXhcDHBWWZxMHpiEgW2SAs116EZDwPnAWjqyWPaelvEqI
	 oheSbAUvHYwpPmS3SdfR35Se6jTgQPT9nsJfZ5eVNK3I6oFM4ALnu37f2dol6nRRkaIcZ
	 wnm6lAZklFr+/gL/GeAew9UxcUL6kge0VNw04KOAS5/zOlINv18mU/vAdsTPTxs9cxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267193;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ReW7arp8NwHe6on1EJ5z94hKwc8edTXlgrShTkZyI5M=;
	b=16c+oaG5kO3d7JTlTwFNyJpnahY/rwHrbR1TzqMdU83gWLBdp5XNVAT2Ei0JQvNL14bk
	 LjE1mUkxF5lRKcXcGWV9FZNVIABUCxCp8RqnW1lBcUR/TgzG2GvgiFJzx3IioOU63KAIR
	 yAo0eLaRULWuC3IRdb9ISQsnQd+PQZWCVTdZVsI6TmsPIuLaHw3ZeaD7HOd98BEfIPW6p
	 Peb7z4kl12P1SMkJvrVPCurvmhQXXwcy/bD0BQsjwU9frTiUXERx/bR8rWg+976ShnruL
	 HujHY0F6Xad68oGx6LL+KU6ErV626u3DI93XUCanLT4V3WA+7TwoCJcfD7jn38IL1DQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBC281F01569;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267193;
	bh=ReW7arp8NwHe6on1EJ5z94hKwc8edTXlgrShTkZyI5M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=da+gy1GTUZE3CyciNJCH338Qy5XHgBd373/JhGvw9ryH5+HVi7rxcNgOpnRP4WaiA
	 VVbdPMhZbS8k511/qHEJO5G7Kkwz+B4dh4ryvap8XgfzkvyTBiVYWnPwU26CJSRYzo
	 2WanNBaruup2+599xzbMYeXvgDrpNIbdyxsWxbXSB2U7RdmpH2bNJZytUnTTwZnTwV
	 l4AB/9D8LPBebBnQeccd3l8ZEVZ8Q3pqYkzB0zmsRz93rNWKqoLZlP5nUzd94qm5V5
	 fxOED1QBqtxfggx4CAB3OsyAsLCkpCEH23l/7wl/9ht1+hXY88A3ae8bRWS9/Q0BL1
	 2rFBBXwjeHk+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 322D453C47;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net-next v3 0/2] net: mctp: undo mctp_add_dev() when netdev
 registration fails
Date: Mon, 14 Dec 2026 17:53:09 +0100
Message-Id: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNTQ6CMBAF4KuQWVtDp/y68h7GBZRBagIlbW0wh
 Ltb6saQuHyZ975ZwZJRZOGSrGDIK6v0FII4JSCHZnoQU13IgCkWHDmyiRwbpZuZ1IYY1kXFy7w
 peNtB2MyGerVE7wZ7daLFwf17sa/2SdLt3N4dlHXavONrz+PizxfPWcqErKuy6ts267vrqKTRV
 vfuLPUYfY+/gjgKGATEsq64EHmWZUdh27YPmtaedAwBAAA=
X-Change-ID: 20261212-net-mctp-core-2968175a61bd
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267191; l=2669;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=AU0PEnWOdFtSChYW7vBYxlda/KFOO9ShCKjxaAfMqeI=;
 b=A7sL4HUM9OXduJZu3rwEb3+3T0BhwgmpULj1h9NUWHKUhVXryuCTnbk1WDSMz7iUU9iPJ9pkD
 quuJj6Zx/PECui35Cb7OPZhxUcb+F7vKif1E76KIv+rLj597+XM03fM
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

If register_netdevice() fails before the NETDEV_REGISTER notifiers run,
mctp_register_netdevice() leaves behind the mctp_dev and the netdev
reference that mctp_add_dev() took. Patch 1 releases them. Patch 2 adds
an mctp-device KUnit suite with a test that registers a duplicate name
to trigger the failure.

The leak was found by an AI-assisted code audit (GitHub Copilot), which
also drafted both patches. Sashiko had already reported the same leak
while reviewing an unrelated patch; patch 1 links to that report.

Testing, on net-next:
- MCTP KUnit on ARCH=um (KASAN) and on ARCH=arm (PROVE_LOCKING), both
  with NET_DEV_REFCNT_TRACKER: 96/96 pass.
- With patch 1 reverted, the new test fails on both architectures, with
  dev->mctp_ptr still set and a netdev refcount of 2 instead of 1.
  free_netdev() then also triggers a reference-tracker warning on both
  architectures.
- Both ARM runs report the existing RCU warning from
  mctp_test_dst_setup(), which is fixed separately.
- W=1 builds with GCC and Clang after each patch, plus x86_64
  allyesconfig and allmodconfig W=1 builds of net/mctp and
  drivers/net/mctp, and sparse on net/mctp: no diagnostics.

---
Changes in v3:
- Drop the test-side mctp_unregister() call for a missing rollback
  (Jeremy).
- Added Jeremy's Reviewed-by to patch 1.
- Rebased on current net-next.

Changes in v2:
- Rebased on net-next and retargeted there.
- Dropped v1 patches 1 and 2 (bound socket lookup). Andrew Stellman's
  46b964bceeb4 ("net: mctp: don't hold a zero-refcount socket in
  mctp_key_alloc()") fixes the refcount problem, and e03681c922da
  ("net: mctp: test route input with a zero-refcount socket") tests it.
- Test: moved to an mctp-device suite built into device.c; uses the
  init_net loopback name under RTNL; unregisters the duplicate if
  registration succeeds (Sashiko).
- Reworded the commit message, linked the earlier Sashiko report, and
  dropped Cc: stable.
- v2: https://lore.kernel.org/r/20261213-net-mctp-core-v2-0-227981335444@microsoft.com/
- v1: https://lore.kernel.org/r/20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com/

---
Felix Marti (2):
      net: mctp: clean up mctp_dev when register_netdevice() fails
      net: mctp: test: add KUnit test for mctp_register_netdevice() rollback

 net/mctp/device.c           | 11 +++++++-
 net/mctp/test/device-test.c | 65 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 75 insertions(+), 1 deletion(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261212-net-mctp-core-2968175a61bd

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


