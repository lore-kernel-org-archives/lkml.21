Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580834;
	b=xxiJ3PAqtkQ5GB06CeId0bBYgw9dYLymHJb/Gi/vjx88er08JQjKt1Br3K84GT8f6e1h
	 x/UoBJTWN1l2DSbHNSELIGXrwouKEig3Od7yMiXGWglJItIBHBe9XjA6o5IZ2KpGYy3oO
	 dHwEie0d9N+eKuAWDo2D2s0dgyus5S3ACmY4PsZDNnkkIxXZSz/gNKpPCGRjp/bMXYh00
	 n63PvYM7tkYtMMHOUUElHqJuqIq+c1MizCEgYh8aZ9/D2OwogdTlLI/Qadqq7o80BUHW7
	 oURch9d7vVcgRu5/Myi9brZkeM8Y4dbH8x83O//A3wuFAknMvY8Qc+koCJTn6V14kZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580834;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=X9tCHBqKPC/VvS/JBe32roPMMhjhL5LKPsx85HM2KNM=;
	b=1ixTPJ73giuI9AyeOeytXLw7oJ/Olpmu/njcrb8lDwGiWlTqlAQu9cOQen/R2vIw5jEv
	 vqOZY/IHSEACyXIMlkfF7HGhZFcVCSJmg9OR108g/xbGEVTmQN2iQ6UU+MM3N8UTKY3QX
	 eZVuEeJIw5m2xCTlWqH/yN+O7YOogX/VBGUzlXNUfAZ4HvZ4F4k9eqHy6RRTu+UvEklSS
	 O8J3gyB63jvcBAKPaTqXlEYhQSDgx3TPFt8lovflUX7GGYU6jCnoQJH5eMLr3uUNGkZ8h
	 MRCiPZb/1RGEU/DDfieUm2Xrn1ed8jhsrSpKHOLARUP9DHXjV/b6by6cewp3E5JDNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjuGLaQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4842606A686
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjuGLaQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C891F00A13;
	Sun,  6 Dec 2026 18:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580834;
	bh=X9tCHBqKPC/VvS/JBe32roPMMhjhL5LKPsx85HM2KNM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=cjuGLaQkmUjY0UrZWOPgVOpi66GAxE+qmmPcxDXschNVHu+KnhZr5DKSs9duNn+oA
	 P2x3Lei66MODH/FoF4TRx+v8ah8razHuk3PP7LsJA0ysW+m+PpHg0sQzZga3IwhQax
	 IFKwvsP4kFUuczrIRRF6TEjOr5AHadVResbeGeb840EygI5oTXmHzh/yhfGM8ZNFsj
	 dVQO6+QyUv//s3lT9Qi2MZZmZJjZH3UnM2PYVifr4e9bjIVkWQg2t2Od7m4vXZ7WDZ
	 DeMj+qckXLWdRqRumkx8MDvZjVCMYGADdNyWyRCRCG8khloLWp0W7JdtKZWdHXgGub
	 9zyx6VdNV4rHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AD13808236;
	Sun,  6 Dec 2026 18:13:54 +0000 (UTC)
Subject: Re: [GIT PULL] x86 fix
From: pr-tracker-bot@kernel.org
In-Reply-To: <axWf0AuF2i7KtprH@gmail.com>
References: <axWf0AuF2i7KtprH@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axWf0AuF2i7KtprH@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86-urgent-2026-12-06
X-PR-Tracked-Commit-Id: a7505e93b280feef120376e17e0c7fd2839c2f42
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
Message-Id: <179658083322.2707407.17832689668317800984.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 18:13:53 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, the arch/x86 maintainers <x86@kernel.org>, Peter Zijlstra <peterz@infradead.org>, "H. Peter Anvin" <hpa@zytor.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 6 Dec 2026 18:48:00 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86-urgent-2026-12-06

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/55b53566aca7ffffa2b0447ffc02e6b1dabca634

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
