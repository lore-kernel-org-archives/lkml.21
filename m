Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883435;
	b=Z7E/kqpBFnNg2hXOSQOe4umjhy5mIREy+wOiFuhIlJnc+c5zNHrgy8FegjUJtvqQWDRF
	 IJS6V+PHlMbj0MFmV7D4f97H3to227HcBpulOMUiN9OIhaSY0VSvrAVfPdgnj8FhhqZZy
	 VvHXGs5BBxWPXpUh5HNb7VvisLu1kiqXFYVro0sxYmqpyOpZstzwX8SVR99Y2eP/C6/pb
	 cktVvprhRv2u/m8M4Us2N6cZySqrIDGhgg4wtWgqdJSGPF9pAfEaGw2g2EOJEHfDw59vQ
	 0q0YY5PTd790cEHHryjwWAeryjw6CjFH4hp6JQAFenSvE8SOjAofMzBmRrrhrC5ygWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883435;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=as1aDIpmWxkQnS1nnPN8c+lXBNaYU9YWL2cyv8IKEJE=;
	b=J5jC4nyWY89SkLp5Ja20jFxFvfLB+S0fElNtDEKqhBlvVKN7UkVZeG+lS6PUjAXCXCF+
	 9pAaybmjurobkaSYgka09vbPCFdEit3Ns0T0NNaENtCHOi56YxqotxKMhtEGu3B+1JhjV
	 U9v4nN62dDE84jQsil4eDE07SqYymULb8Oehpwp0u+ZAozk+9rQCeXJ6riMIp2ZSflqz1
	 2rZun5Pdn/FZbW6GuQanA7/D4c8csdhXBM3Dq5lrItdIsXlBwnTyCM8NCMFShWxsFCPbd
	 zymB/BVohm2n+BBggeG6A5dBJKo1gZb/WasL7I3ezfIsUJTK5RaQzdFzoEHp9NaxyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f52RohZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EEC606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f52RohZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7847C1F000DB;
	Mon, 21 Dec 2026 20:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883434;
	bh=as1aDIpmWxkQnS1nnPN8c+lXBNaYU9YWL2cyv8IKEJE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=f52RohZ/MK0E8NMR63hebK0QxgRZTJgCk18YcCesaM7YoCYcOn68tDi0zxbaEzkCR
	 4XgCn1Rx6LJ6s5JpycnicssFzg2qOdp9r4v4D+s0nIdLpwA8tR/4IpTNo9gwzgl3M0
	 mB9hL+mr9cwLNjcrwjwhSk5ROVciAzYP8Ua0IU2J0qpZ39gy8c49cLPk3y6Mj7FLXP
	 b9O+SHzkHJ0t+BPz1TyYOmTJi+4FUK4UCM61H1HkFEF7SyY05HIlr/lOEZn83E7dsQ
	 LQTtxgxWSx8KYBwyhVWbixgHu6UdAXMB1kOPBwN82VXx/xQ5Zu+pMJQ6zYDEFahdol
	 GlUEkqb3rNAQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB103808236;
	Mon, 21 Dec 2026 20:03:54 +0000 (UTC)
Subject: Re: [GIT PULL] objtool updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZXIwNiDYT4VKyw@gmail.com>
References: <ayZXIwNiDYT4VKyw@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZXIwNiDYT4VKyw@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git objtool-core-2026-12-19
X-PR-Tracked-Commit-Id: b99a5337da3c847db216476d645b69acd714c3ba
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 68d261dac1e9390090cc7c85d93f46c890e3586f
Message-Id: <179788343305.374646.15266611121337705953.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:53 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <a.p.zijlstra@chello.nl>, Josh Poimboeuf <jpoimboe@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, Andrew Morton <akpm@linux-foundation.org>, Joe Lawrence <joe.lawrence@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 11:06:27 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git objtool-core-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/68d261dac1e9390090cc7c85d93f46c890e3586f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
