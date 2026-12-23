Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064260;
	b=kAOFE27TjIAPMB24eQC7zA8dnZ0UxtxLpU9uXDakIa+FncKZXyCxknukmSN7dzIknoal
	 4dHJUF17FCHcYvQ+7RGtgF8SfTex2LI3AcjqeylQ3gJ1Nxvwq0fi3IB0b/e+zKZQdHefJ
	 6cPVlRr1XeuS6027viPOIbsEvOgWyXm9ZMXAGGzyZfebvwJiz8BkwGdUdg2V9rGlw/QVE
	 y53UtnBlLO7JfLJ0Au6cxxfCGe3oXJ3lMZoTsguVUzoNNpDA0JQMhyd3bqP9gr7JJDs6s
	 u9mM0Uvfw9x6UIRB2nnT9IX19OaBAn0rHk6j1+L/+W91StLWqzDaByFEhbKRBQdvyIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064260;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=g0L43X1Bnlz1rpFyxyjH7jRYOnrJUItlJ8uGbFAuB+c=;
	b=0W+d1ymTN626hsA5S6C/wxE1ZTlVubE9yeaKhV4iHsm4Qs49AIVTvYXqho/8wFsR2Xdd
	 R7CTqWnqYqLRRgHxW0EYzJ6Tn49hjdy7E+B1cN02MEmZbD3+qBAl0Ha5HhljtXFpGxcJU
	 T1Q/gVCv6s41qA5n1r7xrhhIpYyYrVnDv1QZWOgFXYUf+E7/LktWQr544MbYj95Mxbo4C
	 yO+pxY9TQ69SnmjVkAie8UTGGdcEyQuG2nHrDMJZ+Yz4uAXHDm0SPjxk0r9WAvYcfAx+V
	 g1/fwIivehL+z+E5JJ0CXzn1X/sJFF8as4fQDZ0+0ifBwJmw756Ufki8PuUjEJxns1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdFIA0Y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DD6606A689
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdFIA0Y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9A71F000DC;
	Wed, 23 Dec 2026 22:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064260;
	bh=g0L43X1Bnlz1rpFyxyjH7jRYOnrJUItlJ8uGbFAuB+c=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hdFIA0Y+8m2A6o4PF7yjirfqq+1xFkvQq1VwS3Rg7s6np9dk8KABb8VvwnZYUP8rT
	 cNAxw8WSLSmnMgGd0gV5ZEUt2jG03R7QlUO4RCyfpHU0sFB6LvIU+vdAshCNoEOayO
	 kHa9ZAsRc+sgqpKALgc7gikoTCNgEOQf2tF14w3WnYnu7zL/QDZpAkDtduQ5IJdq2O
	 LXVyiYl9f9YZQD5XWY4xx0ZTnH3Vd27YEPJSAO9JcFONy23SWioEuHl6csgC/YkKrt
	 5j6Eb+AuTy/xJG7qAbgbuijzNjAgg0DbopjpQESvLFY94Rg4e+qRX2iz0Bscx0CSXG
	 jJfaAscNVmoiA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FABA3808236;
	Wed, 23 Dec 2026 22:17:40 +0000 (UTC)
Subject: Re: [GIT PULL] ktest: Update for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221121008.72e87fad@gandalf.local.home>
References: <20261221121008.72e87fad@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221121008.72e87fad@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rostedt/linux-ktest.git ktest-v7.5
X-PR-Tracked-Commit-Id: ff26c993cd07a7ca9958e1dfeac4ed6584c01221
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9f849f9ba01cde5db6fb212b6a50fd9c05c6371b
Message-Id: <179806425915.2001529.17158780365214625765.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:39 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, John 'Warthog9' Hawley <warthog9@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 12:10:08 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/rostedt/linux-ktest.git ktest-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9f849f9ba01cde5db6fb212b6a50fd9c05c6371b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
