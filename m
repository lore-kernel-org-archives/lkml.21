Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962717;
	b=q7+hpP5L7Zdomr8+LRgvK1ML8bUurJ8u/Dgd8xBZFXLUNBrP4OkWC7SKvhBrl5rXR7ob
	 zvM3e0IQvyDE4BUzIEBtgs8aBZVfxzWoEzB2adGQhW9klVwmwU3z34Bs25Hvwpum1aB+Q
	 DX0h1ggYkuLMGufKfSroJnJwMzYcTEPxmflamqpctOrm1ErXgBdfd7z82VynxWca5V1Gx
	 BbsKS9osHvF5A0JJ+CeY9yiUhHSfT+h9VjmihCqG+f5nSH2C5KczILMXAfzvGiUGnKt6J
	 /ubj8qPy+7Dfzre+1Cfe3PbL+uuSv5Ksm6GJO2ne5WQ9x1J+RvvxX2YKLdEfhRC7lrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962717;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=wgqRP6DWBCPDHo+v4VwC79HTm/M1Qpx7eHxr9NuBT9A=;
	b=QXVaueHotYVE56Nj9yFV36o5ThrPMOg58BFbiZh8EClftSMe8/nuBSIvNbGHbnfZqw2p
	 xLwCTv8khCcmL6qQLYmi6LoujLJ/7PhdPkCtTssPHiOS+8WgVTUPtHasBpq78eyfzQUce
	 2wxjdYsOIVO8ghY+M9Hepl6yJ+JMECLzbiv+BSOhHn6J5oSUwA5qQWOJh2sSXNTcffd8k
	 FyswLWJhfPzSNZaHYK6r7GsAiVD0LV3t/0TuOhYWp7tygvQGpZI0JKJGHo7n/C+Y/ASVK
	 nWe/Phqfp8Xdiv/59HMCQ9NPkokKp2NzPgRXaQHgKd0ZcMfwQYueklSwGh4Y76G5Rdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/DzwBg9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6357E606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/DzwBg9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E6C1F000DC;
	Tue, 22 Dec 2026 18:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962717;
	bh=wgqRP6DWBCPDHo+v4VwC79HTm/M1Qpx7eHxr9NuBT9A=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=i/DzwBg9Sl1ZLTMmCe1JVen6/99MBvFugykAlTQjxfzDrQEohTvf1/K7Hx62m03b5
	 32jTvAQqtbEh1sk2u5u36MvXot2H0hepFfYMCKGw/jbu0x+uwL75XGbx7gDLgCDoax
	 D6b8ztVDtTCKJVd3Knsfx7SDnEtwttU/mmepmCiZFgNLFPpFq7AkrW+k7UhEtgFFpz
	 lqhbDmNXZJmj6PYJlteeLG5od2CpERiMqvi8kZ4L5Bal2x96zmWGHw7LFr67H/ciQN
	 z9Df9WhUNObrf69cZlhBEz1LXS3vksSnwiO8ijpsvGwvbMdfjA0zAgyZOljutZTj3k
	 nfYGpHfTce7Qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A3E3808236;
	Tue, 22 Dec 2026 18:05:17 +0000 (UTC)
Subject: Re: [GIT PULL] execve updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <202612211419.8F56FB1EA@keescook>
References: <202612211419.8F56FB1EA@keescook>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <202612211419.8F56FB1EA@keescook>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/execve-v7.5-rc1
X-PR-Tracked-Commit-Id: ea226bded98f0b064a78716eedece2fcb64829bb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 71d776eae10ff46861dc0ee90fb7f3aaacecd58e
Message-Id: <179796271567.1050280.3903228789841693235.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:05:15 +0000
To: Kees Cook <kees@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 14:19:35 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git tags/execve-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/71d776eae10ff46861dc0ee90fb7f3aaacecd58e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
