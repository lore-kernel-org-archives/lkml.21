Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966635;
	b=rMM64MSxhzAX2osITKZpZhXzMnvCRVoOvWZ5FADz/AFIDZmk01Ek933pL7Bdoar9N8M3
	 i3N5A08i6L20kOdv3/eiMWXUM7s8lgHS71oYVvQgIGObiZ5jIIZbYc765lc0lvwIWJEB2
	 j/M/3W0H3zjKwhhsAsLcls/CSXxkJNoNikVjAZ9ck3YSp609He9FCFloexQSwlSTjAfTy
	 NPOTXCBrQ5mtvCYDLKKs1g8ekFEar3BRbpdAXNZ99em9q4vGALJx8zcf/rXMC7Ca7cXku
	 /jNbI3sD4OyzEEyg4STJb95rq3rHna5RMtAmZDLm7Fg+zNUlBDcWW5Rjh/moKr6l/wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966635;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=vEVc1wdTRl+XCMKLQYSYjY7+DCaeIbuHfh63ayLOBw0=;
	b=GZStOp4FxWLfPKv8JP57ap5pw0gJol2INPTWpkqFE1MBRYYF2YFyhGBeDcL1R3wk/sCH
	 QC4zgmsi8H6446cbXFH8koZqeNwYX5XAArmgnJ7Kalkp1q1rybCirZA+phamDBPYgHSky
	 guD/TJivuB3Ik2LTfZ49oIG03iBsDU9avVVRbAFxzsZc79FvFiK2SmzKxjRvMa05gb/I7
	 DcUsLF1FqPdrERErI2EfTi4yrSxZGGSjVwJgNew33efLsWWXNStwnxb5fQpFpdrSvEY4V
	 D7UImlHRROn7EOA+L4sMKE/22Tdj/vH87zgnoEbhZS3SXgZdDq31qroNiqYCSYaBiBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky6XUTQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2B7606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky6XUTQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6511F000D9;
	Tue, 22 Dec 2026 19:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966635;
	bh=vEVc1wdTRl+XCMKLQYSYjY7+DCaeIbuHfh63ayLOBw0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ky6XUTQHr1waav1i4nmqYJRt1K+U/LnB3wawt50Iok911Pa5ocWwjwZfWXDR3ewEg
	 plp/GCZ2qT5OEO4maiS/eySehRgBoeDLX46Joj5kEOQhjMmwy0s0rrvCsek6jtH9fM
	 esvv/W6JmPrzABgCk7ct/euHiINhCK+J96fCSIKk8/5Ng7ze022vXf8S1n2+1isTvB
	 DsWK2euppdFocBvEfV/yTVQ9ZInVNkZcuEZDZbTCvAOIcLi6xG8pnaiJLx7S0FTmKq
	 JDs8FZfMUFywk9t42iUMnGCBwZ3wVJl8VQyBc6+SuW7ePXLu1qZzO7qqG7Ao5r3bII
	 8L3EtdEFiQh9g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FDCE3808236;
	Tue, 22 Dec 2026 19:10:35 +0000 (UTC)
Subject: Re: [GIT PULL] RISC-V updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
References: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
X-PR-Tracked-List-Id: <linux-riscv.lists.infradead.org>
X-PR-Tracked-Message-Id: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.5-mw1
X-PR-Tracked-Commit-Id: 5789f030ad976beaa78f5231fca6a6c0409853ea
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ee89c1c96ab9e4ade25f92f28ea4ae87c3730d38
Message-Id: <179796663414.1112317.17229742416981260329.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:10:34 +0000
To: Paul Walmsley <pjw@kernel.org>
Cc: torvalds@linux-foundation.org, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 10:12:45 -0700 (MST):

> git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.5-mw1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ee89c1c96ab9e4ade25f92f28ea4ae87c3730d38

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
