Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814770;
	b=HvbV5+IaCPyikyFbQFRzS6GNTFxep7zQXT5Qwtm8JnKpR6/4OUudPtVW3NzjoneFtZEW
	 ywgKAQLSZxaQDdvoG929KECiPPUeNxP0OkRUDl5DGgxd/66r+ulJ2OAQKQCqbd9ETESkd
	 X0jKP+SS2V/fjMG1LkdJ7bKQYfmFDQN3Fr1TWCtcwpEU/IjZDliZK2TQ2ZBDrRSHu/Wbw
	 DoBSbd/FgYNjvusyjA0WNc+tWKjtGI8NZ79jI0Pv49q6DQbIS1W/YVK/z/0w4//KGvxIC
	 o3nIsUIQ83so5I/3Csml25JFddsd26Q5Luz8Z4mPkGLNG9r5gYEuhtixOSneoXzN1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814770;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1a2DxeWX4ZVJ5VYf9HsmIMtM6QJcsH+fGITqGpReGYY=;
	b=EJzJVYQWQoxLEeP6aAgbnick5iIlfCur7+xFqnfX+jDVbbUewCdbsgU1nEABsQRoFFlF
	 cW1ZLFOOm8E/nMQqbtqkjCh2NZ2PkzEhMggRV4sM+ZxbU7es4b0r5IHd/oo51e4ztelXV
	 zVzYEtxpcH9E4vcAv2DELAWNrLseSii9IvgKSESLVYsJf5hWzGortrvbgdph+rbFbYwNt
	 mPRTJLUk7wxsXDANeaPrO/0LyVIx+zmMJ+dGcncxPXINqH2BzdhsD3PJ8cc+gDUq/fEgD
	 6DbH3f+dc+5dY3aq04C2RodIVGrV3QP8zZvsaNI4wyoLwoM8/mNsTRMX4m+hu9XUb0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yghQyIQB;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264FD606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yghQyIQB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796814766; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=1a2DxeWX4ZVJ5VYf9HsmIMtM6QJcsH+fGITqGpReGYY=;
	b=yghQyIQBGuUw6h3duyiQ+NLOsKqtz0VcvGSwpT3QJksoLVUgxXe2UOiY59BcDW1gT3M0Ma+EBuF3iIuiCf7Dx83fODbaM7ZgKR9cXVe0yi7WqjGvErJ9Gejna+02JwuD87jhyedH+8jy0U2WbpwCWgD5nMphxSpJAV+bhaM+SAU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R531e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtXQvG_1796814765;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtXQvG_1796814765 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:12:45 +0800
Message-ID: <70d3f8f9-63a1-418a-8921-87f3ca5af0e6@linux.alibaba.com>
Date: Wed, 9 Dec 2026 19:12:44 +0800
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
Subject: Re: [PATCH v6 01/12] ocfs2: reject local xattrs with both an empty
 name and an empty value
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
 <c33a05fb04bfb4d43f3102e2d1b254502f21ce2d.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <c33a05fb04bfb4d43f3102e2d1b254502f21ce2d.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
> region_size when both the name and local value are empty. Converting
> the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
> If the entry survives the update, ocfs2_validate_xattr_bucket()
> rejects it on the next read and makes the filesystem read-only.
> 
> Even an empty pair that starts inside its block can reach the end.
> ocfs2_xa_block_wipe_namevalue() can shift it there when removing
> another entry. ocfs2_defrag_xattr_bucket() can also place it there
> when packing a bucket, and the next lookup uses a nonexistent buffer.
> 
> Reject an empty local pair in ocfs2_validate_xattr_entry(), which
> checks both blocks and buckets. An ACL has an empty name and a
> value. A named attribute can still have an empty value.
> 
> A Sashiko review of another patch exposed this missing bounds check.
> 
> Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
> Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
> Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
>  fs/ocfs2/xattr.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
> index 71e5986bafaa..5fc71934b069 100644
> --- a/fs/ocfs2/xattr.c
> +++ b/fs/ocfs2/xattr.c
> @@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
>  {
>  	u64 value_len = le64_to_cpu(xe->xe_value_size);
>  
> +	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
> +		return ocfs2_error(sb,
> +				   "Xattr in block %llu has neither a name nor a value\n",
> +				   (unsigned long long)blkno);
> +
>  	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
>  	    ocfs2_xattr_is_local(xe))
>  		return ocfs2_error(sb,

