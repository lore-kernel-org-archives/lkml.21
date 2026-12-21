Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887483;
	b=gqJYTCIiLMZfznR5Bqi3RioHhN1tu2DkqTQ6y1H+wb0cwjCxV1r0Ha+ODm95mC/CBjIN
	 as/e8J6MsUWHQ4IazSOwDnw+9Pk/MFOKrWvRibKQeniRXwGJ6Y864JFztFVPlcf/9AlGy
	 xocI04Tn7y8JXQa+dAg2nWcn0OOGT8wtHTZ/3Q49ZPS4Ev7tf9a4qF/hAU0ZfNCM8VHu/
	 FmWtW3cuQLv+VZ+n+7xb3riCLDshdU3P4rFGC739GZbjKkCLZ11GOUZimQ/EC4LvkNGE3
	 14qBxteUemYPEcpPQLNuy+xM19flZzDOZ2TUtl5tCV51jduKrRG1O0/dk0uHJoXBRxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bpHrCnissbnTt4TB0xcZ9TrmJORAi+heSaTwmpFvoSo=;
	b=Lmjgc+QVUR5HGKA6TcEfAs5hxu4wB9C9KUqch+sJgUtvcE96E6g5C5V/Cml+tSTbM7wy
	 g3yo6rCT3Kx+/08cZiPFRvPCGCm6DUJ8sF9AqRPS03TKehZf4eu41+7ab8a3N6aC94jFn
	 kp0elef/NLQaoYBVpmc7YEkfEN1rMu+3cDRW2cgFE4Dqi3y7sQRbckiWIvKD8aJKvnnPj
	 k7znTeErKKcNlahnmNEiA2nJejLr1fajPJHLsfDVgna5u7sW2lYHzb0fy6Z6LeNU8VG+A
	 YfDNPLImr04bDlRdpE78K1SUmPZL6RixQiHhAiBvmIEYSuEq3D/j06Gb3tgwAF+dIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KvsF4Qh3;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7206E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7206E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KvsF4Qh3
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab915dc72so160528eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887482; x=1798492282; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpHrCnissbnTt4TB0xcZ9TrmJORAi+heSaTwmpFvoSo=;
        b=KvsF4Qh3XivigKHFDXReK4nH3wgLnrEnCZm6hmqNQK4iYYBJ8AEMX7eIQvBYYezqSu
         nqDj+dVHBylch7bfjns436Stfpy59cFAS53zmsWfoYNQSTol/ampzqjm0vg6PIvawKDW
         gJPawiZEu2QnSKSHcchgbTGh3jfkhxoC7hzXhTl976a0On0QX9PpG7EqusV2dwIwYS4L
         uQPNpjHj9MEY4DjaqtlVlD6cmbRdNUXsf5Bn7kypg2+p2zh1qMw/KP+WmrYHZ5elfAbR
         g+eqn5n2Syl8LlySQ9vF4IReRuSJSj3RHo1gKbVmkSWMTi4ynXTZ4/6Dlayb0Tf8V1Ze
         HHBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887482; x=1798492282;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpHrCnissbnTt4TB0xcZ9TrmJORAi+heSaTwmpFvoSo=;
        b=b8Pox7ix1S5vZfYxd5A0LklMD474KT/hdkjsdTLzKIdQKiGSZxoVDegNbkjUgDCOzS
         ujO/KETKdNde9ImdSu1Me8f6UuWXVM0UQAemS6GDpIFKWc8bosH3cdXL0Q33OIgMCyDb
         S7PzoAuMuYK9YjI0ZicVuCq1KqmEbiS/2yxfY/MJvxXEVIPpjc4oqQOca/MDjzdr+Mmz
         BDz1+cpcCEtsWi4qZdob9xl6OuJvlm4hHGPzpXeEKEz59iAF+6haDM2QNKhx9EXbs23k
         ul/mU958S0cUZV4DF/mKUrpDl2200qQiounv/BmmU6DMhUzBLT4nrTripV/a2T7qb73+
         sQug==
X-Forwarded-Encrypted: i=1; AL+hErENgytStDZ6lqMSj3iCZmV79V/UagpzFsIRsWMPU1N0NR3HnL4BjzF9gK8Yalkb0VRyIqXia7wJO/IhzpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV1Sy4agCNbPXfev/bPGWve14/SN+u/r2cLJdZhfGh32tEWp1M
	cJDqaqukbcbZy7nOLuE7vhHfkW51OaIRPoGz6Ti/6JgGwQDwjXqUTXwYvstso0v3wL194UYNw5n
	k4+jyJkQyPbB5rST4QcR4C9iDGrdSpg==
X-Received: from dybrt1.prod.google.com ([2002:a05:7301:4701:b0:38a:4753:749d])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:2f86:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a9a36239emr10777387eec.16.1797887482055;
 Mon, 21 Dec 2026 13:11:22 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:16 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-1-samagazaryan@google.com>
Subject: [PATCH v3 0/4] i3c: master: Fix IBI teardown when DAA re-adds a device
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

