Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080235;
	b=E1VOsRzlQIaaPGOWGq8wRuy7WZ+H53NnYc3nfBY3XxLweDQocSGLgAWEbht9TogQMLcD
	 Dk2CnBZGWyOYSGWne/88U/1xXlxxkjuC2AaoQkOxegfgZBQlibhBqdtTzVFfUWCT5T42W
	 focIfEy6VUIakDS+AvwpM0yfBwwofPySDTT2ZzGRZ1mPehEI5UjegBmMuoXqkzPTBdsMi
	 QtUbnENkYeZXI6h1UjvD/KJoHex8a8nCeVe/R+QAzvU6Usv+CE+vs9qpU7Y4/qArl3sBY
	 Eqdvu4jkMMhenO75dsyLryEzmWhqmZsaKDQTzppaLX9n3K9/rmlxy0k4zl0o5GU3l3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080235;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ud9Ap9ehhhbsQT9XH24qfidnpnhm7+ByEj2SYjsYVXw=;
	b=3Lmjlo6+AJRKIDBCeDKCwKMMHkZrKu1PzwE57yr1d5hBIiujhCQiZzs4jIkS5OaxVYLh
	 TmKMi/rptjhlueE2cbsI5yB2UUQWmGH94QqiW2yR9guWvFO2xjqn1EvMYJmFi5LQlckCS
	 nadRKmMeCxyzddU948o41c938LknLRUiuiC+WxVAnobmsIrYcRA4NuigwDQhZQTpRHG4Q
	 IGvK1JO3DyG5w5XtZMzDWaW+/HWpayEMeYB8I8Lm+eq0Z0SsF0z8qLyxrr4ri/jZ9xdTe
	 lnlnlKYIdEqPiURV+I3sjnsbxotws3WuFyIN48xfLCE9z6W7kyeodji6zvehhBiT6Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4ezCHZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CEF606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4ezCHZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1A21F000E8;
	Thu, 24 Dec 2026 02:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080235;
	bh=ud9Ap9ehhhbsQT9XH24qfidnpnhm7+ByEj2SYjsYVXw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=W4ezCHZHlNvbGwFkoCpFm0Bsaoy+pY/reveRetd+U5xYqmfVnHix0xM6CEPKAp3B5
	 k07wg4w4hWGeYzk6OiUCgrRXY0QVWzEUCd8vXC0Z0oT9QH2Ta/m/tbJhT/cb2Ai/hq
	 umbIGKOTqPHfv+kYJ4S1mkaD431RvdYstlHXBS/Ffk0er7MJQTrZiKXGVAKkyyrDbg
	 sNTd2+CX2Csz/Xspau8dSDaYMk8wkoimfSN73kPflU3eMjmZoCqWM86FXbhssur5Rk
	 oKwZ6FkH3NB0NJk0QkmoxhLBwk/3R0cF6tkkB7wIgirxA4MS1RGsEihRsN5oELM2p0
	 QULKWom4eBDwg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 820FF380823D;
	Thu, 24 Dec 2026 02:43:55 +0000 (UTC)
Subject: Re: [GIT pull] timers/clocksource for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758696.2122741.4633516424561292189.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758696.2122741.4633516424561292189.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758696.2122741.4633516424561292189.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-clocksource-2026-12-23
X-PR-Tracked-Commit-Id: df64519af1757b42d87b3e7483ba8b1aa527f119
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: fbea2fe390c67ca57515fb5d13724c12bd42442d
Message-Id: <179808023438.2115321.7003260236103744343.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:54 +0000
To: Thomas Gleixner <tglx@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 00:13:59 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-clocksource-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/fbea2fe390c67ca57515fb5d13724c12bd42442d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
