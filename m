Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869499;
	b=oFHHDMq3UnFygnGLqI8Uln/ZEeTNWTYSk7Boh3x1jeKkHOsCBM6riV8/sENfHTn79yuD
	 LOQEwwDPekaeRTKmFYQoeanHrbMUbUaE9mo/ETy2GoN2gkbGV0Z2WWQM9s0j10kGpNREV
	 WV3FRgJRt3Ziu2InPTNt1pWdGi8hMbMzSGVn1W78OchWZjfKF4nIqcvrr2PPbEq92bOf7
	 B6F2kTvCMRLSHXgmQnSqk6fQhNN4P/fpOOryvsoLKej694m3zi3fhJ7QIL07i6ljApzdv
	 wAZISshcPl2LZ7yzz4GD1WRg2tDYNIaf14x4/n/ZUpBir3V71/JyqDrIsJLdhulvznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeN/YF6aHgp2o88rGOmrhxbkuZ+IBR7ZkHyUnuWjcQM=;
	b=X+ABihkExENH4qor2UdPhP0UULY4PnnP8Zq+LtGUKPnhQKzdPWCnR10OCKBxMEnLTUXj
	 YKoz4gAECeYK0KoapVFkCHonOBOvBDKlHeYque2ucLShkiwXOt5KKZQJbIb4sDc6AKV3D
	 6ioiMjmzv74cPo6e9VfQqM07xBBy1LyzqZv4KtwP0lCApP+1XnZTv9zYyhGcizICChkIE
	 1gAwy+WAKOa5nw4ZdyhbR4LXOTgvIxAqYPi9Qui44qCbOiPhQN9qjj7OAGnz0RwoAZkSW
	 ApscalUS/5ZXv/ex7sxlpvvglhH+pWTEJf/DrZWmVkfEGgPBvi7YDjZZzYnVfqTFV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHa0rsh;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCC2606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCC2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHa0rsh
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2106379b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869498; x=1798474298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeN/YF6aHgp2o88rGOmrhxbkuZ+IBR7ZkHyUnuWjcQM=;
        b=dsHa0rsh/aDWgvEjMDhEbygyx/Gqilzz4FcWGaWHxFOc6Zd7IekCkonltGElGxQ9sm
         h3yWmV1kbCoO853esjsfKPPGuEZHKwbpNDuPoCiAHcVvpd9scfdWSyMWyX/HE9DJiXU6
         XIR2zlOTzeKLjbFqjjbyDvfhppiw53UyY/eARZ8xkq4uwH1p/jdHGMm3H516ErQHjmAh
         vg/SOGx3EzhQ2+27A8yiJZV5o/ZZuj5urmdPIboXtGxo5SDlIVNAmUBR/r2pnYrnUfRx
         7fSoEFQcf64yiLJ8KgQAyDM1cjhUI8PE8C7fhDGPgM45gJLmceqtyzk7irtQEEOqJKwM
         UfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869498; x=1798474298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeN/YF6aHgp2o88rGOmrhxbkuZ+IBR7ZkHyUnuWjcQM=;
        b=YWkZgLnjpbpIFnLDKwWlNio5V2BShiCnzI1KwLYFs1PU5Xoju3tHHkwLqiDbSHzLZh
         XRLkXXdYh3S0pZDgL65yDzUN32ZRuKS9FDX4O5C5GNa85OnY6NvgfZlpCUX0JZAxRGFS
         44D1UJP0GBZuYZd02DWpYtCBHxkwLshs79hCAeRc8p8dIrr8jNI4gBU2ynpCHmWtlGO/
         u3WhbA6lGYH/roGRrhWNZTP2TOkk8XvP7RVQrQN1zQYUFwC3mJ8NWG1YxrA9oIUHvoul
         ukwA1PN2lOiZwZ+yB/DdS+7d6BQH7Jp7fePD9ydl9HPLbXMnVen27U5F2HD6ndMGj+uZ
         s3Gg==
X-Forwarded-Encrypted: i=1; AL+hErFyusy98ARjGraw3HWbZHnsCHutErRg/9wZmZeXnRkEjRhOd/OClyaVRYIxdvA1irun83bL5rt/wzLssDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgnKVr+TXCohnRhwdb6YPwEFLiZDbKw6GGVJCLrPGKTnJsXtoJ
	oJdKCHzWgSUTY3YQhzG3HKWtImR4O7VKfqmFXbonL+HlwsBTMMkNTO3X
