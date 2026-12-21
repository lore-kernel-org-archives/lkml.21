Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896815;
	b=wO2mFX8eePBxKOHauxtd8CKZbVigrGjNag5+K8YW2qLcr0CjzgHKDjceUmxb2MbBguz6
	 fDoh9k211SzPsLHUJanmn5zQc3G9uvZnAxMyhdaH6dk3QkuNwIaRhUOZGCJiHpMMDvnYg
	 X3Hj1s9RAe7xY46Sm1QCWwCMudoFF3y1RFt1JaPVHtCeuZmjOZxaNfZULU7+JNbDz/vF7
	 WSRd4/N6zUQ6lQZW9RY7w84CmGMHYzf0HfNRX7bvGNDw/3s3R3EV2k4nSOvP8H7y9OcDD
	 A9IFHQN0OfbvedbRo/Cw9ZNYPGt/F4QXjsiTzZhgsn2WonFL3F1/YgkdVu8N1c+ttTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896815;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YmCrhBqs9LPaVD4GWBmtk2f5CU4A5sGKwmXfvlQdDsM=;
	b=ef8E4XS9w84SjySLKhJKe0fMhqc/dWasPTX4UzXeT535yO2R/wLrNDFTkKsUpl4tmr4D
	 Kb3IXiBrehtVrI/aE77GREtkMO/kw6vy6UJ5t62abCbZf6hz8w7wTafESkwgnLoSWsX+v
	 6HOB02+/EpqKG4rHeml6CXex5n4R2esVigC2XiaRRYudqA8EmV08dFoR4EYInQKBnRwRS
	 ngJZjW43SM8ASFJbtwN7Iokr9ZLgVOK9A4bYyG3qNKSzrs6mVxXOhKqWk30FnsXIfMvNx
	 bIebsSuuhUWG4Qia9++gwSijM6kD+HgivUV+pAT3nf3Uqswf2MbUAwoizO94Ln11keg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqPXvmQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25485606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqPXvmQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31AD1F000DC;
	Mon, 21 Dec 2026 23:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896815;
	bh=YmCrhBqs9LPaVD4GWBmtk2f5CU4A5sGKwmXfvlQdDsM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UqPXvmQZbORQsBo1vme9EqX0LWHjOuCAaL+n5G/VvNIdYEJSJwLszyCmB857WQjUG
	 cItYdrugJJ9Hpll/SIHR9oGt1jt1fJQK+6d2vrP8LqxW7WJzVze2D5BaZ2y3/5Ckn5
	 M9Q7RoWdtA1vLp30OMGF4FessYebX+DA4BXMogB/KYk7N2MnMhNI3Gql+Y14309yop
	 BbfQwMdD/vcbYuTLT6U8bis/ARyUETiAQlXiqkNa0uD8fPHb5q2hQWX04As8J+FvrY
	 07Phov2hKrN6eEqDCsYyMtfnU0ubWQKuuNRbs+aPSP7H9A4GzjbhCmWutH0XtqVST5
	 Cs2pAKd0ZAYpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DF13808236;
	Mon, 21 Dec 2026 23:46:54 +0000 (UTC)
Subject: Re: [GIT PULL] arm64 updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayUT-2EEf2NH_cwq@willie-the-truck>
References: <ayUT-2EEf2NH_cwq@willie-the-truck>
X-PR-Tracked-List-Id: <linux-arm-kernel.lists.infradead.org>
X-PR-Tracked-Message-Id: <ayUT-2EEf2NH_cwq@willie-the-truck>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git tags/arm64-upstream
X-PR-Tracked-Commit-Id: c2909bf76d28c4182bf5916bc15ff27544c5b3cb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a2d7eff89c2bf622cd6854b3a270cbac9a3064ed
Message-Id: <179789681375.461897.16436294294726974436.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:46:53 +0000
To: Will Deacon <will@kernel.org>
Cc: torvalds@linux-foundation.org, catalin.marinas@arm.com, mark.rutland@arm.com, maz@kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, kernel-team@android.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 11:07:39 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git tags/arm64-upstream

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a2d7eff89c2bf622cd6854b3a270cbac9a3064ed

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
