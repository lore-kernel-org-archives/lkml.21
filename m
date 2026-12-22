Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966901;
	b=B98havVXlTyJUo0IdPWyxbbY9lIqcSAzKUdASIN/nveytpVq4JSnpbjQ/iATOZX/01KB
	 Zr81p8ycvEWewLJZV2sbuFG0HdPO1OFMwIqcmKXL1jtTucSCqLTmr0y6IxSNZtBN3lOjV
	 wD07IwCL2reftxtLS2bhKtaYbM6W7pWSq+nhoXGwrpfqlJpHr0vPdZbWzu3tEVqfC9TMk
	 OIY84w0ysC4pNf5NJ+pPprA1y1QOKj80TRPR+OMrnINxhgK8hO+q2KjVxpYvWzgoBMSbi
	 X/BGMQZ2OMFMaSaFrTbszAD/bXGVWA1ZL1Wh6HeAqZfvftMgGUwjNE6AqngYdYNvf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966901;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=R0l+LK5NqLA22aQad0lRCXcCownqiJu8FtyGFd4eDd4=;
	b=Qy3hKs9WRQmBIs82jjKHgUOWyEHcIRrT3MnRQPx0X3aaGol7LL7CvBHMf+knhp3l7QEt
	 Tb/+hcEOw5hT1PPxdT/ONZn+KJubhpc/pDcqLF74kpfxZl2MP4U/LH+uUiKX+CKAZfuyp
	 EnhYxzJy1TV3hUUxH0ZAbEIk46qJAPr0M5RIPlIiIzqO1Bwh1nPFwXvSsp76uQukwQpeq
	 qFo+qwDdKnvn28z/hpq8uFK0Rjki9jzZPEONy4sb/hy8L+ZcxoM26SD+//8F/ctKCfuUs
	 YpUFjQdXHKcZzaQOPNWNQqTGVF5LNQNneFaFYUlBofPTIo42lScj14nn2fCkg0fSBvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gNWy/+0z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70494606A690
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNWy/+0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF891F000DE;
	Tue, 22 Dec 2026 19:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966901;
	bh=R0l+LK5NqLA22aQad0lRCXcCownqiJu8FtyGFd4eDd4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gNWy/+0zJ39NfuAesk8NuaG/tTt8iJMje5ar7rAh1GOn6gzwn9zo2iVy1YRfjwUY3
	 dC1gYnJXPgYWVxMhQPsdQsvPmUPA4kpJn+2nZyYyvKXGP+rMuf4XrVyBxO+swmpCSP
	 MNH/8zoru+/cr3NwpOne1iYjWb6FMQ+lP0l2sNH2l72YHcRzZ35gVVvsPDV8f3/Net
	 kvH8rK+ODprVRwY7ulPBviQ+leI13kZ1FM3yOz22f09sr/Mm1Iz02Af6N354Gz/hFV
	 8gfpJdwgQCZviJiQUkYSfbThhm6/xvM7qPIz9Nbjn7t0G95ULnmTeialfNkzz7Gh1b
	 9pZ2tiq0svgpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A773808236;
	Tue, 22 Dec 2026 19:15:01 +0000 (UTC)
Subject: Re: [GIT PULL] x86/cpu for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261222163727.3466394-1-dave.hansen@linux.intel.com>
References: <20261222163727.3466394-1-dave.hansen@linux.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261222163727.3466394-1-dave.hansen@linux.intel.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cpu_for_7.5-rc1
X-PR-Tracked-Commit-Id: 9a47304ed696e0b56dafc5a590625d5a9949bd81
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a2be6ea985a23e6a7424403a3d75ba93339dcdff
Message-Id: <179796689991.1112317.17555149403316865566.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:14:59 +0000
To: Dave Hansen <dave.hansen@linux.intel.com>
Cc: torvalds@linux-foundation.org, x86@kernel.org, linux-kernel@vger.kernel.org, Dave Hansen <dave.hansen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 08:37:27 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cpu_for_7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a2be6ea985a23e6a7424403a3d75ba93339dcdff

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