When DAA re-adds a device that is already on the bus, as on a Hot-Join
after a target reset, __i3c_master_add_i3c_dev_locked() frees the old
descriptor's IBI resources with the bus maintenance lock held. On an
AST2700 BMC with MCTP over I3C this caused two bugs.

The controller frees its IBI slot pool while IBI work is still queued or
running, and the handler then recycles its slot through the controller,
which has already freed that device's IBI data. Patch 3 makes the pool
safe to free while slots are in use. Patch 2 moves the pool structures
it needs.

destroy_workqueue() on the old IBI workqueue waits for a handler that is
blocked on the bus lock DAA holds. Patch 4 moves the workqueue to the
new descriptor instead of destroying it.

With patch 3, a pool is freed only once all its slots are back, so a
slot that a controller never returns keeps the pool allocated, where
i3c_generic_ibi_free_pool() used to warn and free it anyway.
dw-i3c-master leaks a slot when an IBI payload is too long, and patch 1
fixes that.

Patch 3 also makes the core return IBI slots to their generic pool
itself, so it no longer calls ->recycle_ibi_slot(). Every in-tree
controller driver that supports IBIs uses the generic pool, and its
->recycle_ibi_slot() just wraps i3c_generic_ibi_recycle_slot(). Removing
->recycle_ibi_slot(), i3c_dev_recycle_ibi_slot_controller(), and the
check_ops() requirement will follow in a separate cleanup series once
this series lands.

Changes in v3:
- Patch 1: check the payload length before taking the slot instead of
  returning the slot afterwards, addressing feedback from Sashiko and
  Frank.
- Patches 2 and 3: collected Frank Li's Reviewed-by tags.
- Patch 4: kept has_controller_resources as discussed on v2; happy to
  switch to an owner pointer if preferred.
- Rebased on i3c/next.
- v2: https://lore.kernel.org/all/20261205065552.2594113-1-samagazaryan@google.com/

Changes in v2:
- Dropped RFC per Frank's review.
- Added patch 1 to fix the oversized-payload IBI slot leak in
  dw-i3c-master.
- Split moving the generic IBI pool structures into patch 2.
- Used guard() and scoped_guard() for the pool lock.
- Patch 3: counted slots in use and freed the pool when the last one
  returns, and updated the IBI slot API documentation.
- Patch 4: kept the IBI info on the new descriptor when re-requesting
  controller IBI resources fails, so driver teardown still waits for a
  running handler.
- v1: https://lore.kernel.org/all/20261202022502.3661797-1-samagazaryan@google.com/

Both failures first showed up in host reset loops, in fewer than 1 in 10
resets. I tested on a 6.18-based kernel with equivalent changes. That
kernel has a sysfs attribute that runs RSTDAA and DAA on a bus, which
userspace uses after a host reset. I looped it on the bus with the host
CPU's MCTP endpoint, with 100 to 200 MCTP packets per second, each
announced by an IBI, and a test-only sleep at the start of
i3c_master_handle_ibi() so a handler is still running when DAA re-adds
the device. Without the sleep, 30 rescans on the unpatched kernel did
not hit the race.

Without the series, the first or second rescan with a 5 ms sleep hit
the WARN in i3c_generic_ibi_free_pool() and then the NULL dereference
shown in patch 3. With only v1's pool change, the second rescan
deadlocked as shown in patch 4.

With v2, which has identical code in patches 2 through 4, 250 rescans on
two buses with 0, 5 and 20 ms sleeps ran clean, and MCTP recovered after
every one. Unbinding mctp-i3c with the host powered off, so that DISEC
is NACKed, gave no warnings. To cover the error path in patch 4, a
test-only switch made the controller IBI request after DAA fail: the
device stopped receiving IBIs, and the next unbind, rebind and DAA all
completed cleanly.

On the unpatched kernel, lockdep also flags the problem on the first
rescan, with no test sleep: a possible circular locking dependency at
destroy_workqueue() in the DAA path, through the MCTP IBI handler and
the bus lock.

Sashiko also pointed out two older problems that this series does not
change:
- IBI handlers run on a per-device workqueue that is not freezable, so a
  queued handler can run during system suspend after its controller has
  suspended.
- i3c_dev_free_ibi_locked() frees the IBI even when disabling it failed.
  mipi-i3c-hci copes because its ->free_ibi() removes the device from
  its IBI lookup table, but svc-i3c-master can still pass such a
  target's IBI to its handler, which then uses the freed slot pool and
  the NULL dev->ibi.
I will follow up on both separately.

v3 is build-tested per commit on this base for arm64 with all I3C
drivers enabled, with W=1 and sparse. I have not tested patch 1 on
hardware.

Sam Agazaryan (4):
  i3c: dw: Fix IBI slot leak on oversized payload
  i3c: master: Move generic IBI pool definitions
  i3c: master: Drain IBI slot pool before freeing
  i3c: master: Preserve IBI workqueue across DAA

 drivers/i3c/master.c               | 258 ++++++++++++++++++++++-------
 drivers/i3c/master/dw-i3c-master.c |  14 +-
 include/linux/i3c/master.h         |  17 +-
 3 files changed, 216 insertions(+), 73 deletions(-)


base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
-- 
2.98.0.rc2.307.g244b56dba8-goog

