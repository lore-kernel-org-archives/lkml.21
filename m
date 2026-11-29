Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991239;
	b=qzbq+P/iq4edN7hi+Qre0sp+PmEURn3Nd+BV7A/ChfC1sWWeWOL4ceJCalUNZji9DWO1
	 FdB82RwsBbvgm149h8GpTwUXyDsAJlKprfZyWZXB/m9N4b+oRb7E+t7aSpcGX8VuLGhEB
	 b8qKgxWT1UG8+hvS+FhMRqmUG/VgHMHKYRu4tkx5KsJJbswXLWKJxOvO3pK2bZon6dGnk
	 ybi0h7aV4MhaaW7x14leZGLCbDy4hpAXZyGcwkcLDWl9vG9y1ILIcW/S/sMN1q8rKjEdX
	 YL1udadZ5qlcj8P7+oDABRfhDGJD+fUYEaMsfgrwWFGEqRyjboHsRSZ1lFKmwP94Q6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991239;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=RBW/neH+Bk3lqHC0zJkdiHuUOTqmIM1H7FbOsVqczks=;
	b=uJ4Z/2wZPH37eBU1tDvfu0HMoJCM1NTEBs8BO5oflFcSXN2Yp2TiFdU3yQjCTlNcGzay
	 uQlxDlmRL85E+m0xrj0AjE23QOiRC2tcFKmFNfXinSTyzLO98CTRiR9gP5PK6LzOdB8eS
	 W2oicOPEY6/V83gEg69shey9N3UVWB/tsyx+kYY+chLyruhDeHp+rUNaQta6+Hg9itMwI
	 p35BxBvrY0Y6WK9QrTVUBnAp16M72yCc2016otkS+8B3rGhzuccreEP38kMv2c2J5VUEo
	 /IdA3by9lVqTdoPFDBSY18+4q+AHO8/5xAaS1GgZ9Gu3g2Jj/j9NpMGuUTlVjgRsDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRSiGdWA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C59606A31C;
	Sun, 29 Nov 2026 22:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRSiGdWA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A1B1F00897;
	Sun, 29 Nov 2026 22:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991238;
	bh=RBW/neH+Bk3lqHC0zJkdiHuUOTqmIM1H7FbOsVqczks=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GRSiGdWANbjzsr/Xc0VGW6trxxuYnmXx6hWWjPUPbZKvnYHZGPJECrb17DY8FDUVq
	 edljxLRDVT4HoXEm8e/y+mWQd3Pu4zlnFXtTKwINkP7mxtai+Ez3mgHXVQho9WNEzU
	 yLg91tnDe1JZTlXf29vUBHxHmG4qiiMFMbHc1R2/+G82jGo0W3QtwQMYpzyiFdw/mV
	 nSZyT9mCD1bJAlaaGMS6/0O+YHuTqP5fd/gZs27lf/8jUCfjVXyX0ObeXQL2FN4BLs
	 yzKzoYx3yqjKJRM0nRy3Nig6qCzIA/Uaz88Y+r8mVNMTWian9lzGxpNW2+dT3stNsx
	 XCoLjMJx75GgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA6E392E9ED;
	Sun, 29 Nov 2026 22:27:18 +0000 (UTC)
Subject: Re: [GIT PULL] EDAC urgent for v7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261129194736.GAawyBWJc0eugiHAJd@fat_crate.local>
References: <20261129194736.GAawyBWJc0eugiHAJd@fat_crate.local>
X-PR-Tracked-List-Id: <linux-edac.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261129194736.GAawyBWJc0eugiHAJd@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/ras/ras.git tags/edac_urgent_for_v7.4_rc5
X-PR-Tracked-Commit-Id: a95cfe28d0d96b68826498aab90e494b9f6bd22c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2dc1ae5b46584a151fcfda5699e76bf7f6fc577f
Message-Id: <179599123714.2457256.12183428003302224276.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 22:27:17 +0000
To: Borislav Petkov <bp@alien8.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-edac <linux-edac@vger.kernel.org>, lkml <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 11:47:36 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/ras/ras.git tags/edac_urgent_for_v7.4_rc5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2dc1ae5b46584a151fcfda5699e76bf7f6fc577f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
