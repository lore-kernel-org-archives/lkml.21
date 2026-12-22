Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962714;
	b=re5PE56meirqPwKggecHgvn5EiCWBqS1WPAxIxyEIvECwSgsJD31oM8cfDZrI2YccVGw
	 Rgp1JCDtqn/4IdY8xyn06N5x4XxUSg9hQerzkV6IzCfQwvL/cmyy/Zk4Qu1BTgzcQ9Yt0
	 Zn5CJuafsN2D0lF5851hQ1yetjVKAftqftB4wUVjoVJ90B9BipoZDVVL/G5jQWHSOS2nu
	 0MJVxG14If4yDMXif+8VUUaEiC9xvbmetBV/LUZ3mp5m+g0NneqHbjYwtPtDQK7MatknQ
	 TTaoyMnYlqZ7vk9uJnZpsCBpbcBnfL4FCqaRgrYSs0bDd56XINoU0IKig/g5GgMKoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962714;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=1e5F5knRWgRODzVpen+bWn/tAdyr/7xvt7yTaOeGSbE=;
	b=T33O4eyr3VFvKHM5fchbcHkJBxD3VM0OJvxvIQXus+fNy3R4zMXDPqFTVFWy2mDTJOkq
	 vu021k8yECoFtMtm3vLJ4g01Fmn5yy9SaZfWN7QpbF6oRBlNpFGGX5iSo58EU6o8vmq6T
	 M85zVw2rC/eTEo0hkqqSNbyw/SMYNuH13RU+aUqUcrFxu6TW52PJNRXMm2CtMo7tGrClR
	 Fj0nXPh3RAjVJXuCaGv1Q19MOUfyYu4gV16uaV7izfqRwEm8MEz1jSQjQbSgRJMCmvVd1
	 Aa+axe7lSLD3wMREL1ZBWFVznNx2l6NMTO9Oz8rbONfIPNwFaXpHv04orGpavHpqn2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drVFnurZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07B0606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drVFnurZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790CA1F000D9;
	Tue, 22 Dec 2026 18:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962714;
	bh=1e5F5knRWgRODzVpen+bWn/tAdyr/7xvt7yTaOeGSbE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=drVFnurZjE1fLp+mSfvLp7LKKUtbsEQI/tpl6a8ROmesvHYsvNCnKPP87UgFPUdvn
	 /1CBbVe6mLp6+wDfGiaoQscMniPbMEoYtZrdfOwa3+MtlcEUQh/RyPzQbv1xvJco+q
	 D6UjyVPz6XzGft6bA7MMt+ZFJvIR72ShL+aP+0VhU731ixIVIOwKvwdwbqk5px2HYe
	 9o+h5Jb2GQ3UCyn/MEfhFJtMPz6RtSafftuzGIdb4LuemLAPFlRwKIqN8MJXwdZKk5
	 cnsbQJAxtOuWZFL1dQyYNbwh5qwFtmwqQbm1n01TdOAoyVwUq1D4JnfYgr2bQpoDjN
	 rq+dn2XJTn/Ew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC333808236;
	Tue, 22 Dec 2026 18:05:14 +0000 (UTC)
Subject: Re: [GIT PULL] hardening updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <202612211415.34D6E5E23@keescook>
References: <202612211415.34D6E5E23@keescook>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <202612211415.34D6E5E23@keescook>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/hardening-v7.5-rc1
X-PR-Tracked-Commit-Id: 7d8bbf983c79e2c67ce816fc43bfb9b10dba88ec
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a26dc06d7f8fdaa344d4f054584eefe4f153f08f
Message-Id: <179796271306.1050280.10853359808349714436.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:05:13 +0000
To: Kees Cook <kees@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Bence Csokas <bence.csokas@arm.com>, Kees Cook <kees@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <n.schier@fritz.com>, Nimantha Kariyakarawana <nimantha.kariyakarawana@kuleuven.be>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 14:15:29 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/hardening-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a26dc06d7f8fdaa344d4f054584eefe4f153f08f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
