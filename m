Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991308;
	b=IsEwijrluMYt5LF6myJVcS0Hk6LJB98QavwdM8rdINb8LkrpexGI3Q1y60u8DCIgB9Wx
	 +DX2pYpF2EGR1xP79PQstv5A4/dXoNEmfCFuGXlc1zt8391Ld4LqvsvtUuUfcj8YNc8GR
	 vlu69gv32gnAuWAmiTL5dD0Wj4y7mZtoPfZOQA+zvpK2QyARWQ95jdZ2aC3X1JSd+INO8
	 7mNEZ9v08j70vjVpWrks5J7LgmE/qEdezpdMjdRGd9sHyPQBijUtCrFM0/FCJsyi7OuYM
	 AKDbyhbVE5jCfFz0OjyOgaC9wHPOdt4TtaGsS7zWH4r1wfatxhORhkG92Mh6t4s0+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991308;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bwLftn28HpjQZoNmkHgwsewiSgbFC4aGGbrnwrDEufQ=;
	b=VlqxTk4WEsC4LxrlMJQor93AA5pg383eER3ld59tf055zBg71IC1szmiePaJ//NatIru
	 YW6Q644CxhFaI1tWFO8Ib75VuhCHHl7xYq8Jv0BQmOAD7be3eYlW+j7OgYdyPW05/VnZz
	 EuXjLM5PD6lhKbpdcY+paefqgyjvCwsbK5g3rCMKDgPs0CfMcL3Sw/rTwdLvxSpc1JYD1
	 nT00Z+Ru8RQ2knxuCaFlEVlaA8gzYE36LMtuNKfFYywhA0tFYnTSsOslDVE/mkaXm7XdO
	 gWZH2LVMLxwV1ki2eutRDcf2MJn0g6o8bnPA3AcbdrrpUslUJYvoFXkkF63WUpq2+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxDdCj00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5321606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxDdCj00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDC81F00899;
	Sun, 29 Nov 2026 22:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991307;
	bh=bwLftn28HpjQZoNmkHgwsewiSgbFC4aGGbrnwrDEufQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MxDdCj00Ij7f2SVCr8Sdq5+IvVDbrXExDbG2HphGbgbdfzErZcz6Ns37w5/eWI1xG
	 7m9dNv/foGXFNakuy7X40af5hJMNnnlhv88iNTU1pZDqIUUQq+vIVWbQM7x6/WXf2X
	 Ac1DaIxparxGIj9GVEMz2RImU1XM1SSnx1klZl9Lpo4daoB8qcrNvZb0rnOwMw3oEN
	 oq0gOprcQa2/nVXbrOASBDEs49z724WrlgHKwDTSEwRlDSy9JC1trp4EDznj/GxbuB
	 wKHuMWuzlJVeyWYe9TlSw1f9M72lCNplYLrVm+vDemaRK2ib82T8K2IY1D4mzDBDqN
	 17bOqsu5A4K5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3469A392E9ED;
	Sun, 29 Nov 2026 22:28:27 +0000 (UTC)
Subject: Re: [GIT PULL] perf events fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <awwnFWhIeR_2-Pdt@gmail.com>
References: <awwnFWhIeR_2-Pdt@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <awwnFWhIeR_2-Pdt@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-11-29
X-PR-Tracked-Commit-Id: 67b34211a9eb103aba474bc179fab3dd2912f07e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2328801b31400659a9bb87d9762a213715ac1d00
Message-Id: <179599130573.2457256.11823496630184341498.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 22:28:25 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Mark Rutland <mark.rutland@arm.com>, Namhyung Kim <namhyung@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 14:22:29 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2328801b31400659a9bb87d9762a213715ac1d00

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
