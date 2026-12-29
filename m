Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510810;
	b=SkSNp7hyOJCIYjs/AEy1EzwJGYzDfNx25PCafspoRz+GczWnoeXlV+CT4vO4IGRAuKOo
	 ZitVJecKrC4Z1GdsMSay+FITCxeqGFU37PDNLbzDSD6tgA2tiBTTRVBotBBlWkLw9eWWH
	 KuhTFdOPli+mXmP4DrgkZl03IOt0dCY1JxcVBmebRcd5rpNr3Vtx+c3j+AnnFH5x/8EBR
	 oyjJsjuroqXXIgWCYFfFSL1SpD63LaDiXT/H3/NykfdhuVpctQpMG9tI2W1+NXuwCDGRE
	 4M3Rbj09+mEZzawk/EQA6/kz+WMLLvy9cfceupI4ASkgvFaApc8V+5IqO8EzU6Gre1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=W2czezM0T3S4bxrgJdhFqnoHhuBDRJzirCWXxIlc1IU=;
	b=siXFSdAY1COVKRE9wSI82kHr7uKMBZQP2HNspiTJsKoPRQJDcjBqFfe7F4th1qw75Gb6
	 lTDEduzjep8pMMKdQ4iZkxLH0gZDslHnAsqC6Iv4AJIm5O1oy2VqVVLWPlRTc5Mq3GUGQ
	 6GUKP2MKtMIn+kVNZh9XKiy9Ozzja+L+/z7zSvFRHhoaplMRNcvOdh5krzhqk4y2MwQdk
	 yFsLoXS1+OZKPB/UaM92IOa6gFAgaYY8vewZ6o3r18+uxPEtKWUzeZs+/aHxw985d+CQv
	 ZoHHXW/Q728IJOk4Y7kV+LL1ZkQSY5UA6tfv56C4fpaL2O/lJyTwGA40cRO86dZeOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mboQfllA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E965606A68D;
	Tue, 29 Dec 2026 02:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mboQfllA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B7E1F000DA;
	Tue, 29 Dec 2026 02:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510810;
	bh=W2czezM0T3S4bxrgJdhFqnoHhuBDRJzirCWXxIlc1IU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mboQfllA366cP50bUwHrBiSVntrvUfSYiUjOU/rs8j2qBHrNWkuCK7J0Kx1lUykoH
	 SxJ5+fB6JsU1WQvSToWtKaZGVkROhigZOMlyrtqoZmNGffEKrx5WbP4a8gfokDFFM2
	 t3neB+qxAZBd5/MwNS3nguMhLTY7OVBjoN92V5Xh1XxEHyMsNnK817IhQvwjUH8mPb
	 XAo9fKwAQMGeiPiadcL05WWjrxwrs9A+Nr65dTvI1sT5+Mb/jlVvR6l9odOPt9mNDr
	 2DQMP7XZLOzAmsOppFdi7BJloqG7p87fXrB3q+4HwP8NslIqc9o+UmFmdtVyOsiQqJ
	 KyujjfgTeqrVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CEE5393106A;
	Tue, 29 Dec 2026 02:20:10 +0000 (UTC)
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
Subject: Re: [PATCH] ptp: idt82p33: avoid deadlock cancelling extts_work under
 lock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851080878.2124538.6871930583581952446.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 02:20:08 +0000
References: <179790680528.243262.10256152203091994006@whu.edu.cn>
In-Reply-To: <179790680528.243262.10256152203091994006@whu.edu.cn>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 10:33:25 +0800 you wrote:
> idt82p33_gettime(), idt82p33_adjtime(), and idt82p33_adjtime_workaround()
> acquire idt82p33->lock and call _idt82p33_gettime() ->
> idt82p33_extts_enable_mask(..., false), which calls
> cancel_delayed_work_sync(&idt82p33->extts_work). Meanwhile,
> idt82p33_extts_check() acquires idt82p33->lock, deadlocking if extts
> polling runs while ToD is read or adjusted.
> 
> [...]

Here is the summary with links:
  - ptp: idt82p33: avoid deadlock cancelling extts_work under lock
    https://git.kernel.org/netdev/net/c/0b625e570aad

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


