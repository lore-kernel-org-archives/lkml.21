Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285385;
	b=Id5kofaCl49rWok2cMWps6cvtB1B2mQS7rTY4iNJRnxI/gZHEfSyaZFzzmoZyohaqJin
	 5DotMlT3yKrdyCNIdXrG62ogyHFiCsVJ9IURhoVfnW3GWhMTeOth1dfYUQMKdwDOvARYB
	 kZF3hW2v4JD8Nz7V8VgKpUGfuVo+FwuPZTA73uheNddf3qt1QlXDOKf0cYqLMIrSeVL3D
	 Q5+q0LI5SuZfz+1/Mv7SKvbe9eFVLoL59XqcZvH1unHMEZBfgrt7+slTLpXGaQ0m8jL7F
	 TO2qNKh+A+O5CKmtgUV4aeCmAmzVVgA6T93qar0u8qTLR9tDLEUZIE4wd/YIUY+zvRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285385;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IWVQm9y4XCwsbBcNoayYHQ/WDjHFSx1crvA1IrHw5hQ=;
	b=x8xeed2O9kSuNvq+5GiiO76k0z9TC35RfSeKhzTa74au2rFe5/Y70h29d5IZF02AWTdx
	 5F8XDf7ZB4ZyvcE8861F7haKOd1iSqQ0UX/PCdV+n8PlSN7l65KnpuqWK6OOhLHTXktmU
	 JrciylPiWPX1l1hOdEK8E+COtXIRXCma6rlGVTZCcSo8RO9zNQpV/SDvyHwKeJLfwLw/K
	 bWZ8OrM2/925VScmFL0HmezDurcPJsC9PiHEaqsyVBxa/YGbcBCEaa+bX6PZPnjlTN3Cs
	 xuxpfe/CtNLKjwYWXb/IrgNwII8QHAbN4AVBv9xWh2FwXrkvFXF4NRSu+9OYCQOds2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kju8LQNY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B3E606A31F;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kju8LQNY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285385;
	b=EEDv52zeDSd15KtP1UYPlERG3mWlMXbPDsWMzPKwlwgbhKd2KuOkX80s8A6x5Jntv4kU
	 D9fCkHaf4OK0VjwOtuiyTlO/gZX0w6wh7h//I+y8cZCpnmFqPMjOB+/fS0N1zNwXRxKPC
	 QKwDmjGOIokBGiGGFvkdWHGhAv1sLDWYNaNSTlHmFPjOvJ7L3zf6wqRrvaNOXEk5uN70l
	 ghnrzlXhzlWdffw/z0IuACbjC1XgB3vQ89nb1YvThxITCax3VI1qiy1r9sXF56OsWCM0v
	 cozLrRXjkcnROGIWeQgzb4lBK/hoWa/MUQFcP48+XaL0pmepPlHOhi0ieLEhsgM8Apg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285385;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IWVQm9y4XCwsbBcNoayYHQ/WDjHFSx1crvA1IrHw5hQ=;
	b=EtfzFHsZxAyc0zcKsTsXyMjOl76aQb6nT7tzO8XR4azmEWo2A4/19scV2ULMwYvYzIyn
	 suCkkM6mAuTK2BLEGkFvNCnjGPu/yc1LxCz3GKpZdgXFQLmUcQTpMog2qQb2Dv6I75kTQ
	 vnO5Db1OmBk2h9TnBQGT/NA3ewXM0RLb9ts6TGNzdCjCE59aZf7DW5UrdQXJ1wan5CwEl
	 llEcLGtoDD6lT3cEtCeZ95tOjPWdTIvx7jNeAbGH2sn9Tb/AkW5Tk1yXl+5wiLH0gzxg4
	 YfdV5JxjSo0WpOFROceGpuM+D030Q8jfo15fMUAFt2wxHj7UFFHL1ChkVd2vBy65+Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C81EE1F00936;
	Mon, 14 Dec 2026 21:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285385;
	bh=IWVQm9y4XCwsbBcNoayYHQ/WDjHFSx1crvA1IrHw5hQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kju8LQNYjKqn/BaYg5cYxohzjjsRdcKf2io58cPe5f2J8/PdIfQ6YpDgEldYy3iz5
	 CT+bJto5zbOZecEdxu4nJkBjWtyutYyhNfEnbh0XTTwpxq9pvO6iVwn1DaIacQ98Y5
	 WPYMgKT4M3TyEUSpFiCtKE4zFIEa40AuRuQc/gJL8v0oXyI9FMV585WeNuxXEXpp1e
	 aKZaKJU3bVtYfd7/ZVYgu1xuXh7F+1pctCeTpazGeBQ7vfSq/40MVfrMAk+KZSf81p
	 gh62hVRVDCQKwDLtbG5dGYi25efIOdIjvUY1Ye4NmDSvZPGFl2FLh3qRc8b8d9DOkO
	 vWZulYegrAwxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 459EA53D5F;
	Mon, 14 Dec 2026 21:56:24 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net-next v3 0/3] net: mctp: i3c: fix bus removal and driver
 unbind races
