Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354023;
	b=R3tsANAWL0Zw1Xz4nEMumKN+/+MeMMHNem0PDuKkbx91/Ta0/sm1CO8XYD8+84SCNQkZ
	 zU/2ruVwsQy41/vAIKfYtNh+/hhoD/q4/2Cxu1N4f5hBcvvxvuJRTh5S2dCej3HjvbYIC
	 MqBfVK1ZlpieQUyEBY+L4WMjGUycPnupjZiqR05SpMrLKiWs9DOZqJyCRB4nicOqcUlcZ
	 AoQVVeDSC8fsEHY4f7d3H6uXax+jL43lxkfvd2aiOTOAYKGLRPEi2GEi04kubGSrV44lM
	 u0ckzur3Pomd6MshtFfd3wEVZrJ4SCjvGguLyoSSzKnQGv7YiRjoAWaeBr7EHE79v7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354023;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ib7fZ5tVSMpXtuzsT40W1ovzEC+0XQr/MJb9HIPvgGs=;
	b=dBA8atFfWrjytzAyfbgXHVKu9XlolNzFlXpnIz6a78AV5il3UaUP0OK5HE9jcLZgufpU
	 0LWDiPe9kVStYNgY9RtunA00gwERlHqUpGR9n++0BE08sQqg0qgnl9N8bv31WT/LYRsUN
	 waVQQmxFike1KERGPXYf7dczg6CkJisTX2nIktnMHn2MXDcie4jRMPrLSiKUEMJz5pJs4
	 CUfGaXzWrFaV9gh4CLO6rk2m5ysv9S1liHg4KQzt2hflG2SipUNEckoJcW2Ks9qBpKfu5
	 VkMiXNx6a2x6kRT4+T8xJglNbSw1/VcElt1PZqmzt4TzJeJOgqD0gcC4mIfNqF1Rs8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiGz6vv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5A1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiGz6vv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC141F00936;
	Tue, 15 Dec 2026 17:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354022;
	bh=Ib7fZ5tVSMpXtuzsT40W1ovzEC+0XQr/MJb9HIPvgGs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IiGz6vv7yqkK8aP9Tsk3friRI3g6ch509Liv6hhNIQx5ly84bpA/hQgSfhELj7QpC
	 +gk74NSq3CbZ023czQSc58YjEFrwJojDp4tSYSpbsc2p2QeLgRrfuxLOrRRxmYFmBr
	 n4FhLtMmdwwBAYE3fgIEOVf+0mGtMwwWD8gAYkuJvzCp74PuKRR45QD5Dzmvs3icjJ
	 iYH+4q71ikfWS4SFz4QcNafn7wFYdAI2lXls5gUY0A626spWkgg74nsta+zlITPUN2
	 On27d5qfsNxc2qGI9+HK3FeYK6aSNPTu16YNa85tVWWWlVlb/0HBR87GeylxRpxzhH
	 fGdXyCsg07xWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B2C392ED01;
	Tue, 15 Dec 2026 17:00:22 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: fold casefolded names of
 F2FS_NAME_LEN
 bytes or more
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179735402139.545658.7476726732711275573.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:21 +0000
References: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, zhanxusheng@xiaomi.com,
 andrealmeid@igalia.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, ebiggers@kernel.org,
 krisman@kernel.org

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue, 17 Nov 2026 14:39:59 +0800 you wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> f2fs_init_casefolded_name() folds into an F2FS_NAME_LEN byte buffer,
> but utf8_casefold() also writes a terminating NUL, and canonical
> decomposition can make a name up to three times longer.  A name that
> folds to F2FS_NAME_LEN bytes or more is therefore not folded, and is
> hashed and compared as given.  In a casefolded directory, creating
> 'A' x 255 fails with EINVAL under utf8:strict.  Without strict, after
> creating 'A' x 255, stat of 'a' x 255 returns ENOENT and creating it
> adds a second entry, and 'Å' x 127 (254 bytes) cannot be found as
> 'å' x 127.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: fold casefolded names of F2FS_NAME_LEN bytes or more
    https://git.kernel.org/jaegeuk/f2fs/c/9e089a97ff35

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


