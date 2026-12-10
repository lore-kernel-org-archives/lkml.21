Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862829;
	b=IKWMpwwRpW6S+oc0UmSWHW3kOl6+iArQ/lEP34awRw14DAj3l6z2yi9po/XOeOj8RD72
	 zqF7HfyAjKsNJPiIRarPDgcZf5/iQPp30l6OpINzF4tmrRidlrGGbbwQN97cfI9icrUYZ
	 j44qQiFh4d+dzslwqP/OCJy2R0ObNaVxUZ8nZ+heImn64mR0ivkhsJNiK2O1fIoNA9oN2
	 uuqQECcGsuq0XnZnuJ/8BK7QRfhrevByaV/3eTJ8akaVtvp3kHTGuA73AOO7bX1TToNHa
	 5d35Ym1rzE6Qbj3Oa8w0E7jMSNeQAj2Y4EPs6l8Q7SARDtL14po2hZ2CM0l05BmxsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862829;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Em4Hoi7t/iLP2w7wVU7qevZLNVMfCSu+WR4Qn5gh+aw=;
	b=r4NJVqjd19956CaGqEODpqdNipTCt/ZjXMPha13U9y2uOih7xD8/B0pCIzdLzvPTwhar
	 UwhklkLVgZAth+gkcObuq7oMpdLbDWr/kLWJ/dqEWDV7wbaFawZU35YpAKkX2fw5suZe5
	 fbRPb6FFVE8FPVp0f2CtyqHbOLW/JTWiH1JbckFaQoimS8RAY1GaMtPlAJ+Qyd1CZxjf7
	 v5CmbyaMOJTckH5yOG/+H2ew8GGY6V7Z1z3bTt2FK1vKXF01zuqX1IXeMxnXzjCwLxwi4
	 6WR1J8meB6SjVo2QVNaKgRxuWlLLkMDb8Lgi6gg40iKrg6b5IkjarI1L41yJnuVA+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK8MVBRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964DE606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK8MVBRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6B01F00A12;
	Thu, 10 Dec 2026 00:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862829;
	bh=Em4Hoi7t/iLP2w7wVU7qevZLNVMfCSu+WR4Qn5gh+aw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=DK8MVBRk48ME2aWPViZFJ4RYZ4AmZrcOw2pBrJ1TxxI7kwPn9Km0QChAO/IdWiKeh
	 7z0wmzxoUA3GKChwtcRT6gw3IkasXEpH/O9LW5+ixJ6rMGjx4Ux7CmCNXyJOdsZ/l2
	 7Jdy1v3oF8+OxD08Yl/ZhF4fAHHQuptTJBgFgV8+DCc/zJhCOQ1gv7BxrReso8cq7Y
	 HXyiA1QzLheS8WeG6ASS64JNTTmbu+SsFXN4TyZ0oilpby8txDv+6JvrvKOUHIbfgD
	 6upJwz31TeCkWSfHOtDMwP3rFJlvQFTrpfWpq/pHe0eT9wPh4J/hnLuLzWZaPJuKKO
	 GowIisMoAbs/w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C4D380AA52;
	Thu, 10 Dec 2026 00:33:49 +0000 (UTC)
Subject: Re: [GIT PULL] workqueue: Fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <d305db8e246e1157e31aea62c16f90dc@kernel.org>
References: <d305db8e246e1157e31aea62c16f90dc@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <d305db8e246e1157e31aea62c16f90dc@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.4-rc6-fixes
X-PR-Tracked-Commit-Id: 587aacc3f2b9c29cd9ded3f20b223f4357f50789
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
Message-Id: <179686282783.2720135.11926559496446198872.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 00:33:47 +0000
To: Tejun Heo <tj@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 09 Dec 2026 13:48:29 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.4-rc6-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/07aa4b02beee4a457f4d96b3a26d1a51faa2538f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
