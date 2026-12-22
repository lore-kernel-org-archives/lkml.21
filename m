Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959745;
	b=F9BAwbj+BAD47vBI9EguYv/4s7kGa3a0e+YP2/ILi/P894Sg8561K4RHk6eQIzPy4sGr
	 GGDSiZ4ag/gA9BdbRvXNV/55vxO1lWFt7M1UVA6x5wQVreWLJwD6gx143IdtNFIkNx2iF
	 3ePUv29nues6Nij1G+PWQTqlFNcCszPSzW0TKXW13TsH0JIxqjMA7hyPJmY4Lvsc3EHKJ
	 b65d5ALRLnGJWrOrasw1NJKxrkE6Iia8CGsRGQU/NtN1qgupwt9E7atNL70+K76sYzXU0
	 hCIltmeQMn3eEOJmfxM6mhPQwTzONqg9juw1v2qW3nl4YSqdaO3js2oVPv5uOmeUFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959745;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=FLIqMuSIKAFVs3t6lCTEBTmsaLkEvFOOgkHaMq736so=;
	b=OLyY7mNMEQuSC4o6GDoSwaBSYDJOb08PieTvSjTn4y6tY4ZMzcdxp/M/VG+VjiC5zpMi
	 bxrUD6ROepdGbx4Vwu4FIZx8hgb4w6eiqvW//WM94TGDK+SICEZ/uHvnMT8j//h60Bslk
	 LCeA3/U11NQ6lj0B0WgDrQ6YYQ6J7YJgpWjF8DBxLd2DnqJ8jX8ho0kLhtZsQ2lLadFA8
	 gwPVTjBf4wjqVCyMgIEozzCrM7yAeYccR9dkBNnhqqsse9hDKWiQHti+0Zmy3+DnoQUec
	 FaZpEA7KgBQqB7w8mWN+r12wtxtDVJ/dqBGrFhn2PLx1E86hkuOYW4rQBkM9dV0b0mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGqPcTPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3C4606A31A;
	Tue, 22 Dec 2026 17:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGqPcTPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B783D1F000D9;
	Tue, 22 Dec 2026 17:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959745;
	bh=FLIqMuSIKAFVs3t6lCTEBTmsaLkEvFOOgkHaMq736so=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UGqPcTPr4Ad+v5qEgePKRGNm7H2rNALCItNLwkJA5cA76fwiPVrxm1eolo3LOwptb
	 uuYj1afNsoxOYLWNA57rhICK67mjIWDvNldnD5/EWQnAUKrcZGB2rxGR7BVqlrL9qR
	 b72GdSWGgudRxmB7mauJ7lV3qKnAj+fdoyaFIA/7X0cwZzsRvt9nJjOPL5IPjAUDY+
	 6n986UUxaedEIVwWLWcwMmXjj04JFgfFHMHWJnQg6xNDAKTAoLEmxW6X8IPXrOjIM6
	 oIdex3oTproxmpvYEU3+XHTiDEYvmFY9UaX5vZkFc2XFJgbZ061Gq+K1bz4ukionUa
	 YGXc6bS3mO6FA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBC43808236;
	Tue, 22 Dec 2026 17:15:45 +0000 (UTC)
Subject: Re: [GIT PULL] Networking for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220222308.3384451-1-kuba@kernel.org>
References: <20261220222308.3384451-1-kuba@kernel.org>
X-PR-Tracked-List-Id: <netdev.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220222308.3384451-1-kuba@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git tags/net-next-7.5
X-PR-Tracked-Commit-Id: 73726e7bf8e67ff0c71e4034a23d16afb6412304
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d24a68d5c00ee1f25656a93ce21439f8d5b9f690
Message-Id: <179795974429.963899.11387830987306762652.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 17:15:44 +0000
To: Jakub Kicinski <kuba@kernel.org>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 14:23:08 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git tags/net-next-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d24a68d5c00ee1f25656a93ce21439f8d5b9f690

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
