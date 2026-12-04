Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403627;
	b=cmdn6m/6GQ7EkfrnLMM4PbImQKSK/pbFjMOBd3bV9e8X34CydqqQ2MgEpa5vXv/MYlyD
	 uF15p08+sOtCKuEhKXXvOsOx0PP9fB4aXrUyZB3AdR3v9ncLpHgMeRNrNijxLdfyz3/JL
	 xFe0B714B5IvefGhbkVn4PA0eJsV1NPDBd3x6Q46kQpFGp3XYhl51egNj79wQH+VEnk65
	 AguqsqdN4rN67o68VaXiZHtOlQxRfUzAtkxXsQvuVqn2wZryqm5r9seBGagfToVbQB9+P
	 Nh7EOCrKsx/LlG0WZASmByJuNsyu3Vws6LFvwlYayM223urxf6GTIjjvvTsozbTZqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403627;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=xtg/9qRGm+t4TNvI2Z6CQ29iPEeg7hghiyLNSwihK30=;
	b=EXz6wXFMg4OEUHRVd8cVeBrurImxQWpxEviEYvLHTsfZjyBfyjSsclqfVUwgbd9AuPO+
	 kI2M5QXZ5mlF5O993re7P7A5QLXsFLrbmIHYwH+7+yr1awJdL+AVLwELz/pg+L+neif6O
	 qYMVqSjlABqz4QKkyhX/9lcqHXqHYY7Pz71rCAKu0axGd7o0ueAwak5IWWrY5ZHFfSmgv
	 BtVv8TTQsL26K+DCfXJcpms+Wl09EBcfhbyHjnk2t5cht9ogkEJQwlj2e31CcDYVeR7Mh
	 WSOwR795t0lk1XZISkAfTtDPr6Ghm37awoGGnaXsD+SjVWW3CnOseFroCmT0/jxbhTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTvEomBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7DD606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTvEomBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A461F000CE;
	Fri,  4 Dec 2026 17:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403626;
	bh=xtg/9qRGm+t4TNvI2Z6CQ29iPEeg7hghiyLNSwihK30=;
	h=Date:From:To:Cc:Subject;
	b=PTvEomBLKPcJKlkA6dORDs4l5UPjOdAatKO+IjR5/saPkcULS/pyBw67j0sjZC8yb
	 bVfxSuB5cpAc9H7iYhTdowRSjk/2GUVMUwbZkprRMBViw38RdJ/2312nfHckP3mDHj
	 FF1xK3GJO8frE4avyHi9AoNdDpuFbSZOBhWFe06lzs9tDph+pnlEDEUtkT4qAZsZYv
	 CtucDIGBDVKjfmyhHtFpb5K++z8ZKhI2dvp2A089WSKKPcEI4920P6yWeAfZSV6o6c
	 jVBwEZx5LSRFdKV8Wkh0xyhe+4FLltlYrvEPxJzsnHn1yt6gv0n38hqEll070Rmcei
	 cV2FCCQX1vBlg==
Date: Fri, 04 Dec 2026 07:00:25 -1000
Message-ID: <0f58ea57f40538fbdae05c19823a3d1c@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] workqueue: Fixes for v7.4-rc5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

The following changes since commit edf1066ba69c89c42c3007e4230c7b9cb13405a8:

  workqueue: Skip redundant unbound updates during CPU bringup (2026-11-24 11:53:40 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.4-rc5-fixes

for you to fetch changes up to fa3089a04a4d529b61d7749bd691d99f310e87f4:

  workqueue: fix cancel_work_sync() on ordered workqueues (2026-11-25 06:00:08 -1000)

----------------------------------------------------------------
workqueue: Fixes for v7.4-rc5

- cancel_work_sync() and disable_work_sync() could return while the work
  item was still running on an ordered workqueue.

----------------------------------------------------------------
Alice Ryhl (1):
      workqueue: fix cancel_work_sync() on ordered workqueues

 kernel/workqueue.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

-- 
tejun
