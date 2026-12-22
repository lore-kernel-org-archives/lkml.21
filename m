Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966742;
	b=Ga9JiTnbR84zXVUqmXz8ynb/Ji//py7HcOUu8o2/FssCFslbfwir4eWyPeDBIiOTzYN+
	 Z4lxwJZzdpZMg6wKmSzBR7PgtxK9HDIGTKhEQw2baG0rsLG+tP3u8keR2HnGknYo3Gi0o
	 4yPnc3k1KLbVcSjJfvZqIwHx9/yBm5JgMAS7awx3U6GFgrlMrt2aeqzrXjtkJKfQTkkCk
	 67jBf8xNUEZRLGWckJb0gRErd9AZD625+gStxfy4J5LrdDTcJGE69Dq+swllUrUNPTWpu
	 tQLamD2eNWKh7+YHsJfF8a8l4+bU7KxRLZv+KTvcUvGgm4BU3/AFXS5PyHAXKN0JYsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966742;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=CNyVxOJhjAlZ4POaz7LQED4v0jf19Ps16tC6HOUSg/Y=;
	b=Gp6Ndq5LdFIsOqBqnm3WZxUqQ2UOhl5/cCA4xElYuvwaocwmJT1O7Z6f+sbI1yNaYG0W
	 Rl37ujgIEuqHURyhb5rqCQofPfKEyvas7rHUqP8xi0B5+X9l8QTz3GIHKyMdkJASbQ+T1
	 +5sUTlQZF7CmgJgCMdiqBMw+HX4nV+i0A5vjokkRTepfAwAlmC8w9jdIRO0xfNej2uvk6
	 bELNrT8/7YZymTro9Dz981zNRnoLypjBkr1nay3l9NgUmSgwDmJHyp60wx+7OVWcfPuc+
	 hFZdybYrHxc0QkJPHA3ZVCIGK5ts7rI5BEzrVMUpunOVhcYdqj8XVnxBPn1JDEOPmvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGInCf5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2218B606A680;
	Tue, 22 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGInCf5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39371F01540;
	Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966742;
	bh=CNyVxOJhjAlZ4POaz7LQED4v0jf19Ps16tC6HOUSg/Y=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lGInCf5sl0IBe0+C+uVKg1ywQP+aPbLHuNYsUzktMnR48M4Fw6ZwhaEl5vtNounVw
	 pEuHoug/mdy4UntnvLmmNWrDytfPf7e0mKDH3DmEQsCVRH0+2Ylfw8zmn6WP4y493o
	 RPlNxxg2ClFZirc3l/Vp/t5j8YMZZIyUl/uTEeNJSJc/8Qqm1Q+2EYUOUFoBQ+lBjT
	 Hq5RRyZQxQMSm3znJB3DcuVayhf2yAsGLmynluXs4js2e4Ixkh/C1N3mamTlB4CMak
	 SGx23quHEykAvMdIOsgxOjCkSOHGg/iBZbsOS2NjievwyKFb69GLBc8YWuOw/tAxl7
	 My3k+r5qfC9VQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9B103808236;
	Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
Subject: Re: [GIT PULL 4/5] soc: arm updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
 <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com> <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-arm-7.5
X-PR-Tracked-Commit-Id: e1e83c74d8313076e6ba7ee872631c1e8cd87413
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 935eb70bd3bdb1008233e89847115b6ac085d10a
Message-Id: <179796674042.1112317.9464401536384005835.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:20 +0000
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

The pull request you sent on Tue, 22 Dec 2026 18:04:14 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-arm-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/935eb70bd3bdb1008233e89847115b6ac085d10a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
