Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883432;
	b=d77/B3LHNtMRy5vnI7s1Wf55PuJVp4FLpag3JDPc7E4Qxv8Z4O/fGFG2yaoYVxWlhv60
	 7Jt/rX6wGLXN62huH1uWtXgRyEuimbX7diXwz0UUxfWUclrtsNU02Ol8KL57aGllodqjO
	 CsE6tgLgAz+tQ1MKbrUck9rrgG6xWkLg/nCfI5pwi9zP5Uz+Fr5QvebkzUYJUi+sRiFQV
	 PzIi7x2zr6hST92eeOcIRhjc8/V2PdQw9cLfFS7jCybhy8VjhaOAeOugGO3oFpfRd0h50
	 eXdo1sp4TosalR87GU/mr4VE3Hn1SoY3adPtD5X4AG4AX7XezszjkOTYxkPhenlGJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883432;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=4AStFnW5vSGRMfzCZZIaj5Nar/Rd5rSdr6E3JQ9mdFc=;
	b=aXUv4vS4vu32WCbVpCyySY2WaOOos3nEV8hH2Pr6y/GSTrhyUxbEbQoxgd1UNBri/SgV
	 4Oems3tZeDldV0mjicjh2+DDpxDTdS0HjsoCXKd4Cy4ckBtSXNtWrRcoy8rvswMDFsTZH
	 JQ3NjJkApvI5m9WgmpLP4hd1D1g8x+vAQNZNwUcM6Bb3TTLb77SSd1+uslwF3otT90Shh
	 2yug8VgzjUhl/ycSFIhztHdU707Nestz5a4Y4LXn8l0KxmsKHSGQsNOhfkOfe9UnVBKO8
	 sMaW8oeJnASTBePRKhiD0mS1DOFvGbuIWlI5D2EzUT0yVTcuO5VEpdHsWp6rycHSmFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok4dOVty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A106B606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok4dOVty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1701F000DB;
	Mon, 21 Dec 2026 20:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883432;
	bh=4AStFnW5vSGRMfzCZZIaj5Nar/Rd5rSdr6E3JQ9mdFc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ok4dOVty1MbMCmjThn8Qauce73ZOzGDA+E/aSjTg4k845qT3ZMoMVkG7eSJaHZvbk
	 cATn75ges3xOc3bKP/kxeKEdXaf8Mtu2dmMsoYnYY4agjNatJGvQWG9/tFDrJRABBr
	 vmqZ4abclTEFWI/6TKLe36wEg+LX9Vo7oirgV6Mlqqpzsg+hR5g8yZybqZTrqlQXLV
	 2i88k9sv4AOJRtdIEjnHXsxzgt2UnBTifxJ5sj+5a7evQHAGMPTgbr5nWxR6omEY0B
	 ncobTJoxE2P/8hApa+EF4ZNE0cY81bjjAUoTclVVqH613ajbW2ofDEOCAMpcTLJvVs
	 dFVM74Wi/JNlQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329D03808236;
	Mon, 21 Dec 2026 20:03:52 +0000 (UTC)
Subject: Re: [GIT PULL] locking updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZS7NIwMUKcgbV7@gmail.com>
References: <ayZS7NIwMUKcgbV7@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZS7NIwMUKcgbV7@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-core-2026-12-19
X-PR-Tracked-Commit-Id: 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4097d2fd847323e0c5dfb6c51a16fc19210e18cd
Message-Id: <179788343067.374646.3197940015547535879.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:50 +0000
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

The pull request you sent on Sat, 19 Dec 2026 10:48:28 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-core-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4097d2fd847323e0c5dfb6c51a16fc19210e18cd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
