Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860110;
	b=ahuCDE7s+TO9xKnmPlJ2oEx7WD1k+OigifN5/Qb4xrKKmdmvoq7TTHhub1yFsisM/3xV
	 XFXNeApNoUXn6E/2oY0xjoSD5fleXR5LaKWSNZbiehkzBPn0WQsyuW4ZK5oXdGlHrZN7h
	 Y7JM8Rpo9aVTxGzK4itR4V4nvSRIYyZcsdggebxC4AO262h86BDkMjbCEsB16BQn6zZTm
	 GYSoD9KTmTW6Jk5cNlg66JRCLF4eSIN/90qCw0+CbAO17E0L/DpYwLhVCwz/H499hOKni
	 J9nWPdJZ8UXcXoS1YHFIev+KSDlC2KyXhcHrgFWjdnXVh3tBzdZ8ulxER3Z7/6c7lVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860110;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=YnZa1OB9SMblfmtig0fPO1qzC97WsEnMQ5xB2m8/wOM=;
	b=YxfgxJUWBGS2m+EZMdYSRvR0If1ckOCYE/8BH0ZUyy8zmPdL5gOieGHOYI7ybKfkA1V0
	 BTKd3iYAOim6+CFwc4Q5zGiFTaWd/QsNbZeS4dGtJBQxEpooswDRkp6NfGXOvdrtuVSdZ
	 9KPn9EYHr6D4q/C9tX5IbXSpVcK8NArpQdm1GppUk1FY5nFRDImg4agG5R2yLjU9D7S8L
	 g/W8IjuCQi+1QHzZS7tMJwb8yn95hvqj9zz3BaXkYVay+JYC4IZYhsVT2ncO7dba85bno
	 NLV3wOz3pDSm0P/wj5CMOJd2GeLyy42ygljH1S/NFrUa2X9OLb5uhkIw0wF2/h/EGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxI207jJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A4C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxI207jJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4261F00936;
	Wed,  9 Dec 2026 23:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796860110;
	bh=YnZa1OB9SMblfmtig0fPO1qzC97WsEnMQ5xB2m8/wOM=;
	h=Date:From:To:Cc:Subject;
	b=BxI207jJaCIXs/qSRDMXh7c6C//+r+W97jeoDhUUx6yWyuqRpE6DwZmcZDdxoDFZQ
	 lkShe2mvi9SHfgJ3bV0HDjYWk/AbaPRS7QopreoCYIWMrzmYnGevwH8P36YBxBFJI2
	 /XAK46f38iHvqT3kP7vi/1wV5Zf6Z4GA3gu1B7AaUhhVwvvUYvc2QQtWD7zu6ECUc/
	 pS4akr58LmhE521rs/AvisGcbEnEnKRn2r3qMgz2THoOuXmxc4J7hMp5Li4/sZaw4g
	 uGwuXlu44/MTnUMWuOM6iYrgtRBJQ9/vJ/UofSwjPHJq+zLbwgx3U7+hpnva98TlMR
	 R9WX8AJACu5UQ==
Date: Wed, 09 Dec 2026 13:48:29 -1000
Message-ID: <d305db8e246e1157e31aea62c16f90dc@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] workqueue: Fixes for v7.4-rc6
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

The following changes since commit fa3089a04a4d529b61d7749bd691d99f310e87f4:

  workqueue: fix cancel_work_sync() on ordered workqueues (2026-11-25 06:00:08 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.4-rc6-fixes

for you to fetch changes up to 587aacc3f2b9c29cd9ded3f20b223f4357f50789:

  workqueue: Fix stall on pending pwq with no inactive work items (2026-12-08 09:53:03 -1000)

----------------------------------------------------------------
workqueue: Fixes for v7.4-rc6

- After a freeze and thaw, a work item queued on an unbound workqueue could
  stall until an unrelated work item finished, which may never happen.

----------------------------------------------------------------
Pengfei Zhang (1):
      workqueue: Fix stall on pending pwq with no inactive work items

 kernel/workqueue.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

-- 
tejun
