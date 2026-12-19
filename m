Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703216;
	b=XoDevtpDNeMB0Sj5jtiGaNok/t5KpPylT8Nkt1RivQT1j3wJCSYTKPiXQ0dsSvJKbFNz
	 m4RfSjAEOG32h/bM/OIlW0owDBr2DxzxeB2i9Oh7iakS8AlAdxcbrUzv+0ik6s58vrtQ+
	 3VoDFjXtsyHKgEC0dWbUK0LmJGbAkPVBHrdcC6cDUNV4S+65qaqGPpJARLcsvmr+FT7G6
	 fSsrtawPLCkmPy2+10JG8VTjf4vcNGao0OzTjG+RbQwutvnCjLrYZB9LloDQvCv/H9r+d
	 P9veqnoWfMGQRHK73Qiomu8K+b0V/L3uelL7MiMkfhiwIw65aUNR6TfnzZtQEB0y/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703216;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=6M+aPtDqRSpVdFHX6QHu1DZKWU3foFTuAnf7rsSVCqo=;
	b=yzWj2nHx3jaV1wqS5ODV0ZyNggQt/W9zOCmuHsIWo26ctcglFNvmm6a4+kjpKICRZJI+
	 SrNWeFtQopbH+dxX8W8lC0/S6C/c0d3Z9CxQP44IVX/WCNMsO5oVsrCfQ5MhSyrWm4v34
	 OfBrZGF3LiZDbehfkctisKlMT1jtWvMKzQC9CtEvs4a7JugcYvaofAjIlZ2xwH2r6vVPA
	 M1Q9WKMzPIUGM1LpqPF6dNfxoAlQT+N6HNsCp2j3uIiXJcpE8iGMoaXlDoGceK77pd6WU
	 DxImSkEewmAhLZHuzbaAI1btjhQ8m02vCQ+tkuj27C4lZHb4cWLqhzEQwYPMH1DDBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZGzMLnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC6A606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZGzMLnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0861F000DE;
	Sat, 19 Dec 2026 18:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703216;
	bh=6M+aPtDqRSpVdFHX6QHu1DZKWU3foFTuAnf7rsSVCqo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=KZGzMLnDIuY9U1u2Qw2/zaaazpxl7mJYLRINXXCzlieNUTGnwuC+yc1wG1rYPsz77
	 41UIHGzrcPS5DdIKEFO35lEHt5RBOAbAAJMuw7EfxHH+7kuGpWWFpaz3yzHRsVV0m7
	 VbqE1FxHwTO6NdTf44FX46HeQKLmGO2tkQ2YLWfdKXZBE3sp1HNUDgi1O0qfA+PWQn
	 32TeLqisrtVmOLbjCMTxYEEeyu+oa+GzD86TbxkhuIgtoeQWGpYdpPNRBbnK9kLgwC
	 4Lq7huReioHyb3EU44+OSkMUtiS3n1I8IupGynrhFGTvU/BDecfW69bTuF84FxgVuq
	 YRF+QoBnxlUqw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329E539D0C3A;
	Sat, 19 Dec 2026 18:00:16 +0000 (UTC)
Subject: Re: [GIT PULL] scheduler fix
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZKl5e3N0A6V0bT@gmail.com>
References: <ayZKl5e3N0A6V0bT@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZKl5e3N0A6V0bT@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-19
X-PR-Tracked-Commit-Id: e604ec6f3c03a222d3d17e2458c05307e9efac91
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e457975f8ddb92f7d22a13d6539e5eb6400216d9
Message-Id: <179770321481.2419098.7939555824096959928.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 18:00:14 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>, Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>, Shrikanth Hegde <sshegde@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 10:12:55 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e457975f8ddb92f7d22a13d6539e5eb6400216d9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
