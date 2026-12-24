Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080241;
	b=LYTExXrV59ZDspkH2PQ0u0ht21HErlmU2J7DOZFw/xPVeiAmTUO9PFHss2JYT8sQF/qb
	 R4qrCt/873eG1ibvrOwzUMgQJ9qHrctuSy7il3O/Sp4Sh08mM8syYhYsBIOGrvkfKcjCc
	 IY2lZyvwuX95AusHmHUjuo+oaWmRl6WKaCZGZK+tevOCz71g+5ttgr3ztdJoxDQCwkLBj
	 /hOm/sedFSluf6wiD5d1zRJxKXgoK4dtoxTg8Bta+r1NsiNpIC2zgE296xHPjWlliPM7E
	 q7FPATkA+kmXRQNH7g0Huz/KDgJrPvEoxMhtA/tBBLRB5E1fDIAf62ceKtCM80dbTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080241;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=GLjHzC22T4VK8PkrWmILRwIebE//Ns1HW14JGlSAva8=;
	b=cxu8qHbOeBBB9JeE6rQwmNEOxmni5vbNfPLv53ck4bIyqAFRsgARuEL867K4rVpsr1qQ
	 MrfxUWo9/Vg7dHun3Gb1AT3BnImxQSUiflH6Dq73IoRIFHOO96Xrykjqse2/XnKZnjboW
	 nNFIyeB6/2QPPXLMfoguM9bThtvw9WIbvfPJyHIG+4SahGuLiDTrf3LDoWjQeIfGufuxy
	 sjC98Gs4CeA9ovpZ7PDLzk8QGpBBV1RqPoyaDaYLBVU/Xkxhu5lk26rojWy90QbcLXZXX
	 DQ+tmfrxNm/pt+ZoeuC5qsB6swXbr8faqrKzd/RB1ajsLOubZiKezNyWNKPUPOSfWDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4rxmoSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6606D606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4rxmoSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B031F000E7;
	Thu, 24 Dec 2026 02:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080241;
	bh=GLjHzC22T4VK8PkrWmILRwIebE//Ns1HW14JGlSAva8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=H4rxmoSyG4QZ7GsxIxyZoh8i8acPDYXcxgrtNgQYIR893idz8mEBhu1HUupaj+x6V
	 IoJeJfOuY0D8yizatIiNCh6OeJy+L7p9Lx2SBteljVzNBs1EkollHqd0jUyaMopCbF
	 6/b4Uueuaf04a/goD2MTCYq7Cs8Tc4fF8bRjosb/f6wqc+HH6uMTtPuECy1pykzwXc
	 tbqv8zCSbFy7WdCojpS1ULvTO04arC2/ZCsZDW02bnNDvMFkCKWPtfx1vm+U08j9TS
	 KxLN9aSGdDA2Rgt6DXBxpIV3Ml4SoMxlsU+4R/+RfY4FHKPe6dJEDZhDCkXCmUe24j
	 4D97uD8qIUTvg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329E93808236;
	Thu, 24 Dec 2026 02:44:01 +0000 (UTC)
Subject: Re: [GIT pull] timers/nohz for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758939.2122741.16904698233162845708.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758939.2122741.16904698233162845708.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758939.2122741.16904698233162845708.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-nohz-2026-12-23
X-PR-Tracked-Commit-Id: d878cb9a8d623728ae575b5f269b3d754eed3624
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b245fb540850fad05dde8d900cddafb2d1736002
Message-Id: <179808023989.2115321.5957373550918713335.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:59 +0000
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

The pull request you sent on Thu, 24 Dec 2026 00:14:08 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-nohz-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b245fb540850fad05dde8d900cddafb2d1736002

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
