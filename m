Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682820;
	b=E0DJaOXQV8qVmYb5jLhlUPqBrfMeyNpa7yGlUKZk4NY6TvOiJiKNcInygF6iBAlmwXQ7
	 IdPGAooJFDziFrTFR+X8qIDKu88MzeX/mzx8myyHRhyV0Z/d7f+0EKIDFEN4BNFTBW9SF
	 dHsycZPmJ9v2Wc51HbYX6N0EYDcpEPcW+j3gpdjyd611K6vK3XVeqOTforZudGDmuSQaI
	 C/U+9jZiqdtauLJofKQJpyfk5gRgC9jvvH5gqsuMZItWQyBlqMXqusEtZg9oTV+G3po4r
	 IruJFuf2SNH6DkZHEca9gW7lLLUuM6JzQpBWgZRNo4dENPmzx9wV4gnnE+gYaRqVyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AKvfCByLu371T4Y6wL1dNmkMCdHvmrzvOu4r47IU8rs=;
	b=Rk3FGgxuo459sG+jxPbUz8s+9TUieLeIvmQiyu0gGrH3VpN/OQNib0rLX4b7WLailjVg
	 45ijoltldy3T8sM4HLOQR4ENpjp0Cl1FiGJui2Wv5k7TN2/YtYvpLr1qunYBwTMZBX/6q
	 dh0voPK1/PQrjVrwXulxfzBndKJrbEhGZHwnHu3IKvoHg6rt9O92axCV4dYFelkbQghxJ
	 cWSFwpMMuo6ek0C0yKdGWb4N2wK/GIzWefAA1UferGGYQ5Jt3/nMuwlSUa0YbN1hDvA7Z
	 IqwaryGXSOxEbL7QZlQgjJ7o0AVcEReNZWi1iUspsxu2YeV8KRU8i6k25S+H9aRTElg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ich5k0N+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440D8606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ich5k0N+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D121F00936;
	Mon,  7 Dec 2026 22:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682819;
	bh=AKvfCByLu371T4Y6wL1dNmkMCdHvmrzvOu4r47IU8rs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ich5k0N+hbeU+1wHS1Z5So5EV0nk0QOM1WQKGtci+H3+Vt6lljedvQKiYy6l5GiAx
	 X0vTavHeUJIRXz5zjEv8rNa2DdQgIFmZaH0pFuVzUB91ky0cgMn/ylsJ0XJ2jUhklp
	 Tv0+6lvZP4/nqSzeUqqB1tOETz02SpHUd1NQQ8LiTq/qt0ne2yNU026g5JmUffv7Rj
	 tBqic8/Kj6n7aWqNcxU5H38K0kKhh7rfWl+c8BfT+jkqzjAVyEmnYIhvWBtqMM4Y+U
	 pRQzBgENI0vt57v/73g/Sqer/WYhhWgenjFjIrHFKUu/U27SPIBGplEEo/GabIKdKf
	 XPuDsGLPzUNMw==
Date: Mon, 7 Dec 2026 22:33:38 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: chao@kernel.org, linux-kernel@vger.kernel.org, daehojeong@google.com,
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [f2fs-dev] [PATCH v2 4/4] f2fs: require write permission for
 F2FS_IOC_IO_PRIO
Message-ID: <axc0QiaISmHobyh2@google.com>
References: <20261112214303.16198-1-dennylin0707@gmail.com>
 <20261112214303.16198-5-dennylin0707@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112214303.16198-5-dennylin0707@gmail.com>

On 11/12, Hungyu Lin wrote:
> F2FS_IOC_IO_PRIO does not check who the caller is, so any user who can
> open a file, even read-only, can set its write I/O priority hint.
> 
> Require write permission on the inode.

This hinting doesn't require write permission?

> 
> Fixes: 5f95c1812a65 ("f2fs: add ioctl to get IO priority hint")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  fs/f2fs/file.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 9d09ce597f72..e25c7166c367 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -3985,6 +3985,9 @@ static int f2fs_ioc_io_prio(struct file *filp, unsigned long arg)
>  	if (!S_ISREG(inode->i_mode) || level >= F2FS_IOPRIO_MAX)
>  		return -EINVAL;
>  
> +	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
> +		return -EACCES;
> +
>  	inode_lock(inode);
>  	F2FS_I(inode)->ioprio_hint = level;
>  	inode_unlock(inode);
> -- 
> 2.43.0
> 
> 
> 
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
