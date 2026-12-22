Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966898;
	b=W02djg/8bNaHX2p7hT/C6N84+XdkIeoZPKhBKbjGo8AckxdJqs+lRKbJrt2YpHOBB9vo
	 e+W+xUbkJ/To29tr1lQbkNVsDxP1WJjraKhCy7tAWepljq9FPluu/xEjfCcpg+FzYWDC0
	 zm5LOSmpPokP+WfITO9ATowsQYacYyg3v69aWYOSxtaMlfCB9Hd4hwBQg91Q3LDNpis5T
	 D8am/45AArq9Y7t5Z6JU0rJqPjCMkIyrH6Ne2vxJajOxEdmKpE6vgSAs2cKSZpBRjoarQ
	 OK8QCXLd0y5eoO8TxmCWc/2i0hUrGQhNA56gNu4DWZiac49YVAXp8NfKkTrDXNqhO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966898;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pUkdrEPXQnrVeXlaOB6eteWXfDUvzsn8gmsSWYCjdO4=;
	b=4d3J3QcdEXVmLpa/qA4Ls9oESFDa8cyVzNQUlXHLWOxNtLm1IIwBa/PomkoHZv+H3NpV
	 wIJnqj5TWgnI0X3BCalvBxv0A3X4JWapG05C0yyOOssVdCSOV6P8t3Bvc1b8JSvpv21C6
	 lKeViqsP6r7i1rE1sjIBpU3B5cgVdFZhZuynf1/0zqEfAQ7aPG5lnKoG5r5dSXRWEr0vH
	 /4/2UojJ7Bc9+TdhbcIxmOjM5lrl63kF28gZXuTT4NLFPZhZbLgfqD+Of8q803XTENGgC
	 58MwLSTwu/Vm2CgLRcqNBUtY0FcQ1JQ+AGYZWnXFgZrSX0IILvpqTnrZDbkqudmN3yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWtvHpPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9147606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWtvHpPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66241F000DE;
	Tue, 22 Dec 2026 19:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966898;
	bh=pUkdrEPXQnrVeXlaOB6eteWXfDUvzsn8gmsSWYCjdO4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jWtvHpPM0h0CCbA6vAqcSx0ZypgfCWNhw8R6HsZYXZlNUyoUwdu75aSbC8mff8gX3
	 b0qZIHPJWcjYJ1uJmvym0a1/Z4V/cfZPVQzgZi0a+vGS2mkBTNhbpQ4EWOh4X360KC
	 mpjtTB02j5UR43AEKBH2izFwYXicjxfXXv/u+v+2HBS5I7DbwwK+vhykV0dtmGN462
	 4PDlIi8v+3T/sGjtRe73XJ4c5YVNEzNkS7cbaG1/ZjUqLBK8pLZAPV7UtqhKgjg5rJ
	 mNmkzrStRwvXRlBINBKzNFoj/tjkHCohGrUb2ZPP6WIYxC4ST0XeUSoIzUxYtRaWTH
	 F7KF7iLloei8g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBF73808236;
	Tue, 22 Dec 2026 19:14:58 +0000 (UTC)
Subject: Re: [GIT PULL] x86/mm for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261222163722.3466343-1-dave.hansen@linux.intel.com>
References: <20261222163722.3466343-1-dave.hansen@linux.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261222163722.3466343-1-dave.hansen@linux.intel.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_mm_for_7.5-rc1
X-PR-Tracked-Commit-Id: 76b8d9c0594c138fb9b10887a50b1834efa974f0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0f95ecafdcc6d55a6f22484a92be5c4ae30c6f03
Message-Id: <179796689715.1112317.2925847889315157797.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:14:57 +0000
To: Dave Hansen <dave.hansen@linux.intel.com>
Cc: torvalds@linux-foundation.org, x86@kernel.org, linux-kernel@vger.kernel.org, Dave Hansen <dave.hansen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 08:37:22 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_mm_for_7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0f95ecafdcc6d55a6f22484a92be5c4ae30c6f03

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
