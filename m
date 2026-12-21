Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883025;
	b=n7AmMNT1+mIhmW3B4JwCjlqTZBPQaG0Kik+kQC+WMjVbiNFoxvnZAckPP+KVUw6mGJyq
	 Xp3PKlEdJzqBJIQ6axCguF7MADPkMYZya72ykxlk8dFMzDzZriBAK6g7qAFoH1ZBoOyYN
	 ts59pWnNspolRFpH/+qOgOM9giwzrAOND38QjIvPyUsFR59fpipHeVicsStZD5FDlH5LQ
	 Jpa5AD9S4fN3JrEdokbtBvSxbkSmmcmf3ZcKFM682HBgJ88UnJIz4Jjm6XkY80kl+wHVW
	 NftNGpc7WygNtH8tnoLLUNPckTmfCpRcdA4K6AOYNPc46QaKHGuxPqA5154PSRWQbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883025;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/YiW+mD5/Zx2WICwXguR6k1FXDi0WLkWoZxEmE3PVqA=;
	b=c7FYrd72vN+AawPCyv1WrOI1wd/c4AW6w3rnbiwprGCdzIX7CfAqzS1uJz8XqiiVaa70
	 zsW+ViPeXdbY8AnUiBOQE5yfaqR4Eh/T5WKfTy8WuJdYX9iEpY8399afMC9bhBKgwxU3W
	 pLFwiE+em2tJ6+r4E/B6DofNPr+C/WRXgNgcCGx2tFe3zR9ScyqhcqG7wsSQDuiWpHkbj
	 IJItvrpfW+PFpcYSR1w+YqiMs5i3YbJKl7SaDJa6+ylTcp/bfOoHgQk1Q25DCXYy2wuaD
	 j+mjHQWJULuA/Lqxa8WpexkwJqU4CAo5SX2sPV6e2ScqlhFp7sJ+E6nK0HG9GxxkXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPaagU3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6F2606A31A;
	Mon, 21 Dec 2026 19:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPaagU3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4BC1F000D9;
	Mon, 21 Dec 2026 19:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883025;
	bh=/YiW+mD5/Zx2WICwXguR6k1FXDi0WLkWoZxEmE3PVqA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UPaagU3jCMxy3n46eTU8MkNx6x4Y4eDjBeeXztQYJVuTY8JAtj8vdUd37qnKB8dpn
	 0XuNBt4FzkVrIzkUx5VixchHEY3znDphUnVATyNZW1J6eK12EGnzN3fKAr9+xFV7Qf
	 A9X7WjF6H1jJ29/tRI47PVFkGyy9eMWZgkQaCrPH85xHNyP85ChLXFKNpl/p6f+SHn
	 umg9/pUYRFGra2ZHHyeMnCU63NF4hyNY7ZyLAnboWJhBgCzyvdzo8uesT/bqIXC6p+
	 z2IxeO8GSs4eqrxEHBiiCX8D4d0pGu8QVlYwk/T8BKpyjfnJ7mqq/C2IuWBnGr7d5g
	 N/qMJgGN6SFrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32DEF3808236;
	Mon, 21 Dec 2026 19:57:05 +0000 (UTC)
Subject: Re: [GIT PULL] EDAC updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219032002.GAayX34hh9u4uAZUVj@fat_crate.local>
References: <20261219032002.GAayX34hh9u4uAZUVj@fat_crate.local>
X-PR-Tracked-List-Id: <linux-edac.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219032002.GAayX34hh9u4uAZUVj@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/ras/ras.git tags/edac_updates_for_v7.5_rc1
X-PR-Tracked-Commit-Id: 411645b950c2b4477cef07946332083a157c1285
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: fdda443509d617e793d6f98247b764e1e84e6969
Message-Id: <179788302393.369345.6920979507808136560.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 19:57:03 +0000
To: Borislav Petkov <bp@alien8.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-edac <linux-edac@vger.kernel.org>, lkml <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 19:20:02 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/ras/ras.git tags/edac_updates_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/fdda443509d617e793d6f98247b764e1e84e6969

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
