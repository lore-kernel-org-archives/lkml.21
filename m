Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064266;
	b=F8x0GkrAXVCI02MuvBvjE7Zf4NYL9Xkxyf/LcXJovRyZIAUjZE8ad2MTsusEZNakDPjC
	 J3Zc/GNGXGCECWI/a27fnoNJrWxfCx7IFa4n/924Ufu8SXPuq9ssWy3BEqJZOoac7eGUd
	 i0PUbFqta/MduuKBTK4OAk71CPumHyOkqRLd0v9mrlRm5IrMGANyopGp9MZ+/x0AEHp3Z
	 HWvZaboEFjkd5jlIWUDVgDrWA0aZtSAfxi9wj2U2973PmBvzS4AcEhqqvgRUhtp7qSnPw
	 +7IxWeD1tSAkFD/t+yfTHKj4aTK5vA/iDAXJuAhw8G9X/83+6WS0d4V4sJLay88NnYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064266;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=kZeH+S7eSqbddPUgg/XhO180x99+kp3JrrJ7NW4JbAQ=;
	b=1jQdLWOzU7Psm68letu1A3gHHpD/3ALzspUAquoAkLYycxf6I8ZH/83gppsqmzWPnlTY
	 Y1/HFnQENE/M2HCPdgNZ3YSuZOxk8TlNGEUKOaMYwWpmDg72pRJp3b8qYmZ1DkMDfepDd
	 zSkMvtUXjWo/TW366ZDiyOA4TDBfTA+0omBBa6crYxtUnLr3iXZPqhELdxXpBGL85N1Qr
	 /yTglMon+I6mkkILLUWVdD9Hs8kzzleWMqJDg/9QX6ICFERvqOAG1hhTFad+h3Sz358PY
	 9j+7yMr5mOO67LAepiky/XYcbn3jfRuc10DUEDEtlhwLo0/IkCF0qheT/GolYJm17Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg8MQC74;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29412606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg8MQC74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A4F1F000D9;
	Wed, 23 Dec 2026 22:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064266;
	bh=kZeH+S7eSqbddPUgg/XhO180x99+kp3JrrJ7NW4JbAQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Mg8MQC74CqUCA0gOPLrtFgeKkvtcxKDiqUGfMOrv7gFC1NgHw4D7ByyqLxfkmaz+2
	 WcZcMJq5HiqNGPXhwWqyMsyT5HtZvTtegryqB+Sea2rVRqgXQS+9AtjYkF3rjHKxiC
	 1blbnpEKdOeQDrt8v8KsOoEKZqU+hReJof3aRzE8bSQrM/tYCQVDefvr6OOlxeH3VE
	 ROOa39Ak5Gn8+L7+js9rAnYO1unPTERX8X+aQWVJwEW6rHdjSXliBbVQZJZbhcqYxi
	 vcbiSrGH9R0KBEfd/TQWKpFmQd7Bxpzh93F3o9ske79jpmx8ZeEEynqrQpvXu8XcIy
	 mlEtwWZCFZP1A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C773808236;
	Wed, 23 Dec 2026 22:17:45 +0000 (UTC)
Subject: Re: [GIT PULL] tracing: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221143419.63a7143d@gandalf.local.home>
References: <20261221143419.63a7143d@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221143419.63a7143d@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.5
X-PR-Tracked-Commit-Id: 8adacc632295826572c52e8780d967ad38d6d93f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9a88e54b751d5e6e155aee61bcae29cef695724c
Message-Id: <179806426464.2001529.8462071867036446147.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:44 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Arnd Bergmann <arnd@arndb.de>, Cao Ruichuang <create0818@163.com>, David Carlier <devnexen@gmail.com>, Dominik Maier <dmnk@google.com>, Florian Fainelli <f.fainelli@gmail.com>, Jaewon Jung <jaewon8868@gmail.com>, Johannes Berg <johannes.berg@intel.com>, Karl Mehltretter <kmehltretter@gmail.com>, Kyuwon Cho <kyuwon.cho@skku.edu>, Leizhen Zhang <lzsx618@gmail.com>, Liu Zhenlong <dragonliu2018@gmail.com>, Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>, Song Liu <song@kernel.org>, Zhouyi Zhou <zhouzhouyi@gmail.com>, Tom Zanussi <zanussi@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 14:34:19 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9a88e54b751d5e6e155aee61bcae29cef695724c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
