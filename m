Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883442;
	b=SCg6KiIh2XolUGM1ycml7EG6Ew45jgeYKryF7sIWD9IkbKdsylJIFM+mnT950wBe6BMD
	 EiVM0sWCOoglxoiQKV9lnwTJgYs0t68/AOxLbsvMYBuMerbtH9So0EMoxj2WZY3Pggabt
	 o6/CLrelSmaPwUpUy3xmi3MGvl7SFV5cU4lxn1ivDqfeE7TIUws/Ce3zkZuMmnohFoQm4
	 6Ne+PtWe3MNSg+5QiBM4s14+z7M5ZmKZCodzjj2guWCtljXQO4ZTeNWR3OpkYr2AVHNJU
	 MJHbSPb63wKidNcDcvIJKkcLByhO+lM7rqMfNWrcVbH19gHgGi/Z2EVGuYpAkFkF/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883442;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=cmXQBZE0ZVUcIdwjK5kkT91SzxUL/DWtCs+XDIMsjpw=;
	b=WNDnXSBxAChOp3QiidKP7kLB1hAHK9qd3jSbJhZmxI+Co9nE0KyvcIED0c5Fgk9WX/cS
	 IjpnTQqP2oZg0JoXnidhTbYOKnp//4iX+yuZsYRVAA83xeoMH2vtMtKhltuD/gynMroY1
	 KrB5gXqj8jd2NLBt7B+loR15swB56Dl/FS6ZJH/uXZpkrDA6sQm4Uh3eo8ydtXZmFallT
	 Ie6hstMtgvn4T8aoMQH1Uu0hTfzaw5Df3ep1W4tRwQuN8pcVjuQ//6vNLasgz3+dgrJcA
	 G4ZN6IOpxDN07Yyl7HJDtrLq0xl63aQtZX9omZHLcVk6Lf0bdI5eJCPskSZVz7TFGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E5d/eKd4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8929606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5d/eKd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F1A1F000DA;
	Mon, 21 Dec 2026 20:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883442;
	bh=cmXQBZE0ZVUcIdwjK5kkT91SzxUL/DWtCs+XDIMsjpw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=E5d/eKd4yuhOxJ0qGPmyeH6pQjNl9+Sd0rmNL5ndcQiKSJ9A6QtCvcFNjAa30EXEO
	 gEO1GiqMDvxaIZCeF8sMBd0PK7Q0QrSGBZqJRHakwUZ/8ia+47H0VSE7nmoXUXRh4R
	 gt52ezcIoehtjfWdvB398lnpV7UAFtXEsSo9vRFTUM08bQLQXcVotGvbW26yIKtlN5
	 HaMi6q3+yha26HyGZvTzgN3aMKOlajmhrnkKt91yOXMUKBwpO0wmT2mPyxq5vLzFoV
	 ppqjuZ8qh5YWXVi7R0HcC4SSv/lxuutpJ2LKkvxiNJK9KlZH2KZt7DjNaY2IPkParY
	 x62KxIE2hlo1A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB553808236;
	Mon, 21 Dec 2026 20:04:02 +0000 (UTC)
Subject: Re: [GIT PULL] x86/cleanups for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219201258.GAayblSsDd4lEecHVu@fat_crate.local>
References: <20261219201258.GAayblSsDd4lEecHVu@fat_crate.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219201258.GAayblSsDd4lEecHVu@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cleanups_for_v7.5_rc1
X-PR-Tracked-Commit-Id: 57964216f9f6a61e4ce43f6826bb975c12cc3c87
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: db71363748ecd8e597e63e0ddd6557828434f3ef
Message-Id: <179788344134.374646.2708196414658564844.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:04:01 +0000
To: Borislav Petkov <bp@alien8.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 12:12:58 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cleanups_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/db71363748ecd8e597e63e0ddd6557828434f3ef

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
