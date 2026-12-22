Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966734;
	b=puGembBqW2S5OAwhLmxWda/xOFTsWSKyBCHv19D5fxkCPd2Ljo7i00tdevayHboJjfH2
	 OvT9HwXbTt+ueFP7pf/GsHCqjrJY3cXQp3L9LiRwr0XjcrChnaxs5+fAuNZ7L2LLZQNFg
	 E6cKPR34CTeuuhJzj61Sm2qA5eocUwDAfswSihxR9dAuwbxJqGWUsszE87/wbz+ZTVQWd
	 fj/+lmwpMkPSO6oHbAhPzAmGF8y+mvKR/BRDa0y2aJBfNqtmB/bvlKma9Zz0mLvEwR//9
	 v8RwhiPQKtwtx+K9DtMEKo9UEP0l3jymBxN+CRjiKg5KnXr8F/TjGQEBTF0/RRiiFhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966734;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=cvk4jHl910/lreZbeXs65dcR/4QkMBWdIrBhaYAgY9M=;
	b=EuG79e9X1GZHWnqgJuYZsYWfk7/vYgCEA/Sq4CpFyNbgSYbeDPvqs1MNql6fAneatMPh
	 /3MmIvkjVGfW7lHuM5/3XnrA+P4BJYzpNJB8H7WtqYYoNWEG+qK29BkNysnzTiJg8g9gq
	 Uva2nL+jwqlPLGX4bC7IiaknPXwkjbAOtSziw9jGCxrdFXhM33szBCuIyqlGW0B2ZA3Ty
	 rQPkJtkc+EC4I4aq/7DYkcOd9NCNIEuUbAyxmnXzjex+Nb9xCRolBTNjDYVHCZ5IoPdVG
	 ooIoeSU02kbzYYBg27v0o1eKzTj+YfnIXob2x3FVkseF+afKFN2wMi/xnJybza/d/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8+Jmwgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DCF606A31A;
	Tue, 22 Dec 2026 19:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8+Jmwgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EDC1F000D9;
	Tue, 22 Dec 2026 19:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966734;
	bh=cvk4jHl910/lreZbeXs65dcR/4QkMBWdIrBhaYAgY9M=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=C8+Jmwgxbinn71qiesRQcht8maAjrDJZnzdRFHF0xUd0Cm3iCiLtk4/bRvoYX30yt
	 0PoMPJfcYOkPQwxjKO/+B4DYv4yps+UAEoGTa0cwmFggKy6WhYHsEAauX/0eclWAoC
	 oqDKGxiLRWaaaSwybbihK0Q9QqQvA3QBZ+QSmLR7ZSw9ZPYef9/HSWnJa1MSUD/swk
	 EHQPUqmhH/nVdNJUboWw7jlW2UwdqOMygEd0cxCRCHjwFwXxLaXy8GD5QlTPIjOcTF
	 c/LMISZ/bWsVpIp12IDORhJz6F07u2TlY3KM63bJE/9INkjGY9RXE0lE9cEwg1JYZv
	 KjV83iySJPdiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D9F3808236;
	Tue, 22 Dec 2026 19:12:13 +0000 (UTC)
Subject: Re: [GIT PULL 1/5] soc: devicetree updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com> <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-dt-7.5
X-PR-Tracked-Commit-Id: 4f023619e772f45ee3b6379dbc92fda0e64cbc84
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2521c69a344d86524b8640edf315dd3788d88e6a
Message-Id: <179796673254.1112317.4871288035680431810.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:12 +0000
To: Arnd Bergmann <arnd@arndb.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 17:59:58 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-dt-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2521c69a344d86524b8640edf315dd3788d88e6a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
