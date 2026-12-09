Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818956;
	b=bcfnBuzJj3i+MOa8NTz7jQp3RQmhCb96yWDKub4SFSj8u/jpEtxoXWYuuhOQF0JdjZb6
	 IhwJqLnFSqxJhONMlCGCI9uoFCXbdD2A0cAWMlF+4b8Knyf1NkWWkbaNunKU9JMGhka64
	 7Y2sxJeWY2F7wamirzo8vjKUspwyV+n4/Gm1ZCBlZhBaDjTf9Ds61DhPoGNxeD34hbh1G
	 BkD4qidFNJwhM6CToGvIAVQaeTqfyRo4wsw07ivi+yvm7xvA8faPrY8Qdr/Vq+NW8y0r5
	 3rgPKOQSIuG2cBOOoNUzX43dPO2iUwMPiN4B+gU3dz0FV9omyp98bTbSSFDs2xNwzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818956;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=l4yITPTBD+SLvCfbdYB2Gbx8tkBFBRM2vzjJXNVYJyM=;
	b=vCK50aSIjE1Px8D6sL63OercOOJV04uOajFBjpkMjiXVBBmS09BvR4HiPYmPX+wo7RNJ
	 wG4+C+YNJTtLOLoo1liDDsK7NaYfHMYplSh/fHSIb4s1rNg/B5rvJ/wSr96CXwvIh706X
	 8XGDkgTwZ9MWrPn0aOTTkvxNJFW0Zrbdgwf2uAw4FIUa6OF2p0AmLlsMnJ5MKHFBu3ojg
	 Co9NC8yQ33yBvwv7ItEU4yu2LtWnBY0ZXh00Z5+LvEFW9PUNnsRU/gY6QQCG0VqSf7Xgp
	 FQNmdSlTcE3Q+m+kevUOn9uztQGLqsURLEkeHxpwhcaHOcStBFvIJ2a3tVf8FbLXqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2PWAdMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4291B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2PWAdMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040871F00936;
	Wed,  9 Dec 2026 12:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818955;
	bh=l4yITPTBD+SLvCfbdYB2Gbx8tkBFBRM2vzjJXNVYJyM=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=W2PWAdMwgryEzCjY16J4472XiQAht2Vd7twWpadf2YYYVWSprowxrE0ir83hhJJiL
	 /8OeZnmxkaXm49e2ipY3IphQe52TrYRomSUQ72DkMS3qF3sP/MtSDIZnQe8VsvQwXE
	 X0JEROzUsefbPesif+O99FRrwbjblPyMpz6CBi2aWbuib2/xBnI+B9uUANZY4mRjZn
	 xVrqf1J1HzJULJ1QkIJEyaX9paHs2zbvPKrcO/X1fbxR7baTOwG5kP8wCg06JJiyyT
	 KVg/58cwlO7JDBHMuYDT8g+DXydjYzKk6rD0IU3/FYDnc0hkZ4EVGR6uxLfoQfDQSE
	 0tnrel+S5KDYQ==
Message-ID: <286a9ab2-a2ce-448e-986a-2bc9058320d3@kernel.org>
Date: Wed, 9 Dec 2026 20:22:33 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: reject immutable and append-only files in move
 range
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261117173757.15066-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261117173757.15066-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 01:37, Hungyu Lin wrote:
> F2FS_IOC_MOVE_RANGE only checks that both files are open for writing. It
> does not look at the inode flags, so it replaces blocks of the
> destination file and punches blocks out of the source file even if the
> file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can overwrite or remove the data
> that is already there, which ftruncate() and fallocate() do not allow.
> For an immutable file the same works through a file descriptor that was
> opened for writing before the flag was set, although f2fs_write_checks()
> refuses writes through it.
> 
> Return -EPERM if either file is immutable or append-only.
> 
> Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data blocks")
> Cc: stable@kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
