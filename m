Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883430;
	b=RfHi5Kdiqy4PT/e6M5NK+BNyUOoD/eBso2Teg+ifBAZyZqYvmwV0MlPyJkZ/CaFmjVtx
	 p96IHvIXXtG9vVLMmXKAoCU0YrCq6VMr5Pewczy3UkhRIzBCk8m68pc/A8kRwy+qizkkN
	 clzWEaLykLqk0kdUnFFe4SJfnpNRM7Ul1olNCh2E1o45U9R51rlno8/PDZtVArOW3skAw
	 /7AO4d0QxT0QF8rmNnHqBjGUbRUoHsYVa6l6H3eiThQQZz2gYugqwIYwwbgxNzPYy55M0
	 o5mkzgsQSUUJPA8mLpMcR66P6/X5UrBeBxFIxKWhznOwV7/FBKFegVMIPGPKZawXxfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883430;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=4mrRg+EKtfPDThSVBidu6mkGFT9GtpANL/d6LlQYDmg=;
	b=s94k2aDuPT6wYzmEwbaixovOnDfCmBAt7OgA2+jvqsh+f6DS1vlCSWfQimZbf5fQtaHq
	 RnPdG7jxvTtpEDuxJ2sLjs8S9RWINb56Yjy7VoruujAV1PI67PIvIAdqjracBDZu656oN
	 zYkp4k4QkKqxy3q6gvIuuHXwN9o5R/yr/GU33jsN8COWfZR4DG/Gt0SL4l3BeMuFIolfC
	 lI8CX9VmRWUAGWPqRlKfsybGm5fnnsSac/0xZ+SJSyuzC0dkgD6CQHF233L8chHn9vann
	 PmgijUpQL+2fp8vQ6soaVXwYn9aWb1EIu8Bi1m11V9MTSqO17G3+RuAOjjofPoQoT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsNPPkaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68169606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsNPPkaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F239A1F000DC;
	Mon, 21 Dec 2026 20:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883430;
	bh=4mrRg+EKtfPDThSVBidu6mkGFT9GtpANL/d6LlQYDmg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=RsNPPkaLbsgxNh3+1P6FKkQRbl/oZFD3R/1BKMd2s9giZaWFkcLa4ff66oIy1SErE
	 5jlSjGPoT1YhKZ/c29Wd06+3b9Prv6m4qWlwt5wsYJjuYOYXypRmP7EWaGPcjuiNtj
	 7aTAX1I1pUBgYWCG2lKHRKEsv5Zx8nObftbFb1Y29AAiRtEDxvhsCFezgumHd1lX6H
	 Dke9XeCgkg9gCa8OxZjwjO8TtZ0AJzcsdw0+4bgBCg5Pdb8m/IRIpq0AUepaeljHbd
	 jqeiXBPnXJvGXLW0MSz62DmHOKkWrN3mFNc8IDyIP8Z/W6FOYBe95L4Vv+XDBE1W+f
	 YYaY7rxgfhVwA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D603808236;
	Mon, 21 Dec 2026 20:03:49 +0000 (UTC)
Subject: Re: [GIT PULL] MSR API updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZOiyz0sN1rZINK@gmail.com>
References: <ayZOiyz0sN1rZINK@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZOiyz0sN1rZINK@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git core-msr-2026-12-19
X-PR-Tracked-Commit-Id: 88f56177794cc5043458a34c59af9988e0bcd2a3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7e6c34ae5472ec79531f29016a29c623a7d1bc06
Message-Id: <179788342852.374646.15589074242161533703.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:48 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, the arch/x86 maintainers <x86@kernel.org>, Peter Zijlstra <a.p.zijlstra@chello.nl>, Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 10:29:47 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git core-msr-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7e6c34ae5472ec79531f29016a29c623a7d1bc06

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
