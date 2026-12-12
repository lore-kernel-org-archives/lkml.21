Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094846;
	b=d7jttViS9zDGH39vM0N7Z7Lbss6C0vLmhrJ6+FH5iGBhNL/vLelATr4eOUUVSUB4Of7q
	 78iDQ5s1w651tUry/7RMAj3GEqVtyFMINtM9FXtdq9n00oJFpE7ekkR6KQg+Jm5f+2P/C
	 fk+kSkAwOnVjfsaUr9w60hX2uUTWXjgGMUUDJDyN8+EJ/BRCXFUdUyZFi0iMkpl061A3n
	 kqLFA1ZAXdPDAAyKidvAd+Yt/xFmAeGjV6ksvERUxurnZRMShJvhelNUYY4WLGycSRjZK
	 MwNkCrmC3Us7yF4gjlVfUWGtmppcqqWmEbpsYLDuaFL/zd8tgoj6aB30pgorgEJtA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094846;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Miy4iD3Rg8wZ4N92mESPOyuvu8Gro6gnBZ4tJi5z+fE=;
	b=BO0YTdvavDM16cfVF4KAY3b7SDE67K25x3kt9P4bLu3uYsUQDHeeVsP9f+zQDbbfjlzl
	 BZJlU/FRWH9jvp1qixijsMfNL8/jYCh2jcMSta/W+E149Sj9YHVbdt48Kca41CQIAofTG
	 Zh4+XAsjbYeB2dIaazvZCMi+nKdiUM4VelFRKm/UBh4lDGpqPMVlOJVR1roiGMqzqBX9z
	 MCMXaMDCRix2Nrn1RTF8KGJsZA6KWt8ZH+w8z9YbU3NO/FiJthEXhG87f6MLoZCRje1Iv
	 HnPHVtaMDEk9FzC4G9m2TziOhmuZx9P5cJ1yZAYlhMgUdEjHu8tz3BG9Cyrp4t1lelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs6qVH6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21334606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs6qVH6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4431F01562;
	Sat, 12 Dec 2026 17:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094845;
	bh=Miy4iD3Rg8wZ4N92mESPOyuvu8Gro6gnBZ4tJi5z+fE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fs6qVH6dLP/3R4hMg3kpU/1b/mLXHbNdQShXgKiHF1yemn1Bp3Mn1+dvLsQgusSQU
	 ZvwbhaCXe5brv7ukGAtlQKuOs7Krr9UN1E4oQkZ+hMsCTgEvLBevT2+srDAlkAAnbu
	 OWVM9j0Rbeme0SQBD4pDFiH7uKKLjsWsT4/EW3cnqp+BXiFkxZNvS2Vnb2hKJsu7W9
	 jr2nULUxZ2x+r3Flmp4KtQQA5e53uqlGTSQdKi6l2EpvPpN378vjom95ewkZsAjVUM
	 1M0TF4lkjzYZDyUpNga3ghpJongiUpEE51oUTmI57yWKgCRcsZyUe30UhPrXAfB2mt
	 fa+xOx8ktZipA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD63808236;
	Sat, 12 Dec 2026 17:00:45 +0000 (UTC)
Subject: Re: [GIT PULL] scheduler fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <ax0e36dzV-jdR-N7@gmail.com>
References: <ax0e36dzV-jdR-N7@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ax0e36dzV-jdR-N7@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-12
X-PR-Tracked-Commit-Id: da4a6f99fd04a91f5e27b829668a726df8bbf376
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 368c8aaaef5e76664339c54d364cd65e0a1970b0
Message-Id: <179709484424.1401694.11094363197389868017.pr-tracker-bot@kernel.org>
Date: Sat, 12 Dec 2026 17:00:44 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>, Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>, Shrikanth Hegde <sshegde@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 12 Dec 2026 11:15:59 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-12

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/368c8aaaef5e76664339c54d364cd65e0a1970b0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
