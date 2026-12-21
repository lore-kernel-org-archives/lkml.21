Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883439;
	b=1GUqbNEZD3pc7RCF0L4qXK4+PrB6d9sStn7LzhN0uo/D2IQAlHQI1hEuwEPd6npPBFu9
	 xA2l96Ef8OXMW5JOV9RfNmw05Srb4A2sUiP+27ky1VORZI+B1qnN0tAF1cF74mmypv3s0
	 pd0LgF0edQpfGbiD2GSDpSd39E8/p51DNgYWaTH9H8+Nkjbtm/sS8fBVtmCtPtC9o7KrP
	 kvjsXOIi4NdE57V8GA3YRmwZI0+NAcBk3NQFxbfn4XT5zS7Sx8wWjZUofd5DPxtJKj67z
	 ncCWpZgtAGOj/sR7A3uoe2a5A7sIpOT1U37lPw3kuA1/0+Yr6wLzkmeIX+aaIPxFxpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883439;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=0+FWderzG17BecXs9ZKO7z1QMJEuOC8QkIr8CYVOUNQ=;
	b=lx+dGSflTaZR+GyaRoFUH0CPW5Injm7QfA2Cz8FI2mjHKrdLDlpKRBeyx8wR6xbXuZi7
	 QVe/kuPgNntY8HmwsGSKAuswYuqaqS4oZuG3Z9SQXKpoTTCxEtapm1MZkeCGKQp+p6o3C
	 P90KL5wD+gxiP3hcijEs26MoDWAPkmT5sM1sC+yuWoRuesOZXG2RKILr0s8lnHkCiIxEI
	 izBb0rOJl77GwQr/x01zuB8b4xVB63/ENkNkET06Ys35XTFdth2N9DkluMAKqlJq5t/Ka
	 MTSb9XTou+SrA2FZ7V/B4KKUYXdhNHIoxT9Ov2tMQetNtz35gqgcTA93x8bvgmLFmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyTf1iwk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED49E606A680
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyTf1iwk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0511F000DB;
	Mon, 21 Dec 2026 20:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883438;
	bh=0+FWderzG17BecXs9ZKO7z1QMJEuOC8QkIr8CYVOUNQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=XyTf1iwkQKOxDnqT19uYQ6AWbuvJp4QpgyF5APgAXZKcmGxedMzX1B0c9pCIT/XQh
	 Rc2y1U5/TcpQabAmo0qjcJZZulQBcuONFmELABv9q4JcnZQ2ax6qosiry2G02Salng
	 CCAj/fqP8z6wW+F7kFstynZeMs4FWNSl4rRROMiIj40VzMzOcoBBvPzLWG67TiqEdY
	 WjQmwmG/a+TYH2FUV/ICr7WLt82XEbb3OUQs7WW2c9R2xScFzvvlorQsZ6niJOigiU
	 i4C52pVrVLPKWrCxCwismVO+01TEG5lrOLJQReHDDHlYepH8oFqf6iWtaZRDZEhHiX
	 FYhSdKU8ekHcQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA763808236;
	Mon, 21 Dec 2026 20:03:58 +0000 (UTC)
Subject: Re: [GIT PULL] Scheduler updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZndtVZi8E6hwli@gmail.com>
References: <ayZndtVZi8E6hwli@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZndtVZi8E6hwli@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-core-2026-12-19
X-PR-Tracked-Commit-Id: 225ee624ae3a8f070d51f99429a895faa3de765c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7b93ecd874fcadf077f0d2ff1566d8c2f2f53b36
Message-Id: <179788343716.374646.8284327040719472295.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:57 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>, Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Andrea Righi <arighi@nvidia.com>, Joel Fernandes <joelagnelf@nvidia.com>, John Stultz <jstultz@google.com>, K Prateek Nayak <kprateek.nayak@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 12:16:06 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-core-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7b93ecd874fcadf077f0d2ff1566d8c2f2f53b36

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
