Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593687;
	b=umGVvyrqG+OBWzLCseHZgw4sTJMN0IfqcH8pMdjHjjEUh6ns1XCS6l0Vl83AfOCbp23d
	 99YqnesLl1oWg5snwCzIgP2RCkc3BfwKg4/o9RiVko4LTBzD9ul90zIdO8GJv+cp+8bBM
	 2WCtrezlwVoA1MSs6axr9rmJl7JLp7jrpLHqdLqKXCrV3Sf86sC5KAFuWaOum82sW/N9M
	 7iAKmOT/7S3RQaNEQKb1sfag25gqV5cBtBVd55nUaJXqA4kMW0TW2N7VgwNFXyLy/O/Db
	 KSLk8hPmUE2wPk7q8A9IT0A9zbbm5acxGVZMPNgcqIICTB/mzpkTTlZXIXusl0VKIzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593687;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=5nOF9W7wejqYnprFL5sMT0lpJEc92C3a1NuV385ki4A=;
	b=EJmPTYhU+XeHNFXoyzqv/S+eU3NXHGnQYeX2FbINvh10s67FynmjgcInDToyFnv+NW7y
	 GvOU1pdiYNCjc9y1Rn4tBytr2f8YkCAHM+b99fAtsjltRVAiusorylFgOk2c2oTO1rxZE
	 6+qIIDFFfYRPvPGUNRsGljEvcqVp/pWKXlMyugLMRflXDhyUNn1lCk61drMMliXLikesi
	 aKAduVBzI5NVUc5p6RujhNC2ADtoYS6ahWZDalOeKvGe6aF5YBFqbte9QNVFlzGfwxzFF
	 Dkg3dYDJ4eOFqUfXEj/z19uLVMUSt8V8l1YoXANBOrvRiYgAXgOmc0J3LEKL4TIm6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G7n/qZrV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B73E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7n/qZrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4930E1F000DD;
	Wed, 30 Dec 2026 01:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593687;
	bh=5nOF9W7wejqYnprFL5sMT0lpJEc92C3a1NuV385ki4A=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=G7n/qZrVbcfPlScHV3AiFiyQ9tflotBBZF5EOVlseq2DQinNVjKzKho5dL4GnlQ5r
	 2pPeoY01bIV45vF5EROFqiaEirrxecj4Q0AqYNHPtEONciXrx/t9o6yABc429uwf3c
	 rWqKFOfSEFwQWtZJByTZ4qID+Qj8838PEBGAcZv7poHEmbRsvYKxgMrgn6FYx5b2VA
	 /y7mcNBY73DkAqzigfXBD9cWTOMTZBd1C1a2B3PUFmR4QwjIR+KENaPkhVqdRt1Hpu
	 A304ngoUfXaYzaPnz4Lx/J4udV+slAl3ZK9tXwdLmbyXJd+bmytKb/dEaNP+EDQ9zO
	 +cekKVEUEI7dg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CF60380820F;
	Wed, 30 Dec 2026 01:21:27 +0000 (UTC)
Subject: Re: [GIT PULL]: dmaengine subsystem updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <azOCM0QFScSQPCC6@parshuram>
References: <azOCM0QFScSQPCC6@parshuram>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azOCM0QFScSQPCC6@parshuram>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git tags/dmaengine-7.5-rc1
X-PR-Tracked-Commit-Id: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 41fdcfc029eaeaee9e7ef2516544ad487110416e
Message-Id: <179859368573.3146953.17076396456087124906.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:25 +0000
To: Vinod Koul <vkoul@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 29 Dec 2026 15:19:39 +0530:

> git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git tags/dmaengine-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/41fdcfc029eaeaee9e7ef2516544ad487110416e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
