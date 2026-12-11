Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973626;
	b=XMN0+c2QN9d6XtBXccC9eo+3vrh/FEipzzBrwADdrVZDvOTgjwP4+LEz219SsLxHTX8i
	 7mjBVV/ypdCXBMMN1q4btIJachaykAmzsej/OdcX6Q687YHNF4XCR2ZUnuHYF1G64ASz0
	 gDncKaruUZcHxOJebo9al5iUpy8iNabKOG5lYW7d9qPm0NnAPHxML5vGKOQPlcRessiEc
	 BBM4bYhDGHbaY2jwHZZe1MFYvh6C3vDec8jiC0yWV0gHCdcsX3ewSUi5dPzCcY942KP2u
	 pRoeFmz0F90lSm4ayl8AwmxKvRYZgu6yStmDTjr1B6TrXp36u4UL62wSOur/rCz6bcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973626;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eYdqzu+CXnxS71zpLpkWIUPz9WJAQUlTVtGh2Ub6zgk=;
	b=Zf7h7oFFoZnqnsqxfInUHQ/KIEUYLAS8ae+4WmntbnqPDwJa+LOXiArba7+IKkbFpGW4
	 gsQHw90dk87qYHI4/X/SfgDqOaIbtlpKAWaeMKlhsseJQrOi4606gXnEkb71GS3dHSHEP
	 9/Fks3+TzOMELurGNeb+s/fvdM0M8csqSlN8rh34+2lbhU0Vz20kXJbrgAcBb9Kf9/7Pw
	 XDlL6kaz3C/Lt5HyhEl/ONrtE652vBPGSUB1uVZiaxudpnqoyb/OfV6ZBFK78re9dNJDc
	 Nig5K3W4IdgjfiFqQausP/rVtLUIK4qH5rVrOwQsQIq6bzoOfO8VML/2GDEgLOI16jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTpStAEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DD4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTpStAEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665581F00AD8;
	Fri, 11 Dec 2026 07:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973626;
	bh=eYdqzu+CXnxS71zpLpkWIUPz9WJAQUlTVtGh2Ub6zgk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eTpStAEPmvcgQEOTSevRZdv+geZHIiG1OPDCpd1k2RRzAnzml9zMenXmWsL+JA2g1
	 K/l7c4/XNTahdw18ndoPY/6hYyqV7WHw6UOdsDQ0nZ1h9w8pUHLjuODshlqK04kT9Y
	 MyZp7ao4gj6jOPBRkofqzLUpa5vh7yR7iHLlLsJpT89LkHPtSUl7v/KwhQSaZOiFm+
	 dby5CNziDl25vzyae7NdV6/e2yQrGGn0ZRlBX+3TWl/ygTesT/UDL74Jg4nxMTA5Zc
	 07fZEXoyKxPrOE3++6mNU/eTo0BjlXQGYOn1yrmGe4weQ8A3OpSdu3y/e3M6q25fNR
	 RIk1Y3qgsFkCw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5998E380044D;
	Fri, 11 Dec 2026 07:20:26 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in
 secure trim
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697362489.4142832.17564059487771610465.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:24 +0000
References: <20261119130814.79404-1-dennylin0707@gmail.com>
In-Reply-To: <20261119130814.79404-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 19 Nov 2026 13:08:14 +0000 you wrote:
> F2FS_IOC_SEC_TRIM_FILE only checks that the file is open for writing. It
> does not look at the inode flags, so it discards or zeroes the blocks of
> the file even if the file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can erase the data that is already
> there, which ftruncate() and fallocate() do not allow. For an immutable
> file the same works through a file descriptor that was opened for
> writing before the flag was set, although f2fs_write_checks() refuses
> writes through it.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject immutable and append-only files in secure trim
    https://git.kernel.org/jaegeuk/f2fs/c/10cc3bfcbdc7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


