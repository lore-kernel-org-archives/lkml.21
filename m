Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619091;
	b=XEbgBvlF6fx/hDfr55mdh2AWsRnI9+DXkxMQf8D/N6fNCVJbDs2RT0KFNoZ5arGAwFtA
	 h/CihfI1Zors1gm10ScwE1kIAFFJ7PMMgyXL1mDOoWcl0H0yn2GJ7UIZjBpLdkHw1yloz
	 WC6n4YRPVsTROSshJnJGAd27Sqag8Ws9RUOmPgrP2zpC9IhQbDZxAUSvJlZB1crWAHtsn
	 4SY1X1Fhy6sWo2nvaZ//7ly0H4FfqVwMBrwC9Ue6AW9fnuGP+SANKcxiF/AuwUJT/vWR1
	 5kXT/8H22IKj8PqBphag74aRZnacCQnwGIKXnqmR9thYfNjxcBhXMb/zeKNyr9Dwdlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=drQHKPHsTSdyOXsj5PKgLNmLTP62jF0DYq20mwoy2R/aeG2UWJ2VEqL1HgzXwM/Vlb3+
	 mj29PEXPPFN96K+HlcmB29Tn9FMs66fj1LexoZ859PnX/sQxxn9EUtpAVptssLFd9qX0/
	 FqMGHUm6aceRWdHb3ZxCzM+7fkj12SSJaEHSEDdMs5B4YV1+UqmjvbqP1fu1i0qf6MqWj
	 Kv9Bojx7Z69RHfzZAw1pVo2zc1G34vIslmkh2X8KZ49xsHMArYIu/RT0QzgA7kSwwFh4B
	 DuSYPTix0XU02Ts9QRnDiNj9cU03BxrsHL0F7gSZw9JROKo/3lCnJ+CpKJDZAiM5I2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmTh5YsE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF209606A687;
	Wed, 30 Dec 2026 08:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmTh5YsE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D7D1F000DD;
	Wed, 30 Dec 2026 08:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619091;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmTh5YsEN0yarjhQkJNrHaugRGEiCAe/53hy2L89g0MN3e1Y3UthEg6kduyymotSJ
	 tbao/tmYbspW7ha5ObLeSH4BXHFkDINMn7ThDFi0qdbTqSQoLXYLIcjqeFTyTWULnv
	 LxLJIpl6o/FeeXVK+0r9uxjnfFUiRtPz37M++rfKypFNFqV0nUKZV7VSMvxsrhrzZ3
	 FNKWOzlW4YHuCNRFeXpaZkGxkhtGUk1kLQavP1WQqT0YE1Km+0ij0ByKqoBOA28DFP
	 wGKDfMHSBRhqDi0LsIYKJq1gcdc5AO2Gyxdt7mS+PJHgiVWpD3fWRIyRInIB/E4xnS
	 IN/WT/gtoKcVA==
From: netdev-bot+sinfo@kernel.org
To: Ziyu Zhang <ziyuzhang201@gmail.com>
Cc: Potnuri Bharat Teja <bharat@chelsio.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Divy Le Ray <divy@chelsio.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Subject: Re: [PATCH net] cxgb3: Avoid RTNL deadlock in cxgb_down()
Date: Wed, 30 Dec 2026 08:24:50 +0000
Message-ID: <179861909028.3287.12548962917820174666@kernel.org>
In-Reply-To: <20261230081947.83439-1-ziyuzhang201@gmail.com>
References: <20261230081947.83439-1-ziyuzhang201@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
