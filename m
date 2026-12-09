Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819085;
	b=q9DhKkf/rpydvB5VwBaowjHRP5IdwIJ3o+mqi8AMTU2VdYUMGdmC1lGcTvxg+CajUcE3
	 pV3v7/fQmgwzr0+ZdJs2LQ8odHPJhzEJWowxcfckp4Fe1y4lK//JgLZUTEJrRVM4rcPwJ
	 VzNIQxCub5tpMZngiqCRjq0tiprZe7pcMjBfjx3Gf4u3XYrI2BOAdR3KBJ8wQJvjZ+BLU
	 LzNy4/lJMGOsFaNPXK4lc1yUtRlzFnJDxCshcngky5T0ycLFvs8UUDRq/MgVfK7sztwj0
	 qgjVbVGtbvfAbXAb8zU0FK900M/Q996ZmGOEyReHHIZBgHUrEHd3Nr8kD8MDKfj+lDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819085;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pbt7fJP461lSDHccxGjJ1x5o3HXlEYMUqWuP5e8LELg=;
	b=nBRZ7B7fEVcVl4+57XO+v3r4dWK6U2+YNVtU0ff9zY+i6HgYrQqJnnoBRhm+pRiVl4Ey
	 2Ub88VAKckwySxnnTzgjUQJAF7lXBcv9o08SobmaKee33gT5BP0nk22ZWuez6lBTQQxdO
	 GLO67jvfS2PmkUF68ZFE6ApW1zY99Tlh4BfYkiT+I1WMQ9uVhrVPGDqqFVAVJ3LOEcZYs
	 Lj73AeKOjCtMMzZovj/XRZrwmIoee+v5D1fik59Dun4LLRTfw3SJzg5sZDpHHbwS+oaW+
	 mkkxd76vmfHkhNlsbFvamlrRGd8494EM7PjtP/TVT2NxzEAZkAIfsFIhhCimakJnK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfuPzQWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1587F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfuPzQWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADDB91F0092B;
	Wed,  9 Dec 2026 12:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819084;
	bh=pbt7fJP461lSDHccxGjJ1x5o3HXlEYMUqWuP5e8LELg=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=WfuPzQWXIQaMWE1OmwoMltiQpEDftcxUJPGfDyH+XhRObho3UcgZoRccv/w9Hxgj9
	 njyxCSu96r7wt3015blszDlLYLkknSzdxcI06DToAMXqIBBFdSlzpGDJDTYogz17Tv
	 mkh47WiiBl0PHgTihydM1GZcOsDSTLcslxKUae6GNeWsbkjzuyJK016ppWKouIPFy4
	 hBx793JM4VgN194eNMDCwq596WCNPSsK3s1xA1EPMtCF5C6CtgkXOAZNVag9OTIiV4
	 ExUvex/R9HNyISukZDTF4xkXZDnHQxpVBYfzr/Vy7Z0bWC8BbSduEGZBxucLShOjuj
	 pwyeKMoXFQJlg==
Message-ID: <2cb8ba69-431f-4751-94c5-f2f5b7f151bb@kernel.org>
Date: Wed, 9 Dec 2026 20:24:41 +0800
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
Subject: Re: [PATCH v3 1/3] f2fs: require write permission for
 F2FS_IOC_SET_PIN_FILE
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261207235233.26615-1-dennylin0707@gmail.com>
 <20261207235233.26615-2-dennylin0707@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261207235233.26615-2-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 07:52, Hungyu Lin wrote:
> F2FS_IOC_SET_PIN_FILE does not check who the caller is. Any user who
> can open a file, even read-only, can:
> 
>  - pin it while it has no data blocks, after which writes that extend
>    the file fail with -EIO;
>  - unpin it, so that garbage collection may move blocks that a user of
>    F2FS_IOC_SET_PIN_FILE expects to stay in place.
> 
> The ioctl checked inode_owner_or_capable() when it was added. Commit
> aff7b628ac2d ("f2fs: set pin_file under CAP_SYS_ADMIN") replaced that
> with a CAP_SYS_ADMIN check, and commit b13bdf03bb80 ("f2fs: allow all
> the users to pin a file") then removed the CAP_SYS_ADMIN check, leaving
> the ioctl without any permission check.
> 
> Require write permission on the inode. Users can still pin files that
> they can write to.
> 
> Fixes: b13bdf03bb80 ("f2fs: allow all the users to pin a file")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
