Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973612;
	b=wbuOL56MeesJ9dbTmUbvNJuCGDhtbQKwyYwZ8YmzOSPv2SMFozhGgiW9Oobox8vH+YNr
	 KxAhTCsr90FTM9aX6lwJqdeY/S128+X4c5I3PigxwU9YT7pzRzv85aHX+E6tAZh2+TLy+
	 +QmtWN997dXoqI8/fQ164DxLj+DjcUcIZCtgFbf8IaEjDTn7zs8pURY5YEybvxqWI+wUj
	 5NckZ4k527iak4kpbeG4ir36MzQINTOtUVbgqJ32B2N7NQZpI0MKAprvssxME8E2V6Pro
	 GgJj4+a06OYZeYEkN+o2bGcdndvQscNCBQLt3pWv7RRcQt+fE2scCliFSkK6ipRyJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EfMSrjWxlxSg0yTLFJsY88t5DV7Dv2UX0Tjdl/KIaPI=;
	b=i5yGaEGqcCbIEf1U4ljp8s6d5EIoK73g1MPn3U6QTuVeO67uZ5rmEbCQ6n8Gtbs+NlGj
	 e9c8jvfdgT+YbH/E1phWrfzyk/q3TWpllGhumI+/OrIvHzqLahgu4VxNLfXZIy8f6W0Xj
	 QArzQ5uwMqOmCPnFu1PGO+dQ6LlNJIwvA3cK6nViG5axwpxd2AHC8gOLZ/maShj/jyYV2
	 SvEJlmr6FxO2OVfZ2QL8aStd7GuFeQEShIVBm2GLxd9gUVp5tRz7+XRh9zpRkOT+51Rxu
	 pivS7rbx72kJ7lkrIcd5Ub0i8mmy0s1UAjUYIdv9hRM9zgPyvqbHZ1Aq/Rb0fqvrCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4plSObQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3533F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4plSObQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624621F0092B;
	Fri, 11 Dec 2026 07:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973611;
	bh=EfMSrjWxlxSg0yTLFJsY88t5DV7Dv2UX0Tjdl/KIaPI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Z4plSObQlIJVsR+6j7Xc0uE1iyZSeaXa8NAScatgTtargMrqSsfCAhyp3PXBz0zPQ
	 hFlslQIfgrWTmE4d+wx7pPqtd5HgGZ5+0duLwja2XpvI/V6wOgFYVVP2vPQEuB8qrh
	 ujRXzuVy4+MRgQEex34uoNQugfyWehFak6G12rY47c+/GuJmAZBr9aEgpjcX14U3Fb
	 zZzdEpQ/nqDNKToDzZxHMonSE+I/ZgtqtnN3OjAYugprGdfjQNaPBU5aY5fAi/QPZ9
	 fXeBdhcuruXZ4yzby+T2oMV/b6jk+IgsSCE6Y4QDD2A4B0xBtN/8s95v+vdCwuM7PG
	 bb+Xc+pxELUrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A8F380044D;
	Fri, 11 Dec 2026 07:20:11 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2 1/2] f2fs: doc: add document for
 num_compress_pages module parameter
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361015.4142832.16250783308216044383.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:10 +0000
References: <20261210083130.3147508-1-chao@kernel.org>
In-Reply-To: <20261210083130.3147508-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 10 Dec 2026 16:31:29 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> num_compress_pages was introduced by commit 5e6bbde95982 ("f2fs: introduce
> mempool for {,de}compress intermediate page allocation") w/o any
> documentation, let's add it to the "Module Parameters" section of f2fs.rst.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/2] f2fs: doc: add document for num_compress_pages module parameter
    https://git.kernel.org/jaegeuk/f2fs/c/0016e20ecbc1
  - [f2fs-dev,v2,2/2] f2fs: make num_compress_pages independent of PAGE_SIZE
    https://git.kernel.org/jaegeuk/f2fs/c/dc5ee876c1c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


