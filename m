Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049463;
	b=C+XUGu5HChNqj556oU/n6oAEIGnT4MHJki8sE9Oqkabcxab+xlsuaRhHDypKPGK5I8fJ
	 skKwbFw5ndo2kksec3Uqdqc2mxsiLPf4raWhuTehGMyIp7hXUa9825RGTNrb9CuQyRseg
	 9zDgRFbrmDk4ZqUYGZWUAXp7LZBWDwvZoHuDQacPFtvRf7YLqHFqc7zVt7jFgsqxJx6pl
	 X+DbtsETY2uMUFudXPg8UTLwJRljLrKAh52u/wGUNrloY3TQKPRvoHpXJv94NruyJgskv
	 SruXjpvI8EyAgFK9IZFHxy3bWhR6n329mCt8E8y8Iq8RlXohUJ5Si14VDjoOfGqp5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049463;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=uW7I6Rm46xHm+/vjRKVJssn/nauVE3exhfPSfEDzhYs=;
	b=0ZDG/hlhEkm1QAIHEKjEUnqXRwPhSqJd7Z1aTQCgZ7d1OWifr5nuFQN6rrQ9IN51J0kj
	 MslQkjDeLa/mmbhsaWE1WQHXUO60ZcD0kkXC1+whTZxxuDcnY05yBqTuCpMg6E4h3eLYe
	 VDcMOcrmXXgV1ZRNjDFvfFdzKg6PKvFtWBGkE9co0e9RX2hhDczXiXMv4WWdyn4svxSCT
	 7NPCU6dGylcm5LWL1jTfYsOcmO8Y7C17P4DfVag9J7homW3Di0mG859V55X2z/cUlTo1v
	 19jQ0lDsYP5Z9Cypy1zFrFr7miStwrDU5PtGfciBGdBIyh7bqxAi6T0Lel6fK6IBGnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbVZNQok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AC9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbVZNQok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB7F1F000D9;
	Wed, 23 Dec 2026 18:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049463;
	bh=uW7I6Rm46xHm+/vjRKVJssn/nauVE3exhfPSfEDzhYs=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=mbVZNQok6diTucMF1NU3P5cpHwV5MbHx5U9KJfgOSZkpEUWPWwDuv3EW0KWeNCkYV
	 vc6v35setBxriQWeMNUoguWEjDRs67TM2ZmswM8+pqJ/TCwRmRr2ekVb1WfbPBdZdX
	 wIw2qFA0lU26wEFlVVkx57az+vqQZzQEoMKWpyh1VPaCcLGlGFx0d+PqJWxq6d+goz
	 gN2kYANraEXcUGGse26DTwr7l/TwzTlPZUwzVEQUtydZ/LNbmG5sKKLqBxeiLgkkjx
	 BWp6hKdPMQFBwu4INAweQFgY2IQjfq6bwWky9efhBodWAgm7VYeCJ9+tz/dbheYNed
	 4RgB8Aj3AXf3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 330103808236;
	Wed, 23 Dec 2026 18:11:03 +0000 (UTC)
Subject: Re: [GIT PULL] nolibc changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <14b4cbe4-37b5-44cc-a104-11bdf8fef3c9@message-id.t-8ch.de>
References: <14b4cbe4-37b5-44cc-a104-11bdf8fef3c9@message-id.t-8ch.de>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <14b4cbe4-37b5-44cc-a104-11bdf8fef3c9@message-id.t-8ch.de>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/nolibc/linux-nolibc.git/ tags/nolibc-20261215-for-7.5-1
X-PR-Tracked-Commit-Id: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 98c5c82303300ecc01432db975de01bd5fd923be
Message-Id: <179804946174.1843238.366435838701727606.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 18:11:01 +0000
To: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 15 Dec 2026 00:55:31 +0100:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/nolibc/linux-nolibc.git/ tags/nolibc-20261215-for-7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/98c5c82303300ecc01432db975de01bd5fd923be

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
