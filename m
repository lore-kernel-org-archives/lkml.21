Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164488;
	b=TLLskXZJD9gSWUatrBnLo9jVf5+BXttefK/jfqZJWMzGrmTcCYKHxQW1MmVLFNZMWCuK
	 cNR6GmxdXBfyWpr6LHgTvK3eVRNM3RDjPW+fxFIyOdvp1KNT79fNHU8hbEXvs0mBlYEq6
	 rHS/crG6Y4GdYH7OlKCyO7pd2WAYyUYNSAR6JFrXRyH22IBbhHfzprQOz1eIver8T32qw
	 /u/vTOwEpbS6K6rmrMhXt6IIPeLH4sBbodtS/NK3qSJC0HZ6yipTVXQT0JagH19HsIKXP
	 Z6asy4HgSbkjbxjAp46h8ezgkUQ7v82n9TwyU2HvUUy/M5dQOg7TfYmk8v6m5CLTSfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164488;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=w5NXwTFu6nscYfnz3t7/krlt8vsHhkmVcxsavCzTzrM=;
	b=x01LD7XSpvWBvGyFdQ6o15EpWCGP8PAv0/DKB9V9djvvpbm8lnP6r/xHhLnb+p5xVzgZ
	 DYdzYw852Pzwivr4Aro++8FCLRqkpl4xnQ3fW7KXuzz9LejPfiDI2TJU1ViC7WnuZfuZU
	 LT363oCV1P2Bk6i8p1p6kuCZDVHx4jqxh1wbkRdl0n2pmKM6Ek6UbxUi1CF4206cuW9vy
	 4mQOwAz+uwys4KQJ9JUhnZGr2HGfgGMBwhFG6h7QatTdltP4toMKZe/puaxLorNc9NE/D
	 wR5rMDgi6xJ7dJvshbQF3c/LGOyE1VO7Sbqv+rcz6xmy86cJMTGm2dh4B1Tr+QC+lfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWkt8jBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC71606A31D;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWkt8jBw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164488;
	b=ahe+h/ifb19Y2eNrnavrH08O7BqKALXbz6Vj/FHYk1nkkXoY8ZTbJIDKYvYvJnBB+Fe6
	 WU0yrf1WmG3csNpt2ytujI9fXwcqv9J8Gwc9cJYg3/WPgMisp2fCDrokpFdVpaHJCTQDX
	 cuHSg89I5c508wvvPhwwAgUbKzvsZnGVADJ3FtAXfyoFthDq5eS1NkonA/Idj2leyj1M6
	 tKmgc26E5U9so6BNDwsgzKSTqZJV/iPD8HVUENFQUw921JqM6MEvCncRVRFK9Fr2i6nSJ
	 ho3zpy5aRHszMj1ut9cCp9GimcGylxTijW/n+/eH3IYX5tLrY5sW5SPaw5QbvOR6PSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164488;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=w5NXwTFu6nscYfnz3t7/krlt8vsHhkmVcxsavCzTzrM=;
	b=oMXhAZO6llWHvQ9hEAEIQM562iDWG1PqSdHb93BGRIiqNj8Lb2nHarN302VVDVfcUCKd
	 XZtEwRtIOtAa5iU7cBq0K8twPce2WurLC5ZTMTgdkFW3C/7iDecdQsJDgBN+260XM3A99
	 q+zRzUvbQMbDs+SF7S8GN/puLdEK3196IxjStrT4kOD5Camym3iWNQ7Tf62+uETOopTtc
	 3Vz/FRU2EnWemRl3QHThcTsKvktoPJhuNJcx1O1I1eiW/q1Luyjb7HR5h3sFqLJXFoo3n
	 wYharG9hvFUuWDoo6VtBN175y2ZRek1TfzG4J2I5tVSdtfC0t0NDq+8Sb4jsCf0PPlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D631C1F00936;
	Sun, 13 Dec 2026 12:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164488;
	bh=w5NXwTFu6nscYfnz3t7/krlt8vsHhkmVcxsavCzTzrM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gWkt8jBwThVLVGr//TORMpo61ePjIq0LK4CZKVD8kq8iYBxhBah97WHStBzOuxoaO
	 DlYdh+fB3lUhJENcoWr7tpl5NVHnxt0pay4NaLOPod/9h2jlZ6ne6g+boSnkeYmwJl
	 RN/7v5KQkoU5wUrf4YdPNCr+z72m1RFcvzI2Q4bHslpe1WONJP8jnaB3KUEqcstcXX
	 KjEnXj+Q183qW3LLv+2nQSLXc2VNjpuomCM8VNrrnD1LkCm5LrLC/40Nrwo/l5OQt+
	 lj84YrYIf2KeJSqrMlnl9zqGr+3M3uiM6CGYjVa0pM/3vekbLTdBeDTiJ+FiRFZeTP
	 eopLtq73/uPTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69B7F53489;
	Sun, 13 Dec 2026 12:21:27 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net-next v2 0/3] net: mctp: i3c: fix bus removal and driver
 unbind races
