Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064258;
	b=v50uPH3lC2N5+Zyg0a6fI0T+z1/JadugwiOTJOg9PZNDCpBFBcx81NTrqlcnv3re5aEv
	 R7g4iKCI676Te0IgEvPUNWTArZpFxHTjUPSXNyDLZ+eDgzifrOnhsPdsuCCEfwVS/b6Pj
	 HdA5WXWNE2g2p6NLL0N2cpXHJAyw78EqabyK7C2aYRovLh7k236LpM1z+pn4dZiBigeQQ
	 Qw8F1LLzmNz7slvuhKwmERNDB6yh7xgw3A+88/cj8+Hq3gdVY+f+lgbqpknvdXgDyexkZ
	 r0joPdGNF9Zvcfyx0pGoD+mUZJ+b2f30uBZ1Ikyf6x0FZs0TagiKQpFPA3PXyePqYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064258;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=JXfLq1QPXReDnpI+0Lhk4bitAynEZyKrCrXdyYLmCxA=;
	b=WvpxwUiN6JQSawCz60ePbubBvl6LFKVrk8m6wIJkNaO2VWWZojCWfmugnJWXZSwZjIuH
	 bdkYBdp8+03557vs2VKu8eIOK9serHwIF0T++xqTwvnBSIs9SA7noqj+XTkACggTAmIQK
	 B9/Ta1LqBBPlRmzquN0pNB57DLP2uyUfEBQnWU1vcDJkWyV9nedGtapoqFSyv9hlZ3oQo
	 BS6oRnYWq1EmTMfW6KgT9K0NtQpxMcNbdNbU6QpjZ/LXsP8kY9pc9mB2XkJ+XmX8FqJge
	 4kxhul38MpOn9KGD+J5iROLTLz2MfdBH5cEjfbmut7FBuk4vL6XDHEb8NJyVqK49PaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+cRwCxw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C42606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+cRwCxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2781F000DB;
	Wed, 23 Dec 2026 22:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064257;
	bh=JXfLq1QPXReDnpI+0Lhk4bitAynEZyKrCrXdyYLmCxA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=L+cRwCxwGE9FEi5njnyC/zews8FEXF8Nf8bMZVa41G5gn5RuYEUr0Wczi4PBdGDvr
	 TSDhC/PmZtW4YdVXmJSUSaqejHZiM1t01Ce1hTvcwE4dmeJlUdkpLmJ8eDBS7FqLJY
	 2If41EdMeGtyehB7HmzGiFTxztHg/wAS90DmdZDe9R/7ywLi0DVTQ0OtDvesyeryog
	 Pz5xq6dQI0kAmNGRWSP0oKItTSzOsNB1z5DnWS7ox5YZhTQbnazqtbbnjTA/SUYbK0
	 A16Rly6LNdiGRTqoeg/QQTDKszowcf5wYGrFNuugjitgmNIOmH3wDue7VBsGgo8JOj
	 i55JQZhaIVgxw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAC53808236;
	Wed, 23 Dec 2026 22:17:37 +0000 (UTC)
Subject: Re: [GIT PULL] trace latency: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221120615.6afad7bd@gandalf.local.home>
References: <20261221120615.6afad7bd@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221120615.6afad7bd@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-latency-v7.5
X-PR-Tracked-Commit-Id: e6a66bfe739c91900a6bed249a88e02441bcc914
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: aca89b54b46de919b4053961cd97e95cf21e6db7
Message-Id: <179806425638.2001529.8855511378812974374.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:36 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Wenwu Hou <hwenwur@gmail.com>, Frederic Weisbecker <fweisbec@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 12:06:15 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-latency-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/aca89b54b46de919b4053961cd97e95cf21e6db7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
