Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721738;
	b=sUz8WvzU+q5V9uafMi4qmkVsmkYdvD51hpWdafz54xJn1iYkfeoy6ldjbbwSrdUiopA6
	 LPbPyGQLDHUSQG/iwnaQFL6y6OU+tbM9uCgoYbUcQ8gU3tROEFC68hg05ArDVeJrSH0ng
	 dHJZzTyFb/Swi4+pmUaqvwEXSpDAWWlBJHJqLuN9znrd4YM0wWuhQH9izFb/ZVU/OQkZn
	 fHfw4Dbv+cw7BEb9r96779UX2tSy/kJ5KFA5MAb9hwe9lF2ps3BZC+BCwpIpjffR2tO9T
	 YNy6L+RcEvFJ0K/rfZsNZFa+Qz7yHqo1NI7Q7u5kp+7J2isV4R9cfBRHmEzXna2sSHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721738;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AHu/AXAsjpsMsU0d71oDoGvUHY0L8e85uXku/5lQpyk=;
	b=tvlDUsPLYzfdPtE2birLCac+A0vLbzLbmKq1SsFIM3uLx4z6iHkYXLiwKd3SSi5jaCAe
	 vsc4KXHpFBabYgnGLCGvkGyGyHkCqX3OCzEISm+j3C+B19EZ38ATxhXNgl11BI8KgWbxu
	 KGYx9PINJ84ArPPcgwAJyiYsGS7HyUW8OFiQVN6+JQQAZg1D6Bpt6tFyer2jknVgJ8VyF
	 NkNaVhDvs4sZki0xqoo9mdCs9cruWvapMYyGaMrZhaGv40zW75nfsXUI6vt0P/+qMSWcU
	 cv/ysqwFEQfHg27yX7IArebIcK2BM3DVkHEctkV4ZnY8rL1+1CYrvUN9+f9n62R5Pqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z44hCDv8;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EAF606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z44hCDv8
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j9uUEynldJYYtfeI3qCCQ87PEXNnIsRHOGUnI7F8Qig=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721735; v=1; x=1797326535;
 b=Z44hCDv8s6xp6FonUfrK0It9426foOgr3lrjjMNwk15q+PSePU4Fn021SZTMKqf4c7hC5uw+
 EurBQqvhmDN1MQnuZXS19mHmjfqJu6hCMxOoGp1w57m74HndJmx6rE0kUPGYrxlUxV7qKlv9sHm
 d4LBshYArzkRt/0Th4BC0te8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12b14ab91839b99a;
	Tue, 08 Dec 2026 09:22:15 +0000
X-Mizu-Trace-ID: 12b14ab91839b99a
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bart Van Assche <bvanassche@acm.org>,
	axboe@kernel.dk
Cc: hch@lst.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	cuitao@kylinos.cn,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v12 0/2] loop: defer the queue limits clear to a workqueue
Date: Tue,  8 Dec 2026 17:22:00 +0800
Message-ID: <20261208092202.618500-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126054223.176824-1-cui.tao@linux.dev>
References: <20261126054223.176824-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

The loop driver clears discard and write zeroes queue limits straight from
the workqueue that processes requests: a non-atomic struct assignment
to q->limits without freezing the queue, so lockless readers such as
bio splitting can observe torn values.  This series fixes the race
that the in-tree XXX comment has been warning about.

Patch 1/2 defers the clear to a dynamically allocated work item on a
workqueue shared by all loop devices; the work item holds lo->lo_mutex
while it updates, so unbind, rebind and removal can not race with it.

Patch 2/2 keeps the failure report at one line per mode, which
blktests loop/011 depends on.

Changes since v11:
- hold lo->lo_mutex across the binding check and the update instead of
  validating the binding twice around the freeze (Bart): unbind, rebind
  and removal are excluded by the mutex, the lockless READ_ONCE reads
  go away, and the freeze/commit/unfreeze sequence collapses to
  queue_limits_commit_update_frozen()
- pin the work item with a single disk reference instead of separate
  queue and device references (Bart)
- set the report bit independently of loop_clear_limits() (Bart):
  gating test_and_set_bit() on the queueing result logged a second
  dmesg error when the first failing request failed to allocate its
  work item; loop_clear_limits() is void again
- name the report bits in an enum and reset the report state with a
  plain store (Bart)
- drop two stale comments and destroy loop_clear_wq at the end of
  loop_exit(), in reverse of the initialization order (Bart)

Tested with PROVE_LOCKING enabled on four kernels (each patch alone and
the series, plain and lockdep): loop/011, the concurrency sweep and the
mkfs/unbind stress run clean.

v11: https://lore.kernel.org/r/20261207095341.479013-1-cui.tao@linux.dev/
v10: https://lore.kernel.org/r/20261203081657.2577866-1-cui.tao@linux.dev/
v9:  https://lore.kernel.org/r/20261126135628.495497-1-cui.tao@linux.dev/

Tao Cui (2):
  loop: defer the queue limits clear to a workqueue
  loop: report only the first unsupported-fallocate failure of each mode

 drivers/block/loop.c | 110 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 93 insertions(+), 17 deletions(-)

-- 
2.43.0

