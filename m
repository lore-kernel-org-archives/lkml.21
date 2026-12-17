Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529373;
	b=LFqxtIHFfsWoGD7a2GkOJBnOsWOm52TDqQNVPv/VqANInUjCj/qAZVRygvr0KX8jdPyQ
	 2GDMVtEA3CQEJ1kJzcqcZuqj9NedrDzyMYqeEQz71Tu8goBjVauTMUwm4XqS2KFuRDh+K
	 mii/RIq6CF3dO9fkG07wb8dfb7IR9DUpHhgxYm3z2zdPnS8eewbknhX93hh2VIvoyAeHh
	 pp+JU1/WL8WzrqM7lAms3xVh8fyKRBOu9ZQrTmpjyEgcismvAogDwqSTWDp5eFfzz1KF7
	 bF+5lW/QDOC3LQ5HvahP65+TF09CxiqSPBRK8RWVco8j94xhQpzJRTlYL+jFUHljQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529373;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=61TIV8PFNXa+omfFidd3yQ5Wf2zmxhN3PCgNasoGsLU=;
	b=1kp5u4Bi+bjjr/xv1683I1x5tj7sECNBhDXVl+dHchL1vgfHU4RlMJJxDDllEs6EkyNj
	 pZIhd5GzA1Q+SJN951i/gVEpW9T90po/wyDjPj6rcwbz27obF00RhttmqzNNwS8TCQhO0
	 0//GWuU9zIdZhyLGz/if5+F4lRcnyJ+M7Q9t6fTMintpTkwdTjVztPmwYN9J/o89fL3kd
	 oxYRjsWhKT8/V3CZxBqsz6tc0amNeClQr+kzluLa2C59KaqKVCNnlEm+3t3D6qHjSIhWH
	 1hgNxCA4Q0ppYKFygGm6TX+5/aUMwOuQGUl3Lc3xY47BX9gRbB7psiQ6qmpi7LM5Cew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdHI1NC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E213606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdHI1NC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5C31F000DD;
	Thu, 17 Dec 2026 17:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529373;
	bh=61TIV8PFNXa+omfFidd3yQ5Wf2zmxhN3PCgNasoGsLU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=TdHI1NC7xiG7DS8l6snKED+sKDtC4LntbyMnklwJJymHDgeElQpIUi3KDRvoHLRow
	 5Q9+tXGQkBZzWiGthsfsDnXZA81dRNHUHfHmCCUulrZGFGepTlC8nNKYDE3C69LmMG
	 YWfgLJKOdFvNqmDjvFqUQKFns48vV249LuYs83slMa0VT5AY9NopTA3ithY76lR1gE
	 xv9QcDeflImIxJh3ijpCWE6+UBVDab1M8cbjEGOhG0CQrc9KkdAEOOqVoNbJU2ctPT
	 30NeGqM/fkPMbCNVz0ipxC4BbJ0UUx/8/5D7pVemoj6buAOrdzeuu03ylZEbZBmvkO
	 IsZTLLP84wIAg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A6A380823D;
	Thu, 17 Dec 2026 17:42:53 +0000 (UTC)
Subject: Re: [GIT PULL] probes: Fixes for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1797507214349532801-10bc851352001c7d@undined.local>
References: <undine-1797507214349532801-10bc851352001c7d@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1797507214349532801-10bc851352001c7d@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-fixes-v7.4-rc8
X-PR-Tracked-Commit-Id: 75b9be0105222db3fdaa80f16d1dd37c221e1979
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1de29286183397222b664f26b9e8281463a5e83e
Message-Id: <179752937176.588269.6989507715015855817.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 17:42:51 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Nikolai Dokutovich <ndokutovich@gmail.com>, Tianyi Chen <hi@tychen.cc>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 20:33:34 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-fixes-v7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1de29286183397222b664f26b9e8281463a5e83e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
