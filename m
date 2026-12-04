Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408909;
	b=n543iW2MTxge9KC5Ani+pJAYq/AdVhGw3ThOKsAnM4Co5/F671bTwtkwukhBHkOR0RS1
	 NIMf8hUDDTYgRuqBwjwIfxd4Zo/iXXObfLjL+49bL/IPn1rhRn3il5eVDqS2tYR12XiGz
	 uQz4tuqP0m2eqzyWjaDuLnbXYeGZ3a36icZdrAO3x5coS9dBmPmWduhBDrTkGswwPUeGx
	 9E7+OeAXp0aKQ/YcymvCxJWTdh65W7WY1HFfpLRUhwgKUks2sE9KolYQ2Ro4evPjLm0hj
	 T3yO6gW/xAY7qmJEcOi3PLjb9EAriWXSZ7NZeQj37Zy7ZELmjWNtfZtwZ08WmHs0yFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408909;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=u3AVhaP0tX+yZqMc/cEcU6GkwI1t2MERFjUwQVHdQRc=;
	b=OLOWj68BXOcm3ll/wewMcldcFaMTVN56wTZc2U//ZNzylTAOHubhjdGSlYzzbfq5hyv+
	 Gtd69K9zkAOl0DLn2VeqPl5JXY5CapPRdDtPwpQyp7NYq0JJpoiwyquhm8yca78R3APXR
	 GC+qX11kjLmPMRgCZJR4oI0JHG+3mgKPoYD16SDPbz3/oW6J3UMDP61qk8ZFrznVvz6iq
	 02ZdZV/2bS8uRMCXaw4Iw+KIQkerjds+OcIT9mPX1yS/E0rbSsHvgKGTeSAlu+EdXVUBN
	 9jKuxSkkKQ94nJMQ+E64TgZ6cypvV/sDQ4cJTUSrbvjAPYWyMSyjy5GpJjEP2A31Alg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k7/Wwj3G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20D9606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7/Wwj3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A163F1F00A15;
	Fri,  4 Dec 2026 18:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408908;
	bh=u3AVhaP0tX+yZqMc/cEcU6GkwI1t2MERFjUwQVHdQRc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=k7/Wwj3GV1LXF6EmiUDpKpIMAe2xyyPmx9skoSQgny9G6rgcd6wNsLis8hIcOSivB
	 ymFPB6zArUrhI3DLFtluAnWMZCDU9kM6Ao87rEl7VjXOoqhF13baE3vc3xNT8SF8c+
	 SdJXEeOkT6p5Z/XP+RO1uNmnFgqeGxMmP+FnjQBdnVveuEuIfTybD4RdHRaZuIa1Os
	 /jcvG+HHt4bDXd8WAE8ekkuxcL+1TIF8mUHaWWNyqG8iv4Bvb8WrW1ZUetmGrMhKyy
	 pRQfmnCRY6he5boYUTJpYyitM3vSUnggVQJhO4Zg7FFG0FYRO3BNkBTfaN0M3ge1QR
	 NxPMQNnZRuRmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AE13808236;
	Fri,  4 Dec 2026 18:28:28 +0000 (UTC)
Subject: Re: [GIT PULL] workqueue: Fixes for v7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <0f58ea57f40538fbdae05c19823a3d1c@kernel.org>
References: <0f58ea57f40538fbdae05c19823a3d1c@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <0f58ea57f40538fbdae05c19823a3d1c@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.4-rc5-fixes
X-PR-Tracked-Commit-Id: fa3089a04a4d529b61d7749bd691d99f310e87f4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7a0622004b9ea92900be33c0f21da0a2c0f29d5c
Message-Id: <179640890723.1800517.3286975688850427725.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:28:27 +0000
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

The pull request you sent on Fri, 04 Dec 2026 07:00:25 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.4-rc5-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7a0622004b9ea92900be33c0f21da0a2c0f29d5c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
