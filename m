Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111009;
	b=NgmEv0pCGkc6p+Le/t7UccBa90kOYHskrunlqMO8ngQEN6M2fEH3Z53N75KmhmNLQVJX
	 Kg18B+GNgtqZR21hUTiVGJepRhIv5egyn5z55DCqYxol0j2tkPIlzj1cp7Yct3poHNJUL
	 hX0bPX41MW6xX1JKIAoaG11x8vFfCIBr0erzzufCr+8lsq9NRr4bMVdTcPqGiLg6iIegI
	 DkoLkRO8/CAtVG1fsi/X+IZLVUxDz7fp9ckmV8dCqgJqmeecSMuhe3PGxG+G2Akb5n5Y4
	 vTjGco91HKLwiH8e8qrr0H0oqXZL461a9FflS9dEpYogOSm5ttsvGYFWRithL0Z4yJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/74/2FOrWqMn5p5f4ddyYki+FEwLpVbXOd8zypj4ZQA=;
	b=RlXXTMToJN79leQ5EvmGVsjNh5YRtWeKXyZWcc71PT49srkBRMDg+z8u4PPubGVNj6oT
	 irrYpa1Y+35WB/YDQn8R7Ow7TRQwySQa3Q2hHKTG/hmYnxKawYCJGBnY+wp/c9iwhkp5O
	 hJHBzVuXIxl34UrEd1OwuAPqm7poJfT/IBWKj/gHLrpz5IzQuWQ7tynZV/23gXUiS69+t
	 xMu4Gf7sLHAQ043G2QaJMIedr+AXyl+hG2e0Lz5UwJsu64rlDBZhpQWKECCVQebm6yywZ
	 6Zv70fd6HjQJeXkfM7jsTOGR6ohi5Dxcv5d2wCpMW04DGfyc2ckyrdWKM7I5d/T91OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyy29MBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3B6606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyy29MBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620F41F01567;
	Sat, 12 Dec 2026 21:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111009;
	bh=/74/2FOrWqMn5p5f4ddyYki+FEwLpVbXOd8zypj4ZQA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iyy29MBsRGH1rhmY2Bh5N7FUUCKSfbxBfAqfdtSvF5zhMPIpJt0Lqu2dmoPr1j3Ps
	 ped15mCz332hM9uK9f7hYbX7QXJIJD4VtmPEXkAngrKqvPUDKz+qMQz4ldfeq+vrqm
	 gfksHO64csu3JHEOWdMTS2hv0ZG5JEqbhJZ+4macqoNSWSq6psVHoVSbXg2WMjr+ut
	 u0ewvllQDumBg1fz7P1zzrwnEfHwi7vq/w3UAJgx/yUL2Umsikg9GEyJWRpmOq4nGr
	 ja0rpkinVa4Nb4U63a0AVHY8nNyzvgimoCNNVxmSYhlCidBNkd4eu4xDJSvU7g64F+
	 5fMgJHlfF1C+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A2C3808236;
	Sat, 12 Dec 2026 21:30:09 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: compress: avoid sleeping in atomic
 context
 in f2fs_decompress_cluster()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179711100789.1495101.13397886426094121459.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:30:07 +0000
References: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
In-Reply-To: <20261212073701.1953219-1-luojiahao.fs@bytedance.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, stable@kernel.org,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat, 12 Dec 2026 15:37:01 +0800 you wrote:
> f2fs_decompress_cluster() can be invoked directly from bio completion
> (softirq/IRQ context) when in_task is false.  If a compressed cluster is
> corrupted and the clen sanity check fails, the error is reported with
> fserror_report_file_metadata(GFP_NOFS), which may sleep and trigger a
> scheduling-while-atomic bug:
> 
>  BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
>  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 0, name: swapper/1
>  preempt_count: 101, expected: 0
>  Call Trace:
>   <IRQ>
>   __might_resched
>   mempool_alloc_noprof
>   fserror_report
>   f2fs_decompress_cluster
>   f2fs_handle_step_decompress
>   f2fs_read_end_io
>   ...
>   handle_softirqs
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
    https://git.kernel.org/jaegeuk/f2fs/c/9b55d6a0e60d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


