Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525530;
	b=gfCNr0rvatPytGZ45aL1eolhK6tZvvMYpiXa81GI51Xwunr0OsIl2QNqCF+OLecO7X0y
	 jiyFMlkNQ5a4EztaiMQJCPjOY6cNwSPXHmof3+j7527A102vMpM3V4mmc7g33DA5szdrp
	 08x3ENLE2JEDCsYKFiKQnXWVQeLkUMP6thXtsaPjBY7xtyO0BYCiQHAB9i92Rbgd0RDXJ
	 J3Mo/zVNacOaRT4DzWIyK2iMh5p3iexlPZMwmagqZFqTjlf+SXdowQjVt+SPA+qGXO5op
	 yb3s89bfW89MATLUKjH4sO4isVJ6Go2WO2DeJqjH/Q8xAEOA1jeavHVrq5lEjJHrX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525530;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ilFiCWrrWkMSNs+9AyA5P8GrWYD5OAtu4U4NHrTOB5g=;
	b=lwIXio690HeSNJgUkDKomE2hjypBqCu6sRoJEEwoJ0xt2b0GvZcfYzudYf5xLZShJzcr
	 URneNMsW050klMrhY7OVs4U8oR8IJakJM/3TqhjLJZamBa7TRxnbPwojmQ3rs8j/uRIe1
	 Z8uZG84Dqtvox+miAzlAGvvLJIaoZNCSYLVUR5mHxpIWGpTTaoA8xlhCdX+xck3PCC1Ur
	 fZ+NFMPTZ1LLQQBIaVzTVTkYdP6FGatUytJCs78P1PMM2jedbECJkaIm1lHzco6hBtM9J
	 mnFDtZTDK1+mxuDMOMkGMKqm40HFygDpPnxPLRntupSTAYTlKEYcAOQRvImKMijVWDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tkefsri1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ED4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tkefsri1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09F4A1F000DA;
	Thu, 17 Dec 2026 16:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525530;
	bh=ilFiCWrrWkMSNs+9AyA5P8GrWYD5OAtu4U4NHrTOB5g=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Tkefsri17Hpek+pkKy6z/zrJPsMk/rauIgCF3kS115AGHlUFQdRUquuqxLL6P81jb
	 uKs70ZRBFCha5m6kototnOGLibRSBvGO9hDe5omtSu8mRbV8StYIcr+xhhqQJtr+TK
	 RRFDEeYdwEGoiZXydxu/QaYKzc+t9ttHJYT3Gbp0GyLL+tH7xHGZeVe/18ygVrU/OU
	 CmCbvQmWAIGsnw9w3rqCOOPVpTcJSkpkug6qh9SRW0PHfOwoNgDvhGsstL9Sy36hLH
	 ROrV4+vfiDv7WQMVX17fPsiNUk/DZ9Vn/huVjKkvheNx3rKG9QXtzkwcpKHWu+EOZg
	 NIt5KrdMEJbtA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EC3BC380823D;
	Thu, 17 Dec 2026 16:38:49 +0000 (UTC)
Subject: Re: [GIT PULL] hardening fixes for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <202612161948.DBE3E95B@keescook>
References: <202612161948.DBE3E95B@keescook>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <202612161948.DBE3E95B@keescook>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/hardening-v7.4-rc8
X-PR-Tracked-Commit-Id: aea729df56c2fde2081a24a7619fbcc541dcb266
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
Message-Id: <179752552864.544799.6322295833100601248.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 16:38:48 +0000
To: Kees Cook <kees@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Kees Cook <kees@kernel.org>, kernel test robot <lkp@intel.com>, Nathan Chancellor <nathan@kernel.org>, Sasha Levin <sashal@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 19:51:08 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/hardening-v7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
