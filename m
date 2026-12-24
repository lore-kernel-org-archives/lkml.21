Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080230;
	b=TR++fppc9ug7DT5qaxRqBAdB5kU2o6y4nTul+6PcZTW0tyyOrWZUQ4bGakJbtOZdbYM3
	 ooPheWZDTTJUuiP3XgFT9VYW3+71FdzBjwf+Yf8KHt/nZ2KHEu5G/WEqyCwCxbqfV0vX8
	 a5xh9jPWI9YGlTwMCNYmUz9wHOVPxUdzGzmSn3YPMHvQg+RxJduMJ64JWmNeuzmCzWThv
	 0XSfnslviGtOGMdwwjNRVhY/a3nvTJL9FREi+VCz5TCppUAdSZAdiRhcmN9iPEBTk4D4B
	 TsV3E0cka2hjCssKQi1UnRN/MMyRGZLrHZ0FddvU1a5kNJRXqP+jtflw9kDl/1tlLsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080230;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=i+/oqgi/ax/0eqmBX7pPfe1mbn+he1IUhL4pecdEOOU=;
	b=sld+qYpv9nHadHEvcaeDap4ktzrCOwMwBHGzjfy7kHPdcbYpaEW0cveea8FUVTd4ICCJ
	 7LfrGcFZPHm9B3+IQ2/lKyhQPsVpxCQw7cd9IL5RhzutAT0VU/6RDZHjtCPwbsObuXKKo
	 1KVfo/nPfztYnZSGUK/1e42CqvhxXPY8SJoV0Clx6GjTwSQQJ0ClYvJm4z3u472s+VH0u
	 0k0wPiGu2WK9UrRWL4034zGHFUb+d/fZHc1q1RSCEwH0os+m6xIdumAWMmT/rMHM+rm4A
	 7lkWMx3aVhapL/dlUslLmFXc1gVWT/qL9D3h5vwZMJeBWI36pjOpHNDUL7sWjUBvPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXeFK1Ih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDAD606A338
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXeFK1Ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8151F000DE;
	Thu, 24 Dec 2026 02:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080230;
	bh=i+/oqgi/ax/0eqmBX7pPfe1mbn+he1IUhL4pecdEOOU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MXeFK1IhTkM97a7GB7sOwfBuiMFdK1J+kUz0VO2mcvIeeKnjda7/ktOWyo5Vu5O/D
	 KpXCclGgRP77V8WGXnrLVzip5gd4326Re5KoZw0gSxzGeomEZWtbE3xh+mlOH22l7U
	 Xvp8HYEu5qr44u7xu4e/jORPsX6FCYF9bY0V6x/MpRNfhseMurtyDOoCUniS0oHjaz
	 CActE1xO2/3dqg9DVDvPygzYEpO/d1QokjFDzHy+nBXLzxw+wMDDLfcUbNNnuCw/yR
	 vLczJGW6YNJWqbJQbxvzcrubUWC4QzrIvP52+NSI0mh6zoKJ4c4I1UfWEGEkNLCX3b
	 DiXny0JR4+9Fg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32ED4380823D;
	Thu, 24 Dec 2026 02:43:50 +0000 (UTC)
Subject: Re: [GIT pull] irq/msi for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758454.2122741.3428223930406340557.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758454.2122741.3428223930406340557.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758454.2122741.3428223930406340557.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-msi-2026-12-23
X-PR-Tracked-Commit-Id: fd2c105d0347f2f06959123106160d25929a9289
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ace23c2e3737873f53407ab49b34d6b8d88084c8
Message-Id: <179808022889.2115321.2391191728135254192.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:48 +0000
To: Thomas Gleixner <tglx@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 00:13:50 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-msi-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ace23c2e3737873f53407ab49b34d6b8d88084c8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
