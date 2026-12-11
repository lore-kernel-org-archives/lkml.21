Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973640;
	b=dZyfQZZvitHeqwcGoOndrE/4SXwwAf+MXoeaaYRTY47T4nO5nsbhUSQLvm1GJDSlsWi9
	 DJrN2oKRLlNcqmHtbqyNSNusENUaNAGT+Yp4VmLGP7wwTuorl09UaOkRDTwK76VVSLT3t
	 H8ToT7oFeCJQleoyC1rW/LryO85sr+Zwe8/azRgObLXlWJt658rLmXyCTDDosaoHEbPuQ
	 8mImiIlG2ehTBRMds/B5fwTNCxjflMbzE1/1TRWA2mGZ9KSszl84ELo73+S3sHvWh6Goo
	 SuX5SEcMOzAJCXeqeysfha6QIDXNJMfbQrfjxELdJWHHmtgmwUXtmBOiEyMgGhSzmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973640;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cygm0cQdj1FvUqqNKrwRbbt/esGlaj6coD8DvQcLaQk=;
	b=a3/y3aG//fkp1yjRJbj0zXJuYHkDtAHquPMev/BJySe4v9Netm4uxV3TO8r0ReyHr0iM
	 JdBDSHdGOkL/HS2ygZPiKUtK2/nxxwtOX4XjMus7Bfv0mDyj4AkdJ3PJZWzOFyCHqlWr/
	 NWMAyejX3QgWiEHGF7NBQJjX9rLl8eb2vK/4lcwSnciUw6nbxDNXXrnmwsl40qukq6sjV
	 WoPeZy8mvTGXS934a2ejrM6IUkfUg3/UkPJc5jHZDG3kvKTeInkGspuVnGSu986Ayg3Rh
	 JAlTMzNZ7EMDf9zSUdBgxe/p/bX2PSAW8CYup7uVIL/ZNteG19vmn8ElOFNTlmTzkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e++kwaOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E766606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e++kwaOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF48B1F0093B;
	Fri, 11 Dec 2026 07:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973639;
	bh=cygm0cQdj1FvUqqNKrwRbbt/esGlaj6coD8DvQcLaQk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=e++kwaOuKr/rBzIhbcz55fd+kSKvUcc1M4X+XeJPC7FRsuyi2PO0RV4jRP3h3lgg3
	 0dHN7MfkEo6CBfZUPw5purivL3FT0PuqjUILqE6M81hIv0scZChuCACyHPRlbGdu6I
	 I5JxKTIWzUi95VAauH/dLzIxIIF/rpOzCSuaV4pbM8uOZBDpDWEn+iu3T1hiBu/LOn
	 yryePBsGOuNgXJM1iqtaB0c1Bc96eFTfrczI5yyxx/FZFEhr0CwE/w+UoBTVLnz19q
	 G84jD3HneA+dvxMBiPAvIK7+sbwwJSlYz3GbTjipFt5rry0MBAEZqI2nKq4+q3ds7O
	 1yLfTFabM+g0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BF1380044D;
	Fri, 11 Dec 2026 07:20:39 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix use after iput() of inode in
 gc_data_segment()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363839.4142832.14723225183886388585.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:38 +0000
References: <20261125103502.30568-2-fourier.thomas@gmail.com>
In-Reply-To: <20261125103502.30568-2-fourier.thomas@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 25 Nov 2026 11:34:54 +0100 you wrote:
> In phase 3 of gc_data_segment(), if f2fs_has_inline_data(inode) is true,
> inode may be freed by iput() before the error message reads
> inode->i_ino.
> 
> Report the error before dropping the reference.
> 
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix use after iput() of inode in gc_data_segment()
    https://git.kernel.org/jaegeuk/f2fs/c/898434385bb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


