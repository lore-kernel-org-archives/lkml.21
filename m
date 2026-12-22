Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966739;
	b=LzcGbr3OCDddDk6VumqpX5bl08qo1tuT6oV6fF051NkGlSymR+Ro2Ccz4Om789RwBG+M
	 snKzwtxN7aGO8TNwjoUJizYM85E8jmNkZw01E7bBHx5ZyyxlavEiYnBzF8iuFuZB9N5NV
	 il5e73yCBQdYYSOmlKlZEB+tnHLjJB8UrVSg1wdhcUo99l/zpMcUKyJrg/M5EuhkdH4y3
	 q3KfjieSPE2ZXyk57AwwYRQXvUCXUEk9HivgwLKn3BHOV9mXMZPzzCFRStMBRnchvJ0AR
	 5Z+2zrlDxX7lGS3nPkaPpFXMGndw3D29v70l4vksPI9EvrWEbm/wCCSDCL22ca5UfpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966739;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=xBdbgrLyWXe3nihb5m6w5d/TaKv7WHh7X+RWj6DSZF4=;
	b=39Wpq3zS8Cl02bD362rTNWQLrw/9dUgXNI21N2L7ko4EdYD5TdibKiXfxC4vE4KUJbAa
	 whONvAX7WVQYtmeP6bGMAGJYW+6x+AB2crI/DCwd8MWvYz03sKBvRaeHxduV3El1FKB7J
	 5Mw1l26FGiha9zuNF2H1sJ17ghrSrK1vfyL9c/pZkDbftbdu30eEjWy4NOWk3OPT5pns5
	 lKDKwZpJ2f4Kok+xSeZJ6L5hVsUdME2pIXk2MCFVN5LKd8pwHg/Wy4ocVyVzJPBPjdqtb
	 lhk7Q4wHzk/NMsPdgMVuWrMmzbB5nk8U1A+Unmkcfe7ANtfnBO2bBFgvKQNZo5/R/cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqHxiOat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C1B606A6A7;
	Tue, 22 Dec 2026 19:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqHxiOat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9381F000D9;
	Tue, 22 Dec 2026 19:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966739;
	bh=xBdbgrLyWXe3nihb5m6w5d/TaKv7WHh7X+RWj6DSZF4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GqHxiOatv3feGvoCoqZZpPlKoraD3odM6MqRj3BO6FPMzypWDGwP26v9+Rx34VSej
	 KeLTaMQnisnpczhpIW/fAGvO4ekMgd6yKDMLF1qsTEtzM/l3RlKppXb+VtWUOjSlO0
	 3rgLcki6fipcL07eeNCLvYWlPv2ExN4EPzMnpgKpA1j+W9ino6fclFyamHQ2YfN7E3
	 mnK3r0uCJxCP/Oy08v+Ti7XNgDaea+9jMCZDsGGyFbsPhEFQM3XWAPb92Ft5bGyoV7
	 noPBiOpOuIvmgR08uMlGN163hUVS6/5aJ+CqpcmezCoKNzCckTIXC1NQleEa0CFluu
	 yVagzaFrEWuwQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329E63808236;
	Tue, 22 Dec 2026 19:12:19 +0000 (UTC)
Subject: Re: [GIT PULL 3/5] soc: driver updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com> <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-drivers-7.5
X-PR-Tracked-Commit-Id: 68ab942374ed99a17bba38906cf993c8b5fc3013
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b4c988386be9c4d19ff2c806f54e3835215c65b3
Message-Id: <179796673791.1112317.13385020898841184336.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:17 +0000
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

The pull request you sent on Tue, 22 Dec 2026 18:03:08 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-drivers-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b4c988386be9c4d19ff2c806f54e3835215c65b3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
