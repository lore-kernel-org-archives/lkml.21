Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419428;
	b=rHNqzyFEz3iu3mDjTqb8qG3zwpYE5PA6avuM0/l1njQQSMkm8wnCdJQjmyRUD0jl+6Tp
	 oX7Df8dorPZOx+Wk/+MPtcYPAHc3j6T6zZU6+R44+i/JKuJuZVc9y/NV02UuY3QILQfRv
	 SXKx63xca4D4MHxKlZYOCKe36Jsmu8Y0iJ0CV3Jnc8jr+q96ehx4yg4E4dpfikGtuG9AH
	 RiQ+r9G1fUPAyHSV+l25jcg0ClnkWoVDuuSTETfX6cGo4Ph9RZrEcsaeQ69Guiwg6araD
	 i9TW9tNCM1IS6/wEfnzYLndBb0TXGZ68a9sN110eaAypqGBM/24z4zHAhBRmY+mWiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419428;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bVMzKu5my7RCe+JTJkRmBiB6NDwzFStm7XpYiypjxA8=;
	b=nlG02WqtaAAfzUlYy8Dvx26CQT+9WiM63Pu9yu/zbd6A+z87JkRIvFEZ0rgX1nCpND16
	 w7L1bKfypDTX0S6aKxsDqe1mxK+SkkL5G8JWoBV+n7MIh2lG9cXKU3foAeaSXhkTeoDNC
	 8oi+8+KjSeSsNl54drwqCC+dl3uAePsTf1qoNcLuL3OIw/5iugr9eIWLhgCJjkDnDa/eT
	 N+gx7UF0svk4C4+143yugXIz8oni0RaRRxZR0ygt3HzC4pc16ytzL/VZA83TqtZubEbCe
	 ZQrmhm9/ybxDT5vJ+uj0HDFj1ErXWwuPtHF15qBfCyE475NSoDN8uxFzQp3J+6z/AQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hL5T7PYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CFE606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hL5T7PYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251CD1F00936;
	Fri,  4 Dec 2026 21:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419428;
	bh=bVMzKu5my7RCe+JTJkRmBiB6NDwzFStm7XpYiypjxA8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hL5T7PYb9sxTo7b9qlLO3sVVrnboiSNThhLkbzwN1YldNTw/Pw25S6pBpsnu5WtF+
	 Kdnx6gq8vkDmeoZOPo1peqBFYwgZ06RVPwn8rq2SDMk1pO9JF00nIUaR/XwWzq6cBi
	 y07qamxKhs9e5VLIl4lVfbPyP/Uh9YBKArx2AJQJh2Md1BrbBJYJRaWPMJhHQa/Ewz
	 tu7Zhwvpi1jgRhi/kvHP9T81Z6A4M0HvSdLdhPLIyCnN4WlFhmhv/tJt+yIzlzKDV3
	 mgc69Z4S81yhgR5iMl5rvg4DCuTPJoP5YPvNv+y9+q92sKV0PjVUcd6IEG6BehiHb6
	 8XQEWJqB8Fs3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC023808236;
	Fri,  4 Dec 2026 21:23:48 +0000 (UTC)
Subject: Re: [GIT PULL] arm64 fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <axMgXHk4Y71nBPvm@arm.com>
References: <axMgXHk4Y71nBPvm@arm.com>
X-PR-Tracked-List-Id: <linux-arm-kernel.lists.infradead.org>
X-PR-Tracked-Message-Id: <axMgXHk4Y71nBPvm@arm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux tags/arm64-fixes
X-PR-Tracked-Commit-Id: caf9636865a8d7ca367d119d68459fc20d627077
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4df3737acb8f5e3a8728d9669edfa0f738f7c05c
Message-Id: <179641942678.1896328.5549884801401216027.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 21:23:46 +0000
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 4 Dec 2026 20:19:40 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux tags/arm64-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4df3737acb8f5e3a8728d9669edfa0f738f7c05c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
