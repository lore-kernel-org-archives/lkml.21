Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049480;
	b=ZL0fGQrMySRkYyu4Lpxu/UA81B1ga2qC3SlRtx+eIM1bo604GuncLWGpyDFbpgpclvLL
	 eQiBwoGyawU5dxgtI6/ROz6xHxa1tgUBcGwmOtS8DC1NUCeoDsa2qwZA6M8EL7Xd5tpxU
	 YZdMyjVMb4oOsW6A/ODmD5ZrjHz+0ENk6V0xWk8z+RElHagsMF3fhTXq6R6vQbQS1QGQ3
	 I6oY55EZPA8pq2vCsB+KepVFW8J4YNNYnFxchO8ujdE7O2nB/0wlaJTWuLt5FV4OwFxcB
	 wkwaBdfIr2PYQI4O9cBAljUHtDgntVcgfvn/tD1JcNEqxZDQratH2Cz4B5N5vtj4YBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049480;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+HXIpevBC8CoMYFkjYxOTQwGfJTWfAvYjpi+XflOvh8=;
	b=tgPh1z9405QQIkWAaq8jlhBUNZDmaPFXd4bY8XgAv3iYpEt9UYNVlGfMxvSy3Bw6iH26
	 b+ZyYCKBVByUBBU3Nx314ZGheBguNQFJ4/4KzHZXzp5BuwmBd8RLVOkhXlYtAC9wsmizk
	 +Ogdmz/fPiW+zIAPKMo5Pax8Ov0g7mL06w9JFv3sp+QMdQc573bLQbUtKl10AlaIs/2dA
	 tla76/1rJB9pnBJjjjQgHvElPec+3nqC8a1Be0rhvqDQcmoteLkWmo06YkmY+EwMxM3jf
	 SykVVf9nFosusAa3ba/EpD8HpPs0pc5ELCvsLeBw19sALpTWTDH83dsZ4dLJ99aJZvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEZWdUar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32D8606A333;
	Wed, 23 Dec 2026 18:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEZWdUar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC5D1F000DA;
	Wed, 23 Dec 2026 18:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049479;
	bh=+HXIpevBC8CoMYFkjYxOTQwGfJTWfAvYjpi+XflOvh8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fEZWdUar6UIzJQ8urSxvozMMiIdIQTrA1Tjb9OMuXuDab6yhsqghMX0pEhCcNdOLR
	 +pWQzC0wV4WesX9RdBDkmcmtyJsoe1MPfLBhXMYnuHgaipLWRStZgWJng81h3eMgUa
	 M4qfMT17W+1au7DqZ9iNdN2iBqDwX4vdDhj1j5r7ypNupZJZ8LQiHLc5X3NM9JGnms
	 JrOCblvAz5LiEGRLdM75/oIlOQhtzmPZYuRyd78ZY94XSNzBbYGrEkcHcESIiAkEGQ
	 o85XMGMOdhIoqA73JERAgim70BLqSdLMds+cBaucJ5q6qDgj0sGau+FcYsEYpPJCoG
	 9FUlWgKY+KMeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B037B380823D;
	Wed, 23 Dec 2026 18:11:19 +0000 (UTC)
Subject: Re: [GIT PULL] Documentation for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <87y09mlbsg.fsf@trenco.lwn.net>
References: <87y09mlbsg.fsf@trenco.lwn.net>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <87y09mlbsg.fsf@trenco.lwn.net>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux.git tags/docs-7.5
X-PR-Tracked-Commit-Id: d5bf204b0904bed8e4a9f746cc9cb114d8203629
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: bc3dcf3703a9317588fe68af371657375a4943ca
Message-Id: <179804947862.1843238.14304284126085168544.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 18:11:18 +0000
To: Jonathan Corbet <corbet@lwn.net>
Cc: Linus Torvalds <torvalds@linuxfoundation.org>, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 10:49:03 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux.git tags/docs-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/bc3dcf3703a9317588fe68af371657375a4943ca

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
