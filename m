Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897081;
	b=TCWAdBpqPO9GM+YsFRK+hRSsWZvLWxr6zF5AAxU7do+iQFXMgVf0Y437RZaFmdiruTrB
	 PMVNW6vge9dgMzHrE7b4aKLKq+WvB6MirnpZa8L+8JTH4tPNSrfFIsYbhfdMSu8lh0W6M
	 6U4ItwEGXDuughtHPFxu+umWzxZDGFhfL32x+mMR6SXyzQNZhjWkatpk8lShU4vcggky+
	 ejtmQyv167RRTYfRsTtPSwh9pMBah/eky2U5hwogfxs3eSZQ8Lx53TVAUNi4xsEhxyqbE
	 5h6HxBUO5kw3329sZj8LRgt42dHD4X8poJjBc/g30CQqIF+w9VviU9s3oYbAgHv8edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897081;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/2SwVJE7RXI3H5rgr4OH1B8IOhMYWoRx5Nu5um6a+00=;
	b=jEl9ml5lTaMDRsSfgnLuS35HNSFxa3xdaIx0NKk/ith2zQRbaZH80jVEnP1xse38U/Yq
	 2dZx1Zd6tGe90wmzCrqwxYzhTJN1wE771U5FKfXq03fTUxKpCyXUysKrMarwFn+PYkpfN
	 XmMsvyEHzjagGgNxtCXEcgblpQibaRG7XIDTqaF1RgtJlr8OdwSC0xDwmiqv+gEMOGHz+
	 8xYvZQlU0TofWxnPkeSxxuESb5rtryPOlZ2pPxEXmP6Nz6dK3T72Fj+00ez2tUQTg9s1S
	 g/kFqaSxs4NleEpJqRufpsEonzZCpM0J5vzXCfMRTtB6UKiH5CijTKwiAwJmOi2mwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2T+xDa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9511606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2T+xDa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843821F000DA;
	Mon, 21 Dec 2026 23:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897081;
	bh=/2SwVJE7RXI3H5rgr4OH1B8IOhMYWoRx5Nu5um6a+00=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=R2T+xDa+Hminm+BukvkFpmlf2HWvSuy8zsBNKnEqyiAw/qzT0eSX2wz+GSwpF5/9f
	 Czxo2V0VsXuHLV1YFZB4TBsC4fl1wTlter5jktjqS2FCRyd+L+5meegeHk6TqV32vc
	 ovl3W+ekSnw1umJIRSrCqwbbixel2n2Rh3MEz6H9hQo1CfvC3ss9BEmHLixxchNvUJ
	 iF/ta18+BLylCPWWIIVDYCf6U55VThAvKXdTwr7lPXVoCVay+/D/Q8CRFP5+PwxE87
	 pe1gZvwgH2x3oQAVO+LVZN+oIV1Nri9lJJ20K9DWz/o0ZCyFAEDOobZpgFXXznpc7g
	 Qlr3UtMeCBjyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6DA9C3809A0D;
	Mon, 21 Dec 2026 23:51:21 +0000 (UTC)
Subject: Re: [GIT PULL] m68k updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221100738.3168545-1-geert@kernel.org>
References: <20261221100738.3168545-1-geert@kernel.org>
X-PR-Tracked-List-Id: <linux-m68k.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221100738.3168545-1-geert@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68k.git m68k-for-v7.5-tag1
X-PR-Tracked-Commit-Id: d96ad826a0b38852a58642cb77b63eadabb564a2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7d501e849dab8724970e0d3a7c2e26a833d7f96f
Message-Id: <179789708020.470419.16934479683335375177.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:51:20 +0000
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Greg Ungerer <gerg@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 11:07:38 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68k.git m68k-for-v7.5-tag1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7d501e849dab8724970e0d3a7c2e26a833d7f96f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
