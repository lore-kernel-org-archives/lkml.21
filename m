Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080222;
	b=rmpSZQEL0WTsehqoJ9SDHym8SQkpfm7NCDc2WM717/MaGxX7FxG4EVAeFlljvlGMXbuJ
	 2sD5gOsjzYED6x3dQVGFaBRZqyzc2iHvOYLiKktb/QoDDMFB9tlOD61dnN8pMe/MyOjv0
	 et+rCw9SWc7yhbMWxrEdvcJtqxOTrWQxAcY4UMiWVussW0S0gIqZxa0oS7CVrptPJCEvi
	 /whXi1jr7+pQkXlWeYw/JFluRXuEsc+7IeC6U0Ah9uOhJtZMHonwYdqDXa7QQ+eHSxxUp
	 xUlz5Cqweadl6hmmRf4n2got003Z1UYvU/hsfQmQG5rN68AV1GGPpGigA31rETkrfgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080222;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=3WtKSk45We9wbovX5f2LqrO9o0nEnOgLfN9CEwxQQEI=;
	b=o4RZXks+GJDT4b/q6LAmu9DGE/3iWAb111zJecZ0MYELuQfiWVIPtgR+1TOOYyOq2Vyf
	 bEgbf/fJ5660+n1zcuo8z1fWRZvq8Qk9VifA8SjRNQtFM9MuFzanNB/V4aHvx3Ck1NIjJ
	 0lVmUEGuh5rrTd1wqpOVRuQqqlAxXm4zDgeITV7UVyfIqBuETVCfdD1uQNRYnenwy2RNO
	 cPj1dxgM0zynwakazap5sgWuS6QusgPVNGDW/35fjDzHuW/ul3AQ8TedLu+/nXR4C6oTP
	 etAaHkahcYpHHfmFqfjCrLDnCPDufZrrV3BENwwnpeHfZC6wiu0A+Kw3hVee4iXaCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRmV3san;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C72E606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRmV3san
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB8C1F000DB;
	Thu, 24 Dec 2026 02:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080222;
	bh=3WtKSk45We9wbovX5f2LqrO9o0nEnOgLfN9CEwxQQEI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YRmV3sanzJG2C4rB9Lfao8M0ZNZa3p9O8914BOk+Yg9Hgs457f9+nJam/VzCwrd+9
	 2FKRyhSnJ2cswKsvxJymZ0CJJjQD6bb+0hED/WA0X4FhaTNetaHxg6QuAuOFgZ1tvt
	 JjGJGWFnh/NYgvITkPqjM6RublvWzgud/vaZvukXWACOvy5T9+kKVZvODK15lipTRn
	 /fwBEqMs2DR/JBN1NGKdf8FzRb1O63j6mdhFUBBOM2yX3Oq4gU9UmRxfocKUhQqBML
	 6qFzqlJ4xf74WT2UPENzi3ZHM6xQ/7lSXro2XiO8m1aajQzw/59wYbk54se2iNghYi
	 yuONoVBuwl92w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id DB0E8380823D;
	Thu, 24 Dec 2026 02:43:41 +0000 (UTC)
Subject: Re: [GIT pull] core/rseq for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758089.2122741.8623621352650262847.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758089.2122741.8623621352650262847.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git core-rseq-2026-12-23
X-PR-Tracked-Commit-Id: ea26f18f2b1aba9091eb18592d1c1fdcc1a9929e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a83dd10c688bcabf438318cffa1c766e46d98fcc
Message-Id: <179808022053.2115321.17100358186442474144.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:40 +0000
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

The pull request you sent on Thu, 24 Dec 2026 00:13:34 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git core-rseq-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a83dd10c688bcabf438318cffa1c766e46d98fcc

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
