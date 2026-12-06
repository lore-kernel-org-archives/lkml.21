Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580829;
	b=sDFTE/SYcS6L+JoAb7ihfj3LjDE4n8fzmcVHa6lbs7UtcaInthxL7IrKeJMl1jwDL+35
	 s1EXl5M0gZkY7LCjclwF6+O6ZQBtPSiu7fPxiBgjGT1PqnJ0+IS+wubO/3ZSp3ZXsb0Wr
	 iUorE2mFTkW8sH+HschlADv0TMB1TsQw512Zx3tbrPaJlaL2FIYUlZ8ExBBv1KOn3ivUS
	 4y8mHaqEHGpI43ordM8k0+XS/L+Vksou6wjS0OjzyP2v3isAdIFl/ZstmrdGjeonUnVv5
	 W2jyKL3AiC5c6F3oheoSFhnoghJY4FruiWUk76JMa6M2Fr5vw2OAJyy8S5To71mg7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580829;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pm7zbKFxcW7tTXzntjfZtuqJExMZDUvai0bYmbgqAdc=;
	b=S0uIKhEulh6wTqCdKZv2qyyBuYYduvf1yxNTw2e5G/s65ULyOE7SXVb1jzirYIyiaVXh
	 C/9SvprXArE0tzy0xCECzn2qIRwk6juQxE+94fRp5K0IYHDqIZCm9LdXAZilRzGuLTg44
	 07ID5YzagM11bO+lZSK1sEagur9iypAmAXRJEqrKa/r2F7hk5Ux2rrnf4kbvcJ4hzuvH3
	 YVOHzz2HZgjbo7jgW/JFUE2Au4FJDXs7UwGOUdPr7iRMw7sD9N5Jjp98Zy+aBpI8XHvI4
	 tmr2ARQ54mw0j8DJflJAYglWdMKSLTwNuvmnDLy9VKgarVqe2abPpuYLQhWZ9z63vjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQgdzVOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E007D606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQgdzVOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A544D1F0092B;
	Sun,  6 Dec 2026 18:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580828;
	bh=pm7zbKFxcW7tTXzntjfZtuqJExMZDUvai0bYmbgqAdc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=EQgdzVOcrOW0W4dyJnKVUzjLXmKhp6OBPf3x32xWvDtc/UlH8zpGD3G2nd2Ze4X7D
	 8mYZM0y+Lby2p/cthhCOe4HiBXY+AWnyJuw1nzw4zypVsjn/rO4Tx4soJCWjVqFLYK
	 QXrhYYI9bpQedwKyK28Cr3AMv0qbjRxWVabmvICWt/6kKT55DromG6KLlmtcEG2cpa
	 6MAcLbj8myCzMh9nfid9/3JOlFBncoReCvFRqGb7qhHCB+WTCvzA5Z1kRdfVXlQc/j
	 9fy0ff+JWt/bqcSy+M1GHDVIWsbjqH5L89hL1SuTBY1IS1MNhX/Es5RHlDpXgc6tP5
	 RU/u3MqNoeHMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 993083808236;
	Sun,  6 Dec 2026 18:13:48 +0000 (UTC)
Subject: Re: [GIT PULL] locking fix
From: pr-tracker-bot@kernel.org
In-Reply-To: <axWdY4EFzoGvr4Uy@gmail.com>
References: <axWdY4EFzoGvr4Uy@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axWdY4EFzoGvr4Uy@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-12-06
X-PR-Tracked-Commit-Id: 8c85b034ff02a8fa6ec0111c68a049e992ca29ef
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0086c6d89f196036895781359a9e067f37fcb9c7
Message-Id: <179658082706.2707407.2884362982242615643.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 18:13:47 +0000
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

The pull request you sent on Sun, 6 Dec 2026 18:37:39 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-12-06

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0086c6d89f196036895781359a9e067f37fcb9c7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
