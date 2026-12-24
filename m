Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080227;
	b=r+n9sRgZ69D87xS03Kls9JhFdTSq7MBB5mHK4NctLjr3xw3sR6h19+Mrk+lBdSo1jLZD
	 E5omMvBpxjYbYzWgpx7hgYe6wUd2tAn4JBO9ig+c7DVtrHHfc4hxO8/FpQwMYfSWqM0Hj
	 PF/bfRhp7vu/sSPpZTZSWbOHHjy/0xQ4iBIsKFJEpkl1iSN2++LF7ragX+km6ii5PCiKj
	 ntDKkFop89qDn8GRl5zWLSeendBZPR+dB+EDXm95TSc5iA7PMR3KjqaRKOM+TLitApcCu
	 BoSznbWj3x/ja0rJ20MfC1wr2T3NZEXfrEzwRfArwThuHH5Cbr9iRCN4rzi6IH1B+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080227;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=zHkRC9XbPJkKevm2TWhKSMDF7ZAicTrUbEqV1TYFkrs=;
	b=ptD/03RvWMw68Tzcf7fwKQCbxRuvAUMeCKYGIPTV3C/TIlGX9Jzhs3BUAl+dzw/RLvUp
	 ASIhaCM+qxkq0vM9XMSVr8HU1xtkaVctpgdM94g6iQ7gKVjAqwxi53dEpOZWip1rhTNsF
	 0nIKTDgp0Ogadkglfev7hop7ZBYmkMmJNwnoZqzSVsHjJdMAtPL2HqAJLZiWChjSFF13U
	 k7LviZxB/jFUPyCijFx2uig4JSHNuPWM4ObjhBTXO9mkXJiNVnfOBnL69xLZmc0y24c0y
	 0XFN4D4+cI1y2vg8UMZhEOL3FTtRnNBPWdhAityFAtTO8ZmZJhug0YpAbJ1gkUTlC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvJe1Yf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEC8606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvJe1Yf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5001F000DD;
	Thu, 24 Dec 2026 02:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080227;
	bh=zHkRC9XbPJkKevm2TWhKSMDF7ZAicTrUbEqV1TYFkrs=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nvJe1Yf8BxchdZsFMVyh9VTUS2WLMzSJCYFaCbfC62AeqfvKht/oy83ysvrlDI2qy
	 iJy8gkfQQSY0FjNZZ2ud+6MDxS3Eo+jDIZAIm5Jba7jp10xa+sp08Tt/zzF7qUGovK
	 3FK6CftAkEPC2xly9gC1T7pwGMqbYV5gDUhBzhZ3PGO4FUrAdIjUa7tSjZVMonwLfW
	 n3jIpyeeM8nq32OnFhnQm+7p+cKMFQGOdCTN0JRPIFEsU8r7Ps/+ZizeL1JmytPm7k
	 jg6wzy9sWYLU4n27e+02FfEPh/7St1s5nvvvTgUSIcnFle/s9YRd4bh2k0Vf197vY7
	 EzCItlJrWlOvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB843808236;
	Thu, 24 Dec 2026 02:43:47 +0000 (UTC)
Subject: Re: [GIT pull] irq/drivers for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758333.2122741.4325115060667017018.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758333.2122741.4325115060667017018.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758333.2122741.4325115060667017018.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-drivers-2026-12-23
X-PR-Tracked-Commit-Id: c6fd6bc69baa589a5a13cc4c18202f78439e9895
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2908a1eb3b98dcbb5e41700e312ea9d8c6fcb9ca
Message-Id: <179808022588.2115321.9040182063792795467.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:45 +0000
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

The pull request you sent on Thu, 24 Dec 2026 00:13:45 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-drivers-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2908a1eb3b98dcbb5e41700e312ea9d8c6fcb9ca

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
