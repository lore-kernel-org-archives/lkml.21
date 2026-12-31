Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760457;
	b=JqpnsAdnXiFvdphn/Bt1h8xoZK8GZkPUzusqLzGg8UCX8eyZv1EYywS0DzIG+mQU690O
	 EzlN/sr8tYSv7DBSLzthJWmd6pKS39icrmEyImcSCDlNpkx883rONT63BxUB2obWUT+Tx
	 MsieCvzUe1lXaOVMcuhUF3wXEA/bV3NGvZTk/8Xa244YccX2oLTWWqrRDHVxXnq76lg6R
	 OXfwv8wNlc8vPlMrqKF9YC50ohE/Ziz+Vl/if4GhjV7UJUJ2avqY81fl+q2VUKRg+izPD
	 b9ht4rYPf5NlngKu3amnWwN/gEUvTEqmr0Nben70lns8JGzhNI1vPSJ0OWqs2eucRIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760457;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=N4JUVnQRa1arV5Er0dxM0xyJxBj0HkdVWpymMJ7c4UY=;
	b=Xci9cPN+yZaSoMK7ARO2w2np2LHtHdLNf+S7tB6XZfwPgUiq6HGM3GWZDng5bJi7gMDb
	 7ArmK3teN5H2pZhF7pfBWuKdK06vtAPost/u+bShHqyxcdu1slhi3N3PMX91Tmz3USVcF
	 o0pwBhbCL/GXyTRcHOC3tbfJiCehRnQtQbnZCsIv9kB7+KZut9hoU/dCyFTjVsR7GMiBM
	 qFBFmLxJwFwSG2AkTu6VUm3UmbXPTy31LGSJhbJf8yOs2Evq4Z05ECgDamdQKF2C8vBQJ
	 LgOT2K/Rcy3crfffKXEnO2AKhvrT6T+/PrCc4/pXelxZuzFR6/+45yFHVR3R/VLtUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKu2LTic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53E0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKu2LTic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB6A1F000CA;
	Thu, 31 Dec 2026 23:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760457;
	bh=N4JUVnQRa1arV5Er0dxM0xyJxBj0HkdVWpymMJ7c4UY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hKu2LTicRwRdjm2TZpVKrT6kuswJ9CiLwVMWBZTCuWHNa0cC89aYuY5iZR+dkgaJG
	 pYRVw2x8ohYcqTiG0IoLKSb5azb1XWmXidqqkpKVDxXALGbRfIRbALRKJRQx+XRHgI
	 vfqMdk6d+pE2Ahd+P8jUBe3AxIOsQjzUuA5t7XdXJiauZ2HIPkJzRZQMr1mX0FKkwT
	 RRHS6jf+SlXSe6vm2lvdyGC+HCd7gGTJt2ySMAqW6hMIcgzEgXSxS5qPFuZJmbGHPm
	 gVf8lJnGmQCKuv2JC5f+IVreLiudvabftNMPFd8S9ECnlDxao2Iw3HmnogELE5uzBt
	 3M3sp9rVMXzyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79F02380820F;
	Thu, 31 Dec 2026 23:40:57 +0000 (UTC)
Subject: Re: [git pull] drm next fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
References: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2027-01-01
X-PR-Tracked-Commit-Id: 3cdc1429d35b9986c28708010e7d5f432b37286f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 211c637f587463fc36ceef58dbb5f204ce0317f5
Message-Id: <179876045602.40458.1849596189661523706.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 23:40:56 +0000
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

The pull request you sent on Fri, 1 Jan 2027 08:46:50 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2027-01-01

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/211c637f587463fc36ceef58dbb5f204ce0317f5

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
