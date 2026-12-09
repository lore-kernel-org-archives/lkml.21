Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819299;
	b=1jEWlsMn1MFms46azICux8MX1DvMMbWEt7YO1qh8NR1aT0evtkcvgnu8t8NvSUfTQ/Zb
	 QUwuPS2C45vM3sSkK9EPxkMmLkwQFj74W9HzIlqsj7g/Ft8f7R3LiP6OcA//n5ZNNZ0fO
	 J53MrieIsFl4RhRBAQCXTiJl8i1bu9cj5JROeZ2IURVb7i5KN5VxFNTeUl3fmNNai9h0S
	 5ghaSkHwKX9HpbPEylRm1SHBZwxBjA451Df4okHDXKT4Qqw+YylWmJpgT0oxS2x6Jt3I7
	 zk8mi+Eiq6QYt+lOx6qaBkf7j4zmjQt+5kNvCU3V9PNfhYRUDxJHFmrCbv4RuPtKu5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
	b=osKhlbZANq84c16BSVc04AOb8vGOevjFc9Mt07eeQtWZk4z6Aj1xW8b/tYiaGrsg7wve
	 hHdPz6iqTnpPWeMS4RscgMh9298G9SG5JIXVjuExSpQtjYW7elpnPNF2exx8Ecr+enqj8
	 b429BwTVsRTMy3qtRV7apuKvwfmMo6NrRZfEk33Mhgamka+D6H6eneukeFddR8P2vdTRZ
	 AIksMutvHfZOxoZzXrCrrIXiIbLVS6Y3OnnyqAQy0+ZjYs9xnNu4tgFPt/cbO4+JrNBE2
	 hJtekJ500puf//2D8o+AVJqvL/admyiWTrXRsQ21MsTg+gOZciVSgqsNqeeXboQwZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH2eBZkS;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA81606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA81606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH2eBZkS
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so3155815ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819299; x=1797424099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
        b=QH2eBZkS5MkEckTZsElAehfYcyMkv36KMK+pAq6p70LJ3tX8WxAQXPKZ0haSY0zJ6X
         k0AXkc9saqTAcJpEY+Te7FQWiJc1BzZWbU6FJz4OuM0qH99RmcJw7JQNv4c1ufgfLskf
         RTgjn2AyMR6WkBriYzOWJ0Wq+jZaqF5MtvzHDdBlzQZWAmjuBtXFJMARCQtO2BYo2nw7
         wS/ky7tX+Zq3MrvjC/Y+7wr/Je9SBZlvrdR1Qli35riJefwOpmNChiig9iqddfPqyR9F
         J1L2renRYkjbQbda6VDZljppHU15sXCEc62GXuQIlt7YPKEX+uuHEQuwOma4jWno8Pqm
         MN1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819299; x=1797424099;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rr9eqtTStWsNbQ/52mRczQrz3u0ntZ4BloKWZXWkQBw=;
        b=CY4uKRoYgQlcVeUUZvw++4MTWqlWCniRmICgkKUgncBqkdbLH56DLI3QZM2moxehu7
         m3voBp5s5Yg9aMs4JIPejSfATCK7T9HhvdT5qYt0W1EAVZusI/I+HIaMB0Bo1bNln72B
         T21BioyJuYpDfi/uNszwPBW0ye1a08F5EBhsuHx2/gNLFDlD7etrJIL8CX7aiVcOrRua
         zPWCybWfb+10TT8cld2Q73dWmRyMb1VEQywymDGTT3efN9eeMEb0FpL08FfxT74vweCb
         xMwZ726KdxaJwzvhS63s8TPt5u7qMx8rgEBEFWTUBo9xem0E9RJeHNMHuXNUnzfZU4Q4
         UKvA==
X-Forwarded-Encrypted: i=1; AL+hErFurChGcBdgQflzjzwXWYC2wTt+uoH4QItWkTVNZuKazEUUWiv8WZ75dAP05sjLQXO8LlNJLykLVgLb2Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsWQrN1TTqdOcjFwd2ghHNfPFmxAl8EXJjxQ4JZmUspPY3EOZ/
	WULKsblBjbZlMnQv6LrHtSYvX6/MQoDWEfkhMAX7vYuQEVfppiTUdvGT
X-Gm-Gg: AZFdTZeBRcfyV7Y4RTa6UaUuJxkpcuN2x/rSnXhmNe05gGcWEOUSHvy5oWz7ulbnAKL
	/0XUCLfmwxyxTjEYzbdv2DdfqNjhzNQEZBGzx90tvNPmdwgKKOo74BAGmboo5ntnKm3Dkhut2kF
	c3xDxJypNilcpcolae0YH34NlriJDo91rBfnh579JgW8RcUy+LHU7j2rhEHUFx4HqBh/ZxpBQ/3
	C48qNq7vTCqCTryL/d73AqakPi+MOTDp26VLKK6dehRaSEAtiddJbhs3Hmt7Aca/XakfJcC9gsc
	3KG2/H30UntK0fNYB5PfXdJ7Zr3eoM1FalTV8et/TKsomzwvIy+U3nuu0oL/tI7hkO8GM/m1f87
	IDp6WqLzz8ir0bF0n/iAOay2HWPLD9WSRBraFIeB96qrciL6XtMQRFWg0GY3zgnT9REIlg1Qy8q
	bwX8FZbUxEf0lcDKoyQZVxicodrDC1e45yI46KPNv/uCAao9cHRIXa3KkS2PKGtVgvF/xO7fpEo
	rJzWCSxvujtajjDPQqERqP2C7kJOh3yCjUAPApU0debuZ9eOb26vkZt9cY3laea0AgJmmsZwMd7
	RdbpgktdAfLoG9ZQN445HaBQ15gbap3d1fBcMFVAOWuPkkLO7sNl4jUqJlyCnJO85yz3QuWZibo
	mqfWiOrp4H5bTNYZuYaSr4aZc8NjBFRfyhq7LOLRs
X-Received: by 2002:a17:903:4b0c:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f42c421e6emr29146885ad.11.1796819298605;
        Wed, 09 Dec 2026 04:28:18 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5713sm15528725ad.21.2026.12.09.04.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:18 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 0/2] filelock: don't hand out a delegation that was just recalled
Date: Wed,  9 Dec 2026 12:28:04 +0000
Message-ID: <20261209122806.87651-1-dennylin0707@gmail.com>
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it.

Patch 1 gives F_SETDELEG a lease manager of its own that refuses a new
delegation on an inode for a while after a recall, the way nfsd does
for its own delegations. Patch 2 adds a tracepoint for the refusals.

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file.

Hungyu Lin (2):
  filelock: don't hand out a delegation that was just recalled
  filelock: add a tracepoint for refused delegations

 fs/locks.c                      | 112 ++++++++++++++++++++++++++++++++
 include/trace/events/filelock.h |  22 +++++++
 2 files changed, 134 insertions(+)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

