Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991305;
	b=jc5yaNLca49w3TB56JX538rmt+dAnMhvvIZQzq+qTotBTiSFBDRl5q/4N0l5kzD0Dfaq
	 29c6ruNCAXNs6oe/cEOqcD9SE/FVYbkMttduHWZfjX+wL+7a/sDJLqA3olsMJEZM0BMQq
	 XTyw71CVOB4krCbDYRqwxISmbvibQ3EEwYoHn1zVC2sYvoi2Sa9Mu6nuL6IDQ17oZgv2K
	 YPT24xRPlSX0Sf458JXPcEGLMb3KHFlS+5+Axh1Ulk82QkW+FvaGzqxjuyiXy8ca0E7PZ
	 5Ssnb8SHOw8jfjl/Jn+IHeVsJ0+tZIwJloOAKoI8gQDMRFkhkLBVB/uCPojdYMSYKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991305;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UFDGygJdaQ9yQQwRBA2HM2SZkqSnnGPE6ocwVwT8lGg=;
	b=Pw5Bi184lIp9Lsb60ybMwtcFyBl9qsW4vigAO0NLPM/CTDkjQr9lSiKBkI9O6b8o0QDw
	 BnKcEChR2wxWSjbfASw/6LkygAMKixwSQawML8SBOIUcg+WJmjj5MG4KL5SBcxdcQK2WA
	 iAYcn5DrwMk1TgpSjxwd47sqHgSVI4F0uFNdX4ar6Ue1l/TgBUrXEJQcM94JMAix1YUsZ
	 qlNL947iNIfc03R++B6dpOkox4h5Q+bgFtHT6/huiI55xzxVvR9zR90KHWBm/bk0wIpNQ
	 r8TCKQT7/kjA1IPFYwTsr9glhK47vgGtj+J+IinSkxrjd+zfQ4Q9ImAhkXQEJHmHU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2NdPnAD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66677606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2NdPnAD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021B31F00898;
	Sun, 29 Nov 2026 22:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991305;
	bh=UFDGygJdaQ9yQQwRBA2HM2SZkqSnnGPE6ocwVwT8lGg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=c2NdPnADZGu4rchScMK+T2V+fv+NUkjH8Y/8O8jv2oFYS4KigXB9EVJXiQC6cMVT/
	 8m3MUhTtJFADuVxklGf7NrWkxztdfsWo8/WxlC69XJkP4XrSOKe+d9mEn6um1RbOOO
	 qMyFZ14amdPyOdBENA8oepWDU7kvw1vsQUhCFXg9Z4Elw1j/O2I2Z+uxtaHXJlDXpe
	 I3fg75XYq8ihCDrWNJzdOpTkfrROWkzWgFNuWh53dOBAACMRkBm81J1rJgGelAp+eL
	 coQtsZvS3HT4Fb8crbHN8PM0Tc0ZC8xt8YimCjlq0lCB6sjPCYRseTlQuHY3We3yVS
	 /I0NsLoi0jBvQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EBA1D392E9ED;
	Sun, 29 Nov 2026 22:28:24 +0000 (UTC)
Subject: Re: [GIT PULL] locking fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <awwmBLfHsoxhYO8y@gmail.com>
References: <awwmBLfHsoxhYO8y@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <awwmBLfHsoxhYO8y@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-11-29
X-PR-Tracked-Commit-Id: e2652119b5944e7732ff856ba8057afaa28f5ac8
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0aa17b8efc7e1647f1fdb897eb319476958c6364
Message-Id: <179599130363.2457256.14787336902457313306.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 22:28:23 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@linutronix.de>, Will Deacon <will@kernel.org>, Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 14:17:56 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0aa17b8efc7e1647f1fdb897eb319476958c6364

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
