Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181963;
	b=KAC2bN89TcM2IdHxqX5SYvywhEAApGvKUsM1SQ8Ez+4PB1C8K4VTD0/T6GGQTDbvTaac
	 q7NFcYqxEuiHRviLjJmZPCLg0ooq7FUT3oPnekZOIHn1Ze9alWx3ciEhEQvds7/7Q3JgW
	 J4hfRet6n8AqImlpcCbWIHiRrURO1SeN12HLzjTk+toy/OYVhZ4F9s4XTXqnMsFllU1d7
	 VRHLBT+IxGP18NHQeiqZURhdJveC2x76M91j8guvDE3cQVO+bY7hkcAXnUEJ/+Xsba+rm
	 XKDkCUzs8QKtpf+b8rYgiGCcSyarDJFjM53K4TWS+oeBtlw/s8QHOgM0GENOoZ4mgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181963;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=MPAWS2ihJLqTeCka+HAiwJTbH4H7O5/H2Wh6ByoXogk=;
	b=t1R/+LXeT/Mcg4ExYEjMz5guzrExBGm6l65FABpjYP+MI4uEbSijUJYDs2PFHCAN/ABN
	 Ft+H90/iw7Eq5YXVUr3NuX071PXDLdqDt8emguxvfCN7XKbsqOY44UWVtJgcmPz4Wo7b3
	 3bkJLYfs/VwAa+fnZVVvCqlEBmHt4DQp9xIZmP7nAN5Rwjp6NZiCmHm3Ab/cchfdp/PjC
	 j8VOioFbcxOGrKlwOu4+g4DHDzAqCSJIcqsm3zhnItNJ/fuxc86UXwZpL+YGAWsWESrnN
	 uOv3GlzMGServy3KnEfmidWi2WQ3XH0bP0ZY83ykyHSWFieiRlr2xtnLs8laEK056OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbGDnYim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D18B606A339
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbGDnYim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B601F01562;
	Sun, 13 Dec 2026 17:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181963;
	bh=MPAWS2ihJLqTeCka+HAiwJTbH4H7O5/H2Wh6ByoXogk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VbGDnYimz500JTJ/SPIa9L6TXGmkSzTm25lWwoIEkByj+1vgL/nGmIozVmB1h7cBF
	 TsZW/iXX8+w6dEelPtUuKKwMBIZa7cxPxLS1wYFT0vAeCis53zBlENuoJWbg/X1aOx
	 tgK4Smwyk7GNxMuokOuC5g1yPRMdk1ub+LSHYyKcytJUBfTPThfm+OUN36P0zWgjho
	 JVK+9VaJnxEcAvnnraZitIcVfsApgSZNVDwFzVrTW+8jSUsh2ZslSqbGzKF8UVnTgj
	 zZpUkOBXWCQubd+nstn5jCLpUgoWKQQjuHmmR7IFyjpirKkRfc5VkNsYvASGk+/fJE
	 vSEbANG1KhnMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B4C3808236;
	Sun, 13 Dec 2026 17:12:43 +0000 (UTC)
Subject: Re: [GIT PULL] bootconfig: Fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1797177266299032021-43148fccc298611e@undined.local>
References: <undine-1797177266299032021-43148fccc298611e@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1797177266299032021-43148fccc298611e@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git bootconfig-fixes-v7.4-rc7
X-PR-Tracked-Commit-Id: 8a0224da5f808694b1fd0d00e26f0c8dcad179b5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e1a93c1918306748a44cba93fdb3acc0cbfc2c68
Message-Id: <179718196185.1906277.12094694441740041327.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 17:12:41 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Adriana Kobylak <anoo@us.ibm.com>, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 14 Dec 2026 00:54:26 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git bootconfig-fixes-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e1a93c1918306748a44cba93fdb3acc0cbfc2c68

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
