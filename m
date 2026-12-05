Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796502100;
	b=JqL9LotPTGardTs3uTdM23muboMS3R+BnSgYHvcwBwClgNDZNIkS2rUyQq48DRHFmlfU
	 GQGf/8GKrsCBDKgF5Zcf10fSroLmEdF+X0t6GdahHGiAFypB8agxtHgZY/MFaYPUpAvqX
	 GGzOO/w43NmZHPtHsnKfOWLpV9hO7qsm9R6ogJDIOxvjjnCzT/5RNcv8kH6kMOGJajiye
	 VTNZlrY2QUyZobLqD0g7EzVJ5SsW9c69wb+Ta25Rp8jHsLTKnFKmDCR3jWJnGjxL9mYeS
	 No0aVnbrtrEAMN6SzevKnbr5XkhrwFwoQSG00gS5pVMMshJjehCOkI7uquIZXx6XyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502100;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3CR7lUDb97Eyahh/SSiMqNVIZGukynMI+M8lK1xZP74=;
	b=B2y13wPU6HonHBjrMuLa/njdFjJlOYMxLpRJnSv2nIhWsxjVXK/gMkrVSka50IBQZBf0
	 gPNARlYddZ9lRinfkKU9Xw64fD0KVoWf6KFls91qQuxpRZ/qaYRMhGUme/uCbBigk8foP
	 TSQ1Thz+QvIPxRf8r5gFyjIutMedZFCO7eWazWaWSNKzK/yQQYJociUYTAS3PHHXRIW5H
	 FUAYrX16Bj47CMFRwZTicbtDESVtbp+Lg4n+Zg15ApC869wiX7DBw5kWDG3HsQgHIAQsX
	 S4w5V+YvJDj9i+Ajn4qZrF4OFBW7v3VqVocKkEn6yBkJEk2fSWscy9ZcvT+fNvUF1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OzKlNn7L;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CBA606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OzKlNn7L
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y1jmlrra4BpTCTN/z8xcfM0K2YTkSvoyhNQNPw82wxA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796502097; v=1; x=1797106897;
 b=OzKlNn7L3KQNIhGapbv/24/hiiEzzlfc9Dw4ipg79chNYox0Gt3tMoa8o2JSCJOiOKlBlMQ6
 n+RpGM6lwBsj8irVYSeDNUAE/VF1eNRgIRxd2NrcNGZMxhjwcv65pSwm0Yzi7KSasQZxw4o3CGy
 XvpyjxMFNZJiEfOCMeqz27R8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0c9c9a7d42c6004f;
	Sat, 05 Dec 2026 20:21:37 +0000
X-Mizu-Trace-ID: 0c9c9a7d42c6004f
X-Migadu-Flow: FLOW_OUT
Message-ID: <36ac1348-f487-451b-b983-c360b0772042@linux.dev>
Date: Sat, 5 Dec 2026 20:21:34 +0000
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
Subject: Re: [PATCH v3] xfs: don't reset max_atomic_write on a remount without
 the option
To: Yifan Feng <evanfengff@gmail.com>, Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>,
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205012232.34935-1-evanfengff@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261205012232.34935-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 01:22, Yifan Feng wrote:
> xfs_fs_reconfigure() applies the max_atomic_write value of the remount
> options whenever it differs from the mounted one, and without the
> option that value is 0, the default.  So a remount that does not name
> max_atomic_write resets the limit:
> 
>    # mount -o max_atomic_write=64k /dev/vda /mnt
>    # findmnt -no OPTIONS /mnt
>    rw,relatime,inode64,logbufs=8,logbsize=32k,noquota,max_atomic_write=64k
>    # mount -o remount,noatime /dev/vda /mnt
>    # findmnt -no OPTIONS /mnt
>    rw,noatime,inode64,logbufs=8,logbsize=32k,noquota
> 
> Start the options of a remount from the value in use, in one block
> with the inode32 setting.  A remount with max_atomic_write=0 still goes
> back to the default.
> 
> Fixes: 4528b9052731 ("xfs: allow sysadmins to specify a maximum atomic write limit at mount time")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

This looks ok to me, so FWIW:

Reviewed-by: John Garry <john.garry@linux.dev>

> ---
> v3: rebased on the for-next branch of xfs-linux (ab1a77ab136c), which has the inode32 patch. No code change. Added the Reviewed-by.
> v2: https://lore.kernel.org/r/20261203225201.52120-1-evanfengff@gmail.com
> 
> Built and tested on that branch in QEMU with mount(2), mount(8) and fspick()/fsconfig().
> Found and written with the help of an AI coding assistant.
> 
>   fs/xfs/xfs_super.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
> index bdab50bce3c9..808be1bafe3e 100644
> --- a/fs/xfs/xfs_super.c
> +++ b/fs/xfs/xfs_super.c
> @@ -2319,10 +2319,13 @@ xfs_init_fs_context(
>   	mp->m_allocsize_log = 16; /* 64k */
>   	mp->m_read_bounce = XFS_READ_BOUNCE_LAZY;
>   
> -	/* A remount without inode32 or inode64 keeps what is in use. */
> -	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE &&
> -	    xfs_has_small_inums(XFS_M(fc->root->d_sb)))
> -		mp->m_features |= XFS_FEAT_SMALL_INUMS;
> +	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
> +		struct xfs_mount	*cur = XFS_M(fc->root->d_sb);
> +
> +		if (xfs_has_small_inums(cur))
> +			mp->m_features |= XFS_FEAT_SMALL_INUMS;
> +		mp->m_awu_max_bytes = cur->m_awu_max_bytes;
> +	}
>   
>   	xfs_hooks_init(&mp->m_dir_update_hooks);
>   
> 
> base-commit: ab1a77ab136c24fdbc81291530963d2be5d482d9

