Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904540;
	b=uWApMbADeYy6p1/0u8yy8/XZLTBj2yqa4I3D3LjpaeHJtZtMRTRQGqx/NcPPbQK5rJwT
	 UCLp4phxplehzarzSp9b4KpEQonGlSQyN08OcIJpvwm41/n+qB16dEyLkrMLe1tJL7Bjy
	 JeUYylWjSJ2qvl6bF0ttiH6UDnP8SXz9/S1n3PNBG/xwtB/MPjN0imuSWVCl236FAgLja
	 p4L1sCtJ4EPfQt1j7fWSJV1hiVrEvJx9uXN0d5KwV8WGt8c62fWT16AzF2Nggu29LnOrs
	 oiOn5z7wuC3YdlBNjmWmWm9MwUDzKlqgCxdf9rwBD0vtJllMfEv0+f9UGtbmH0V0oEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904540;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bYwgSCXVgcgQ3el52MAcEBcfptkZOJ3MEXWPTnhbDA4=;
	b=vE3zi1W0HRqQJ0EeD0noC2paC76NQho8+pS4KGfpTk7Pk/wCvVGvFEbb2CbQIEiCQKAF
	 qYruxlVCncBB15LUACxL4kNxLWDknJFEPlwFK6VF/mVoec8wj0fk1Lg3HrtB6eMKYj+Yl
	 3D6EF6Vekz/77gmi1U5S9e7kzIfP5l4FFzMSu6IXa6bynPR9wXCE7/ssZ+qZE+z++jLgu
	 qlD0mqm2n/QT71leCML2IhFSYe5EuZPf6tbeHz1xquj6DJkrPysVCZSMnZK380GGSFuJK
	 eYQmR3tF2RlcN2nTCiXoVKq9MScojgJqycepOvUheLfzUgMPpLgU7KdpE0rHOG4Xgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba9iFlMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618D2606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba9iFlMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8881F000D9;
	Tue, 22 Dec 2026 01:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904540;
	bh=bYwgSCXVgcgQ3el52MAcEBcfptkZOJ3MEXWPTnhbDA4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ba9iFlMrRQGAAOUs3+/HquGVlmbmGibh8OGeMKa66YaIl20Wme0ZDTJbaaXcxHPE+
	 aTg/VZ53ia49RlDJM33xciAYQKobKTlRlVIPJHgnOkSm436L4/zEgWDGNmo4MPHHP/
	 e/s0pIU+ZNev6PFifSwaVwLAZ45xwvK8pBUl7nQ1Vs5K2NxeytRji+W1XIQMXS0kQD
	 JIR0DEnuWb0mjTw6YbUE6C/uoZbRFwAwtL7uY9h42nEjw39nAUh3M6GP1yRqJQijKP
	 i8L5LDlNd9rlI2eEowhQu71kUvc+wpfdWwLuzYN0F3eJV9HCDgtEpOBcBhfS37Awcf
	 z/0A2PPrVI8xw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BAE3808236;
	Tue, 22 Dec 2026 01:55:40 +0000 (UTC)
Subject: Re: [GIT PULL] regmap: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <179787762766.823803.16920833390627176564.b4-pr@b4>
References: <179787762766.823803.16920833390627176564.b4-pr@b4>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179787762766.823803.16920833390627176564.b4-pr@b4>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git tags/regmap-v7.5
X-PR-Tracked-Commit-Id: 91c93871bc4f958ad8b2d930d70d08c2fcc5c920
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f135a48307460a79f0df4da20144aef5a9e9b46f
Message-Id: <179790453886.532978.7808685695061375576.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:55:38 +0000
To: Mark Brown <broonie@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 18:27:07 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git tags/regmap-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f135a48307460a79f0df4da20144aef5a9e9b46f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
