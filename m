Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068452;
	b=4fr3zBKeVTmCSTc3BlJvWigQtU4vlqgeKf6THHaNSL42ZlUlcc1radxQ+1IEmPAM2C7X
	 F4PLQjNzd3bnRf9Cq8hJNOlZpq67HP3LA3Qwrj2BuzAosrwG9eEipgp02Tj4Syc9/3A58
	 /cu2bvBFo2z3L+4xLUdfGWeloTC5UuUwqgi+hMzRkDQsURK9WgdiaJWDyPr6eq4kM1F8p
	 hneIJMERSLGGA7e9NSfLZKZEAEKA4F6EXSZ+nVtIaeJkqNbOqWWSXXMjLAR8DKBGJUAPR
	 9Qea1D7Li1HdYDS2OLxk4ev3xlkBbXOcL+aFuuQe0zHcXB+LA1lgGsTlFZl6+Q7d9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068452;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=6M3L440PQ2JGUs2r48nYyvOkNk+YjeqEcFKpNkikgNY=;
	b=sqYoY8BMYQDl7R2i16xwF41Y8fZq7flGzwEfVJxqoHTrSwvj3l+tBjsua36800Llcbij
	 ZsLiDitBh5xqieSlG2SmIpPBoxJwqhuRY3naHandvGA6ZNKYAbo2iJ775B5STRyeP9RaO
	 hQxQoLsdS86UwuxVTccgmhbsdMSU4FBQQv9k3Zq3ToeFEgg44Gih1XYOVpUwbkter5qSR
	 eINOB+0ONil7PNLtpo7pqGmIrUCA21oZvtfYyi9h36oKOUQrQKCEYJLd/61gIAjyymzDd
	 oIX8OAzNKU9i9SYFS4TN4cwBqca3jOryWFp4fauw6oG7YhRp6JGBEHHa07y85ZMIXqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVRAEgh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25222606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVRAEgh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006CF1F000D9;
	Wed, 23 Dec 2026 23:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068452;
	bh=6M3L440PQ2JGUs2r48nYyvOkNk+YjeqEcFKpNkikgNY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=TVRAEgh3jyem14l4xyIbviZ2DUrM4DGLBHxmU5dDNPFZLrYZB3HOj+eCQ+ts2/Lsg
	 ogjynNR06r7IIM40IH4Ii2oxEbCo2RqyUHO5srIU2JmYq3qn+fLUW/fktIVNJC/VmB
	 z4TToJkxridq9Pb0wyG1TkLqPps4gbNR/QzWxP69gcVZ5SRZZ3ytuK8C6hNOPOvj4V
	 M1BbpYRgyjq9mSTkBNqLWwzG0yXr5KcaEFhDCieLi6UuwmK3WzYIs9l9pIYUEmxmfI
	 nfL0+jn9+yWdnihxuJDqT6tQUZgnv9oqh6Q7FGYJ+UukXkrUvAn2cPhvsqsjOiD3gk
	 eXm5cjGWUYDtQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D553808236;
	Wed, 23 Dec 2026 23:27:31 +0000 (UTC)
Subject: Re: [GIT PULL] IPMI bug fixes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayvbowP08WEK7QGd@mail.minyard.net>
References: <ayvbowP08WEK7QGd@mail.minyard.net>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayvbowP08WEK7QGd@mail.minyard.net>
X-PR-Tracked-Remote: https://github.com/cminyard/linux-ipmi.git tags/for-linus-7.5-1
X-PR-Tracked-Commit-Id: eecd158fbf8ab790be161d623c0f2a963171d62a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7f47d5989fa0014a1ad036b4012af29475f59e23
Message-Id: <179806845076.2030591.7002354301655664591.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:27:30 +0000
To: Corey Minyard <cminyard@mvista.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel <linux-kernel@vger.kernel.org>, openipmi-developer@lists.sourceforge.net
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 08:33:07 -0600:

> https://github.com/cminyard/linux-ipmi.git tags/for-linus-7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7f47d5989fa0014a1ad036b4012af29475f59e23

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
