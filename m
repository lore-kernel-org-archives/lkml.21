Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887829;
	b=ZOfVvw7pKBL2uLD9h/vVDTO7WDbhfct0eIjUFP0pUQMEkROQey/ytLb+lmo6g+m6TDXo
	 qYvo6x8jwDd/RqnNSAma+5wHpeSqxL8Gfx9I8/Qn6gnhRclPQDIJlteHfReEfVQS5qv7m
	 AsV1iXvjYiC+WfrvukMQjGhJZnlJDPeV2F1z8xCbGRAO0J2oJRSZI3o9M/I8iRL3jb5Ly
	 Awf7GMk6C5Hn9alEJfaR7/HjKhkltRrHeOOcZ3Q21RH1UOxAADcrAxsFGbFnFHTZ3mgzA
	 3NMVNbt580x7I+sKPOTCq6r1zg/o74o3V1aqJdvqv3alwDVFuWGVOZty8XYSbYa4K4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887829;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=xyfAwknMmrfb/+zo2+weDjQLqdQzagufxGJoTAsfjYg=;
	b=kDisXgkiJjSYJCqeHhK/oUSeNRWM77ZbDVZghRLtQ7xFITzavmIdgF2Rd8migGxz7rF4
	 r6n1Di8/moNryVtGzorWp5Y6sKdZPJlnWjxKCjLjNJxWUWSCFTy9+Ju/zF2v37+DObkts
	 5SQCmTHdtfkF1nQN6AXhv9KrzfGmGExFO/v3Nezr+pgPOQmv1t+gHYLaVm3HYE5IfUqxd
	 7OhIy7ZvvCisHN01ut315kzj052dmWKeGuvx3L0Bo24QvgxSD/Q8zRFruYw4iriUXDDiS
	 GBO/9d6xKBum0mEjqYyos9NeNibqf0XXpTtgQVp09LyrwHAYQYj02d8e52nxhTAvxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/Wnhbcj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88E606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/Wnhbcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6BB81F000DB;
	Mon, 21 Dec 2026 21:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887829;
	bh=xyfAwknMmrfb/+zo2+weDjQLqdQzagufxGJoTAsfjYg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=M/WnhbcjxDNOzPlqti86d98SFgTWXMCjqHqPas2mSKLN8Uw6t5qwgr6nYIFU3Vdwg
	 yE/nLIO5L3A7Vt5tW9NBwytGbMkak26Yd3m2pH/oczpOxu04xiNnADgnal3wTVnPmX
	 6UfMhTp2wiep2tuc6fffHp2eJGTnWb1ezQ8p8WH1tIl+1qR6rHC8ODteRfYBi6s6ag
	 qNcIdeiWVxM2Hz+w5kV8wg3EyzWMwXRF2s8+HwESUE5Xv5chXEhXNy2aMw/hWO/AAP
	 zFHDlJDv/UAkkI/mX2Neo0LChHqQjtIw2x8bUIpgpAVIZJtUMr+3EIlLAH3budqiex
	 3anyekTtXe50Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBD83808236;
	Mon, 21 Dec 2026 21:17:09 +0000 (UTC)
Subject: Re: [GIT PULL] workqueue: Changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <5d8ac89c1e5c56309ba727a202c5a377@kernel.org>
References: <5d8ac89c1e5c56309ba727a202c5a377@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <5d8ac89c1e5c56309ba727a202c5a377@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.5
X-PR-Tracked-Commit-Id: 1a3b40b00df29bfa5a55400d638af67270f27186
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f0457033b41dc8e59db6532666f1f9024c1b4418
Message-Id: <179788782818.405509.14828835556077697292.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 21:17:08 +0000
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

The pull request you sent on Mon, 21 Dec 2026 07:07:12 -1000:

> https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f0457033b41dc8e59db6532666f1f9024c1b4418

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
