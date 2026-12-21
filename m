Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883446;
	b=W0brJ+tq6853Z235sFaj6sLt0aokhj+YXh9mWQiEmEtLQLI/8VxLQHrpFSM4Zqxg4HON
	 FIYPj0Bk8YuahosOZ+lj3NSpwGyr10h8cPMHvI5Ltv/uvkw1vodNyYZcTA/sjq6fP6OFT
	 26fhH8tyqHR1jPHkxYEK83sDDjYU2Iem7pL6kypnDL5cge1eFU7HwO/XEFNVVuFoZ18Ju
	 k4YTJJSViep1in37ygieBynryYIhZuGYtpSGjQ0A6XVNtGBerjf1LFV5AJYJsBaVYv/v4
	 BLYIIjGATyb43y/jzXTN2NVk4A18cSsxml3ow2TOt3vgqIAuoGyYtx0nFnLl2I7ubKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883446;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=QtaF3IxuH8eRfHAgPsnvMxsi/0ukoPos26lGs+DTTWg=;
	b=j5vSmxt7T+rGizF3BX5WZr1tbDz73j+WyQahcMaC8gXERpWSl8FKWgUGQcSV6ytLklIi
	 /9ZkoWyZvQxMLgYlpETvJtDVYZJLHO3U9cOG6iJlG557R+zLHLIBzYkh3lRCunEM1nh4Y
	 Bg3Tp/Qg6hxedqP4e+rv/8B4FoHuwoQhzq3M+bwqR56pYrgWmWAJUn4v1DXpC4Hdmr820
	 Pwaq8Gz5gYN6Ph/FTKCN0CRznP7oGYRj0jeN7UfX56RV8QjqB0Pv+sHgh570X7+a+DpFV
	 7dGCxoYYRS8xYeTbXZuJEhLx6SmBwz4G55IZM5xPuNpebRu3U9Bb2NWyDz9q0RKcQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6ObNlpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ACC606A687
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6ObNlpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CDEA1F000DC;
	Mon, 21 Dec 2026 20:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883445;
	bh=QtaF3IxuH8eRfHAgPsnvMxsi/0ukoPos26lGs+DTTWg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=m6ObNlpV6331Wdhmmsb3mpvIiWmZ+qvEMojEIkdmOe1EUo/48xwUpTosqCPbErpMv
	 nq48XPf/5cqY+1CJzP2Pq78bJFmMMHOMl7NZUw6JGPuu2YNfOOTD8B0VCFmgp94RP5
	 kne9UMAweOI/gYekLI/fIwV/uUrEnv3us5kyC1cS1+EDQaRDTZ21uI0+IJ94RxRTCA
	 6Lcri/xphbMV0E5FnSXz+WShOUz3qlLatucOVQHMeL8f85hR0UMw/7+erJlhLx5+4P
	 AZ9h89OUcooXaeJ9YQ/41bJj4A4VZJ3wWD1gouzCzDUix29jWJeGCf9M357F36tol7
	 uGt/xgEgJ0dcQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB423808236;
	Mon, 21 Dec 2026 20:04:05 +0000 (UTC)
Subject: Re: [GIT PULL] x86/misc for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219235127.GAaycYf_LFqdRROoJ4@fat_crate.local>
References: <20261219235127.GAaycYf_LFqdRROoJ4@fat_crate.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219235127.GAaycYf_LFqdRROoJ4@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_misc_for_v7.5_rc1
X-PR-Tracked-Commit-Id: 8ef08ee1b5d1ad2ccbeaf50e12265c2a04915903
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d68ef161f71ea43973d454a2003879e4b7cb1117
Message-Id: <179788344402.374646.13163221447799564131.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:04:04 +0000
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

The pull request you sent on Sat, 19 Dec 2026 15:51:27 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_misc_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d68ef161f71ea43973d454a2003879e4b7cb1117

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
