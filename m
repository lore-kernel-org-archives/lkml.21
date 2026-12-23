Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064254;
	b=lC2pmp8dQaseLP3KOfhU7laTLS/04QpxhWbRIUCXZ8INt85PEYXgewFWhowF23Ep7AEJ
	 iNIWhJ+A7rberCJTMRYWg8S+yklSaO/whKj8UxyJjeeRYGryqcUrt/PVNvaYfbxBXn6xI
	 dc0bXz23gqJJJBrMin7OSOEEzysKzIBYqFNJP9q5Z5EI+f4q+SoJ4qY459Sz4KylAYIn+
	 +q6C7gSGo6HFVmZxICjuBRo1LyomPGL0vjTupJFxJVRP3ALbi+1Gfe5xAddJRv3/Tpies
	 QTvAK6y7zWWC7BsxIUTE5zZB6jmpYNHY0S5UI81senvLg3JxRWNoHe+hsgEEZJeg1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064254;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bOxf2fzrr5FCQDnxDwz34CsrN4ttid+UuA4yXe1R4z4=;
	b=r1E4V76CvoHIax3ckwlSwcJPXswHj1lW0dh50fZyp3X73O1w+dQ+DGW/kd0KSewfhkjS
	 Lu4Hpo54LcRtFjmPNk2ohbHd9WPdWv6u5veaJh0aY+CMVN7XDOJ2E9KnGAMKZb234iA8V
	 D8yrzzxljMoK6HQ5j0diWGS0Qbp1SmBM84RYchu5O9OfBycziKP6uk9c+DrWWdaNdiAOd
	 R4W8Lvw9LsCJBg7wQ44dt0r1cTLNopoE6PLLSMCGaN2gse79CBgMNtPfkaMJFEcvctktp
	 /wgphqV6UQAirp0moXAkbtmWeu0XNBtH/6fbx8eLzf8aNW+pPvPYVHev2Zo3VEtRa5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3wrcvMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F659606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3wrcvMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421DE1F000DE;
	Wed, 23 Dec 2026 22:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064254;
	bh=bOxf2fzrr5FCQDnxDwz34CsrN4ttid+UuA4yXe1R4z4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=U3wrcvMrzd2noQ6P6w+eaJFfuDFMeaE8r8qv53BKpHKGVsyvy+exjdb/senLsGvsl
	 Vc3FeH8Lozn8b9ccxTvPDp9tIfdS66PnDZw8Re96uEA8y3VU7QI8BnUZA4U6R3Xm7M
	 uGg/X69Z9HZGWbtHOqvWOLfuxSybFjbCLz8mcA4C6QrTRvXpnW8BUwNLq3ZQqM88ul
	 gdjHZ7Sb47BsTiU/IJ/6PDjlLcGu3O9IunLri/YTAR5/dVuAShfrZqpw6BE195aHh+
	 twqAJhXUEmaopCWldMHhsk60Ck6UyN86uKFCY/ftPQYiSNZ3XrUXeHFuQgIFH2ssed
	 knfWv9dQxoDzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A173808236;
	Wed, 23 Dec 2026 22:17:34 +0000 (UTC)
Subject: Re: [GIT PULL] ftrace: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221112110.4f0bce30@gandalf.local.home>
References: <20261221112110.4f0bce30@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221112110.4f0bce30@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git ftrace-v7.5
X-PR-Tracked-Commit-Id: 886df0f6456f8287c801c21f688171715022ddf5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 07178702098e0093802a251e3f8701d8fa1e8c78
Message-Id: <179806425264.2001529.11123916355569604319.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:32 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Mark Rutland <mark.rutland@arm.com>, Karl Mehltretter <kmehltretter@gmail.com>, Song Liu <song@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, pengdonglin <pengdonglin@xiaomi.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 11:21:09 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git ftrace-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/07178702098e0093802a251e3f8701d8fa1e8c78

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