Date: Mon, 14 Dec 2026 22:56:20 +0100
Message-Id: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NQQ6CMBAF0KuYrq1pC0Jx5T2Mi9IOMia0pK0Nh
 nB3oW4Mcfkz/7+ZSQCPEMjlMBMPCQM6u4bieCC6V/YBFM2aiWCi4oILaiHSQceRYqEpcJC1lue
 KK0XWyeihwylzN7I1LUyR3L+X8GqfoOOmbd0eQ3T+nT8nnhf/nyROGe0aDqWpm0oYuA6ovQuui
 yfthswn8QsUO0BkAKQysmVly/bAsiwfF20c0AkBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285383; l=4010;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=TD8HsLXAfCIGog9oiWPU4xBS5OX6jB31YfYBvfmuSSg=;
 b=Xn3eDkDizVBh4lzxFptsX2tWjZyErekMNAZD4xXv5pTq12vEW6O9/H4jpvEZOoBlt/W22H4k4
 KfZ0C/ZXFH1BhdgnYG/3NB022NEYcgZLSL5SBohrL8A38Hazs6ueuIS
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

Patch 1 reads the i3c drvdata in mctp_i3c_remove() under busdevs_lock,
so a concurrent bus remove notify cannot free mi between the check and
its use.

Patch 2 fixes a hang between bus removal and the TX thread. Bus removal
holds busdevs_lock while kthread_stop() waits for the TX thread, and
the TX thread may be waiting for busdevs_lock in mctp_i3c_lookup(). The
lookup now uses mutex_lock_interruptible(), which kthread_stop()
interrupts.

Patch 3 fixes the mutex_unlock() lifetime issue Sashiko raised on v1.
On driver unbind, mctp_i3c_remove_device() waits for the TX thread by
taking mi->lock and then frees mi, but the TX thread's mutex_unlock()
may still be using the mutex. mi now has a reference count, and the TX
thread drops its reference only after mutex_unlock() returns.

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
  net/mctp, and sparse on drivers/net/mctp: no diagnostics.

---
Changes in v3:
- Shortened the discovery and testing notes in patch 1 and moved the
  detailed audit note below --- (Frank).
- Patch 2: describe the problem without the audit narrative, and show
  the key part of the QEMU test module as abridged C (Frank).
- Patch 3: add mctp_i3c_device_get() to pair with
  mctp_i3c_device_put() (Frank).
- Added Matt's Reviewed-by to all three patches; the only code change
  is the new helper in patch 3.
- Rebased on current net-next.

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
- v2: https://lore.kernel.org/r/20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com/
- v1: https://lore.kernel.org/r/20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com/

---
Felix Marti (3):
      net: mctp: i3c: read drvdata under busdevs_lock in mctp_i3c_remove()
      net: mctp: i3c: don't deadlock bus removal against a pending TX
      net: mctp: i3c: don't free mi while the TX thread is still unlocking it

 drivers/net/mctp/mctp-i3c.c | 46 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 11 deletions(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261212-net-mctp-i3c-e1e87c8561aa

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


