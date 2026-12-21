Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883427;
	b=5BKSNIAfXQQUnTdj2S8u12VPRXCVxJ9CjKv4HNsSJ1Wpmir5xqOsx1V53EPgwIzd6n6q
	 IcbwBL8dJZUzC+ix1LA3+MFYMJBH/KwjMyH6DgPCrAAZWkyaKFc7VE2wZvfa+185U6U5m
	 mNiUjZCQ4HNb+vuUS+yZlC936CoPdo8YIHkoRDatkiXhzCJ1nn6OmZycpUpT07gqTdAiO
	 8ZS5rsPZHYDeP1hfNJtmYCow+cLS5oXxi5HiV85LT7ewghsWgLr0Bg/RrfndpN4ggPxfP
	 8zuP5I746uuyHpd4aRYld7pRp/eE2U2E3PoKpDMMaWCov2lYZMcmfBUkJWDbyvt2GCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883427;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=6OXtQfWEL8/UrSdt4qtJaF12L1+jwqeYXbNeD5qn4cA=;
	b=kag3VUgxybv7XWZzXzrfZf3Q9o1eKnb8GZt0NL5z0MRwYtgOYnBm35+lXPTAlGEo6Ocf
	 JGphdrKhNduMocVUFx79dJ3Il6DVEX0EgrRxEwV8FpFnAwid8EWyOYD8FMVikOT1w4FB5
	 DGENDARwGirHlFjEBdLMWz++DDL8OiK+2jfIjXeKZ78wosMJwW5W2yG/9E0xa0q6LfOvE
	 I8VFStJjqzHiq3mWJ3xPxZdZ45YW9KvOHzLDHi4ZifimccJ0yayiVlYqSPkzseXlhGyTi
	 ZQNyyFwxiJ2zRtLFQMIrFgw2voA342AaDE4KKFoTdEzoApQUFhhhBDR/eLZYNn3DEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ermFUBes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B462606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ermFUBes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FDB1F000DC;
	Mon, 21 Dec 2026 20:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883426;
	bh=6OXtQfWEL8/UrSdt4qtJaF12L1+jwqeYXbNeD5qn4cA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ermFUBesqefBTtZaprhKP7sO4xfK772xkmnUUbbgOVUfVBzUp5xwG2U874ab5qQxi
	 swkcdXUv/IpMiU4xh3q0QQJ6uWIRWB7Gl3iT6x/YyNcf4iLUu3LNFMkkQoR9UffXhq
	 kxw7TMwtSA9SmiaOHEn9JSHLEPYlYAVw2a1p+bH37dO/+U4gSJ1LxaUs43ShrInfec
	 /gYH8veHaDcntjvKxd4iW/cno9Q0Id5Bq8oI/oHlSxGIuyljsJJCa9C3YG2W7zEHDl
	 AOXryOkbdnV54cur0PSGZSpQRwnY4RVizQc5RqRbKpIhHxqz2rzmyASTvQupIm9os3
	 Idog5QO75MnUw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB753808236;
	Mon, 21 Dec 2026 20:03:46 +0000 (UTC)
Subject: Re: [GIT PULL] x86/cache for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219053047.GAayYWh2dY9xpab8Su@fat_crate.local>
References: <20261219053047.GAayYWh2dY9xpab8Su@fat_crate.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219053047.GAayYWh2dY9xpab8Su@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cache_for_v7.5_rc1
X-PR-Tracked-Commit-Id: 4eda883fd24d2c663211d61c23f9daa8fc8ef98f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c0e09a0df28c2ae26a98a85cbe1e3c22e59fa7da
Message-Id: <179788342536.374646.5248915495280003278.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:45 +0000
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

The pull request you sent on Fri, 18 Dec 2026 21:30:47 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cache_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c0e09a0df28c2ae26a98a85cbe1e3c22e59fa7da

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
