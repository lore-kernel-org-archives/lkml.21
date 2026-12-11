Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008349;
	b=n9fclqMgTatpJ0CGvmv/R+9jhmrmmZTbaULGTw5iCyUtuPNGUnOe3NSsztBjgMnuZb7z
	 kLWTYZgiUZjh0ht+myJtuo27MMXS60R6HqPYEV6RwPo2zYZv6D8476u6K7E5JMoHqBmFj
	 KLiJhg0+z8J4XjdH6nUPFvLtwOvzblSgvBMJiGj2PNXPQvjgWTNPPET3nonLobKUVmXcO
	 5PiP6rAt6TfQlSWkmxnvLoOejhpA9d1CpDGDFxq8++M0YI9QHKXA2E4BYMtt+fXCIa7rj
	 KYlHUgFoyI/mIEFpMx3LXgCfZ/Rdi/UIp8E3AKysRiA2YVzgJOGAlce/aYI6ww9fkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008349;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Y/xp6teez4IUGF0njlFIDBDlCDe7iNxZyxI75GDA5no=;
	b=4lMNppQ+Mt/eckKVJJCxwizGqk5D7bixr9yZhLX9mVkQotX9VdEIolaqgKbsl34qgRIS
	 In1FaILKe5lODYU/ubCw/egoOFmYEnihRHNFKwLWyX9sxxgGlallN6HCD8Opb2V2sPR1K
	 jz3gy7wg5mwWxSbkPc3LGN1GYy3CyKaLe59g7AJgU3ChX16XWvLo3m1Xv3m/UdP0MIgRr
	 QzX3wXU2cEs2taGzvtXfHHhTyEAw+Tfr3EqrLaxd5/lbFuk7xKShALrMkwJcd4gBDcAqL
	 jL/cOBxXq4Qmfy5+fkodgtoFIv2SnvGqBEyG3YN46FatGYyDETPeOOxqodLbrGxYd9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDjyyg8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15450606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDjyyg8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8CB1F01564;
	Fri, 11 Dec 2026 16:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008348;
	bh=Y/xp6teez4IUGF0njlFIDBDlCDe7iNxZyxI75GDA5no=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gDjyyg8jNZFAx14/62ILqboabza68XJXV3zACanYetiw40vCqREwfr7I0DSiqTriF
	 Ii4TZN3UlJKrgpKc6Y0UVFI9uQpcWEl4wcCHoeo+rKsSR9LdW/+wU2bVi74JncydUX
	 5o3GBF1b2po03n5HX3F2BGS+SKHbv0uNuvqM4Wnehr05NpRpMjfVSUy8EtzcoqOWPP
	 Myckzo9wWzdfK4w+KW11JaTQ4SZjwTfqLk5wMdVXsms4kJuIwmZXJKIYSsRQ6e3Thr
	 lI5RM0CqpuBFj90YXHGyhWzUpKv5k+BX9wqlKVWMo09oBPrca1nxYE43/6PoyIHLbC
	 AF3BGfGno+Eig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C13391B056;
	Fri, 11 Dec 2026 16:59:08 +0000 (UTC)
Subject: Re: [GIT PULL] tracing: Fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261211094600.1851bf87@gandalf.local.home>
References: <20261211094600.1851bf87@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261211094600.1851bf87@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.4-rc6
X-PR-Tracked-Commit-Id: a7d4471f85bf2a01dc6f1c21c6eef79014b7c75d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: dca8b0f27b470ee69dce16b85489cc47de721865
Message-Id: <179700834732.812748.3830027117240037868.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:59:07 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Andrea Parri <parri.andrea@gmail.com>, Antoine Tenart <atenart@kernel.org>, Bin Luo <luob87709@gmail.com>, David Carlier <devnexen@gmail.com>, Vincent Donnefort <vdonnefort@google.com>, Zhenwen Liang <zhenwenliang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 09:46:00 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/dca8b0f27b470ee69dce16b85489cc47de721865

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