X-Gm-Gg: AZFdTZeS9QCAOrl5yNHuEhzX11wyzdSAoTn2eX9l588ingHPxjGcOxpoCs6jZZVbLrX
	QYv5bcyau1vl7zyXBQ3yYMGSd1ScoVrs2NKlnRgXzN4QPYuLlVNFzxEvD7o1Fnh1SZEpOPo3d4+
	jeJvUYYY97QR3/sYUYCcDuhPMREjf1eXKPr/7EI/FLs2FKL4lhNR6/U93ud/LNMIaUKQZIZ0GYg
	VrOc5c/HOQ2ObNzH6OI+d/rMzSDxXJoi+JF8IfbZ1GG/bXKb6CdE/+tgjLecb+/wd9uM3Zn6x7R
	zGwdPUySOT4+yTiusnZSoYT+n5uaOS4V2DJDhBfTi3X/aXzRbX1s9Tm12uXZfOjVjspiQJB9s7Z
	nsAEJWnPCFmwKm3O51Ws+z4OHjrRwJdbiu0f1NVbw0AtpJRjZsN/+UE0pvPtWUpiPjMY3eFcsPf
	RyKvla+zJIFjFqxE81y7lINN8BZZugerO6uhBqEWTEbC6SUvpWOMDAc7GiKyC5lPsBOat+7pam1
	XDfOxydpIhKYplM9CuskvrpTEEjaaNz3R9lz+yBCQCNNwuaVxy4/qEBrhNNS+m1jGuEF7qWPYK+
	xxTZFeqM7qfY84LBHHcOVsOyJvS+6mr1PQpd9AdDaAJylU26axxP9lnt6PU8rsvdQtT6AaFgjMs
	LcG6URwPbKG/BXXNfbJ9ylr/frtDbxHlY/FcwjYnV4Hu4VE6qDH8SveuRKMxPhInSi/3/D1r8em
	kcu9sDYD2MIJwjEk+rlKIk4cNgHL/yQk/l/zmrzIPMfdcEBJBAsthhs6X+N3Bicg==
X-Received: by 2002:a05:6a00:3d0a:b0:8e2:ea7:b78e with SMTP id d2e1a72fcca58-8f245ecf8c9mr5599645b3a.3.1797869497832;
        Mon, 21 Dec 2026 08:11:37 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:37 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 0/9] hazptrtorture: Fix setup and teardown, add coverage checks
Date: Tue, 22 Dec 2026 00:11:14 +0800
Message-ID: <20261221161123.1111643-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Paul,

A one-second writer-only hazptrtorture run reported SUCCESS after
publishing just one object.  With no old object to wait for, the
writer never called hazptr_synchronize().

The writer now has to complete at least one such call.  If readers
are enabled too, at least one must sample a published object.

This series reworks the tests from my November 4 posting [1].
It can be applied independently of shared scanning.

[1] https://lore.kernel.org/r/20261104165504.2430480-1-kunwu.chan@gmail.com

Thanks,
Kunwu

---
Changes since November 4

- Patches 1-6 are new.  They fix setup and teardown bugs and add
  the two coverage checks.
- Patch 7 (04/28) forces both the inline attempt and the retry
  to bypass per-CPU slots when the debug option is enabled.
- Patch 8 (07/28) documents @addr as the value returned by
  hazptr_acquire() and updates the Fixes tag.
- Patch 9 (08-11/28) replaces the extra configs and hazptr.sh
  with kvm.sh examples using PREEMPT, --bootargs and --kconfig,
  as you suggested.
- I dropped wq_churn along with the lockdep conversion it tested.


The example in patch 9 checks locking in the hazard-pointer 
overflow path.

Before rebasing, I reran the writer-only test on four x86-64
vCPUs under QEMU TCG.  The one-second run failed as expected
and an eight-second run passed.
 
Kunwu Chan (9):
  hazptrtorture: Report setup failures in the verdict
  hazptrtorture: Check reader task array allocation
  hazptrtorture: Free the reader's private context on exit
  hazptrtorture: Stop the statistics thread before the writer
  hazptrtorture: Require a completed writer synchronization
  hazptrtorture: Require a reader to sample a published object
  hazptr: Add a debug option to force overflow-slot acquisition
  hazptr: Fix kernel-doc for hazptr_release()
  rcutorture: Document directed hazptrtorture runs with PREEMPT

 Documentation/RCU/torture.rst                 | 80 +++++++++++++++++++
 .../admin-guide/kernel-parameters.txt         |  7 +-
 include/linux/hazptr.h                        |  4 +-
 kernel/rcu/Kconfig.debug                      | 10 +++
 kernel/rcu/hazptrtorture.c                    | 47 ++++++++---
 .../selftests/rcutorture/bin/torture.sh       |  1 +
 6 files changed, 134 insertions(+), 15 deletions(-)


base-commit: bde38f05dfb2e944767d02a3e1d3cf9a916cf4d1
-- 
2.43.0

