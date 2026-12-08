Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753289;
	b=jB4zUTImIHJr5zP5F2IrZZum6Ih4jGdmxUtbK/XM68fyzBjnv8jGZxFX/HcIoYoRLZvI
	 IUYqrBPZN5KGNKTA4bcmhItzg9EJO+IzDLbI8vFZZ7IRBxfDOtHizh8zfe99MCwMCoRzJ
	 7XUNz4fFa/Av5I0RTz5wXXxVkfp4s215rQa5iwuyAY5lUjUwyGISTzE9d/EZYPCw4Sb+f
	 v5yE407MhaEbeRHBYKwEEte18mlQMtOGPZ45nOOHwFLtswOlZ4tUNBt9dq5BMkNEmsfmj
	 RkexphX+1FW2kJwkkL6fXPWP+8Uxx+PpqmXkI8ebLVAnstRbMoqsH4QmgrVXTla0Z7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753289;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=0I+hNkG+Y/6tk1NLZTgVeqOoz/JH8uT/y2Hz/Ic2KzI=;
	b=VHYHs8RLmOV0+d4ha507LeiM+0Sjz/771Jah0i8ys0dlEqlSx2iwZ/DZdmPmRDopdLsv
	 sXMh+5+jdvmw8c5C8qrCwFlpKqjUBdSCNHeDHQFjd7NIqX4j61xJa1V7VuqNelf2Qgixf
	 Wy7n2+VOzVkVRno7FaN8NthV/N/LH8LZi/sSVN0k/hOq7G8ofDZcwaH9T72KjxdlKhAnO
	 3v5XV0jc1BbDBeAX6zELVr/mzYTq1R/WhXW7AsWheCr7QXYVROMJcQj9Szf2s+6OELxHT
	 BuZeH1G6tIYnIKgPdGn1Ms6JQGrPBrhnbWrnq1SvwZHW8wNL8u/GoYlV8R21UhWnYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6eAgLAf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC01606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6eAgLAf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C2F1F00936;
	Tue,  8 Dec 2026 18:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753289;
	bh=0I+hNkG+Y/6tk1NLZTgVeqOoz/JH8uT/y2Hz/Ic2KzI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=X6eAgLAfpZMQ32xgxew4u92N2/DrSX45qjOHW7xkQNWlF4MOiziqLuuPipzWm0upd
	 3oh006qnd4iCVs2Xavgknbyyq8w4G9trxlV5Y2kKkNqWSMXu/CkfKO/2CUTLsWGmN0
	 LoIZLZcSfkKEU9BQjCGqu3cdz9yc2e5OnPxIGxzwxXqmUCX7O8oA4NnbEIsRpXCbte
	 BjayWF/04eOkZgW7aPYSdkUUTwReq33QElBqvKoLA706RRfDbN2PRTuSZjJMGFqyVB
	 rjMvh+bUjax0x85/t+jZqNR1zcAUFunD/LzatOmNc0O/gbGuaIE+EGblVPI2VCkH5q
	 WvI0EfJTckOHA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 981C43808236;
	Tue,  8 Dec 2026 18:08:09 +0000 (UTC)
Subject: Re: [GIT PULL] erofs fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
References: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
X-PR-Tracked-List-Id: <linux-erofs.lists.ozlabs.org>
X-PR-Tracked-Message-Id: <axgfFkz-mg9GV8xo@XiangdeMacBook-Pro.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.4-rc7-fixes
X-PR-Tracked-Commit-Id: c9f1f6a547f699016bbe3425ea34828b042139c7
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a881f0a88e12fc971c84ea699875540ecc3681e0
Message-Id: <179675328811.1362879.3733396142258122166.pr-tracker-bot@kernel.org>
Date: Tue, 08 Dec 2026 18:08:08 +0000
To: Gao Xiang <xiang@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 8 Dec 2026 16:15:34 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.4-rc7-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a881f0a88e12fc971c84ea699875540ecc3681e0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
