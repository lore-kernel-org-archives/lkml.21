Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437253;
	b=U9A//ibibKooD4i/yS4ReK2caS5fCCL0oVuxT7uUIVqhr01itpPZobar1AsKDE0YKAsf
	 xi3tVBJxBhT6X5PvEmIoq6OeVGj+1AtIIM/JT/ZXu422luKuyCVmStVTToy/LEcA+B/LG
	 bjXdEkv5uUiPs85ik1tEwW4i5LhUNiInMo3myVbnsgXC9TRCFpju0H3ApaPxwfMPoFsfj
	 rNsbDne3ASxjOJ59/H1ybo9teRcHS3we84Q48P+bF3n8mMxopc+JhFf9KRGimjn1f2pfc
	 Ly1bD7zmvD5bSRaZjbwAx4lPohFnppCLWVFNR7w3T34dljoceoBeRsTabWyOHUSLNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437253;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/t9KODmby1fZDXfs7+40OljjPXN3/l5Poe08nh46O9w=;
	b=P7D4kcMN/Rx8fsAuuTglArpUcPCo4T3LF36/kbwoT0Pzpa4hE5X42fdqHrQWPRRqGZAk
	 /iM0kh7B/JWl/71XGHerJr4QVmCZNyG8JY8AkuScgmbm2v2wdIoGa40IUqVi10BWi7qqn
	 xoZ1LkrdPMLUqpmPrCv2M86J5OI0HXwRBWVQSYgNWyhTsmtYmm5E14t+tUZ0htblQmRGW
	 s5fjV39MNBZIs+vL00WbFNnJ2uSbXqERMm1lLzkHQGfNwikDFDY1cozNj+I0Yed1eRT68
	 MRui2fU0dLAYA1c7MatsFQ2Hbis3E7e9dVcyQXzSDN1bptFY4l4x0+/KrkRixFx6qBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UUt/1aZt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100AA606A33F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 02:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUt/1aZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02241F00936;
	Sat,  5 Dec 2026 02:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796437252;
	bh=/t9KODmby1fZDXfs7+40OljjPXN3/l5Poe08nh46O9w=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UUt/1aZtAV4RwQ9zCTXsANHiTeNtOTJld9y1Vf6l9ef5GahaDwfaH1ceAjoJS5j3c
	 f4qDRiCPt4Cn3XC+64zgXXsCc/E1nLnUthsHsREWIkAgIhLrBSOeX4J/jiQAW6E2e/
	 hYKB/r6b4RvKSfMK9T24+O1zE3NKushea1wVkNOLGfnzpgFbC7v+g2r9XYxli6lyLr
	 ADJ5/vJIzaWsnleWsVhswZqzB8+89P9aAwHeYYbBhY4Lu0PbmSCqcZQ6LTyKY7Ra2T
	 hKEhus8B17wsroJqjwlLPBWFJ7FHFfsF/I+IIYM0YXYMRDYLclPwNMGQgmsb0rJDeO
	 q55dSN9hVW/Qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C413809A0C;
	Sat,  5 Dec 2026 02:20:52 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
References: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tzxzk1szqktPRZEsNei_Nr884FuhK76gR7MDS3EsfDfaQ@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-05-2
X-PR-Tracked-Commit-Id: a11b38521a1204adac03fe85e5abab9f167b53e1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2076c0591c1f232f3c1e6ce047f189bcf59610b4
Message-Id: <179643725123.2010239.11935167626229003939.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 02:20:51 +0000
To: Dave Airlie <airlied@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 5 Dec 2026 08:24:47 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-05-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2076c0591c1f232f3c1e6ce047f189bcf59610b4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
