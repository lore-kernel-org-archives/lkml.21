Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328407;
	b=fM1Zno11yePYGrzjjAMWYVDRadsuT8uyHB0boRXZBQ/cJR3YjciRqRaq6XSiOuEJNh5F
	 5bxPHoBBwKm3Bsp0TndumQ+tyBMTvcNXaK3W1Dhnylio88V6Oy0D2FAxk8mw8bjxbbN2l
	 MN/PTkZ2nSVFw/8BgB+jr4MkDF866OaWEB8sqwh10T6xIRLHDJpcAqJ9K1xIEkpwY2Y70
	 llh2XY1WOBPzn/XwyrVw46oufwj8nO8Nm3XTRB3Xux97CxL1IYD80tnv54T+Pw627pDhK
	 ZEXwhfVD0UN9gSi3+nITqdXUOx3AHHwWBWmDHO0bpykQrJ5hmuqpvg8CWXErAC8c+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QPF97rqDJVOFK38WXsIEGFAEKRAdsv+PGtDBFrOau90=;
	b=lqkT2Ai/+KDWGYeMRAVviMlJw+QKJ8HSXWkdSNXBbhE2+CfvHdXn0BOWomOCZoRlfde/
	 nx+haso9ojPOmhweKKEslPqjy4Q1844bWvcPaSYuZMi16yMqIyRhcJAtO9ELg/r8LZwp/
	 1fw9xIcw5W+9yym/rwEEJgoVNBBsOM1w1zJZGwo4Hlgup1xlr1fXg0lRHFsDYYI438MKi
	 UN0K4G1REaBt/JGHxGzVPeZdpSUxQsCDqbG/7KlDUAE3Wffu/5b7XriTqjguRUhhzKF3W
	 61MeHBA0Smfo67F1xRcfXsPgqpNKyrZz+ipQJhRi1wVZU53SW3E35BhnRsDsk2kgjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1poyzHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD94E606A329;
	Sat, 26 Dec 2026 23:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1poyzHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D381F000D9;
	Sat, 26 Dec 2026 23:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328407;
	bh=QPF97rqDJVOFK38WXsIEGFAEKRAdsv+PGtDBFrOau90=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N1poyzHJa3Ssm5vQxsGU7VKWP48/WOPS/vxfff+j1LBJwdddYu2TEnKAoYlCxMTO1
	 8d84/KPk6bG6fWEK1vXQeQAc3D0UVaxFF0S+SpuK3r9FuzlYs0LVUS0EHSrw3YS0dw
	 XyTnhXYvHN4Y7F7Jn29Ptv2oTYdRpxaAGpDhLz0cdK5AHPAxYiiejz3CmU9EyI/JO8
	 PQs+vobBhBC0PupYuIlPT+l6rqgFb3DQMlY0Zq1xbNdy7fY6fTpAKGH0CvFOpeXlng
	 nUhdjahhLA71XMQ37vRFFsL05jGbs/NhP8ccvMcK0yQCedQHD+YdBKuH+0REcsfh2d
	 gfEHat4GKmhDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C1B392653D;
	Sat, 26 Dec 2026 23:40:07 +0000 (UTC)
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
Subject: Re: [PATCH] ptp: ocp: initialize system timestamp clock ID
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832840604.1078237.9211550594897895738.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:40:06 +0000
References: 
 <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
In-Reply-To: 
 <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
To: Jianqiang Zou <jq.zou@outlook.com>
Cc: richardcochran@gmail.com, vadim.fedorenko@linux.dev,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, byu@xidian.edu.cn,
 25181214217@stu.xidian.edu.cn, 26031212449@stu.xidian.edu.cn,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 11:43:11 +0800 you wrote:
> From: Jianqiang Zou <jq.zou@outlook.com>
> 
> ptp_ocp_signal_set() uses only the PHC timestamp and should not collect
> system timestamps. ptp_ocp_summary_show(), however, reads the pre/post
> system timestamps and therefore needs an initialized clockid.
> 
> Pass NULL in signal setup and select CLOCK_REALTIME for the summary
> snapshots. This prevents either path from sending an uninitialized
> clockid to ktime_get_snapshot_id().
> 
> [...]

Here is the summary with links:
  - ptp: ocp: initialize system timestamp clock ID
    https://git.kernel.org/netdev/net/c/3cf169562df4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


