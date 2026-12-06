Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580832;
	b=mU+TTh0TIAe5ZMCCWwARaHgzbXOzFluG21oDlcnjuqOzJ38kz1J81RJJE7AyCIHj52Cu
	 RAqaDWFojb4YJ0FCW+S1BZaOeZXtc7OpagyzWSDn38KlJ1jpacKsTJCogFURavYz1L6nK
	 j0H9UGuglrT4VkP+qyBRV9bzvJ5oHjSOiO82+Y4MGZPuPV4RjmAfyhDVbqB+QMFUgCRoK
	 GkQU+UWiLdfJdEuV3IZyj0NNkK5xG7rakUERxyMBcfJ9exuIP3hIPBdTS3g+IUBElhwzf
	 TmiyvjwcC+MCMwYtbE0oSSb/omUdC9dDSqynT9mQa6cnlUZnQ1RI8g/wQZhq4Ch3Zmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580832;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=rabALxzVBtnoM3xq17BHQHB+I/+oozQMZyOiIYK2T2Q=;
	b=iRklb5FPrnIFL+E/3TJAObfn0Fd1b3E1K5L+POCRo8PrxAtBOTmuda9GS/mxMp4jx1lJ
	 675zYJQTo8R0RqOx0DB7qa9BRcF0L2gtt21UObBFgVzpQqhKjQR9NT6WkgdcBHaRJq4Kf
	 3LXWsdB9YEJsrQaC7PWz5uA+tzQdGFYz9RAFYN6kF7n7d3ILgGXTeu53JSyV6IZhcLvF6
	 GYnp08tiiF8Poome7IbWjVjb64zVeK4X/N89RCmeHKu/hhFfQGeNPxDe1i/Hd8gCdYRd6
	 kFTAq/uDRca2ynvnunH+R/zFBfGUxxEMC93aSJp6zvDUGICZHy6JX0KM1WKfGybnQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4jg4MMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C55606A33E
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4jg4MMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16ED1F00A14;
	Sun,  6 Dec 2026 18:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580832;
	bh=rabALxzVBtnoM3xq17BHQHB+I/+oozQMZyOiIYK2T2Q=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=c4jg4MMtfSGJdCcG2Y57Xlxs6mvReXHuCHfI7x++NWRx13RBjvj+fYXug/lN+faJo
	 KlcNLmh3Rv5G706+CoAls8jC1Gb8MpcCgwxIC9XTjEbJiWHv66xSDrx3aACcYjve2t
	 ilzS+YF2vbcGq4iz4JSpe2wAMJTR+5pkNHJ0a9m/iJ98VT5VojVWOmkKmxoxvlB/Jt
	 Tp0cEzJWBypaMO6s/TpxQAZgOA1tcymryu8jP0dmf7nJ4WVVhylfLxEUl+RZFWIW6O
	 bTpis2ek24TSH6ALt8jqmwES1GMH1HZso7qbl9pQgSgifWNbduAizPAoRzOJeufupi
	 q9gJyuKQuov5A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AEC3808236;
	Sun,  6 Dec 2026 18:13:52 +0000 (UTC)
Subject: Re: [GIT PULL] scheduler fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <axWe1AH5Ww7UEtHr@gmail.com>
References: <axWe1AH5Ww7UEtHr@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axWe1AH5Ww7UEtHr@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-06
X-PR-Tracked-Commit-Id: c1fd8d5070db39f6c222ca2c06235313fc972c55
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: bb8d40b86d3f662f4ada53fcc36853d0f879821a
Message-Id: <179658083122.2707407.5906189746722839857.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 18:13:51 +0000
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

The pull request you sent on Sun, 6 Dec 2026 18:43:48 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-06

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/bb8d40b86d3f662f4ada53fcc36853d0f879821a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
