Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437707;
	b=5MYPF/dWGBIBciNdtcqZCJUpZ+SxggWh2arq6zMMPSgNGoanXdHRgGm+hzP1HANy5IHZ
	 yInWGeTt8tcHXoGgzdgb+m+1A+WvixmYUcigsPSOLtLsUF0V55pppt1sz46a/LdQUjjqw
	 Euvvw4CgpsEzNhbC8n+Rr1eZ0a3VA8WdzqDqo2dB0kxP9cSL4dN+XPpc4olB/pQcGTYoQ
	 6wFUqu374Kf9ExfaUQyK7++kgRwP2Hv0SS9chrmUyvayPsBwdGa2AFy2HjGbxh7lIHulS
	 GnzVqbay+BT7fSUG0vMbXsQUkdf3S/S9Jufq3gFIkL0rTOI25hMoGNrqTr1Cw83aRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437707;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bHXn7j3Gbqy0MUw4ni9gAc6565bKG4HyOs9o6xY7qE4=;
	b=1k4vlh7Z23sNYD/LgCTHO/++feohEnYNi5mCGpi1kw6L2yJZ6mJTbbd7JxwxPnTLAzB2
	 i/udy9cUWhVVans3QSucf+BZMw41aynidiClTHXa+TGaAnzDFI+8c3S8WSFK6+leR9U7J
	 IPi3YvCD6ZatwmE+8NzWkfGfPbr9kGxL0bOz9Kz5SCcQJzzXxG5NmVl4Uz1UOpkicr143
	 yL7u5cwkty1OCrikmWL56mQ7DDnL1RZhWY6mfjAC8pAQXjGyFCER2WkF8ZJQgMYty0/Wq
	 uHdN3NfbcHYiUlFcgrA/l20/mdPiaKgHa3FRtDlUDuSRUT2UTIVjRToOrE4Ff5jbmPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NsbPBx1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF94606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsbPBx1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648071F01562;
	Wed, 16 Dec 2026 16:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437707;
	bh=bHXn7j3Gbqy0MUw4ni9gAc6565bKG4HyOs9o6xY7qE4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NsbPBx1/Gdvyj6w3CKdyJKrlXx4VCHlD+okANq7UDiXDnxBRJIsmMbNnklloUeDS/
	 nkv/ntOdpxHqYVBSuZwytQqdoBZXTkhINymxMV5dtOZ4fmgkmHnLbg2cAmHJWgt61n
	 9hJv+vkfgwm+IULLbCbWEALYZPwS+lsm1X1SQ4xJKHKeMZIG9z4ZrOsPdWNbosGbUD
	 KPuRouHcDq1a/5qnk/YSJZiJHY4LYR5CXqy1JKEwxTokPg8pw4uogPgYntZL3IQ60Z
	 l62bjRXcX6N3szUx946n71zXxVK9gOxLAvC/39boxwhYR3U0gnBEGS+vqPTXvQ4c8z
	 T2DGfPf5TSZvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59CE93808236;
	Wed, 16 Dec 2026 16:15:07 +0000 (UTC)
Subject: Re: [GIT PULL] tracing: The last fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261216103854.37d0b6c7@gandalf.local.home>
References: <20261216103854.37d0b6c7@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261216103854.37d0b6c7@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.4-rc7
X-PR-Tracked-Commit-Id: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f44a4fe50d4b32a2724e239ebdfacb150f0159a3
Message-Id: <179743770599.1752489.7585816613492419710.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 16:15:05 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Andrew Morton <akpm@linux-foundation.org>, David Carlier <devnexen@gmail.com>, Kyuwon Cho <kyuwon.cho@skku.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 10:38:54 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f44a4fe50d4b32a2724e239ebdfacb150f0159a3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