Date: Sun, 13 Dec 2026 13:21:24 +0100
Message-Id: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22NSw6CQBBEr0J6bRt6VD6uvIdhgU0jbcIMmRkJh
 nB3AbcuK/Xq1QxBvEqAazKDl1GDOrsGc0iAu9o+BbVZM5jUZGTIoJWIPccB9cQoJEXOxSWjuoZ
 1Mnhpddp1d9hIK1OE6teE9+MlHDfbxnYaovOf/XmkffH/ZCRMsS1Jzk1eZqaRW6/sXXBtPLLro
 VqW5QuXbN8KyAAAAA==
X-Change-ID: 20261212-net-mctp-i3c-e1e87c8561aa
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, 
 Sam Agazaryan <samagazaryan@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 linux-i3c@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164486; l=3459;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=VtRmL6ZuS/8n90EEl6rjc6w0zfArHAUnn06sRskOqKU=;
 b=ynVFB4xLI1gBGsvfTKu3cUBeZVX1+SXmdA9ITBYHQM4f8Ou4VEPrCGxD7ikF8d6IXpddZD7KG
 Wmq+2cSlBZXC173hZb0Y4uBiQGbTG7AgRB7QFV3JeR18L+MWqhszn6f
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

Three fixes for mctp-i3c device and bus removal, on top of Sam
Agazaryan's 9e50f59f80d8 ("net: mctp: i3c: fix deadlock on device
removal") and Guangshuo Li's 5a3f240e32b2 ("mctp: i3c: Fix potential
thread leak on registration failure") in net-next.

This supersedes v1, which was posted for net and withdrawn (link
below).

Patch 1 reads the i3c drvdata in mctp_i3c_remove() under busdevs_lock,
so a concurrent bus remove notify cannot free mi between the check and
its use.

Patch 2 fixes a hang between bus removal and the TX thread. Bus removal
holds busdevs_lock while kthread_stop() waits for the TX thread, and
the TX thread may be waiting for busdevs_lock in mctp_i3c_lookup(). The
lookup now uses mutex_lock_interruptible(), which kthread_stop()
interrupts.

Patch 3 answers the point Sashiko raised on v1. On driver unbind,
mctp_i3c_remove_device() waits for the TX thread by taking mi->lock and
then frees mi, but the TX thread's mutex_unlock() may still be using the
mutex. mi now has a reference count, and the TX thread drops its
reference only after mutex_unlock() returns.

A GitHub Copilot-assisted audit found the first two issues. Sashiko
identified the third while reviewing v1. Copilot helped draft the
patches and the mock-controller test module.

Testing, on net-next:
- QEMU (ast2600-evb, 2 CPUs, PROVE_LOCKING, DETECT_HUNG_TASK) with an
  out-of-tree module that registers a mock I3C controller and binds
  mctp-i3c to a mock endpoint.
  - Patch 2: without the patch, the hung task dump shows the TX thread
    waiting for busdevs_lock and the remover waiting in kthread_stop()
    while holding that mutex and RTNL. With the patch, all removals
    completed. The module does not count interrupted lookups.
  - Patch 3: the module starts an endpoint unbind after a TX transfer
    reaches the mock controller. With the full series and KASAN, across
    five boots, 100 unbinds and 25 bus removals completed with no
    hangs and no KASAN, lockdep or refcount reports. The test did not
    determine which thread dropped the last reference and did not
    reproduce the original use-after-free.
  - Patch 1: not reproduced; checked by reading the code.
- W=1 builds with GCC and Clang after each patch, plus x86_64
  allyesconfig and allmodconfig W=1 builds of drivers/net/mctp and
  net/mctp: no warnings.

---
Changes in v2:
- Rebased on net-next and retargeted there.
- Dropped v1 patch 2, superseded by 9e50f59f80d8, and v1 patch 4,
  superseded by 5a3f240e32b2.
- Replaced v1 patch 1 (a per-bus device list lock) with the smaller
  interruptible lookup in patch 2.
- Patch 1 (v1 patch 3) no longer depends on the per-bus lock.
- New patch 3, for the mutex_unlock() lifetime issue Sashiko raised on
  v1.
- Dropped Cc: stable.
- Link to v1: https://patch.msgid.link/20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com

---
Felix Marti (3):
      net: mctp: i3c: read drvdata under busdevs_lock in mctp_i3c_remove()
      net: mctp: i3c: don't deadlock bus removal against a pending TX
      net: mctp: i3c: don't free mi while the TX thread is still unlocking it

 drivers/net/mctp/mctp-i3c.c | 41 ++++++++++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 11 deletions(-)
---
base-commit: 5d3c93171e62a9892679b0c19d591533521a24bc
change-id: 20261212-net-mctp-i3c-e1e87c8561aa

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


