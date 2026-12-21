Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883422;
	b=ob7vlT/1xUFB00w6yFIMICvk0ICCsueTpGTJUw2cTWBrO8jMs72oqGsQuxP4zHVZj5J1
	 w969kJpqWR2fcPbsBjW8QPH1m2+ZjU2t/YNnRvW9o8+M5nEA5x5jF2SbDl16qTjyetbHy
	 fs/hCbiqTR4k1f1Gz7gMH6Td3o2pC6qvALo3HPL7z3QVMTVLI+05efWZpjMU9K2fdwotM
	 oMUWlQ8/Ns8K6Ltf6AQDwtbm+pFVwUaYeJcXA/7O/b3CmyqGxCCkc0Z2HWVXfeN13zcSG
	 jp5Wlh/+UZr79UxNu91qty+u+Z5mzKyDGQLW4s7LX5KhzFzj012moPJsjHNfKP27JAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883422;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=aUV0rkrPScTg8fHjz+IUzmEYt4BIwAtfeMsJWVhKm64=;
	b=wHQ9R82AOrlxUUMFZUZDWjhM0jqEaVTsV/OHsut1RAsnXnQx6k7zaU6WeWUijVQszSQv
	 Vjh1G/OAZTILioNzdo9ZfmA7kTU7ZUGKQZVn6Hf5RjYc4JULdfbXE7Ngv8ahnKDZX5ooh
	 gebeyVUQdPF1PYvJ9gDSy2iHqeiMWdiJmpYrJpCY4n3ULDXVqahJXLffWoH2WW8MnmxDV
	 el2f9JviDRJNhoDPrMzCapRK/RYaiolnQrNkBe2Dma9QIF5iW1VfW/jvOjAnl2y8r9jak
	 qIurRYY4fBIkxZZt/h7E5mSrh8d4CHm/UW6JdRyLoc5nGu7hyc8Ry2m1AMuYwJ+VGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlR7cCAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7548606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlR7cCAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80FCD1F000D9;
	Mon, 21 Dec 2026 20:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883422;
	bh=aUV0rkrPScTg8fHjz+IUzmEYt4BIwAtfeMsJWVhKm64=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jlR7cCAdmJaPQFzvFD81xBKXqpYU2zTxIGIOxpLO3xcmwDtCCF6SPD8ZFrR7Hmy8n
	 icocbCi9Y6Jo+E5pI1LK5hELyEHVX+CwPyFR76sR2h8JQiAkSbCP6190RUDdV2NEte
	 zvK9pqA1JKZ1A5VgMkCEqFFhhioBSYGcL2PcZCgCZtFbX/8iAm4TRdG7kBVnbWhPCy
	 HJl907O8YyllwkN2vSWyaRHaF82NXr3n/NveNvvDKX78VUshz/Ox2KbpK52q96ajiS
	 oKGh6/cKEIjEtxdz4w2qbojZkjtRL2A4r11b1cr6lQ2ZVMSnG/8B4DGgmghcFnYMa6
	 xyJV15uMQW86Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 723E23808236;
	Mon, 21 Dec 2026 20:03:42 +0000 (UTC)
Subject: Re: [GIT PULL] x86/apic for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219035620.GAayYAZMcGR85wWvq_@fat_crate.local>
References: <20261219035620.GAayYAZMcGR85wWvq_@fat_crate.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219035620.GAayYAZMcGR85wWvq_@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_apic_for_v7.5_rc1
X-PR-Tracked-Commit-Id: f8e3789db8f8d4214da7a3fdfd936d23a9aa582d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2f1bcb3d8ad2d1c316bb9c97d6f21ddcc3e7b949
Message-Id: <179788342113.374646.18151648570464035525.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:41 +0000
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

The pull request you sent on Fri, 18 Dec 2026 19:56:20 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_apic_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2f1bcb3d8ad2d1c316bb9c97d6f21ddcc3e7b949

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
