Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819009;
	b=iau7eZQ7EDX74NIKMttI9oAcD+VnOyj0iKTokclnBEzE17IMlACLuzZwUMrDhKZgu8jf
	 tWY5MlNNtjbLhvCI92ycEMU1+8WLd+zngZatIOxkoyJ0zf+5MkPQTYsIMolqlkfZGCRoD
	 D6o61B5nOAa7SR3BY9ZjiOb/nZLmsmgYG77iSmYRUxGDKMpk1OKENbIEgoWYucSufZdFy
	 HERhjIkDjg25eZGUAj1P9wl7eEoMt2W+jdmdQ/WuwfAaC501pfhirfr+7zYg7387liwQW
	 LCX4zhwPpGmfCmQV9h9sLiT6szWOn1QomxQutKXuP1Jk8sUpOCkxi2K9U8yozcoRElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819009;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZqIugym8inT+ySelZ/tfktg5rbn7YkeLcApb4FRthcs=;
	b=xCP7PvD5AGYmh+xKIlTwC49EcnMq6Ncm1LIR5cJ3HLb3dXr2BGbef42VyDhCOXBfMkcQ
	 VMAY+maWw7jFVr+zb87xRcbYmtdQ100gnGc7ZMy/hsX3qFvcbRME2V6ZqCn1z4y/omgFy
	 aanid/W0yrEvZ7DE+ruJXS2GJTTfN0UmjLbG/Fze9vW41to68PRat9NDdz7hP546PtQaV
	 3WqBJlBAKSyCwayTVgj8JlEUnhIqXWIMV156m2TEh+jA2BcVwXPMF44bpOmWoGBG3s77U
	 ZRPLDFqh+XCGMVytbBVEp15+gwhjmemD3DvKmJy44v90Iu1TPvgxeR/Ty74jnmF19GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI8I4dwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54986606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI8I4dwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23ACC1F0092B;
	Wed,  9 Dec 2026 12:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819009;
	bh=ZqIugym8inT+ySelZ/tfktg5rbn7YkeLcApb4FRthcs=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=aI8I4dwhU6OO+6DqKPoUxrfsaKeiepmwd0K//lym0I2SXbyw4s/iPzkgR6yOqqcCk
	 m+x+jKr15H0vbFT2AN1tccxBFhevKGP7RpLb8hWbTqyAUreaQk2C2es1EWrAD0+RXZ
	 vyDuF1uTzZy48WkBzD1UEN+9zX/NuX4EMr1oObOOYgnmBhqjKy0GBWWqjG7tv8evrK
	 ymgR5Dd0RrQ5jQKH4VpKidH8dlon67HBPtak2KA7bj8+Xlz54k9pv88qUjKPNXCpC8
	 9kGHVBGu6jZZecVTjX0VS935+YV2sfaxTT1qg6mRCefjt/X5Mz1spismrrxqjS7k1s
	 ss8E7fZQJ4gCQ==
Message-ID: <d994b361-d7f1-4d3b-ad75-eb9754acd5ec@kernel.org>
Date: Wed, 9 Dec 2026 20:23:26 +0800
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
Subject: Re: [PATCH] f2fs: reject immutable and append-only files in atomic
 replace
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261120083857.40170-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261120083857.40170-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 16:38, Hungyu Lin wrote:
> F2FS_IOC_START_ATOMIC_REPLACE truncates the file when the atomic write
> starts, and the commit drops the old blocks. It only checks that the
> file is open for writing and that the caller owns it. It does not look
> at the inode flags.
> 
> An append-only file can be opened for writing with O_APPEND, so the
> owner of such a file can remove the data that is already there, which
> ftruncate() and open() with O_TRUNC do not allow. For an immutable file
> the same works through a file descriptor that was opened for writing
> before the flag was set, although f2fs_write_checks() refuses writes
> through it.
> 
> Return -EPERM if the file is immutable or append-only.
> F2FS_IOC_START_ATOMIC_WRITE does not truncate the file and is not
> changed.
> 
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
