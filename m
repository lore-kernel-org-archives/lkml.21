Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973644;
	b=U1SyMtoPwouNiHClcRDLfmFyTINBsgUuNWzI0qRCxG8DblKyGMAQTG71Ivw8KEu1HXh6
	 KZOm8VmZuq2sJTvtkdr+VWGjw/4C/wDvNyViXklqnVoBV7wOC5Jjg2BaDnAyVwKGJKh7Q
	 AhoLYAcircw16Nt3JY+PZPwNeVlt5cgU/+Trp8aB9Ia7rhK68xsd415WN82a8I2VmxBM2
	 vHT8Rnk3pSd8Xz5OixaVZC7z5ite9+LNiJ1xso9rPUsRp38ugZPYhkYeSI1o22xkVHIjR
	 ZQmphuHYKsRGEMZLKB52RFdf2IH5dX5r2h6+of1RCoKiaWsn0dD3Xm6aUR5/CLZ2WEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973644;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=liv3vLGFpghmgZhX9IkKz3UaLqjweZpmsicSj7O3dBE=;
	b=EfbBM7y1MeV25sOhvRGUPW1MCqGP3N/3Asl+WrUsj9RxXpR3Dv5dAgSUmoodt5rXrxep
	 +pIQ3lIROtFcwmcTbvu0EfAi1l0UK6Z+uaOLLWXNCnT8Yofvs8zmXXh646+MkH3EelB+V
	 +bpJm+rzAfcsvI1EqP/Pq5YVUEejjsff50+4fO4MGD0OQK2P4l9mzjjDBlGMabckwF4xS
	 mE9vTSTMBwsO3pDF5DuXAr79+Z1ikDCD11C2jF3XpcfbclOlGXdZixhWL9HV/DdZAkeOa
	 gsER88bc+NXKJU4jh/CBFhcDkGrHDaZaldiPQNf2MisUzSdkAs8vl3WPnr6rjMOoBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bK1gYxr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3EC606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bK1gYxr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649191F00A11;
	Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973644;
	bh=liv3vLGFpghmgZhX9IkKz3UaLqjweZpmsicSj7O3dBE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bK1gYxr69DWojpttWgWRVoviL90lyKBnqcRF/VKy5/be9vnynF9Fd/YPtLiDIiNo4
	 KpWVeHsVSox/cDkZUBt/LdzIUPOyrWFQlRcu8yqGyJvhTg67oj6umTtjQrZj6KwtLs
	 B5cTwAOaeb3r9qenao0Z8TkrqvYTfCe/XO+G4l+o+XOQAVt+c30Sjj/8rvwVgMlb6G
	 geeCjcNcKWtmPSP8qCjoZ/5xvyAlzjRwO4VFzFaZC+WRIvJhCHmxI85c8eM8gaXDAN
	 5f2RfPAo1llRyLLAWZa/k1QcTBkoWghfuhSea63aFuCJhIHketvfwIHtOsMGFctzLh
	 6vRopys6XchDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599A7380044D;
	Fri, 11 Dec 2026 07:20:44 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: migrate all curseg types when
 reserving
 device alias
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697364289.4142832.2224810845015487730.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:42 +0000
References: <179641229992.1685598.5751326774683414900@skku.edu>
In-Reply-To: <179641229992.1685598.5751326774683414900@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat,  5 Dec 2026 04:49:54 +0900 you wrote:
> F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
> target range before garbage-collecting and reserving it, but leaves the
> ATGC current segment in place.
> 
> f2fs_gc_range() skips a section containing a current segment.  Valid
> blocks in the ATGC current segment can therefore remain in the alias
> range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
> and update_sit_entry() sees more valid blocks than the segment can hold.
> This triggers f2fs_bug_on() from the reserve ioctl itself.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v3] f2fs: migrate all curseg types when reserving device alias
    https://git.kernel.org/jaegeuk/f2fs/c/7f8dbb0e7e23

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


