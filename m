Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904545;
	b=v/NeByv8hNUaylCN80v5XKFjghOuPli5ChcNh/vnrg18d7pyjnVKNGdHh+7jddhwEAHh
	 KqyVN82kOvZy9Yx/oGJvMITmnMOKq90Bv12uMmcRTxFTuyI/GBpMWzLh8/nTtfO4YVb9C
	 tsXpXtDMmTN/mu2NYQcSnW+j0ZgkToY3YfOBPA+3r3x1jdCmb9kiLturhP/ySkL+0uOnv
	 FlOeW+TIpM6luvSwEZjNitO2FB/tDZ1BlqSqBQPzUauEtEXl4UP44CGAFdDxr+VgXd4Mm
	 V0jQPG9BRv7uejd4KYQvWG30yCxsBmpmtzolJXxnCmzHjm1tqKhJ4sIXtWdfvD69QRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904545;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=w0l2zR97RXM8Fzuul2RIucT82QnhLKExTelcFT/59Tk=;
	b=MB70+A2jCOHy5EuzdqPlyWU902hV8zEiqzCy3BqLKks9mCBtsuwrxJMdwxF60XWrch92
	 lU91FZoWLqTRxYAIPmW/6dudmXCTddEKW/Lh02ivsflvVcfFeBtUf6ZsTy02/uoIpZGns
	 9Z8kBUjsmJ9EEqrcWLIFOVs5acQnUJiHmSHw6cue7uE2zoOqSlIgq3jHoP4/M2fVaw8d+
	 p3Knay8QFul5p0myowS5P/vDGkZ+SruHVQv6vE/wIn0Sj+dRyvnVt+W4NMmu9ZRXqpmeu
	 HtfWN0ZnQU8xgwVjp+XKnYme/rwnAUovxar9GHsZfyYEH/e2EzIeXg5Znj5vp+RCIDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKkCG7w5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2D4606A685
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKkCG7w5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE0D1F000D9;
	Tue, 22 Dec 2026 01:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904545;
	bh=w0l2zR97RXM8Fzuul2RIucT82QnhLKExTelcFT/59Tk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=iKkCG7w5H6C1GiYK9fCunzXXeJlxpQljA/eLf7Jgphvjtu24suaLwitje9dyJOb1i
	 b582iDEZIyKSbPDJ/BD3O4ihaVH9VvC/zxe2Q6orKJ+kB5yhYmq7Q3+ggxYkn2O2Tt
	 fj0uy2IU+K4ubNy/imgHDVFoEP75K+IGoqOvyThSQKBgfXH6nok15Cv4prTyPCRVup
	 MM1olFmNQuOxLIKvOlgVCCm055tGjRHnhOQC+xPAmm61oooalU+O8+K2IDTiRhEtqM
	 81uUBqY+nCZ8A+JeJkBsLRz/jKhpcCi9pmdJ/kD61NYMzGEIg4jMDNNcAEj9JtwNQ8
	 GcJo7xdvY5qPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BF43808236;
	Tue, 22 Dec 2026 01:55:45 +0000 (UTC)
Subject: Re: [GIT PULL] auxdisplay for 7.5-1
From: pr-tracker-bot@kernel.org
In-Reply-To: <aymMLmqYybCGLJJ6@black.igk.intel.com>
References: <aymMLmqYybCGLJJ6@black.igk.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aymMLmqYybCGLJJ6@black.igk.intel.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-auxdisplay.git tags/auxdisplay-v7.5-1
X-PR-Tracked-Commit-Id: cd84806c3193692826788143f932e35c4c181ba2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: de1bd45d31ddaf63852d9d665fb5fdcf8454aecc
Message-Id: <179790454404.532978.18138200924100737480.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:55:44 +0000
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Andy Shevchenko <andy@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 21:29:34 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-auxdisplay.git tags/auxdisplay-v7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/de1bd45d31ddaf63852d9d665fb5fdcf8454aecc

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
