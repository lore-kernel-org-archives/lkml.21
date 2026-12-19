Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707407;
	b=dwSmKG+G228XlbROVnNDAACiOaBQDPtSm5i0mXSxFfpuhZbWr2R0YjBAVUpjIhgpHqxp
	 GWqoKvRRVEBE0h0gJpbB+5ST5y9fmTywiaIo15+H1VGKiGdVz7NBX/Xb8oZWhB2ycFwoj
	 X6SuoRO5Cvs9nJUDbJg1Q0Bd78hrPfyxvhqdCD/9PrNjiy/ADvgh6alBaDvbpx9n62CmQ
	 qUcpMeJ+s1P/ljHo/SQRDydF1bBSXF93TFpiAmPHrBouehRqX7ROr3s6ht2S/MVSWYd8I
	 7bndMS1R8BiHywBJpTCaYb/PD29Dd2zJDVyh9TT7oX51I7uigDyPn+rkjfJFV2UVdKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=osRo7sTgfcAzuGGZPJwEU3pgchv3maRY+XXE3snanY0=;
	b=OPmKyI/uQ7pxX6xwvbFnVbrg/9wJW3Mskj9uHvC5fjOxp3zBWnFZylDDXOdGIQf+2Kbv
	 ycKlvr+IG43+W26hOZPLmiMqUBov8NPovvL8KZ/F+40Q0vIhJKeEbop0MSRIt226CdyHW
	 WqENMUtXXF5oMuww0Lu4P+zanVQlGXbYW78R09kYqCHlQc5HxxPcg7Hv/pbb/6HJgmy/T
	 Hg4N8HrCZQtUEngLFhik52l0/YzUrBxFLOQpH7jn6ZgTr7VSWm3Nr07+Czk2sEySbip4l
	 J2DpRM8lLeLoeFWRe9H9iTybrzBWDGd1LOEcN97Go9119eH/EKVmu9Qn53FWY3oPikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3cBhP0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC54606A332;
	Sat, 19 Dec 2026 19:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3cBhP0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792891F000D9;
	Sat, 19 Dec 2026 19:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707407;
	bh=osRo7sTgfcAzuGGZPJwEU3pgchv3maRY+XXE3snanY0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=n3cBhP0PsduyjY8RmOtcaltcK3Mas3mokbLtlJY19L2K7yZILkV+bsG/CvJOLJIPL
	 TtScXkMaScCQxjLQrBMQU+A6cJJbEKgy7UVO7M1O/WifUR+5od+nB3XHYMD8X2FW5V
	 En5Ii6llHFKKCLCbQxTRnBR7u6tSdyiNzYNoHZFiKfe391gchcWwRgEq7SKNcB4+Nm
	 AgLtDzabGM2rqOSApoMW5j3MALk9UGWd4OfmUSEia14boVLOTsEzh5SI01LGGJnNE6
	 qHs1b996u6+r502P5lEAzTUWXRJe0wEBEloccNMuauQ8kuMBJOo5GaCeE/+BO5Knol
	 lol7Y+CGFsjvQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB9E39D0C3A;
	Sat, 19 Dec 2026 19:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net] MAINTAINERS: Update Stefano Garzarella's email
 address
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770740602.2441635.219246574743746592.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:06 +0000
References: <20261217154354.757047-1-sgarzare@redhat.com>
In-Reply-To: <20261217154354.757047-1-sgarzare@redhat.com>
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, davem@davemloft.net,
 edumazet@kernel.org, mst@redhat.com, kuba@kernel.org, willemb@google.com,
 linux-kernel@vger.kernel.org, sgarzare@osdev.it

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 16:43:46 +0100 you wrote:
> From: Stefano Garzarella <sgarzare@redhat.com>
> 
> Switch to a personal email account.
> 
> Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
> ---
>  .mailmap    | 1 +
>  MAINTAINERS | 4 ++--
>  2 files changed, 3 insertions(+), 2 deletions(-)

Here is the summary with links:
  - [net] MAINTAINERS: Update Stefano Garzarella's email address
    https://git.kernel.org/netdev/net/c/8873630a6911

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


