Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094842;
	b=tieAy+GWwms19zFob/vOqkNmaBIS+KsBFYql+PqNDamW0IVI4TMkIsdtYlsGDUz9YOZQ
	 4eYwyTAPupfqZA0Y7fBJ4WC9+fzOL09BkPFXC86gmRyZ+DiHNWx7WbVY9JWBibVHCGvCA
	 S7JkvAuj0Vqc/pa+F7o9tO9KUSwTrijN4wH/5JpdZsz8OARnDiygp9dTOGDMaZQl8xCGr
	 Cfu85vU6PLur2MSNwtpgmAkWQMGeCzyZeiR10cYNkyLbhQFp8io7Lbd5TLfgnTN8HRyse
	 LEA/J9wZtTxrdjj+C4H58krfRr/5/BHuZ6QUz3wDJd+geSA0EUvZN1zdOixcfw1klyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094842;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ii72QxHFzO1o5CCLDQ/1WYA3Dzl8NBrcl7/G2v9+jlQ=;
	b=gLZkwBHT9lf6HZUZHcVwzewQQk5wZsgE8BrGtla/Aqc2If9+wytaKX8mIttah4SqKe7+
	 AoPq6EKvQu/tnC1jAyJJSLVTyuNxeV8b7TTDQW+u90B3PNid9vvXYCm3GNzIPcYNvq511
	 x5hv7l1Dn0wHhBVGxQDW8ve1+5T+jFCJPgJLUdOd4NMiu8fJGDRgGfvwzTLuwji8/O9KZ
	 XYgxo+s5A33PVKDwEuemfEz8ioIB8xIl/PqDM81vmeOez87a6gzUkjjCuMgoDSmNFjttx
	 2gG/+1JOjLotj8uX8P2t2pspa5T2/5D3zdjR/qMxCbd1xU91X5rgFPrGfDJnwKbv97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny9IW91e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11653606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny9IW91e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE67F1F01566;
	Sat, 12 Dec 2026 17:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094841;
	bh=ii72QxHFzO1o5CCLDQ/1WYA3Dzl8NBrcl7/G2v9+jlQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ny9IW91eQq/yRNm8nCQvXtPgNGr8zf9bvmyRjAanNRzv7NYzbpCtGYYXwhmXJTz4v
	 d+DAiDzJaB6ncC8PMHBL3C7iMx5GbR5kiQzLhNAYCehz6a4kFRrBcoqwRGza6m0+25
	 mhoQ8lBhn13+HCVnZ6rIpuzI5T0lagII28cEmlXvI+Tp4ZCZuI4ASXkqVBzZpuFEV6
	 EjkHiJdgmHJbHfVYiwJ0+FnbPl4UP1E/Q5ibxpuDXqRvQsvD5HjNpPaQvgt6vwjkgK
	 tG7YDrQSEv1gzR1381CGzHaoRpxlk4CAkT8iEVznUUr94qB8zMtgxUZkNuraec7Rni
	 04EQxo4fPB88Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CDB3808236;
	Sat, 12 Dec 2026 17:00:41 +0000 (UTC)
Subject: Re: [GIT PULL] locking fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <ax0ckvKRWTmasM5k@gmail.com>
References: <ax0ckvKRWTmasM5k@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ax0ckvKRWTmasM5k@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-12-12
X-PR-Tracked-Commit-Id: ba420d5fc5d3d43d62272b3075fee3ac5d89193f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 017ef5d393833a8c12d45881a114330320984c28
Message-Id: <179709484019.1401694.7308624982526635617.pr-tracker-bot@kernel.org>
Date: Sat, 12 Dec 2026 17:00:40 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@linutronix.de>, Will Deacon <will@kernel.org>, Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 11:06:10 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-12-12

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/017ef5d393833a8c12d45881a114330320984c28

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
