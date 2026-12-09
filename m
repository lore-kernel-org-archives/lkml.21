Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818984;
	b=om99ODBLEJaks/zrpVX+/IQnxA1jmt64ffPPZrfJjabYhNYc4Dto/Z36EFVhYcDLwpgE
	 MgntxlY4F8UsIq3rOptOMGkvwnDZxB+wTw/V9wCUMz4chmmeodtjkUgRlnhH4umiPBNIu
	 ncTpP5RINyLp+eNc0w3YWmB0V8yoZD2rsMbJrMXi4Q+aMDbTTUawfumOz9pqwCKWiPBWG
	 /PrpKaLLF3AQlnG4HqKwMmtv8WcaHm2U+4V7mPgW8TiGvyATFbkSJ4zU45OXtG5/ha7/H
	 CB8xUDknnnZIuMREL4DTeAdMmBXkb6qTWGMGz41XsVcS6UAbwlqFyHveBRTQEZlbwEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818984;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=30qg4FKt4KROlEo77Xet05nO7uqD0GgTXj00gufTc2w=;
	b=NggxuaqMjxAOf21Loklwttwp0u9F4L2ca5upLKOfNmIghcK7vIo0VcakK0JRBbxT3gl9
	 23gtc76BYDPJMMdWhL0cBpOjo+RVznzLjOxufgSN8txUioeHr/OF7mP1qYblMeF4+p1hD
	 V654QNpB9pFCysCTxoomKAiBkaCPz6asfEvq6Z3OBHF8xJ/815klqfnd8CMOdCLrNDmEP
	 oN2FsO1VBIupXfEGo0LUbPT9FozfQwwItvU40pbMSZ5B63jeyHmMYF6G+99dpbufEAbpL
	 HO7wzo1/O/uPR0XqDf0OC/NsTVH65ogx+TZEJpXGXWPk+l08CF8T1WW0FWHwXcxPmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBXdxIdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727FF606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBXdxIdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27381F00936;
	Wed,  9 Dec 2026 12:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818984;
	bh=30qg4FKt4KROlEo77Xet05nO7uqD0GgTXj00gufTc2w=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=XBXdxIdEOAW49LYXwgSRzCbuU/rBRJPymrakyUo0IxbJUHb7QqsBYjSZ3phamaGSa
	 AzWk9vWTAb7T7zk+c3PFn6DSUdyRivqBVYpri5K/P6BJZ6Lod/kTnygq4ZsyoeHulA
	 GjQQgVJbHCnw8rQIMUz1Padh8ffYgI6bAXSERccb/IQCtxsukub8CAeV1/i9ghxe2/
	 ZynxOGBCrVmnzp9AQ+iALO5Yu9yupeO8tq87ox6Jyf/CtNXal/ie1azoHsNUYyfyR9
	 JhLVFfecrdsxanC+SK2kJuwpuUC7lIAwuriBdQuI5zR6m7dD1r/DbSNzv/PCfP3hdN
	 43TJmBlPEiJqA==
Message-ID: <f5c16dbf-a2bc-4282-b08a-5cd0e4862ea0@kernel.org>
Date: Wed, 9 Dec 2026 20:23:01 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: reject immutable and append-only files in secure
 trim
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261119130814.79404-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261119130814.79404-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/19/26 21:08, Hungyu Lin wrote:
> F2FS_IOC_SEC_TRIM_FILE only checks that the file is open for writing. It
> does not look at the inode flags, so it discards or zeroes the blocks of
> the file even if the file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can erase the data that is already
> there, which ftruncate() and fallocate() do not allow. For an immutable
> file the same works through a file descriptor that was opened for
> writing before the flag was set, although f2fs_write_checks() refuses
> writes through it.
> 
> Return -EPERM if the file is immutable or append-only.
> 
> Fixes: 9af846486d78 ("f2fs: add F2FS_IOC_SEC_TRIM_FILE ioctl")
> Cc: stable@kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
