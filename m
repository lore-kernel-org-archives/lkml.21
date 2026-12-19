Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646255;
	b=h4TqEK6XcykFaQ+e5nXlhGyCUfLjJSZkFvHAUM3BGXulVqCiIu1f2Hlkj8QtUJ6lglFV
	 e80hRLbSkcdqouMXtYp2nLyL58C3ACVeWx8MhMsql1xMq6A551Bl5MyjDCwRttpPxgFx7
	 EySFC1h3mn6f2LkRtmWRE2yEWylN1RLWxieAVCm6wHmunQXxWhbPgSlOn+PicB8nxESG3
	 loNcX/AgOFRQbZ0KnK2GfpHLTFSBO+JQeBGg7WUzXat73j+XTfggmfWANkAWMKl2lu4PY
	 Obos/O+ca80FuBU31FtxxPf2MYUQceJh6e+YCZwrwsd9vh2ZJQwDANfA66wekwapmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646255;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=OYZeYm3IL/kayWeHyGrANsm+q44RCkPo1Z1eMwaxOCQ=;
	b=utGHyIEiZaPyfrzcD4wGykXAT0AuGAcGAOdogGjmLmmkK5avzwJWFzDmLDYUVE0puwWb
	 Paow3DSbHkzDu57ITTcII4XQViLmMJUn2HFdVksF/i5bxr+cLy8VIWcXUa28JFKl8lJaz
	 kdNnl2RF6IrQvDFg1/QNJH+CsFusiEz6KUv3IxCGb1bOMCr1Gop1p6wFJ4vZhS0ImcdFG
	 Capc2JW2iSNCocd2IindHT08+Wmke7KHGKvSEqVgvtuaLuTROnkTQ0SzgMsok/Jw+2OPl
	 XqYi1LcHpzZZkagji810ZldRR/qF28d98SklL2VVQ3tTXgOZVCdQIccoa7cGsNrVzew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BQd/lpzL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74A2606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQd/lpzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F5B1F000D9;
	Sat, 19 Dec 2026 02:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797646255;
	bh=OYZeYm3IL/kayWeHyGrANsm+q44RCkPo1Z1eMwaxOCQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=BQd/lpzLuDeKLjWrCbzR1Z7cgy72bGCITGCFeYiwS+9zK426+wkjUOjW1Mt8UtFjV
	 Czgb9GrEwzZJnSDP95bTPaWjp7uzN7RV8lZSmFiosi5teOjQb2H4tDK+f3XAgQoskX
	 Vizsh8dfC+ddjewr/DvZJpcECGZw0UUZkeI58COhzl/i0kntWFd76cck5yhYQy1Rem
	 OnUrQFkUK6ZiTcZnNKSc2fvJvYV5FqUMK8jGyNpXNhX/O5GsL5QzZWmbO5V525aKmp
	 63xRbmgT7KyKQyOawdBPLWDy2vNdnDNmC9iPHyB5PsAw94MHk4v6/ji9uLeIFOE7Fn
	 iZlDfOnjRyxLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7203A3930210;
	Sat, 19 Dec 2026 02:10:55 +0000 (UTC)
Subject: Re: [GIT PULL] RISC-V updates for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
References: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
X-PR-Tracked-List-Id: <linux-riscv.lists.infradead.org>
X-PR-Tracked-Message-Id: <49f47cc9-b6e8-9ab1-e8c3-c077b584e31b@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.4-rc8
X-PR-Tracked-Commit-Id: f6288ceeb7ead6bd9f528a9e4c7523ece423cd50
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 01501348095533e86c662735e2b45e32950f77a6
Message-Id: <179764625518.2087866.18004075470966117003.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 02:10:55 +0000
To: Paul Walmsley <pjw@kernel.org>
Cc: torvalds@linux-foundation.org, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 16:48:08 -0700 (MST):

> git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/01501348095533e86c662735e2b45e32950f77a6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
