Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181960;
	b=Az0w4z1MWiRnHgJJ7UBYBiaRHJClpMtNRJftlS5xeevDqhjKvbEVDGY2pWRbtNkHNQ63
	 dAfF3gyCwLhjVPcUKiOzmzLiFwkCKeC9kmToejh/grWYbWb3fz5noPO5rJ2WcrHvhH3yP
	 DLXW0SXqvFogc5ppqyJUgLGEjY7aobdxOckBm3rO5CGbKjkcqp6vWH8lZv41o0+J0/S88
	 5vlw+CTYTxMPejXx0gpjil9FoeFgUu+1VF1ee8JorHnxf/52wMEOAL8EJyjjvPTfDlEzg
	 Bahwmt5WPOKHhEpZyJer8qgVJWLvxne3q1Pv3jL2fJJyvl6JMJLRmiMrbO7k0ITp1XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181960;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=RBDorSbxbbel+PgHFXGtruSlr2t2zNdfJBf9QMNOa0Y=;
	b=ey4yEE/nybIBr+4OcIIvkRp0fMkNNbtJlCD4jwY51FsWZgDlCm+BChmR5Lg2DvMUaE7C
	 9DJ/gbA3pPfHLCPgEfi7RXLV6klR2BwY/asvF8RJkuwlytTx+ED9Cr8hvlijJXB0MADwp
	 hu5i6dkgSbPCFPePKad5EdxELT1xqYUcLNndWcIWFSkRD7KA8h/XlWmQtnc8kBhiiraqD
	 tjg4euIuEIbB9Uda06gGubkXaweE+jzA6RgqEDBRLaeQ5DA469XIrJMv+QbfmtoVD32YT
	 /BXlj7FN+574KTYUPEWOfa4oika6rngXBxUjzTgO3zVNnn6Aj3Ae6Y3tkYSJXugn8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICOGTFqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ECC606A681
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICOGTFqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FC41F01563;
	Sun, 13 Dec 2026 17:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181960;
	bh=RBDorSbxbbel+PgHFXGtruSlr2t2zNdfJBf9QMNOa0Y=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ICOGTFqjavu1fFGhUOLGBdUs59u9YnKjZxtsipBvcma77Na1MMLTA2y8KBMOwee2p
	 k1GZAmQZUT902Up8YX0bo5mRqVKnnurjkmJ7VaPHHKbWSYxz9EA9KvwZc68X0blqiG
	 mwJRUEpXO8F6uhtki75hNPRpK90JLWNCGGlDt+KGft99GOdqlOctCOHjS/q3qw7WT4
	 vXrC8k/I9eFUR0AjcYi0cXNpo0G+Mya59T6vke9Gc4ByMneH18MawVi24zYI+YMTAJ
	 7jFFRWDPCKwl24kqt92f62d44JBocvYzRDWfRgZ43IdfKZatlLjzBoP3jrIqS0xuV7
	 Oc/hYoVpwlw7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C383808236;
	Sun, 13 Dec 2026 17:12:40 +0000 (UTC)
Subject: Re: [GIT PULL] probes: Fixes for v7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <undine-1797170943635345650-1379814b59ccf14b@undined.local>
References: <undine-1797170943635345650-1379814b59ccf14b@undined.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <undine-1797170943635345650-1379814b59ccf14b@undined.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-fixes-v7.4-rc7
X-PR-Tracked-Commit-Id: 96b9b8d5d17cab4db68db8118d6ed0d4ce1a0c97
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ebcc49283d63fc02c9b5df632b6a407615f714ec
Message-Id: <179718195919.1906277.18415452605373319815.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 17:12:39 +0000
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Chris Mason <mason@kernel.org>, Yifan Feng <evanfengff@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 13 Dec 2026 23:09:03 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git probes-fixes-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ebcc49283d63fc02c9b5df632b6a407615f714ec

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
