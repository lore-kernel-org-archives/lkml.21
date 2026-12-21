Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896851;
	b=TjbeHF+i6g2UxTj5edF+CcSpEUToJ4++Y+xbc9cUml4+MAr/ZxrLfby2SVnjd1JIdRI2
	 eXshYb0UbBfRGuLr4MnlsuHIPPOiN761EWVezM1xWEabGyQ1MapvT32gRD5g5On0NYGiE
	 ubeX9buuL6lDaQfCLVhwFn/aZcrO7h73AAeAsQCj72kHDDMtvYJCWjgBWbwz9Dvz/JT7o
	 IE0yt1dAF5OxaC+YTO+3b0lXQCaGNquxh1pFaLmCGsDoAVUxQK3TV88w8hKTw7dEAvGOI
	 iYtkmv1Aujn2Z1cN4EAQzCFZqF1KB1AJ6v0AqssJFpHkrF4mat64o1guOJPbj/brx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896851;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=b4Hjcn55lVd4CkT6QnCPlRCchCw5Mk11pE3RGslEr1Q=;
	b=ixzZ9rQs9x6oWUyuSenk5Ol9h0JcAK7HgSfWeJnJKYJ+QRCIOelDQ6B8dIq2pe1jg4YB
	 SC9znxKzBUhAaGEju23rrSDoS2BkIB6iqpvZvo5bAtm/RGL+zcky1KyrNPEBy5uTcBPd2
	 kTv2POSk/e9QCvoognQJdPzy+tzf08q5Bms7hhrFPlFCDNMucn3vus7y4jJBN9bFt/bs6
	 XlDwoxlADg9fgDxpCWmAbCMrwsRyULxLgbOR7adSvz32uO88IQhZWbBoSpwvPMjF2e+Tc
	 /oCp0WWgpAIDOQeP1QMvHxdLOthFGPTtZXR/5PXTohZXzBoWkTa7a4PGDbJJNZKU0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhvEo1e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D91606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhvEo1e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87551F000D9;
	Mon, 21 Dec 2026 23:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896850;
	bh=b4Hjcn55lVd4CkT6QnCPlRCchCw5Mk11pE3RGslEr1Q=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ZJhvEo1etdQKa0ufvAD4aY16Mz6IvZspNC4q1XQbDmKf6R3m0TvG23FRHShGJjczB
	 wwatDtJ2cf3Gw459X/3/O9aSq73MchDtdGDdqDanQsjp//o//xYsaN4SDsiFsZpBYQ
	 RpyXrWHGFTZx8VsoUaMImLIwrJdoNje0pN7gSaRkIUETkql38LitJWoS2BWW2YdE/6
	 uOVwgMXYLWQIHEAlvm/1Sfm4j4RisS7bcFyrZted9dysdfsAcuE59DEQ0r9RqfDCRD
	 /5fuyFhflHJXUYXQXS/VUlT3ow/wbB9Wxs35dGU0C0v0cHLu6+X0gsA+vMEO8HyRcg
	 KvOdlVvLSYCIw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC8B3808236;
	Mon, 21 Dec 2026 23:47:30 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull powerpc/linux.git powerpc-7.5-1 tag
From: pr-tracker-bot@kernel.org
In-Reply-To: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
References: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
X-PR-Tracked-List-Id: <linuxppc-dev.lists.ozlabs.org>
X-PR-Tracked-Message-Id: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git tags/powerpc-7.5-1
X-PR-Tracked-Commit-Id: 18aa406c518c80e1665c73b7295b7c7a4e296a17
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ec4e0749e35703e078cbda5103fc050801c33de5
Message-Id: <179789684941.461897.9934469794782481256.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:47:29 +0000
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, blum@kernel.org, bwiedemann@suse.de, christophe.leroy@csgroup.eu, enelsonmoore@gmail.com, fourier.thomas@gmail.com, gautam@linux.ibm.com, haoxiang_li2024@163.com, hj351016@gmail.com, hppiscas@163.com, julianbraha@gmail.com, jyoti@linux.ibm.com, kmehltretter@gmail.com, linux-kernel@vger.kernel.org, linux@roeck-us.net, linuxppc-dev@lists.ozlabs.org, manuelebnerli@mailbox.org, mattst88@gmail.com, mkchauras@gmail.com, mpe@ellerman.id.au, msuchanek@suse.de, naveen@kernel.org, nnmlinux@linux.ibm.com, npiggin@gmail.com, passynkovsteven@gmail.com, pbonzini@redhat.com, peng.fan@nxp.com, pepe.schlehofer@gmail.com, rdunlap@infradead.org, renzo@cs.unibo.it, ritesh.list@gmail.com, rosenp@gmail.com, rppt@kernel.org, shivangu@linux.ibm.com, srikar@linux.ibm.com, thorsten.blum@linux.dev, vkoul@kernel.org, Shrikanth Hegde <sshegde@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 16:07:04 +0530:

> https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git tags/powerpc-7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ec4e0749e35703e078cbda5103fc050801c33de5

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
