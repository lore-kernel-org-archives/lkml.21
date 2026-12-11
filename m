Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973638;
	b=ctxsVYuW5qbSorB7zLTG0tlYBXnOSg9AWJjMqKLWYdmjJizi7gGcxdRFExh+TSwGAoPX
	 4q7opV5T7DBrYmum5oRv/ldXa9Pi7Y0PwUjnY6fmpGFgRip0qtm5nSqHiWsti4gJ5jGJv
	 V1RJps2zX/Wvb+196vqJypJ9eVxfAmFd3U2pTu1ZLDQvQLidfMUC9Y9bU7/E3DYaiKJ7g
	 dj4NWbVi0Rpd8+eh+zGGzCNwVG4qPuWTri1DOueTm2BxPmMoGI6Fe6dASFIcO/8+1MJKu
	 Y+nUVjN8hpUmUSBZbOHS3GRAeuoEtWfOPSI1bz3klXEwILixUwmIubb0yBJmXudaBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973638;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5KSLiniNF9ZkCHu1t3ohaQTRbxWFUBIl7o7EI64Ie/Y=;
	b=BAD0l73nG0gQjCyP0QmUGnOXP2+cYKpe54sAJMTd4+kgHEVeCZmhsK0i564FnOnU5i8q
	 cVK0ukfAaWzG/8Nr20A/F6qHr8pd+o+O5Lpjl7py5q9eCjemaIZ8KOzFimpi7HI2M5xmI
	 6vYDSduOApk/ahUR01mULfnIvOZvhS0ymYLw3tnVnHlSFIwrgiIQMF+Fj5yrCHNKD2adW
	 7fg7e7MNhVzqqXtMbJFM7BYhn3cX7kY9cv+/fLEPq9b4rj6u0qgCYzrYJyPfs1Wc25lp7
	 TaP/SYSF94tK5hbGtK3s+WJ4vmITka3xYLqE9EDonOkTPqIGc/nR5bJWbLEUuOCxMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAMhW+rz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B980D606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAMhW+rz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DD71F00A15;
	Fri, 11 Dec 2026 07:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973638;
	bh=5KSLiniNF9ZkCHu1t3ohaQTRbxWFUBIl7o7EI64Ie/Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IAMhW+rzdw77k0WANvGPH4EOf5L5v3V1za9Dl25NavMkV8JuDlKZzvY1NsWIDwNKX
	 7X8WQQ5/m/uq08Dg/XlyZ7qm/VnEruv46aZD1yaduMCDuj7LIu9e6XcC23FcHG64H/
	 qxTEXx7BD3akLjhcVb9mYnK7SGjbh0Ih9Hue4XikeQ6P/QV6Mm5gSIbWRHvsalOai2
	 ywkm0TT+mh62CZqaaj23EiRL/uxJb2EpfbLxqLRJQcZAG8VKizvH3ISR8eheDLrnbJ
	 DxVpexQ60tNI2oDgkxZFBDgxVpFowlCgFbBYl2RHuWUEjY7HQ4kvqhXR4OxNFPL7mV
	 hhC7pSAR0QOIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59DCB380044D;
	Fri, 11 Dec 2026 07:20:38 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't read inode->i_ino after iput() in
 gc_data_segment()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363689.4142832.14568492614416570863.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:36 +0000
References: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
In-Reply-To: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
To: Suyuan Wang <shyckless@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org,
 devnull+shyckless.gmail.com@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 18 Nov 2026 12:53:20 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When gc_data_segment() finds an inode that has both the inline-data flag
> and a data block, it puts the inode before logging the error:
> 
> 	iput(inode);
> 	set_sbi_flag(sbi, SBI_NEED_FSCK);
> 	f2fs_err_ratelimited(sbi,
> 		"inode %llu has both inline_data flag and "
> 		"data block, nid=%u, ofs_in_node=%u",
> 		inode->i_ino, dni.nid, ofs_in_node);
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: don't read inode->i_ino after iput() in gc_data_segment()
    https://git.kernel.org/jaegeuk/f2fs/c/898434385bb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


