Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054966;
	b=yxjN138SahRtbqKdv+j+2l1d5tqyvN00fZdFRYAKIJFfwSMsOxXLbQKrwOH2ge+uOZA1
	 T645fk0vf7L5Yxv7IplnSev2LdbEx+Rbt4tDrgT4K9Nec8kP5NjjMc1OflmLIhpRY1n+w
	 IaLEVimJDtG6Gf6VXZqHsBLgyrQjkp6MAyHrSM6PxhfuEPfSKivVZ3rrwLq0VWcwf3uM+
	 m3Zkw81H9wpww1mm+2QeBJ1yZQ9Qeg+cd277+N7sEKz588b8uE9KdYc9K4B0HQ9mmmwSb
	 ZFSbUDryX2yGj37Mz7rpHCssCj1qjUv9xBKyW92cJoAX2SlotsoUY1nYZxCsvFKNgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054966;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=L/ZI0qbHouoZH0CVxG20WbOTo8o3nvDaJJejImHgE0I=;
	b=qO4oTiDbmh27xWODXP//1Vmm8X25K23r681siCcBTqdnbFpZKo9pdILP+yPmiYTZZRyd
	 HsyjjSOQ2p/jAD0KELu2XtVx0Hw/8CUhhIIlaNNa3bRqfXGJlN/GAOQ1QGVyGwr4pIWpU
	 dzTpupKP8s7FAsLWzW9+oDoXwK7WRlbzgf7vJk4CsIBcwYQ5vbCEQ57YDdcmEuM2Vvhns
	 d/9uY5awwtGIqHCTLHpnlrb0xVIqEwemeG5r6N1FROR1A4fxHBG7utMHKB0O94SQXklfR
	 wDcJl766AeDdaZTrivcV+L4LmIXAVyiWZiy90dK4E6DQP4z2Ajrx+9AJ1o9Cblxuh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo2TMKpu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A392E606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo2TMKpu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCDB1F000D9;
	Wed, 23 Dec 2026 19:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054966;
	bh=L/ZI0qbHouoZH0CVxG20WbOTo8o3nvDaJJejImHgE0I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fo2TMKpuvPTzWf0RVStNoCGIyLgt1SSGwpXRepfD1/ZNKE5qRoOcZTr6yCn+dpCwL
	 ev41EwBi9HIS+NqkhShGTN9fYM3nBW9ZQXMCXBREwxLi8quhsacmEcnjMUcSm+6YuK
	 xZ0gQRWD4C3XYTSCnhLYcoJftNXolehxJFtZfHRZ1iM3bFOp8+DlzMLxcv3+wg3HAz
	 yeMLB2fD4JMD8VqRoVYAQlZR9HMm/mSP7cef18VJRR+3+LwMPt7zjFrdLDruqFSd07
	 xLxFqPN5EVTovsrypQ0MC0xxs2xqpr+6/WGiF8XGfaYAr49thOcTQy7AQspyPDKp3h
	 IQSkY6T4FscrA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBBE3808236;
	Wed, 23 Dec 2026 19:42:46 +0000 (UTC)
Subject: Re: [GIT PULL] KCSAN updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <aymwhz_v_qd5ztHg@elver.google.com>
References: <aymwhz_v_qd5ztHg@elver.google.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aymwhz_v_qd5ztHg@elver.google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/melver/linux.git tags/kcsan-20261218-v7.5-rc1
X-PR-Tracked-Commit-Id: 88e55a4470381dc32f28fb0a116d7de079a8f748
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 71fc8b5a3b016d96e0be8862c3c11ab6a3724e94
Message-Id: <179805496492.1912100.6726554250862878672.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 19:42:44 +0000
To: Marco Elver <elver@google.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, "Paul E. McKenney" <paulmck@kernel.org>, Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 23:04:39 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/melver/linux.git tags/kcsan-20261218-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/71fc8b5a3b016d96e0be8862c3c11ab6a3724e94

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
